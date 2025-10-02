object flogin: Tflogin
  Left = 0
  Top = 0
  Caption = 'Login'
  ClientHeight = 299
  ClientWidth = 377
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object pagecontrol: TcxPageControl
    Left = 0
    Top = 0
    Width = 377
    Height = 299
    Align = alClient
    TabOrder = 0
    Properties.CustomButtons.Buttons = <>
    ExplicitLeft = -8
    ClientRectBottom = 295
    ClientRectLeft = 4
    ClientRectRight = 373
    ClientRectTop = 4
  end
  object cxLabel1: TcxLabel
    Left = 56
    Top = 56
    Caption = 'USERNAME'
  end
  object cxLabel2: TcxLabel
    Left = 56
    Top = 106
    Caption = 'PASSWORD'
  end
  object cxButton1: TcxButton
    Left = 165
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Login'
    ModalResult = 1
    TabOrder = 3
  end
  object cxButton2: TcxButton
    Left = 246
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Exit'
    TabOrder = 4
  end
  object cxTextEditUsername: TcxDBTextEdit
    Left = 56
    Top = 79
    DataBinding.DataField = 'LOGINNAME'
    DataBinding.DataSource = DataSource1
    TabOrder = 5
    Width = 265
  end
  object cxTextEditPassword: TcxDBTextEdit
    Left = 56
    Top = 129
    DataBinding.DataField = 'LOGINPASSWORD'
    DataBinding.DataSource = DataSource1
    TabOrder = 6
    Width = 265
  end
  object DataSource1: TDataSource
    DataSet = Form1.qry_users
    Left = 288
    Top = 224
  end
end
