inherited Form_BoletosCadastro: TForm_BoletosCadastro
  Caption = 'Form_BoletosCadastro'
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel_Body: TPanel
    inherited lblValor: TLabel
      Width = 44
      Caption = 'VALOR*'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 44
    end
    inherited lblValidade: TLabel
      Width = 63
      Caption = 'VALIDADE*'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 63
    end
    inherited lblCodigo: TLabel
      Width = 51
      Caption = 'CODIGO*'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 51
    end
    inherited Panel1: TPanel
      inherited btnOperacao: TSpeedButton
        Action = ActionCadastrar
      end
    end
    inherited edtValor: TDBEdit
      OnChange = edtValorChange
    end
    inherited edtCodigo: TDBEdit
      OnChange = edtCodigoChange
      OnKeyUp = edtCodigoKeyUp
    end
    inherited edtValidade: TDBEdit
      OnChange = edtValidadeChange
    end
  end
  inherited ActionList: TActionList
    object ActionCadastrar: TAction [0]
      Caption = 'Cadastrar'
      ShortCut = 16397
      OnExecute = ActionCadastrarExecute
    end
  end
end
