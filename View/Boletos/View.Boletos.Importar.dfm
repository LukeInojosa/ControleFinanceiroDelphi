object Form_BoletosImportar: TForm_BoletosImportar
  Left = 0
  Top = 0
  Caption = 'Form_BoletosImportar'
  ClientHeight = 141
  ClientWidth = 368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 368
    Height = 141
    Align = alClient
    TabOrder = 0
    object SpeedButton1: TSpeedButton
      Left = 320
      Top = 33
      Width = 33
      Height = 21
      Action = ActionFindFile
      Caption = '='
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      Font.Quality = fqClearTypeNatural
      ParentFont = False
    end
    object btnImportar: TSpeedButton
      Left = 288
      Top = 72
      Width = 65
      Height = 33
      Action = ActionImportar
    end
    object edtArquivo: TLabeledEdit
      Left = 24
      Top = 33
      Width = 305
      Height = 21
      EditLabel.Width = 92
      EditLabel.Height = 13
      EditLabel.Caption = 'selecione o arquivo'
      TabOrder = 0
    end
    object edtSeparador: TLabeledEdit
      Left = 24
      Top = 72
      Width = 25
      Height = 21
      EditLabel.Width = 49
      EditLabel.Height = 13
      EditLabel.Caption = 'separador'
      MaxLength = 1
      TabOrder = 1
      Text = ','
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'csv|*.*'
    Title = 'Selecione o Csv Com os Dados'
    Left = 72
    Top = 120
  end
  object ActionList1: TActionList
    Left = 24
    Top = 120
    object ActionImportar: TAction
      Caption = 'Importar'
      ShortCut = 16397
      OnExecute = ActionImportarExecute
    end
    object ActionCancelar: TAction
      Caption = 'Cancelar'
      ShortCut = 27
      OnExecute = ActionCancelarExecute
    end
    object ActionFindFile: TAction
      Caption = 'FindFile'
      ShortCut = 16454
      OnExecute = ActionFindFileExecute
    end
  end
end
