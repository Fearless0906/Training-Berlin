object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 550
  ClientWidth = 973
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 289
    Height = 550
    Align = alLeft
    Color = clBtnText
    Font.Charset = OEM_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Terminal'
    Font.Style = []
    ParentBackground = False
    ParentColor = False
    ParentFont = False
    TabOrder = 0
    Properties.CustomButtons.Buttons = <>
    ExplicitLeft = -6
    ClientRectBottom = 546
    ClientRectLeft = 4
    ClientRectRight = 285
    ClientRectTop = 4
  end
  object cxPageControl2: TcxPageControl
    Left = 289
    Top = 0
    Width = 684
    Height = 550
    Align = alClient
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 546
    ClientRectLeft = 4
    ClientRectRight = 680
    ClientRectTop = 4
  end
  object TcxButton
    Left = 40
    Top = 136
    Width = 193
    Height = 25
    Caption = 'ADD'
    TabOrder = 2
    OnClick = Click
  end
  object btnEdit: TcxButton
    Left = 40
    Top = 176
    Width = 193
    Height = 25
    Caption = 'EDIT'
    TabOrder = 3
    OnClick = btnEditClick
  end
  object btnDelete: TcxButton
    Left = 40
    Top = 216
    Width = 193
    Height = 25
    Caption = 'DELETE'
    TabOrder = 4
    OnClick = btnDeleteClick
  end
  object btnProviders: TcxButton
    Left = 40
    Top = 256
    Width = 193
    Height = 25
    Caption = 'PROVIDERS'
    TabOrder = 5
    OnClick = btnProvidersClick
  end
  object btnLog: TcxButton
    Left = 40
    Top = 296
    Width = 193
    Height = 25
    Caption = 'LOG'
    TabOrder = 6
  end
  object btnPanel: TcxButton
    Left = 40
    Top = 368
    Width = 193
    Height = 25
    Caption = 'PANEL'
    TabOrder = 7
    OnClick = btnPanelClick
  end
  object btnlistofsubs: TcxButton
    Left = 40
    Top = 424
    Width = 193
    Height = 25
    Caption = 'LIST OF SUBSCRIBERS'
    TabOrder = 8
    OnClick = btnlistofsubsClick
  end
  object btnLogout: TcxButton
    Left = 40
    Top = 504
    Width = 193
    Height = 25
    Caption = 'LOGOUT'
    TabOrder = 9
  end
  object cxLabel1: TcxLabel
    Left = 40
    Top = 113
    Caption = 'SUBSCRIBERS'
  end
  object cxLabel2: TcxLabel
    Left = 40
    Top = 345
    Caption = 'USERS'
  end
  object cxLabel3: TcxLabel
    Left = 40
    Top = 401
    Caption = 'REPORTS'
  end
  object search: TcxTextEdit
    Left = 313
    Top = 32
    Properties.OnChange = searchPropertiesChange
    TabOrder = 13
    Width = 200
  end
  object btnPrevious: TcxButton
    Left = 776
    Top = 30
    Width = 82
    Height = 25
    Caption = 'Previous'
    TabOrder = 14
  end
  object btnNext: TcxButton
    Left = 872
    Top = 30
    Width = 81
    Height = 25
    Caption = 'Next'
    TabOrder = 15
  end
  object cxGrid1: TcxGrid
    Left = 313
    Top = 70
    Width = 640
    Height = 440
    TabOrder = 16
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object cxGrid1DBTableView1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
      end
      object cxGrid1DBTableView1LASTNAME: TcxGridDBColumn
        DataBinding.FieldName = 'LASTNAME'
      end
      object cxGrid1DBTableView1FIRSTNAME: TcxGridDBColumn
        DataBinding.FieldName = 'FIRSTNAME'
      end
      object cxGrid1DBTableView1MIDDLENAME: TcxGridDBColumn
        DataBinding.FieldName = 'MIDDLENAME'
      end
      object cxGrid1DBTableView1ADDRESS: TcxGridDBColumn
        DataBinding.FieldName = 'ADDRESS'
      end
      object cxGrid1DBTableView1GENDER: TcxGridDBColumn
        DataBinding.FieldName = 'GENDER'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object DataSource1: TDataSource
    DataSet = brw_subs
    Left = 888
    Top = 104
  end
  object FDMemTable1: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 889
    Top = 176
  end
  object conn: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Server=localhost'
      'Database=C:\Users\cerebro_3\Documents\Jason Training\JASON.IB'
      'Port=3050'
      'DriverID=IB')
    Connected = True
    Left = 608
    Top = 184
  end
  object qry_subs: TFDQuery
    CachedUpdates = True
    AggregatesActive = True
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'subsid'
    UpdateOptions.AutoIncFields = 'ID'
    SQL.Strings = (
      'SELECT * FROM SUBS'
      ''
      ';')
    Left = 744
    Top = 176
    object qry_subsID: TSingleField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
    end
    object qry_subsLASTNAME: TStringField
      FieldName = 'LASTNAME'
      Origin = 'LASTNAME'
      Size = 200
    end
    object qry_subsFIRSTNAME: TStringField
      FieldName = 'FIRSTNAME'
      Origin = 'FIRSTNAME'
      Size = 200
    end
    object qry_subsMIDDLENAME: TStringField
      FieldName = 'MIDDLENAME'
      Origin = 'MIDDLENAME'
      Size = 200
    end
    object qry_subsADDRESS: TStringField
      FieldName = 'ADDRESS'
      Origin = 'ADDRESS'
      Size = 255
    end
    object qry_subsGENDER: TStringField
      FieldName = 'GENDER'
      Origin = 'GENDER'
      FixedChar = True
      Size = 1
    end
    object qry_subsCREATEDBY: TSingleField
      FieldName = 'CREATEDBY'
      Origin = 'CREATEDBY'
    end
    object qry_subsCREATEDDATETIME: TSQLTimeStampField
      FieldName = 'CREATEDDATETIME'
      Origin = 'CREATEDDATETIME'
    end
    object qry_subsCANCELLEDBY: TSingleField
      FieldName = 'CANCELLEDBY'
      Origin = 'CANCELLEDBY'
    end
    object qry_subsCANCELLEDDATETIME: TSQLTimeStampField
      FieldName = 'CANCELLEDDATETIME'
      Origin = 'CANCELLEDDATETIME'
    end
    object qry_subsUPDATEDBY: TSingleField
      FieldName = 'UPDATEDBY'
      Origin = 'UPDATEDBY'
    end
    object qry_subsUPDATEDDATETIME: TSQLTimeStampField
      FieldName = 'UPDATEDDATETIME'
      Origin = 'UPDATEDDATETIME'
    end
    object qry_subsCANCELLED: TStringField
      FieldName = 'CANCELLED'
      Origin = 'CANCELLED'
      FixedChar = True
      Size = 1
    end
  end
  object brw_subs: TFDQuery
    Connection = conn
    SQL.Strings = (
      'SELECT * FROM SUBS'
      ''
      ';')
    Left = 816
    Top = 176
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
    CachedUpdates = True
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'usersid'
    UpdateOptions.AutoIncFields = 'ID'
    SQL.Strings = (
      'SELECT * FROM USERS'
      ''
      ';')
    Left = 672
    Top = 176
    object qry_usersID: TSingleField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
    end
    object qry_usersLOGINNAME: TStringField
      FieldName = 'LOGINNAME'
      Origin = 'LOGINNAME'
      Size = 100
    end
    object qry_usersLOGINPASSWORD: TStringField
      FieldName = 'LOGINPASSWORD'
      Origin = 'LOGINPASSWORD'
      Size = 100
    end
    object qry_usersNAME: TStringField
      FieldName = 'NAME'
      Origin = 'NAME'
      Size = 100
    end
    object qry_usersADMINISTRATOR: TStringField
      FieldName = 'ADMINISTRATOR'
      Origin = 'ADMINISTRATOR'
      FixedChar = True
      Size = 1
    end
    object qry_usersCANCELLED: TStringField
      FieldName = 'CANCELLED'
      Origin = 'CANCELLED'
      FixedChar = True
      Size = 1
    end
    object qry_usersCANCELLEDBY: TSingleField
      FieldName = 'CANCELLEDBY'
      Origin = 'CANCELLEDBY'
    end
    object qry_usersCANCELLEDDATETIME: TSQLTimeStampField
      FieldName = 'CANCELLEDDATETIME'
      Origin = 'CANCELLEDDATETIME'
    end
    object qry_usersCREATEDBY: TSingleField
      FieldName = 'CREATEDBY'
      Origin = 'CREATEDBY'
    end
    object qry_usersUPDATEDBY: TSingleField
      FieldName = 'UPDATEDBY'
      Origin = 'UPDATEDBY'
    end
    object qry_usersUPDATEDDATETIME: TSQLTimeStampField
      FieldName = 'UPDATEDDATETIME'
      Origin = 'UPDATEDDATETIME'
    end
    object qry_usersADDF: TStringField
      FieldName = 'ADDF'
      Origin = 'ADDF'
      FixedChar = True
      Size = 1
    end
    object qry_usersEDITF: TStringField
      FieldName = 'EDITF'
      Origin = 'EDITF'
      FixedChar = True
      Size = 1
    end
    object qry_usersDELETEF: TStringField
      FieldName = 'DELETEF'
      Origin = 'DELETEF'
      FixedChar = True
      Size = 1
    end
    object qry_usersCREATEDDATETIME: TSQLTimeStampField
      FieldName = 'CREATEDDATETIME'
      Origin = 'CREATEDDATETIME'
    end
  end
  object brw_users: TFDQuery
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'usersid'
    UpdateOptions.AutoIncFields = 'ID'
    SQL.Strings = (
      'SELECT * FROM USERS'
      ''
      ';')
    Left = 656
    Top = 240
    object brw_usersID: TSingleField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
    end
    object brw_usersLOGINNAME: TStringField
      FieldName = 'LOGINNAME'
      Origin = 'LOGINNAME'
      Size = 100
    end
    object brw_usersLOGINPASSWORD: TStringField
      FieldName = 'LOGINPASSWORD'
      Origin = 'LOGINPASSWORD'
      Size = 100
    end
    object brw_usersNAME: TStringField
      FieldName = 'NAME'
      Origin = 'NAME'
      Size = 100
    end
    object brw_usersADMINISTRATOR: TStringField
      FieldName = 'ADMINISTRATOR'
      Origin = 'ADMINISTRATOR'
      FixedChar = True
      Size = 1
    end
    object brw_usersCANCELLED: TStringField
      FieldName = 'CANCELLED'
      Origin = 'CANCELLED'
      FixedChar = True
      Size = 1
    end
    object brw_usersCANCELLEDBY: TSingleField
      FieldName = 'CANCELLEDBY'
      Origin = 'CANCELLEDBY'
    end
    object brw_usersCANCELLEDDATETIME: TSQLTimeStampField
      FieldName = 'CANCELLEDDATETIME'
      Origin = 'CANCELLEDDATETIME'
    end
    object brw_usersCREATEDBY: TSingleField
      FieldName = 'CREATEDBY'
      Origin = 'CREATEDBY'
    end
    object brw_usersUPDATEDBY: TSingleField
      FieldName = 'UPDATEDBY'
      Origin = 'UPDATEDBY'
    end
    object brw_usersUPDATEDDATETIME: TSQLTimeStampField
      FieldName = 'UPDATEDDATETIME'
      Origin = 'UPDATEDDATETIME'
    end
    object brw_usersADDF: TStringField
      FieldName = 'ADDF'
      Origin = 'ADDF'
      FixedChar = True
      Size = 1
    end
    object brw_usersEDITF: TStringField
      FieldName = 'EDITF'
      Origin = 'EDITF'
      FixedChar = True
      Size = 1
    end
    object brw_usersDELETEF: TStringField
      FieldName = 'DELETEF'
      Origin = 'DELETEF'
      FixedChar = True
      Size = 1
    end
    object brw_usersCREATEDDATETIME: TSQLTimeStampField
      FieldName = 'CREATEDDATETIME'
      Origin = 'CREATEDDATETIME'
    end
  end
  object qry_subsdetails: TFDQuery
    CachedUpdates = True
    Connection = conn
    UpdateOptions.AssignedValues = [uvGeneratorName]
    UpdateOptions.GeneratorName = 'subsdetailsid'
    UpdateOptions.AutoIncFields = 'ID'
    SQL.Strings = (
      'SELECT * FROM SUBSDETAILS'
      ''
      ';')
    Left = 728
    Top = 232
    object qry_subsdetailsID: TSingleField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
    end
    object qry_subsdetailsHEADERID: TSingleField
      FieldName = 'HEADERID'
      Origin = 'HEADERID'
    end
    object qry_subsdetailsPHONENO: TStringField
      FieldName = 'PHONENO'
      Origin = 'PHONENO'
      Size = 55
    end
    object qry_subsdetailsPROVIDER: TStringField
      FieldName = 'PROVIDER'
      Origin = 'PROVIDER'
      Size = 55
    end
    object qry_subsdetailsCANCELLED: TStringField
      FieldName = 'CANCELLED'
      Origin = 'CANCELLED'
      FixedChar = True
      Size = 1
    end
  end
  object brw_subsdetails: TFDQuery
    Connection = conn
    SQL.Strings = (
      'SELECT * FROM SUBSDETAILS'
      ''
      ';')
    Left = 784
    Top = 232
    object brw_subsdetailsID: TSingleField
      FieldName = 'ID'
      Origin = 'ID'
      Required = True
    end
    object brw_subsdetailsHEADERID: TSingleField
      FieldName = 'HEADERID'
      Origin = 'HEADERID'
    end
    object brw_subsdetailsPHONENO: TStringField
      FieldName = 'PHONENO'
      Origin = 'PHONENO'
      Size = 55
    end
    object brw_subsdetailsPROVIDER: TStringField
      FieldName = 'PROVIDER'
      Origin = 'PROVIDER'
      Size = 55
    end
    object brw_subsdetailsCANCELLED: TStringField
      FieldName = 'CANCELLED'
      Origin = 'CANCELLED'
      FixedChar = True
      Size = 1
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = brw_subs
    BCDToCurrency = False
    Left = 648
    Top = 464
  end
  object frxReportSubs: TfrxReport
    Version = '6.6'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45924.552522870400000000
    ReportOptions.LastChange = 45924.577956203710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 584
    Top = 464
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 15.118120000000000000
          Width = 309.921460000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'LIST OF SUBSCRIBERS')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 56.692950000000000000
        Top = 105.826840000000000000
        Width = 740.409927000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Top = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Last Name')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'First Name')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 306.141930000000000000
          Top = 26.456710000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Middle Name')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 445.984540000000000000
          Top = 26.456710000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Gender')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 585.827150000000000000
          Top = 26.456710000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Address')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 495.118430000000000000
        Top = 222.992270000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 1
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'LASTNAME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."LASTNAME"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FIRSTNAME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."FIRSTNAME"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 306.141930000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'MIDDLENAME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."MIDDLENAME"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 445.984540000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataField = 'GENDER'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."GENDER"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 585.827150000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataField = 'ADDRESS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."ADDRESS"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 26.456710000000000000
          Top = 34.015770000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'LASTNAME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."LASTNAME"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 154.960730000000000000
          Top = 30.236240000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'FIRSTNAME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."FIRSTNAME"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 306.141930000000000000
          Top = 30.236240000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'MIDDLENAME'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."MIDDLENAME"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 445.984540000000000000
          Top = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'GENDER'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."GENDER"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 585.827150000000000000
          Top = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'ADDRESS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."ADDRESS"]')
          ParentFont = False
        end
      end
    end
  end
end
