unit DataModule.Boletos.Query;

interface

uses
  System.SysUtils, System.Classes, DataModule.Connection, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Data.SqlTimSt;

type
  RIntervalo = record
    public
      DataInicial: String;
      DataFinal: String;
  end;

  RBoleto = record
    public
      Valor: String;
      Date: String;
      Status: String;
      Codigo: String;
      CodigoBancoPagamento: String;

      procedure SetCodigoAndUpdate(ACodigo:String);
    const
      BaseDate = '22/02/2025';
      BaseValue = 1000;
  end;

  TModule_Pesquisa = class(TDataModule)
    Query: TFDQuery;
    FCodigo: TStringField;
    FValidade: TSQLTimeStampField;
    FValor: TBCDField;
    FStatus: TSmallintField;
    FCodigoBancoPagamento: TIntegerField;
    FNomeBanco: TStringField;
    UpdateQuery: TFDUpdateSQL;
    procedure FStatusGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure FStatusSetText(Sender: TField; const Text: string);
  public
    procedure Pagar;
    procedure Deletar;
    function ExisteBoleto(ABoleto: RBoleto; AMoveBookmark: Boolean = False): Boolean;
    procedure UpdateFields(ABoleto: RBoleto);
    procedure ConsultaBoletoEmIntervalo(ABoleto: RBoleto; AIntervalo: RIntervalo);
    function GetTotal(const AStatus: Integer = -1): String;
  published
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  end;

implementation

const CQUERY = 'SELECT codigo,valor,status,validade,codigo_banco_pagamento FROM BOLETOS WHERE 1 = 1';

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TModule_Pesquisa.ConsultaBoletoEmIntervalo(ABoleto: RBoleto;
  AIntervalo: RIntervalo);
var
  lMacro : TCollectionItem;
begin
  Self.Query.Close;
  for lMacro in Self.Query.Macros do
    TFDMacro(lMacro).Clear;

  if(ABoleto.Codigo <> '')then
  begin
    Self.Query.FindMacro('filterCodigo').AsRaw := 'and boletos.codigo Like ''%''||:codigo||''%'' ';
    Self.Query.ParamByName('codigo').AsString := ABoleto.Codigo;
  end;

  if(ABoleto.Status <> '')then
  begin
    Self.Query.FindMacro('filterStatus').AsRaw := 'and boletos.status = :status ';
    Self.Query.ParamByName('status').AsInteger := StrToInt(ABoleto.Status);
  end;

  if(ABoleto.Valor <> '')then
  begin
    Self.Query.FindMacro('filterValor').AsRaw := 'and boletos.valor = CAST(:valor as Numeric(15,2))';
    Self.Query.ParamByName('valor').AsString := ABoleto.Valor.Replace(',','.');
  end;

  if(AIntervalo.DataInicial.Replace('/','').Trim <> '')then
  begin
    Self.Query.FindMacro('filterDataInicial').AsRaw := 'and boletos.validade >= :DataInicial';;
    Self.Query.ParamByName('DataInicial').AsDateTime := StrToDateTime(AIntervalo.DataInicial);
  end;

  if(AIntervalo.DataFinal.Replace('/','').Trim <> '')then
  begin
    Self.Query.FindMacro('filterDataFinal').AsRaw := 'and boletos.validade <= :DataFinal';
    Self.Query.ParamByName('DataFinal').AsDateTime := StrToDateTime(AIntervalo.DataFinal);
  end;

  Self.Query.Open;
end;

procedure TModule_Pesquisa.DataModuleCreate(Sender: TObject);
begin
  inherited;
end;

procedure TModule_Pesquisa.DataModuleDestroy(Sender: TObject);
begin
  // adiciona tratamentos no destroy
  inherited;
end;

procedure TModule_Pesquisa.Deletar;
var
  lBookMark: TBookMark;
  lPriorBookMark: TBookMark;
  lFirstBookMark: TBookMark;
begin
  if not Self.Query.Active then
    Self.Query.Open();

  lBookMark := Self.Query.Bookmark;
  Self.Query.Prior;
  lPriorBookMark := Self.Query.Bookmark;

  try
    if Self.Query.BookmarkValid(lBookMark) then
    begin
      Self.Query.GotoBookmark(lBookMark);
      Self.Query.Delete;
    end;

    if Self.Query.BookMarkValid(lPriorBookMark) then
      Self.Query.GotoBookmark(lPriorBookMark);
  except
    Self.Query.Cancel;
  end;
end;

