unit View.Boletos.Operacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, DataModule.Boletos.Query, Vcl.Buttons, System.Actions,
  Vcl.ActnList, System.Rtti, View.Boletos.Generic;

type
  TForm_BoletosOperacao = class(TForm_Generic)
    lblCodigo: TLabel;
    edtCodigo: TDBEdit;

    lblValidade: TLabel;
    edtValidade: TDBEdit;

    lblValor: TLabel;
    edtValor: TDBEdit;

    Panel_Body: TPanel;
    Panel1: TPanel;

    btnOperacao: TSpeedButton;
    ActionList: TActionList;

    lblWaringCodigo: TLabel;

    DataSource: TDataSource;
    ActionOnClose: TAction;
    procedure ActionOnCloseExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  protected
    procedure SetInitialState; override; abstract;
  public
    Module_Pesquisa: TModule_Pesquisa;
    FBoleto: RBoleto;
  end;

implementation

{$R *.dfm}

{ TForm_BoletosOperacao }

procedure TForm_BoletosOperacao.ActionOnCloseExecute(Sender: TObject);
begin
  if not(Self.ModalResult = mrOk) then
  begin
    Self.Module_Pesquisa.Query.Cancel;
    Self.ModalResult := mrAbort;
  end;
end;

procedure TForm_BoletosOperacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Self.ActionOnCloseExecute(nil);
end;

end.
