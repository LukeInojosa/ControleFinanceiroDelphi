unit View.Conexao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.Buttons, DataModule.Connection, Vcl.ComCtrls, SyncObjs;

type
  TFormConexao = class(TForm)
    Panel1: TPanel;
    btnConectar: TSpeedButton;
    edtIP: TMaskEdit;
    lblIP: TLabel;
    lblFeedback: TLabel;
    procedure btnConectarClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    FConnection: TConnection;
  public
    property Connection: TConnection read FConnection write FConnection;
    constructor Create(AConnection: TConnection); overload;
  end;

implementation


{$R *.dfm}

{ TForm1 }

constructor TFormConexao.Create(AConnection: TConnection);
begin
  if not Assigned(AConnection) then
    raise Exception.Create('Não Há Conexão Criada');

  if AConnection.Connected then
    AConnection.Connected := False;

  Self.Connection := AConnection;

  inherited Create(nil);
end;

procedure TFormConexao.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Self.btnConectar.Click;
end;

procedure TFormConexao.FormShow(Sender: TObject);
begin
  Self.edtIP.Text := Self.Connection.IniFile.ReadString('Banco', 'IP', '');
  Self.edtIP.SetFocus;
end;

procedure TFormConexao.btnConectarClick(Sender: TObject);
var
  lThread: TThread;
  lEvento: TEvent;
  lEventoResult : TWaitResult;
begin
  Self.Connection.IP := Self.edtIP.Text;

  lEvento := TEvent.Create(nil,False,False,'');
  lThread := TThread.CreateAnonymousThread(procedure
  begin
    if Self.Connection.tryConnect then lEvento.SetEvent;
  end);
  lThread.Start;

  lEventoResult := lEvento.WaitFor(3000);
  if (lEventoResult = wrSignaled)then
  begin
    Self.Connection.IniFile.WriteString('Banco', 'IP',Self.Connection.IP);
    Self.lblFeedback.Caption := 'Conexão Realizada Com Sucesso !';
    Self.lblFeedback.Font.Color := clGreen;
  end else if (lEventoResult = wrTimeout) then
  begin
    Self.lblFeedback.Caption := 'Não foi Possível Realizar A Conexão';
    Self.lblFeedback.Font.Color := clRed;
  end;

  Self.lblFeedback.Visible := True;
end;

end.
