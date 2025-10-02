object DataModule1: TDataModule1
  OldCreateOrder = False
  Height = 366
  Width = 786
  object conn: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Server=localhost'
      'Port=3050'
      'Database=C:\Users\cerebro_3\Documents\Jason Training\JASON.IB'
      'DriverID=IB')
    Connected = True
    Left = 192
    Top = 88
  end
  object qry: TFDQuery
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'subsid'
    UpdateOptions.AutoIncFields = '0'
    SQL.Strings = (
      'SELECT * FROM SUBS'
      ''
      ';')
    Left = 328
    Top = 88
  end
  object brw: TFDQuery
    Connection = conn
    SQL.Strings = (
      'SELECT * FROM SUBS'
      ''
      ';')
    Left = 448
    Top = 88
  end
end
