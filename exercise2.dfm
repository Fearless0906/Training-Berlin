object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 299
  ClientWidth = 715
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxMemo1: TcxMemo
    Left = 136
    Top = 42
    Lines.Strings = (
      'cxMemo1')
    Properties.OnChange = cxMemo1PropertiesChange
    TabOrder = 0
    Height = 89
    Width = 185
  end
  object cxGrid2: TcxGrid
    Left = 337
    Top = 40
    Width = 250
    Height = 200
    TabOrder = 1
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource2
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
    end
    object cxGridLevel1: TcxGridLevel
      GridView = cxGridDBTableView1
    end
  end
  object cxButton3: TcxButton
    Left = 17
    Top = 102
    Width = 89
    Height = 25
    Caption = 'Display to Grid'
    TabOrder = 2
  end
  object cxButton2: TcxButton
    Left = 17
    Top = 71
    Width = 89
    Height = 25
    Caption = 'Display to Memo'
    TabOrder = 3
  end
  object cxButton1: TcxButton
    Left = 17
    Top = 40
    Width = 89
    Height = 25
    Caption = 'Show Message'
    TabOrder = 4
    OnClick = cxButton1Click
  end
  object DataSource2: TDataSource
    DataSet = FDMemTable2
    Left = 616
    Top = 135
  end
  object FDMemTable2: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 616
    Top = 71
  end
end
