object Form_Pesquisa: TForm_Pesquisa
  Left = 0
  Top = 0
  Margins.Left = 0
  Margins.Top = 0
  Margins.Right = 0
  Margins.Bottom = 0
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  Caption = 'Pesquisa De Boletos'
  ClientHeight = 500
  ClientWidth = 801
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnCreate = FormCreate
  OnKeyUp = FormKeyUp
  OnResize = FormResize
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel_Head: TPanel
    Left = 0
    Top = 0
    Width = 801
    Height = 65
    Align = alTop
    BevelEdges = []
    BevelOuter = bvNone
    Color = 13631487
    ParentBackground = False
    TabOrder = 0
    object lblCodigo: TLabel
      Left = 27
      Top = 16
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object lblDe: TLabel
      Left = 332
      Top = 16
      Width = 13
      Height = 13
      Caption = 'De'
    end
    object lblAte: TLabel
      Left = 425
      Top = 16
      Width = 17
      Height = 13
      Caption = 'At'#233
    end
    object lblStatus: TLabel
      Left = 511
      Top = 16
      Width = 31
      Height = 13
      Caption = 'Status'
    end
    object lblHifen: TLabel
      Left = 407
      Top = 36
      Width = 4
      Height = 13
      Caption = '-'
    end
    object lblValor: TLabel
      Left = 622
      Top = 16
      Width = 24
      Height = 13
      Caption = 'Valor'
    end
    object edtCodigo: TEdit
      Left = 24
      Top = 32
      Width = 289
      Height = 21
      TabOrder = 0
      OnChange = edtCodigoChange
    end
    object edtStatus: TComboBox
      Left = 508
      Top = 32
      Width = 94
      Height = 21
      Sorted = True
      TabOrder = 3
      OnChange = edtStatusChange
      Items.Strings = (
        ''
        'Pago'
        'Pendente'
        'Vencido')
    end
    object edtAte: TMaskEdit
      Left = 418
      Top = 32
      Width = 73
      Height = 21
      EditMask = '!99/99/9999;1;_'
      MaxLength = 10
      TabOrder = 2
      Text = '  /  /    '
      OnChange = edtAteChange
    end
    object edtDe: TMaskEdit
      Left = 329
      Top = 32
      Width = 73
      Height = 21
      EditMask = '!99/99/9999;1;_'
      MaxLength = 10
      TabOrder = 1
      Text = '  /  /    '
      OnChange = edtDeChange
    end
    object edtValor: TMaskEdit
      Left = 620
      Top = 32
      Width = 90
      Height = 21
      TabOrder = 4
      Text = ''
      OnChange = edtValorChange
    end
    object Panel_Head_Left: TPanel
      Left = 716
      Top = 0
      Width = 85
      Height = 65
      Align = alRight
      BevelEdges = []
      BevelOuter = bvNone
      Padding.Top = 5
      Padding.Bottom = 7
      TabOrder = 5
      object btnImportar: TButton
        AlignWithMargins = True
        Left = 11
        Top = 5
        Width = 54
        Height = 53
        Cursor = crHandPoint
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 20
        Margins.Bottom = 0
        Action = Action_Importar
        Align = alRight
        Caption = 'v'
        DoubleBuffered = False
        DragCursor = crHandPoint
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -27
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentDoubleBuffered = False
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 0
        WordWrap = True
      end
    end
  end
  object Panel_Body: TPanel
    AlignWithMargins = True
    Left = 0
    Top = 65
    Width = 801
    Height = 382
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 0
    Align = alClient
    TabOrder = 1
    object IWDBLabel1: TIWDBLabel
      Left = 640
      Top = 344
      Width = 74
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      StyleRenderOptions.RenderSize = True
      StyleRenderOptions.RenderPosition = True
      StyleRenderOptions.RenderFont = True
      StyleRenderOptions.RenderZIndex = True
      StyleRenderOptions.RenderVisibility = True
      StyleRenderOptions.RenderStatus = True
      StyleRenderOptions.RenderAbsolute = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'IWDBLabel1'
    end
    object Grid_Body: TDBGrid
      Left = 1
      Top = 1
      Width = 799
      Height = 380
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Align = alClient
      BorderStyle = bsNone
      Color = clSilver
      DataSource = DataSource
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBackground
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = [fsBold]
      OnDrawColumnCell = Grid_BodyDrawColumnCell
      OnKeyUp = Grid_BodyKeyUp
      OnTitleClick = Grid_BodyTitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'CODIGO'
          Width = 196
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALIDADE'
          Width = 136
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR'
          Width = 124
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOME_BANCO'
          Width = 92
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'STATUS'
          Width = 87
          Visible = True
        end>
    end
  end
  object Panel_Footer: TPanel
    Left = 0
    Top = 447
    Width = 801
    Height = 53
    Margins.Left = 0
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 0
    Align = alBottom
    BevelEdges = []
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object btnCadastrar: TButton
      AlignWithMargins = True
      Left = 727
      Top = 3
      Width = 54
      Height = 47
      Cursor = crHandPoint
      Margins.Right = 20
      Action = Action_Cadastrar
      Align = alRight
      Caption = '+'
      DragCursor = crHandPoint
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -33
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      TabStop = False
      WordWrap = True
    end
    object Panel_Footer_Left: TPanel
      Left = 0
      Top = 0
      Width = 569
      Height = 53
      Align = alLeft
      TabOrder = 1
      object lblPendenteTitulo: TLabel
        AlignWithMargins = True
        Left = 339
        Top = 1
        Width = 88
        Height = 51
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = 'PENDENTE: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 331
      end
      object lblPago: TLabel
        AlignWithMargins = True
        Left = 224
        Top = 1
        Width = 105
        Height = 51
        Margins.Left = 4
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alLeft
        AutoSize = False
        Caption = 'R$ '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblTotalTitulo: TLabel
        AlignWithMargins = True
        Left = 11
        Top = 1
        Width = 49
        Height = 51
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = 'TOTAL: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitTop = 16
        ExplicitHeight = 16
      end
      object lblPagoTitulo: TLabel
        AlignWithMargins = True
        Left = 171
        Top = 1
        Width = 49
        Height = 51
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Caption = 'PAGO: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 296
        ExplicitTop = 0
      end
      object lblTotal: TLabel
        AlignWithMargins = True
        Left = 64
        Top = 1
        Width = 97
        Height = 51
        Margins.Left = 4
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alLeft
        AutoSize = False
        Caption = 'R$ '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblPendente: TLabel
        AlignWithMargins = True
        Left = 431
        Top = 1
        Width = 121
        Height = 51
        Margins.Left = 4
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alLeft
        AutoSize = False
        Caption = 'R$ '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 471
        ExplicitTop = 0
      end
    end
    object btnAlterar: TButton
      AlignWithMargins = True
      Left = 667
      Top = 3
      Width = 54
      Height = 47
      Cursor = crHandPoint
      Action = Action_Alterar
      Align = alRight
      Caption = '@'
      DragCursor = crHandPoint
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -33
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 2
      TabStop = False
      WordWrap = True
    end
  end
  object DataSource: TDataSource
    DataSet = Module_Pesquisa.Query
    Left = 416
    Top = 408
  end
  object Actions: TActionList
    Left = 344
    Top = 408
    object EditSelectAll1: TEditSelectAll
      Category = 'Edit'
      Caption = 'Select &All'
      Hint = 'Select All|Selects the entire document'
      ShortCut = 16449
    end
    object EditCopy1: TEditCopy
      Category = 'Edit'
      Caption = '&Copy'
      Hint = 'Copy|Copies the selection and puts it on the Clipboard'
      ImageIndex = 1
      ShortCut = 16451
    end
    object EditCut1: TEditCut
      Category = 'Edit'
      Caption = 'Cu&t'
      Hint = 'Cut|Cuts the selection and puts it on the Clipboard'
      ImageIndex = 0
      ShortCut = 16472
    end
    object EditPaste1: TEditPaste
      Category = 'Edit'
      Caption = '&Paste'
      Hint = 'Paste|Inserts Clipboard contents'
      ImageIndex = 2
      ShortCut = 16470
    end
    object Action_Cadastrar: TAction
      Category = 'Main'
      Caption = '&Cadastrar'
      ShortCut = 16397
      OnExecute = Action_CadastrarExecute
    end
    object Action_Alterar: TAction
      Category = 'Main'
      Caption = 'Action_Alterar'
      ShortCut = 16453
      OnExecute = Action_AlterarExecute
    end
    object Action_Pagar_Atual: TAction
      Category = 'Main'
      Caption = 'Pagar Atual'
      ShortCut = 16464
      OnExecute = Action_Pagar_AtualExecute
    end
    object Action_Deletar: TAction
      Category = 'Main'
      Caption = 'Deletar'
      ShortCut = 46
      OnExecute = Action_DeletarExecute
    end
    object Action_Importar: TAction
      Category = 'Main'
      Caption = 'Importar'
      ShortCut = 16457
      OnExecute = Action_ImportarExecute
    end
  end
  object ImageList1: TImageList
    Left = 376
    Top = 408
  end
end
