object fprovider: Tfprovider
  Left = 0
  Top = 0
  Caption = 'Providers'
  ClientHeight = 315
  ClientWidth = 384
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
    Width = 384
    Height = 315
    Align = alClient
    TabOrder = 0
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 311
    ClientRectLeft = 4
    ClientRectRight = 380
    ClientRectTop = 4
  end
  object cxGrid1: TcxGrid
    Left = 8
    Top = 56
    Width = 362
    Height = 201
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object cxGrid1DBTableView1PROVIDER: TcxGridDBColumn
        DataBinding.FieldName = 'PROVIDER'
        Width = 180
      end
      object cxGrid1DBTableView1PHONENO: TcxGridDBColumn
        DataBinding.FieldName = 'PHONENO'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxButton1: TcxButton
    Left = 8
    Top = 282
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 2
    OnClick = cxButton1Click
  end
  object cxButton2: TcxButton
    Left = 89
    Top = 282
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 3
    OnClick = cxButton2Click
  end
  object cxButton3: TcxButton
    Left = 214
    Top = 282
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 4
    OnClick = cxButton3Click
  end
  object cxButton4: TcxButton
    Left = 295
    Top = 282
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 5
    OnClick = cxButton4Click
  end
  object lblAddress: TcxDBLabel
    Left = 8
    Top = 24
    DataBinding.DataField = 'ADDRESS'
    DataBinding.DataSource = Form1.DataSource1
    Height = 21
    Width = 156
  end
  object lblLastname: TcxDBLabel
    Left = 246
    Top = 24
    DataBinding.DataField = 'LASTNAME'
    DataBinding.DataSource = Form1.DataSource1
    Height = 21
    Width = 75
  end
  object lblFirstname: TcxDBLabel
    Left = 165
    Top = 24
    DataBinding.DataField = 'FIRSTNAME'
    DataBinding.DataSource = Form1.DataSource1
    Height = 21
    Width = 75
  end
  object DataSource1: TDataSource
    DataSet = Form1.brw_subsdetails
    Left = 344
    Top = 16
  end
  object FDMemTable1: TFDMemTable
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 336
    Top = 224
  end
end
