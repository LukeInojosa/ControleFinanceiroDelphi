program ControleFinanceiro;

uses
  Vcl.Forms,
  System.SysUtils,
  View.Boletos.Main in 'View\Boletos\View.Boletos.Main.pas' {Form_Pesquisa},
  DataModule.Connection in 'DataModule\DataModule.Connection.pas' {Connection: TDataModule},
  DataModule.Boletos.Query in 'DataModule\Boletos\DataModule.Boletos.Query.pas' {Module_Pesquisa: TDataModule},
  View.Boletos.Operacao in 'View\Boletos\View.Boletos.Operacao.pas' {Form_BoletosOperacao},
  View.Boletos.Generic in 'View\Boletos\View.Boletos.Generic.pas' {Form_Generic},
  View.Boletos.Cadastro in 'View\Boletos\View.Boletos.Cadastro.pas' {Form_BoletosCadastro},
  View.Boletos.Editar in 'View\Boletos\View.Boletos.Editar.pas' {Form_BoletosEditar},
  View.Boletos.Importar in 'View\Boletos\View.Boletos.Importar.pas' {Form_BoletosImportar},
  DataModule.Bancos.Query in 'DataModule\Bancos\DataModule.Bancos.Query.pas' {Module_Bancos: TDataModule},
  View.Conexao in 'View\Conexao\View.Conexao.pas', Vcl.Dialogs {FormConexao};

{$R *.res}

begin
  FormatSettings.ShortDateFormat := 'dd/mm/yyyy';
  FormatSettings.DateSeparator := '/';
  FormatSettings.CurrencyString := 'R$ ';
  FormatSettings.ThousandSeparator := '.';
  FormatSettings.DecimalSeparator := ',';
  FormatSettings.CurrencyFormat := 2;

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TConnection, Connection);
  Application.CreateForm(TForm_Pesquisa, Form_Pesquisa);
  Application.Run;
end.
