object DataModule1: TDataModule1
  OldCreateOrder = False
  Height = 405
  Width = 747
  object conn: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Server=localhost'
      'Database=C:\Users\cerebro_3\Documents\Jason Training\JASON.IB'
      'Port=3050'
      'DriverID=IB')
    Connected = True
    Left = 136
    Top = 104
  end
  object qry_subs: TFDQuery
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'subsid'
    UpdateOptions.AutoIncFields = '0'
    SQL.Strings = (
      'SELECT * FROM SUBS'
      ''
      ';')
    Left = 240
    Top = 24
  end
  object brw_subs: TFDQuery
    Connection = conn
    SQL.Strings = (
      'SELECT * FROM SUBS'
      ''
      ';')
    Left = 304
    Top = 24
    object brw_subsID: TSingleField
      FieldName = 'ID'
      Origin = 'ID'
      Required = True
    end
    object brw_subsLASTNAME: TStringField
      FieldName = 'LASTNAME'
      Origin = 'LASTNAME'
      Size = 200
    end
    object brw_subsFIRSTNAME: TStringField
      FieldName = 'FIRSTNAME'
      Origin = 'FIRSTNAME'
      Size = 200
    end
    object brw_subsMIDDLENAME: TStringField
      FieldName = 'MIDDLENAME'
      Origin = 'MIDDLENAME'
      Size = 200
    end
    object brw_subsADDRESS: TStringField
      FieldName = 'ADDRESS'
      Origin = 'ADDRESS'
      Size = 255
    end
    object brw_subsGENDER: TStringField
      FieldName = 'GENDER'
      Origin = 'GENDER'
      FixedChar = True
      Size = 1
    end
  end
  object qry_users: TFDQuery
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'usersid'
    UpdateOptions.AutoIncFields = '0'
    SQL.Strings = (
      'SELECT * FROM USERS'
      ''
      ';')
    Left = 248
    Top = 112
  end
  object brw_users: TFDQuery
    Connection = conn
    SQL.Strings = (
      'SELECT * FROM USERS'
      ''
      ';')
    Left = 304
    Top = 120
  end
  object qry_subsdetails: TFDQuery
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'subsdetailsid'
    UpdateOptions.AutoIncFields = '0'
    SQL.Strings = (
      'SELECT * FROM SUBSDETAILS'
      ''
      ';')
    Left = 240
    Top = 208
  end
  object brw_subsdetails: TFDQuery
    Connection = conn
    SQL.Strings = (
      'SELECT * FROM SUBSDETAILS'
      ''
      ';')
    Left = 320
    Top = 216
  end
end
