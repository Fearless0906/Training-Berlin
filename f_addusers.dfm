object faddusers: Tfaddusers
  Left = 0
  Top = 0
  Caption = 'Add Users'
  ClientHeight = 257
  ClientWidth = 384
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxLabel1: TcxLabel
    Left = 24
    Top = 56
    Caption = 'NAME: '
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 92
    Top = 55
    DataBinding.DataField = 'NAME'
    DataBinding.DataSource = DataSource1
    TabOrder = 1
    Width = 261
  end
  object username: TcxLabel
    Left = 24
    Top = 96
    Caption = 'USERNAME:'
  end
  object cxDBTextEdit2: TcxDBTextEdit
    Left = 92
    Top = 95
    DataBinding.DataField = 'LOGINNAME'
    DataBinding.DataSource = DataSource1
    TabOrder = 3
    Width = 261
  end
  object cxLabel2: TcxLabel
    Left = 21
    Top = 136
    Caption = 'PASSWORD:'
  end
  object cxLabel3: TcxLabel
    Left = 21
    Top = 176
    Caption = 'USER TYPE'
  end
  object cxDBTextEdit4: TcxDBTextEdit
    Left = 92
    Top = 135
    DataBinding.DataField = 'LOGINPASSWORD'
    DataBinding.DataSource = DataSource1
    TabOrder = 6
    Width = 261
  end
  object cxComboBox1: TcxComboBox
    Left = 92
    Top = 175
    Properties.Items.Strings = (
      'ADMIN'
      'CLIENT')
    TabOrder = 7
    Text = 'cxComboBox1'
    Width = 261
  end
  object cxButton1: TcxButton
    Left = 200
    Top = 216
    Width = 75
    Height = 25
    Caption = 'Add'
    ModalResult = 1
    TabOrder = 8
  end
  object cxButton2: TcxButton
    Left = 278
    Top = 216
    Width = 75
    Height = 25
    Caption = 'Cancel'
    TabOrder = 9
  end
  object cxDBComboBox1: TcxDBComboBox
    Left = 92
    Top = 175
    DataBinding.DataField = 'ADMINISTRATOR'
    DataBinding.DataSource = DataSource1
    Properties.Items.Strings = (
      'ADMIN'
      'USER')
    TabOrder = 10
    Width = 261
  end
  object DataSource1: TDataSource
    DataSet = Form1.qry_users
    Left = 120
    Top = 216
  end
end
