object fusers: Tfusers
  Left = 0
  Top = 0
  Width = 651
  Height = 399
  AutoScroll = True
  AutoSize = True
  Caption = 'User Panel'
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
  object fusers: TcxPageControl
    Left = 0
    Top = 0
    Width = 635
    Height = 360
    Align = alClient
    TabOrder = 0
    Properties.CustomButtons.Buttons = <>
    ExplicitLeft = 280
    ExplicitTop = 128
    ExplicitWidth = 289
    ExplicitHeight = 193
    ClientRectBottom = 356
    ClientRectLeft = 4
    ClientRectRight = 631
    ClientRectTop = 4
  end
  object cxGrid1: TcxGrid
    Left = 8
    Top = 0
    Width = 619
    Height = 291
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      DragMode = dmAutomatic
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object cxGrid1DBTableView1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
      end
      object cxGrid1DBTableView1LOGINNAME: TcxGridDBColumn
        DataBinding.FieldName = 'LOGINNAME'
      end
      object cxGrid1DBTableView1LOGINPASSWORD: TcxGridDBColumn
        DataBinding.FieldName = 'LOGINPASSWORD'
      end
      object cxGrid1DBTableView1NAME: TcxGridDBColumn
        DataBinding.FieldName = 'NAME'
      end
      object cxGrid1DBTableView1ADMINISTRATOR: TcxGridDBColumn
        DataBinding.FieldName = 'ADMINISTRATOR'
      end
      object cxGrid1DBTableView1CANCELLED: TcxGridDBColumn
        DataBinding.FieldName = 'CANCELLED'
      end
      object cxGrid1DBTableView1CANCELLEDBY: TcxGridDBColumn
        DataBinding.FieldName = 'CANCELLEDBY'
      end
      object cxGrid1DBTableView1CANCELLEDDATETIME: TcxGridDBColumn
        DataBinding.FieldName = 'CANCELLEDDATETIME'
      end
      object cxGrid1DBTableView1CREATEDBY: TcxGridDBColumn
        DataBinding.FieldName = 'CREATEDBY'
      end
      object cxGrid1DBTableView1UPDATEDBY: TcxGridDBColumn
        DataBinding.FieldName = 'UPDATEDBY'
      end
      object cxGrid1DBTableView1UPDATEDDATETIME: TcxGridDBColumn
        DataBinding.FieldName = 'UPDATEDDATETIME'
      end
      object cxGrid1DBTableView1ADDF: TcxGridDBColumn
        DataBinding.FieldName = 'ADDF'
      end
      object cxGrid1DBTableView1EDITF: TcxGridDBColumn
        DataBinding.FieldName = 'EDITF'
      end
      object cxGrid1DBTableView1DELETEF: TcxGridDBColumn
        DataBinding.FieldName = 'DELETEF'
      end
      object cxGrid1DBTableView1CREATEDDATETIME: TcxGridDBColumn
        DataBinding.FieldName = 'CREATEDDATETIME'
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object cxButton1: TcxButton
    Left = 8
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 2
    OnClick = cxButton1Click
  end
  object cxButton2: TcxButton
    Left = 200
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 3
  end
  object cxButton3: TcxButton
    Left = 104
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 4
  end
  object cxButton4: TcxButton
    Left = 296
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 5
  end
  object DataSource1: TDataSource
    DataSet = Form1.brw_users
    Left = 560
    Top = 304
  end
end
