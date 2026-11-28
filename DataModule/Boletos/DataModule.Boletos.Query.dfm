object Module_Pesquisa: TModule_Pesquisa
  OldCreateOrder = False
  OnDestroy = DataModuleDestroy
  Height = 120
  Width = 127
  object Query: TFDQuery
    Connection = Connection.FDConnection
    UpdateObject = UpdateQuery
    SQL.Strings = (
      'select '
      '  boletos.codigo,'
      '  boletos.valor,'
      '  boletos.status,'
      '  boletos.validade,'
      '  boletos.codigo_banco_pagamento,'
      '  bancos.nome as nome_banco'
      'from'
      '  boletos'
      'left join  '
      '  bancos on '
      '  bancos.codigo = boletos.codigo_banco_pagamento'
      'where 1=1 '
      '&filter'
      '&filterCodigo'
      '&filterStatus'
      '&filterValor'
      '&filterDataInicial'
      '&filterDataFinal'
      'order by validade desc')
    Left = 16
    Top = 48
    MacroData = <
      item
        Value = Null
        Name = 'FILTER'
        DataType = mdIdentifier
      end
      item
        Value = Null
        Name = 'FILTERCODIGO'
        DataType = mdIdentifier
      end
      item
        Value = Null
        Name = 'FILTERSTATUS'
        DataType = mdIdentifier
      end
      item
        Value = Null
        Name = 'FILTERVALOR'
        DataType = mdIdentifier
      end
      item
        Value = Null
        Name = 'FILTERDATAINICIAL'
        DataType = mdIdentifier
      end
      item
        Value = Null
        Name = 'FILTERDATAFINAL'
        DataType = mdIdentifier
      end>
    object FCodigo: TStringField
      DisplayWidth = 31
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 100
    end
    object FValidade: TSQLTimeStampField
      DisplayWidth = 35
      FieldName = 'VALIDADE'
      Origin = 'VALIDADE'
      Required = True
      DisplayFormat = 'dd/mm/yyyy'
      EditMask = '99/99/9999'
    end
    object FValor: TBCDField
      DisplayWidth = 26
      FieldName = 'VALOR'
      Origin = 'VALOR'
      Required = True
      currency = True
      Precision = 18
      Size = 2
    end
    object FStatus: TSmallintField
      DisplayWidth = 23
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Required = True
      OnGetText = FStatusGetText
      OnSetText = FStatusSetText
      MaxValue = 2
    end
    object FCodigoBancoPagamento: TIntegerField
      DisplayLabel = 'CODIGO BANCO'
      FieldName = 'CODIGO_BANCO_PAGAMENTO'
      Origin = 'CODIGO_BANCO_PAGAMENTO'
      Visible = False
    end
    object FNomeBanco: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'BANCO DE PAGAMENTO'
      FieldName = 'NOME_BANCO'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 225
    end
  end
  object UpdateQuery: TFDUpdateSQL
    Connection = Connection.FDConnection
    InsertSQL.Strings = (
      'INSERT INTO BOLETOS'
      '(CODIGO, VALOR, STATUS, VALIDADE, CODIGO_BANCO_PAGAMENTO)'
      
        'VALUES (:NEW_CODIGO, :NEW_VALOR, :NEW_STATUS, :NEW_VALIDADE, :NE' +
        'W_CODIGO_BANCO_PAGAMENTO)')
    ModifySQL.Strings = (
      'UPDATE BOLETOS'
      
        'SET CODIGO = :NEW_CODIGO, VALOR = :NEW_VALOR, STATUS = :NEW_STAT' +
        'US, '
      
        '  VALIDADE = :NEW_VALIDADE, CODIGO_BANCO_PAGAMENTO = :NEW_CODIGO' +
        '_BANCO_PAGAMENTO'
      'WHERE CODIGO = :OLD_CODIGO')
    DeleteSQL.Strings = (
      'DELETE FROM BOLETOS'
      'WHERE CODIGO = :OLD_CODIGO')
    FetchRowSQL.Strings = (
      'SELECT '
      '  BOLETOS.CODIGO, '
      '  BOLETOS.VALOR, '
      '  BOLETOS.STATUS, '
      '  BOLETOS.VALIDADE, '
      '  BOLETOS.CODIGO_BANCO_PAGAMENTO,'
      '  BANCOS.NOME as NOME_BANCO'
      'FROM '
      '  BOLETOS'
      'LEFT JOIN'
      '  BANCOS ON'
      '  BANCOS.CODIGO = BOLETOS.CODIGO_BANCO_PAGAMENTO'
      'WHERE BOLETOS.CODIGO = :CODIGO')
    Left = 72
    Top = 48
  end
end
