object Form_BoletosOperacao: TForm_BoletosOperacao
  Left = 0
  Top = 0
  HorzScrollBar.Smooth = True
  Caption = 'Cadastro De Boletos'
  ClientHeight = 138
  ClientWidth = 453
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel_Body: TPanel
    Left = 0
    Top = 0
    Width = 453
    Height = 138
    Align = alClient
    TabOrder = 0
    object lblWaringCodigo: TLabel
      Left = 32
      Top = 56
      Width = 3
      Height = 13
      Visible = False
    end
    object lblValor: TLabel
      Left = 146
      Top = 75
      Width = 33
      Height = 13
      Caption = 'VALOR'
      FocusControl = edtValor
    end
    object lblValidade: TLabel
      Left = 32
      Top = 75
      Width = 49
      Height = 13
      Caption = 'VALIDADE'
    end
    object lblCodigo: TLabel
      Left = 32
      Top = 10
      Width = 41
      Height = 13
      Caption = 'CODIGO'
      FocusControl = edtCodigo
    end
    object Panel1: TPanel
      Left = 1
      Top = 94
      Width = 451
      Height = 43
      Align = alBottom
      BevelEdges = []
      BevelOuter = bvNone
      TabOrder = 3
      object btnOperacao: TSpeedButton
        AlignWithMargins = True
        Left = 373
        Top = 3
        Width = 75
        Height = 37
        Align = alRight
        ExplicitLeft = 376
        ExplicitTop = 0
        ExplicitHeight = 43
      end
    end
    object edtValor: TDBEdit
      Left = 146
      Top = 91
      Width = 81
      Height = 21
      DataField = 'VALOR'
      DataSource = DataSource
      TabOrder = 2
    end
    object edtCodigo: TDBEdit
      Left = 32
      Top = 29
      Width = 407
      Height = 21
      DataField = 'CODIGO'
      DataSource = DataSource
      MaxLength = 100
      TabOrder = 0
    end
    object edtValidade: TDBEdit
      Left = 32
      Top = 91
      Width = 97
      Height = 21
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      DataField = 'VALIDADE'
      DataSource = DataSource
      TabOrder = 1
    end
  end
  object DataSource: TDataSource
    DataSet = Module_Pesquisa.Query
    Top = 112
  end
  object ActionList: TActionList
    Left = 32
    Top = 112
    object ActionOnClose: TAction
      Caption = 'Close'
      ShortCut = 27
      OnExecute = ActionOnCloseExecute
    end
  end
end