function TModule_Pesquisa.ExisteBoleto(ABoleto: RBoleto; AMoveBookMark: Boolean = False): Boolean;
var
  lQuery : TFDQuery;
begin
  if AMoveBookMark then
    lQuery := Self.Query
  else
    lQuery := TFDQuery.Create(nil);

  try
    lQuery.SQL.Text := Self.Query.SQL.Text;
    lQuery.Connection := Connection.FDConnection;

    lQuery.Close;
      lQuery.MacroByName('filter').AsRaw := 'AND BOLETOS.CODIGO = :CODIGO';
      lQuery.SQL.Text := lQuery.SQL.Text;
      lQuery.ParamByName('CODIGO').Value := ABoleto.Codigo;
    lQuery.Open;

    Result := lQuery.RecordCount > 0;
  finally
    if not AMoveBookMark then
    begin
      lQuery.Close;
      lQuery.Free;
    end;
  end;
end;

procedure TModule_Pesquisa.FStatusGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  case Sender.AsInteger of
    0: Text := 'Pago';
    1: Text := 'Pendente';
    2: Text := 'Vencido';
  end;
end;

procedure TModule_Pesquisa.FStatusSetText(Sender: TField; const Text: string);
begin
  if Text.ToLower.Trim = 'pago' then
    Sender.AsInteger := 0;
  if Text.ToLower.Trim = 'pendente' then
    Sender.AsInteger := 1;
  if Text.ToLower.Trim = 'vencido' then
    Sender.AsInteger := 2;
end;

function TModule_Pesquisa.GetTotal(const AStatus: Integer = -1): String;
var
  lBookMark : TBookMark;
begin
  if not Assigned(Self.Query) then exit;

  Self.Query.DisableControls;
  lBookMark := Self.Query.Bookmark;

  if(AStatus > -1)then
  begin
    Self.Query.Filtered := True;
    Self.Query.Filter := 'STATUS = ' + AStatus.ToString;
  end;

  Self.Query.Aggregates.Clear;
  try
    with Self.Query.Aggregates.Add do
    begin
      Name := 'Total';
      Expression := 'SUM(VALOR)';
      Active := True;
    end;
    Self.Query.AggregatesActive := True;

    Result := '0';
    if(TVarData(Self.Query.Aggregates[0].Value).VDispatch = nil)then
      Exit;

    Result := Self.Query.Aggregates[0].Value;
  finally
    if Self.Query.Filtered then
      Self.Query.Filtered := False;

    Self.Query.EnableControls;
    Self.Query.GotoBookmark(lBookMark);
  end;
end;

procedure TModule_Pesquisa.Pagar;
begin
  if not Self.Query.Active then
    Self.Query.Open();
  try
    Self.Query.Edit;
    if Self.FStatus.AsInteger <> 0 then
    begin
      Self.FStatus.AsInteger := 0;
    end
    else begin
      Self.FStatus.AsInteger := 1;
    end;
    Self.Query.Post;
  except
    Self.Query.Cancel;
  end;
end;

procedure TModule_Pesquisa.UpdateFields(ABoleto: RBoleto);
begin
  if not ABoleto.Codigo.IsEmpty then
    Self.FCodigo.Value := ABoleto.Codigo;
  if not ABoleto.Valor.Trim.IsEmpty then
    Self.FValor.Value := StrToCurr(ABoleto.Valor);
  if not ABoleto.Date.Trim.IsEmpty then
    Self.FValidade.AsString := DateTimeToStr(StrToDateTime(ABoleto.Date));
  if ABoleto.Status.Trim.IsEmpty then
    ABoleto.Status := IntToStr(1);
  Self.FStatus.Value := StrToInt(ABoleto.Status);
  if not ABoleto.CodigoBancoPagamento.Trim.IsEmpty then
    Self.FCodigoBancoPagamento.Value := StrToInt(ABoleto.CodigoBancoPagamento);
end;

{ RBoleto }

procedure RBoleto.SetCodigoAndUpdate(ACodigo: String);
begin
  Self.Codigo := ACodigo;

  if (Self.Codigo.Trim.Length < 47) then Exit;

  // calcula Valor
  Self.Valor := FloatToStr(StrToInt(Self.Codigo.Substring(37,10))/100);
  // calcula Data
  Self.Date :=
  DateTimeToStr(
    StrToDateTime(Self.BaseDate) +
    StrToInt(Self.Codigo.Substring(33,4)) -
    Self.BaseValue);

  Self.Status := IntToStr(1);
end;


end.
