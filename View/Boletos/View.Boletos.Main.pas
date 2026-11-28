unit View.Boletos.Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, DataModule.Boletos.Query, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdActns, System.Actions,
  Vcl.ActnList, Vcl.StdCtrls, System.ImageList, Vcl.ImgList,
  Vcl.Mask, View.Boletos.Cadastro, View.Boletos.Editar, IWVCLBaseControl,
  IWBaseControl, IWBaseHTMLControl, IWControl, IWCompLabel, IWDBStdCtrls,
  View.Boletos.Importar;

type
  TModule_Pesquisa = DataModule.Boletos.Query.TModule_Pesquisa;
  TForm_Cadastro = View.Boletos.Cadastro.TForm_BoletosCadastro;
  TForm_Editar = View.Boletos.Editar.TForm_BoletosEditar;
  TForm_Importar = View.Boletos.Importar.TForm_BoletosImportar;
type
  TForm_Pesquisa = class(TForm)
    Panel_Head: TPanel;
    Panel_Body: TPanel;
    Grid_Body: TDBGrid;
    DataSource: TDataSource;
    btnCadastrar: TButton;
    Actions: TActionList;
    EditSelectAll1: TEditSelectAll;
    EditCopy1: TEditCopy;
    EditCut1: TEditCut;
    EditPaste1: TEditPaste;
    Action_Cadastrar: TAction;
    ImageList1: TImageList;
    Panel_Footer: TPanel;
    edtCodigo: TEdit;
    lblCodigo: TLabel;
    lblDe: TLabel;
    lblAte: TLabel;
    lblStatus: TLabel;
    lblHifen: TLabel;
    edtDe: TMaskEdit;
    edtAte: TMaskEdit;
    edtStatus: TComboBox;
    edtValor: TMaskEdit;
    lblValor: TLabel;
    lblPendenteTitulo: TLabel;
    lblPago: TLabel;
    Panel_Footer_Left: TPanel;
    Action_Alterar: TAction;
    btnAlterar: TButton;
    Action_Pagar_Atual: TAction;
    Action_Deletar: TAction;
    lblTotalTitulo: TLabel;
    lblPagoTitulo: TLabel;
    lblTotal: TLabel;
    lblPendente: TLabel;
    IWDBLabel1: TIWDBLabel;
    btnImportar: TButton;
    Action_Importar: TAction;
    Panel_Head_Left: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure Action_CadastrarExecute(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure edtCodigoChange(Sender: TObject);
    procedure edtDeChange(Sender: TObject);
    procedure edtAteChange(Sender: TObject);
    procedure edtStatusChange(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Grid_BodyTitleClick(Column: TColumn);
    procedure edtValorChange(Sender: TObject);
    procedure Action_AlterarExecute(Sender: TObject);
    procedure Action_Pagar_AtualExecute(Sender: TObject);
    procedure Action_DeletarExecute(Sender: TObject);
    procedure Grid_BodyKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Grid_BodyDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure Action_ImportarExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    private
      function ColumnSumWidth(AGrid: TDBGrid): Integer;
      procedure ResizeGrid(AGrid: TDBGrid);
      procedure InitScreen;
      procedure UpdateTotal;
    public
      FBoleto: RBoleto;
      FIntervalo: RIntervalo;
  end;


var
  Module_Pesquisa: TModule_Pesquisa;
  Form_Pesquisa: TForm_Pesquisa;

implementation

uses
  DataModule.Connection, View.Conexao;

{$R *.dfm}

procedure TForm_Pesquisa.Action_CadastrarExecute(Sender: TObject);
var
  lForm_Cadastro: TForm_Cadastro;
  lModalResult : Integer;
begin
  // inicializar form de cadastro
  lForm_Cadastro := TForm_Cadastro.Create(Self);
  try
    lForm_Cadastro.Module_Pesquisa := Module_Pesquisa;
    lModalResult := lForm_Cadastro.ShowModal;

    if lModalResult = mrOk then
    begin
      Self.UpdateTotal;
    end;
    if lModalResult = mrAbort then
      Exit;
  finally
    FreeAndNil(lForm_Cadastro);
  end;
end;

procedure TForm_Pesquisa.Action_DeletarExecute(Sender: TObject);
var
  I: Integer;
  lBookMark: TBookMark;
begin
  Module_Pesquisa.Query.DisableControls;
  try
    for I := (Self.Grid_Body.SelectedRows.Count-1) downto 0 do
    begin
      lBookMark := Self.Grid_Body.SelectedRows[I];
      if Module_Pesquisa.Query.BookmarkValid(lBookMark) then
      begin
        Module_Pesquisa.Query.GotoBookmark(lBookMark);
        Module_Pesquisa.Deletar;
      end;
    end;

    Self.UpdateTotal;
  finally
    Module_Pesquisa.Query.EnableControls;
  end;
end;

procedure TForm_Pesquisa.Action_ImportarExecute(Sender: TObject);
var
  lForm_Importar: TForm_Importar;
  lModalResult: Integer;
begin
  lForm_Importar := TForm_Importar.Create(Self);
  try
    Module_pesquisa.Query.DisableControls;
      lModalResult := lForm_Importar.ShowModal;
    Module_pesquisa.Query.EnableControls;

    if lModalResult = mrOk then
    begin
      Module_Pesquisa.Query.Refresh;
      Self.UpdateTotal;
    end;
    if lModalResult = mrAbort then
      Exit;
  finally
    FreeAndNIl(lForm_Importar);
  end;
end;

procedure TForm_Pesquisa.Action_Pagar_AtualExecute(Sender: TObject);
var
  I: Integer;
  lBookMark: TBookMark;
begin
  Module_Pesquisa.Query.DisableControls;
  lBookMark := Module_Pesquisa.Query.Bookmark;
  try
    for I := 0 to (Self.Grid_Body.SelectedRows.Count-1) do
    begin
      if Module_Pesquisa.Query.BookmarkValid(Grid_Body.SelectedRows[I]) then
      begin
        Module_Pesquisa.Query.GotoBookmark(Grid_Body.SelectedRows[I]);
        Module_Pesquisa.Pagar;
        Self.UpdateTotal;
      end;
    end;
  finally
    if Module_Pesquisa.Query.BookmarkValid(lBookMark) then
      Module_Pesquisa.Query.GotoBookmark(lBookMark);
    Module_Pesquisa.Query.EnableControls;
  end;
end;

procedure TForm_Pesquisa.Action_AlterarExecute(Sender: TObject);
var
  lForm_Editar: TForm_Editar;
  lModalResult: Integer;
begin
  lForm_Editar := TForm_Editar.Create(Self);
  try
    lForm_Editar.Module_Pesquisa := Module_Pesquisa;
    lModalResult := lForm_Editar.ShowModal;

    if lModalResult = mrOk then
    begin
      Module_Pesquisa.Query.RefreshRecord;
      Self.UpdateTotal;
    end;
    if lModalResult = mrAbort then
      Exit;
  finally
    FreeAndNIl(lForm_Editar);
  end;
end;

function TForm_Pesquisa.ColumnSumWidth(AGrid: TDBGrid): Integer;
var
  lCollectionItem: TCollectionItem;
  lColumn: TColumn;
begin
  Result := 0;
  for lCollectionItem in AGrid.Columns do
  begin
    lColumn := TColumn(lCollectionItem);
    Result := Result + lCOlumn.Width;
  end;
end;

procedure TForm_Pesquisa.edtAteChange(Sender: TObject);
begin
  Self.FIntervalo.DataFinal := Self.edtAte.Text;
end;

procedure TForm_Pesquisa.edtCodigoChange(Sender: TObject);
begin
  Self.FBoleto.Codigo := Self.edtCodigo.Text;
end;

procedure TForm_Pesquisa.edtDeChange(Sender: TObject);
begin
  Self.FIntervalo.DataInicial := Self.edtDe.Text;
end;

procedure TForm_Pesquisa.edtStatusChange(Sender: TObject);
begin
  Self.FBoleto.Status := '';
  if(Self.edtStatus.Text = 'Pago')then
    Self.FBoleto.Status := '0';
  if(Self.edtStatus.Text = 'Pendente')then
    Self.FBoleto.Status := '1';
  if(Self.edtStatus.Text = 'Vencido')then
    Self.FBoleto.Status := '2';
end;

procedure TForm_Pesquisa.edtValorChange(Sender: TObject);
begin
  Self.FBoleto.Valor := String(TEdit(Sender).Text).Replace('R$', '').Trim;
end;

procedure TForm_Pesquisa.FormCreate(Sender: TObject);
var
  lFormConexao: TFormConexao;
begin
  inherited;
  if not Connection.tryConnect then
  begin
    lFormConexao := TFormConexao.Create(Connection);
    try
      lFormConexao.ShowModal;
    finally
      lFormConexao.Free;
    end;
  end;

  if not Assigned(Module_Pesquisa) then
    Module_Pesquisa := TModule_Pesquisa.Create(Self);
end;

procedure TForm_Pesquisa.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  case Key of
    VK_RETURN:
    begin
      if not(ssCtrl in Shift)then
      begin
        Module_Pesquisa.ConsultaBoletoEmIntervalo(Self.FBoleto, Self.FIntervalo);
        Self.UpdateTotal;
      end;
    end;
  end;
end;

procedure TForm_Pesquisa.FormResize(Sender: TObject);
begin
  inherited;
  ResizeGrid(Self.Grid_Body);
end;

procedure TForm_Pesquisa.FormShow(Sender: TObject);
begin
  Self.InitScreen;
end;

procedure TForm_Pesquisa.Grid_BodyDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  lStatus : String;
begin
  lStatus := DataSource.DataSet.FieldByName('STATUS').Text;
  with Self.Grid_Body do
  begin
    if lStatus = 'Pago' then
      Canvas.Brush.Color := $00FFFFCF
    else if lStatus = 'Vencido' then
      Canvas.Brush.Color := $00FFCFFF
    else if lStatus = 'Pendente' then
      Canvas.Brush.Color := $00FFFFFF;

    Canvas.FillRect(Rect);
    DefaultDrawColumnCell(Rect,DataCol,Column,State);
  end;
end;

procedure TForm_Pesquisa.Grid_BodyKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE: Self.edtCodigo.SetFocus;
  end;
end;

procedure TForm_Pesquisa.Grid_BodyTitleClick(Column: TColumn);
begin
  if(
    Module_Pesquisa.Query
      .IndexFieldNames
      .Contains(Column.FieldName+ ':D')
  )then
    Module_Pesquisa.Query.IndexFieldNames := Column.FieldName + ':A'
  else
    Module_Pesquisa.Query.IndexFieldNames := Column.FieldName + ':D';

  Module_Pesquisa.Query.IndexesActive := True;

  Module_Pesquisa.Query.First;
end;

procedure TForm_Pesquisa.InitScreen;
begin
  if not Module_Pesquisa.Query.Active then
    Module_Pesquisa.Query.Open;

  Self.edtCodigo.SetFocus;
  Self.edtStatus.Text := '';
  Self.edtDe.Text := '';
  Self.edtAte.Text := '';
  Self.UpdateTotal;
end;

procedure TForm_Pesquisa.ResizeGrid(AGrid: TDBGrid);
var
  lCollectionItem: TCollectionItem;
  lColumn: TColumn;
  lRatio: Single;
begin
  lRatio := (Self.Width-55)/Self.ColumnSumWidth(AGrid);
  for lCollectionItem in AGrid.Columns do
  begin
    lColumn := TColumn(lCollectionItem);
    lColumn.Width := Round(lRatio*lColumn.Width);
  end;
end;

procedure TForm_Pesquisa.UpdateTotal;
begin
  if not Assigned(Module_Pesquisa) then Exit;

  Self.lblTotal.Caption := 'R$ '+ Module_Pesquisa.GetTotal;
  Self.lblPago.Caption := 'R$ '+ Module_Pesquisa.GetTotal(0);
  Self.lblPendente.Caption := 'R$ '+ Module_Pesquisa.GetTotal(1);
end;

end.
