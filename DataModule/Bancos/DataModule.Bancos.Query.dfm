object Module_Bancos: TModule_Bancos
  OldCreateOrder = False
  Height = 150
  Width = 215
  object Query: TFDQuery
    Active = True
    Connection = Connection.FDConnection
    SQL.Strings = (
      'select'
      '  codigo,'
      '  nome'
      'from '
      '  bancos')
    Left = 80
    Top = 64
    object FCodigo: TIntegerField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object FNome: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Required = True
      Size = 225
    end
  end
end
