unit DataModule.Bancos.Query;

interface

uses
  System.SysUtils, System.Classes, DataModule.Connection, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TModule_Bancos = class(TDataModule)
    Query: TFDQuery;
    FCodigo: TIntegerField;
    FNome: TStringField;
  private
  public
    procedure Inserir(ANome: String);
    function GetCodigoByNome(ANome: String): Boolean;
    function GetNome(ACodigo:Integer): Boolean;
  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TModule_Bancos }

function TModule_Bancos.GetCodigoByNome(ANome: String): Boolean;
begin
  Result := False;

  if ANome.IsEmpty then
    Exit;

  Self.Query.Close;
  Self.Query.Params.Clear;
  Self.Query.SQL.Clear;

  Self.Query.SQL.Text := 'select nome,codigo from bancos where bancos.nome = :nome';
  Self.Query.ParamByName('nome').AsString := ANome;
  Self.Query.Open;

  Result := not Self.Query.IsEmpty;
end;

function TModule_Bancos.GetNome(ACodigo: Integer): Boolean;
begin
  Result := False;

  if ACodigo = 0 then
    Exit;

  Result := False;
  Self.Query.Close;
  Self.Query.Params.Clear;
  Self.Query.SQL.Clear;

  Self.Query.SQL.Text := 'select nome, codigo from bancos where bancos.codigo = :codigo';
  Self.Query.ParamByName('codigo').AsInteger := ACodigo;
  Self.Query.Open;

  Result := not Self.Query.IsEmpty;
end;

procedure TModule_Bancos.Inserir(ANome: String);
begin
  Self.Query.Insert;
  Self.FNome.Value := ANome;
  Self.Query.Post;
end;

end.
