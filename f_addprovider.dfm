object faddprovider: Tfaddprovider
  Left = 0
  Top = 0
  Caption = 'Add Provider'
  ClientHeight = 164
  ClientWidth = 337
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 337
    Height = 164
    Align = alClient
    TabOrder = 0
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 160
    ClientRectLeft = 4
    ClientRectRight = 333
    ClientRectTop = 4
  end
  object cxLabel1: TcxLabel
    Left = 24
    Top = 40
    Caption = 'PROVIDER:'
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 88
    Top = 39
    DataBinding.DataField = 'PROVIDER'
    DataBinding.DataSource = DataSource1
    TabOrder = 2
    Width = 225
  end
  object cxLabel2: TcxLabel
    Left = 24
    Top = 80
    Caption = 'PHONE NO:'
  end
  object cxDBTextEdit2: TcxDBTextEdit
    Left = 90
    Top = 79
    DataBinding.DataField = 'PHONENO'
    DataBinding.DataSource = DataSource1
    TabOrder = 4
    Width = 223
  end
  object cxButton1: TcxButton
    Left = 176
    Top = 131
    Width = 75
    Height = 25
    Caption = 'Add'
    ModalResult = 1
    TabOrder = 5
  end
  object cxButton2: TcxButton
    Left = 254
    Top = 131
    Width = 75
    Height = 25
    Caption = 'Cancel'
    TabOrder = 6
  end
  object DataSource1: TDataSource
    DataSet = Form1.qry_subsdetails
    Left = 280
    Top = 16
  end
end
