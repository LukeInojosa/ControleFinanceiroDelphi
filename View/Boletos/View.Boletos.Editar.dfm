inherited Form_BoletosEditar: TForm_BoletosEditar
  Caption = 'Form_BoletosEditar'
  ClientHeight = 196
  ClientWidth = 451
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  ExplicitWidth = 467
  ExplicitHeight = 235
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel_Body: TPanel
    Width = 451
    Height = 196
    ExplicitWidth = 451
    ExplicitHeight = 196
    object lblStatus: TLabel [4]
      Left = 257
      Top = 75
      Width = 38
      Height = 13
      Caption = 'STATUS'
    end
    inherited Panel1: TPanel
      Top = 151
      Width = 449
      Height = 44
      ExplicitTop = 151
      ExplicitWidth = 449
      ExplicitHeight = 44
      inherited btnOperacao: TSpeedButton
        Left = 371
        Height = 38
        Action = ActionSalvar
        ExplicitLeft = 371
        ExplicitHeight = 38
      end
      object SpeedButton1: TSpeedButton
        AlignWithMargins = True
        Left = 290
        Top = 3
        Width = 75
        Height = 38
        Action = ActionOnClose
        Align = alRight
        ExplicitLeft = 376
        ExplicitTop = 0
        ExplicitHeight = 43
      end
    end
    object edtStatus: TDBComboBox
      Left = 257
      Top = 91
      Width = 87
      Height = 21
      DataField = 'STATUS'
      DataSource = DataSource
      Items.Strings = (
        'Pago'
        'Pendente'
        'Vencido')
      TabOrder = 4
      OnChange = edtStatusChange
    end
    object Panel_Append: TPanel
      Left = 24
      Top = 125
      Width = 203
      Height = 41
      BevelEdges = []
      BevelOuter = bvNone
      Color = clMenu
      ParentBackground = False
      TabOrder = 5
      object lblConta: TLabel
        Left = 10
        Top = -2
        Width = 35
        Height = 13
        Caption = 'CONTA'
      end
      object edtConta: TComboBox
        Left = 10
        Top = 14
        Width = 183
        Height = 21
        TabOrder = 0
        TextHint = 'Selecione a conta do pagamento'
      end
    end
  end
  inherited DataSource: TDataSource
    Left = 376
    Top = 64
  end
  inherited ActionList: TActionList
    Left = 408
    Top = 64
    object ActionSalvar: TAction [0]
      Caption = 'Salvar'
      ShortCut = 16397
      OnExecute = ActionSalvarExecute
    end
  end
end
