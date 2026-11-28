unit View.Boletos.Importar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  System.Actions, Vcl.ActnList, DataModule.Boletos.Query;

type
  TForm_BoletosImportar = class(TForm)
    OpenDialog1: TOpenDialog;
    edtArquivo: TLabeledEdit;
    SpeedButton1: TSpeedButton;
    Panel1: TPanel;
    btnImportar: TSpeedButton;
    ActionList1: TActionList;
    ActionImportar: TAction;
    ActionCancelar: TAction;
    ActionFindFile: TAction;
    edtSeparador: TLabeledEdit;
    procedure ActionImportarExecute(Sender: TObject);
    procedure ActionCancelarExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ActionFindFileExecute(Sender: TObject);
    procedure FormActivate(Sender: TObject);

  private

  public
    Module_Pesquisa: TModule_Pesquisa;
    Boleto : RBoleto;
  end;

implementation

{$R *.dfm}

procedure TForm_BoletosImportar.ActionCancelarExecute(Sender: TObject);
begin
  Self.ModalResult := mrAbort;
end;

procedure TForm_BoletosImportar.ActionFindFileExecute(Sender: TObject);
begin
  if OpenDialog1.Execute then
    Self.edtArquivo.Text := OpenDialog1.FileName;
end;

procedure TForm_BoletosImportar.ActionImportarExecute(Sender: TObject);
var
   lFile : TextFile;
   lLine: String;
   lRecords: TArray<String>;
begin
  if String(Self.edtArquivo.Text).Trim.isEmpty then
  begin
    Self.ActionCancelarExecute(nil);
    Exit;
  end;

  AssignFile(lFile, Self.edtArquivo.Text);
  Reset(lFile);

  if not Self.Module_Pesquisa.Query.Active then
    Self.Module_Pesquisa.Query.Open;

  try
    ReadLn(lFile, lLine);
    while not Eof(lFile) do
    begin
      ReadLn(lFile,lLine);
      lRecords := lLine.Split([Self.edtSeparador.Text]);

      Boleto.Codigo := lRecords[0];

      if Self.Module_Pesquisa.ExisteBoleto(Boleto,True) then
      begin
        Self.Boleto.Codigo := '';
        Self.Module_Pesquisa.Query.Edit
      end else
        Self.Module_Pesquisa.Query.Append;

      Boleto.Date := lRecords[1];

      if lRecords[2].Contains('.') then
        lRecords[2] := lRecords[2].Replace('.', ',');

      Boleto.Valor := lRecords[2];
      Boleto.Status:=  lRecords[3];

      try
        Self.Module_Pesquisa.UpdateFields(Boleto);
        Self.Module_Pesquisa.Query.Post;
      except
        Self.Module_Pesquisa.Query.Cancel;
        Self.ModalResult := mrAbort;
      end;
    end;
    Self.ModalResult := mrOk;
  finally
    CloseFile(lFile);
  end;
  // Abrir arquivo e buscar por colunas
end;

procedure TForm_BoletosImportar.FormActivate(Sender: TObject);
begin
  Self.edtArquivo.SetFocus;
end;

procedure TForm_BoletosImportar.FormCreate(Sender: TObject);
begin
  if not Assigned(Self.Module_Pesquisa) then
    Self.Module_Pesquisa := TModule_Pesquisa.Create(nil);
end;

end.
