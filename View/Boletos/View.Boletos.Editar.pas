unit View.Boletos.Editar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Boletos.Operacao, System.Actions,
  Vcl.ActnList, Data.DB, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ComCtrls, DataModule.Bancos.Query;

type
  TForm_BoletosEditar = class(TForm_BoletosOperacao)
    lblStatus: TLabel;
    edtStatus: TDBComboBox;
    ActionSalvar: TAction;
    SpeedButton1: TSpeedButton;
    Panel_Append: TPanel;
    lblConta: TLabel;
    edtConta: TComboBox;
    procedure ActionSalvarExecute(Sender: TObject);
    procedure edtStatusChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    Module_Bancos: TModule_Bancos;
    BookMark: TBookMark;
    procedure SetInitialState; override;
  public
  end;

implementation

{$R *.dfm}

{ TForm_BoletosEditar }

procedure TForm_BoletosEditar.ActionSalvarExecute(Sender: TObject);
label TestIFExistBanco;
begin
  inherited;
  if not Self.Module_Pesquisa.Query.Active then
    Self.Module_Pesquisa.Query.Open;
  try
    if not String(Self.edtConta.Text).IsEmpty then
    begin
      TestIFExistBanco:
      if(Self.Module_Bancos.GetCodigoByNome(Self.edtConta.Text))then
      begin
        Self.Module_Pesquisa.FCodigoBancoPagamento.Value :=
        Self.Module_Bancos.FCodigo.Value
      end else
      begin
        if(
        MessageDlg(
          Format('Deseja Inserir Novo Banco: %s?', [Self.edtConta.Text]),
          mtConfirmation,
          [mbYes, mbNo],
          0) = mrNo
        )then
          Exit;
        try
          Self.Module_Bancos.Inserir(Self.edtConta.Text);
        except
          Self.Module_Bancos.Query.Cancel;
          Exit;
          // mensagem de erro ao inserir
        end;
        goto TestIFExistBanco;
      end;
    end;

    Self.Module_Pesquisa.Query.Post;
    Self.Module_Pesquisa.Query.Bookmark := BookMark;
    Self.ModalResult := mrOK;
  except
    Self.ActionOnCloseExecute(nil);
  end;
end;

procedure TForm_BoletosEditar.edtStatusChange(Sender: TObject);
begin
   if(TDBComboBox(Sender).Text = 'Pago')then
   begin
    Self.Panel_Append.Visible := True;
    if(String(Self.edtConta.Text).IsEmpty)then
    begin
      if Self.Module_Bancos.GetNome(Self.Module_Pesquisa.FCodigoBancoPagamento.Value) then
        Self.edtConta.Text := Self.Module_Bancos.FNome.Value;
    end;
   end
   else
     Self.Panel_Append.Visible := False;
end;

procedure TForm_BoletosEditar.FormCreate(Sender: TObject);
begin
  inherited;
  Self.Module_Bancos := TModule_Bancos.Create(Self);
  Self.Module_Bancos.Query.Open;

   while not Self.Module_Bancos.Query.Eof do
   begin
     Self.edtConta.Items.Add(
     Self.Module_Bancos.FNome.Value);
     Self.Module_Bancos.Query.Next;
   end;
   Self.edtConta.Items.Add('');
end;

procedure TForm_BoletosEditar.FormDestroy(Sender: TObject);
begin
  inherited;
  if Assigned(Self.Module_Bancos) then
    FreeAndNil(Self.Module_Bancos);
end;

procedure TForm_BoletosEditar.SetInitialState;
begin
  BookMark := Self.Module_Pesquisa.Query.Bookmark;
  Self.Module_Pesquisa.Query.Edit;

  Self.Panel_Append.Visible := False;
  Self.edtCodigo.Enabled := False;
  Self.edtValidade.SetFocus;
  Self.edtStatusChange(Self.edtStatus);
end;

end.
