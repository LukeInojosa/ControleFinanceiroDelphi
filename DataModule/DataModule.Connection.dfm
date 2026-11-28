object Connection: TConnection
  OldCreateOrder = True
  Height = 85
  Width = 96
  object FDConnection: TFDConnection
    Params.Strings = (
      'Database=db.fdb'
      'User_Name=sysdba'
      'Password=masterkey'
      'Protocol=TCPIP'
      'Port=3050'
      'DriverID=FB')
    LoginPrompt = False
    Left = 32
    Top = 24
  end
end
