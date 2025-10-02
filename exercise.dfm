object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 559
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxTextEdit: TcxTextEdit
    Left = 48
    Top = 32
    TabOrder = 0
    Width = 121
  end
  object btnShow: TcxButton
    Left = 48
    Top = 103
    Width = 75
    Height = 25
    Caption = 'Button'
    TabOrder = 1
  end
  object Memo1: TcxMemo
    Left = 312
    Top = 32
    TabOrder = 2
    Height = 89
    Width = 185
  end
  object btnShowInMemo: TcxButton
    Left = 200
    Top = 30
    Width = 75
    Height = 25
    Caption = ' Add to Memo'
    TabOrder = 3
    OnClick = btnShowInMemoClick
  end
  object cxLabel1: TcxLabel
    Left = 49
    Top = 80
    Caption = 'Show message'
  end
  object edtValue1: TcxTextEdit
    Left = 48
    Top = 216
    TabOrder = 5
    Width = 33
  end
  object edtValue2: TcxTextEdit
    Left = 121
    Top = 216
    TabOrder = 6
    Width = 33
  end
  object cxLabel2: TcxLabel
    Left = 42
    Top = 193
    Caption = 'value 1'
  end
  object cxLabel3: TcxLabel
    Left = 121
    Top = 193
    Caption = 'value 2'
  end
  object btnCalculate: TcxButton
    Left = 200
    Top = 214
    Width = 75
    Height = 25
    Caption = 'Show Results'
    TabOrder = 9
    OnClick = btnCalculateClick
  end
  object cxComboBox1: TcxComboBox
    Left = 87
    Top = 216
    Properties.Items.Strings = (
      '+'
      '-'
      '*'
      '/')
    TabOrder = 10
    Width = 28
  end
  object btnAdd: TcxButton
    Left = 49
    Top = 339
    Width = 105
    Height = 25
    Caption = 'Add to Table'
    TabOrder = 11
    OnClick = btnAddClick
  end
  object cxTextEdit1: TcxTextEdit
    Left = 48
    Top = 312
    TabOrder = 12
    Width = 33
  end
  object cxTextEdit2: TcxTextEdit
    Left = 121
    Top = 312
    TabOrder = 13
    Width = 33
  end
  object btnClear: TcxButton
    Left = 49
    Top = 370
    Width = 105
    Height = 25
    Caption = 'Clear Table'
    TabOrder = 14
    OnClick = btnClearClick
  end
  object cxLabel4: TcxLabel
    Left = 42
    Top = 289
    Caption = 'value 1'
  end
  object cxLabel5: TcxLabel
    Left = 121
    Top = 289
    Caption = 'value 2'
  end
  object cxGrid1: TcxGrid
    Left = 200
    Top = 289
    Width = 329
    Height = 200
    TabOrder = 17
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object cxGrid1DBTableView1value11: TcxGridDBColumn
        DataBinding.FieldName = 'value1'
      end
      object cxGrid1DBTableView1value2: TcxGridDBColumn
        DataBinding.FieldName = 'value2'
      end
      object cxGrid1DBTableView1results: TcxGridDBColumn
        DataBinding.FieldName = 'results'
      end
      object cxGrid1DBTableView1Results_Calculated: TcxGridDBColumn
        DataBinding.FieldName = 'Results_Calculated'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxComboBox2: TcxComboBox
    Left = 87
    Top = 312
    Properties.Items.Strings = (
      '+'
      '-'
      '*'
      '%')
    TabOrder = 18
    Width = 28
  end
  object btnCal: TcxButton
    Left = 200
    Top = 495
    Width = 97
    Height = 25
    Caption = 'Calculate'
    TabOrder = 19
    OnClick = btnCalClick
  end
  object cxCheckBox1: TcxCheckBox
    Left = 447
    Top = 504
    Caption = 'cxCheckBox1'
    Style.TransparentBorder = False
    TabOrder = 20
    OnClick = cxCheckBox1Click
  end
  object DataSource1: TDataSource
    DataSet = FDMemTable1
    Left = 568
    Top = 320
  end
  object FDMemTable1: TFDMemTable
    OnCalcFields = FDMemTable1CalcFields
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 576
    Top = 392
  end
end
