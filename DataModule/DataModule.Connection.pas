unit DataModule.Connection;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Phys.IBDef, FireDAC.Phys.IBWrapper, IniFiles;

type
  TConnection = class(TDataModule)
  private
    FIniFile: TIniFile;
    function getConnected: Boolean;
    procedure setConnected(const Value: Boolean);
    function getIP: String;
    procedure setIP(const Value: String);
    function getLoginTimeout: Integer;
    procedure setLoginTimeout(const Value: Integer);
  public
    property IniFile: TIniFile read FIniFile write FIniFile;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    FDConnection: TFDConnection;
    function tryConnect(): Boolean;
    property Connected: Boolean read getConnected write setConnected;
    property IP: String read getIP write setIP;
    property LoginTimeout: Integer read getLoginTimeout write setLoginTimeout;
  end;
var
  Connection: TConnection;

implementation

uses
  Vcl.Dialogs;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TConnection }

constructor TConnection.Create(AOwner: TComponent);
begin
  inherited;

  if not Assigned(FIniFile) then
    FIniFile := TIniFile.Create('.\Conexao.ini');

  Self.IP := FIniFile.ReadString('Banco','IP', 'local');
  Self.LoginTimeout := 5;
end;

destructor TConnection.Destroy;
begin
  Self.FIniFile.Free;
  inherited;
end;

function TConnection.getConnected: Boolean;
begin
  Result := Self.FDConnection.Connected;
end;

function TConnection.getIP: String;
var
  lParams: TFDPhysFBConnectionDefParams ;
begin
  lParams := (Self.FDConnection.Params as TFDPhysFBConnectionDefParams);
  Result := lParams.Server;
end;

function TConnection.getLoginTimeout: Integer;
begin
  Result := StrToInt(Self.FDConnection.Params.Values['LoginTimeout']);
end;

procedure TConnection.setConnected(const Value: Boolean);
begin
 Self.FDConnection.Connected := Value;
end;

procedure TConnection.setIP(const Value: String);
var
  lParams: TFDPhysFBConnectionDefParams ;
begin
  lParams := (Self.FDConnection.Params as TFDPhysFBConnectionDefParams);
  lParams.Server := Value;  
end;

procedure TConnection.setLoginTimeout(const Value: Integer);
begin
  Self.FDConnection.Params.Values['LoginTimeout'] := IntToStr(Value);
end;

function TConnection.tryConnect: Boolean;
begin
  Result := True;
  try
    Self.FDConnection.Connected := True;
  except
    Result := False;
  end;
end;

end.
