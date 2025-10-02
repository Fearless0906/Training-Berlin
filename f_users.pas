unit f_users;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxBarBuiltInMenu, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  Vcl.Menus, Vcl.StdCtrls, cxButtons, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxPC;

type
  Tfusers = class(TForm)
    fusers: TcxPageControl;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    DataSource1: TDataSource;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    cxGrid1DBTableView1LOGINNAME: TcxGridDBColumn;
    cxGrid1DBTableView1LOGINPASSWORD: TcxGridDBColumn;
    cxGrid1DBTableView1NAME: TcxGridDBColumn;
    cxGrid1DBTableView1ADMINISTRATOR: TcxGridDBColumn;
    cxGrid1DBTableView1CANCELLED: TcxGridDBColumn;
    cxGrid1DBTableView1CANCELLEDBY: TcxGridDBColumn;
    cxGrid1DBTableView1CANCELLEDDATETIME: TcxGridDBColumn;
    cxGrid1DBTableView1CREATEDBY: TcxGridDBColumn;
    cxGrid1DBTableView1UPDATEDBY: TcxGridDBColumn;
    cxGrid1DBTableView1UPDATEDDATETIME: TcxGridDBColumn;
    cxGrid1DBTableView1ADDF: TcxGridDBColumn;
    cxGrid1DBTableView1EDITF: TcxGridDBColumn;
    cxGrid1DBTableView1DELETEF: TcxGridDBColumn;
    cxGrid1DBTableView1CREATEDDATETIME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fusers: Tfusers;

implementation

uses fom4, f_addusers;

{$R *.dfm}

procedure Tfusers.cxButton1Click(Sender: TObject);
begin
  // Prepare query
  Form1.qry_users.Close;
  Form1.qry_users.SQL.Clear;
  Form1.qry_users.SQL.Add('SELECT * FROM users WHERE ID = 0'); // empty result
  Form1.qry_users.Open;

  // Start new record
  Form1.qry_users.Append;

  // Show modal form for user input
  if faddusers.ShowModal = mrOk then
  begin
    Form1.qry_users.Post;
    Form1.qry_users.ApplyUpdates();

    // Refresh dataset to show saved data
    Form1.qry_users.Close;
    Form1.qry_users.Open;
  end
  else
  begin
    Form1.qry_users.Cancel;
  end;
end;


procedure Tfusers.FormShow(Sender: TObject);
begin
  Form1.brw_users.Close;
  Form1.brw_users.Open;

  cxGrid1DBTableView1.ApplyBestFit;
end;

end.
