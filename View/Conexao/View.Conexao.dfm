object FormConexao: TFormConexao
  Left = 0
  Top = 0
  Caption = 'Conexao'
  ClientHeight = 121
  ClientWidth = 316
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyUp = FormKeyUp
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 316
    Height = 121
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object btnConectar: TSpeedButton
      Left = 203
      Top = 80
      Width = 105
      Height = 33
      Caption = 'Conectar'
      OnClick = btnConectarClick
    end
    object lblIP: TLabel
      Left = 24
      Top = 18
      Width = 171
      Height = 16
      Caption = 'Endere'#231'o do Servidor Firebird'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblFeedback: TLabel
      Left = 24
      Top = 66
      Width = 165
      Height = 13
      Caption = 'Conex'#227'o Realizada Com Sucesso !'
      Visible = False
    end
    object edtIP: TMaskEdit
      AlignWithMargins = True
      Left = 24
      Top = 39
      Width = 254
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      Font.Quality = fqClearType
      ParentFont = False
      TabOrder = 0
      Text = ''
    end
  end
end
