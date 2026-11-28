unit View.Boletos.Cadastro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Boletos.Operacao, System.Actions,
  Vcl.ActnList, Data.DB, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TProcedure = procedure(oldValue, newValue: Variant);

  TForm_BoletosCadastro = class(TForm_BoletosOperacao)
    ActionCadastrar: TAction;
    procedure edtCodigoKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);

    procedure edtCodigoChange(Sender: TObject);
    procedure edtValidadeChange(Sender: TObject);
    procedure edtValorChange(Sender: TObject);
    procedure ActionCadastrarExecute(Sender: TObject);
  private
    procedure SetInitialState; override;
  public
    { Public declarations }
  end;

var
  Form_BoletosCadastro: TForm_BoletosCadastro;

implementation

uses
  DataModule.Boletos.Query;

{$R *.dfm}

procedure TForm_BoletosCadastro.ActionCadastrarExecute(Sender: TObject);
begin
  Self.Module_Pesquisa.UpdateFields(Self.FBoleto);
  try
     Self.Module_Pesquisa.Query.Post;
     Self.Module_Pesquisa.Query.Refresh;
     if Self.Module_Pesquisa.Query.Locate('CODIGO', Self.FBoleto.Codigo,[]) then
      Self.ModalResult := mrOk;
  except
    Self.ActionOnCloseExecute(nil);
  end;
end;

procedure TForm_BoletosCadastro.edtCodigoChange(Sender: TObject);
begin
  Self.FBoleto.Codigo := TCustomEdit(Sender).Text;

  if Self.Module_Pesquisa.ExisteBoleto(Self.FBoleto) then
  begin
    inherited ShowWarning(
      'Já existe boleto com este código cadastrado',clRed,
      Self.lblWaringCodigo);

    Self.ActionCadastrar.Enabled := False;
  end
  else
  begin
    Self.ActionCadastrar.Enabled := True;
    Self.lblWaringCodigo.Visible := False;
  end;
end;

procedure TForm_BoletosCadastro.edtCodigoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  lCodigo : String;
begin
  case Key of
    VK_RETURN:
    begin
      if not (Shift = [ssCtrl]) then
      begin
        lCodigo := TCustomEdit(Sender).Text;
        Self.FBoleto.SetCodigoAndUpdate(lCodigo);
        Self.Module_Pesquisa.UpdateFields(Self.FBoleto);
      end;
    end;
  end;
end;

procedure TForm_BoletosCadastro.edtValidadeChange(Sender: TObject);
begin
  Self.FBoleto.Date := TCustomEdit(Sender).Text;
end;

procedure TForm_BoletosCadastro.edtValorChange(Sender: TObject);
begin
  Self.FBoleto.Valor :=
  String(TCustomEdit(Sender).Text)
  .Replace('R$', '')
  .Replace('.', '')
  .Trim;
end;

procedure TForm_BoletosCadastro.FormCreate(Sender: TObject);
begin
  inherited;
  if not Assigned(Self.Module_Pesquisa) then
  begin
    Self.Module_Pesquisa := TModule_Pesquisa.Create(Self);
    Self.DataSource.DataSet := Self.Module_Pesquisa.Query;
  end;

  Self.SetInitialState;
end;

procedure TForm_BoletosCadastro.SetInitialState;
begin
  if not Self.Module_Pesquisa.Query.Active then
    Self.Module_Pesquisa.Query.Open;

  Self.Module_Pesquisa.Query.Params.Clear;
  Self.Module_Pesquisa.Query.Insert;
  if Self.Visible then
    edtCodigo.SetFocus;
end;

end.
