unit fom4;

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
  dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit, cxLabel, Vcl.StdCtrls,
  cxButtons, cxPC, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxTextEdit, FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.IB, FireDAC.Phys.IBDef,
  FireDAC.VCLUI.Wait, FireDAC.DApt, frxClass, frxDBSet;

type
  TForm1 = class(TForm)
    cxPageControl1: TcxPageControl;
    cxPageControl2: TcxPageControl;
    btnEdit: TcxButton;
    btnDelete: TcxButton;
    btnProviders: TcxButton;
    btnLog: TcxButton;
    btnPanel: TcxButton;
    btnlistofsubs: TcxButton;
    btnLogout: TcxButton;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    search: TcxTextEdit;
    btnPrevious: TcxButton;
    btnNext: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    DataSource1: TDataSource;
    FDMemTable1: TFDMemTable;
    conn: TFDConnection;
    qry_subs: TFDQuery;
    brw_subs: TFDQuery;
    brw_subsID: TSingleField;
    brw_subsLASTNAME: TStringField;
    brw_subsFIRSTNAME: TStringField;
    brw_subsMIDDLENAME: TStringField;
    brw_subsADDRESS: TStringField;
    brw_subsGENDER: TStringField;
    qry_users: TFDQuery;
    brw_users: TFDQuery;
    qry_subsdetails: TFDQuery;
    brw_subsdetails: TFDQuery;
    qry_subsID: TSingleField;
    qry_subsLASTNAME: TStringField;
    qry_subsFIRSTNAME: TStringField;
    qry_subsMIDDLENAME: TStringField;
    qry_subsADDRESS: TStringField;
    qry_subsGENDER: TStringField;
    qry_subsCREATEDBY: TSingleField;
    qry_subsCREATEDDATETIME: TSQLTimeStampField;
    qry_subsCANCELLEDBY: TSingleField;
    qry_subsCANCELLEDDATETIME: TSQLTimeStampField;
    qry_subsUPDATEDBY: TSingleField;
    qry_subsUPDATEDDATETIME: TSQLTimeStampField;
    qry_subsCANCELLED: TStringField;
    qry_subsdetailsID: TSingleField;
    qry_subsdetailsHEADERID: TSingleField;
    qry_subsdetailsPHONENO: TStringField;
    qry_subsdetailsPROVIDER: TStringField;
    qry_subsdetailsCANCELLED: TStringField;
    brw_subsdetailsID: TSingleField;
    brw_subsdetailsHEADERID: TSingleField;
    brw_subsdetailsPHONENO: TStringField;
    brw_subsdetailsPROVIDER: TStringField;
    brw_subsdetailsCANCELLED: TStringField;
    frxDBDataset1: TfrxDBDataset;
    frxReportSubs: TfrxReport;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    cxGrid1DBTableView1LASTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1FIRSTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1MIDDLENAME: TcxGridDBColumn;
    cxGrid1DBTableView1ADDRESS: TcxGridDBColumn;
    cxGrid1DBTableView1GENDER: TcxGridDBColumn;
    brw_usersID: TSingleField;
    brw_usersLOGINNAME: TStringField;
    brw_usersLOGINPASSWORD: TStringField;
    brw_usersNAME: TStringField;
    brw_usersADMINISTRATOR: TStringField;
    brw_usersCANCELLED: TStringField;
    brw_usersCANCELLEDBY: TSingleField;
    brw_usersCANCELLEDDATETIME: TSQLTimeStampField;
    brw_usersCREATEDBY: TSingleField;
    brw_usersUPDATEDBY: TSingleField;
    brw_usersUPDATEDDATETIME: TSQLTimeStampField;
    brw_usersADDF: TStringField;
    brw_usersEDITF: TStringField;
    brw_usersDELETEF: TStringField;
    brw_usersCREATEDDATETIME: TSQLTimeStampField;
    qry_usersID: TSingleField;
    qry_usersLOGINNAME: TStringField;
    qry_usersLOGINPASSWORD: TStringField;
    qry_usersNAME: TStringField;
    qry_usersADMINISTRATOR: TStringField;
    qry_usersCANCELLED: TStringField;
    qry_usersCANCELLEDBY: TSingleField;
    qry_usersCANCELLEDDATETIME: TSQLTimeStampField;
    qry_usersCREATEDBY: TSingleField;
    qry_usersUPDATEDBY: TSingleField;
    qry_usersUPDATEDDATETIME: TSQLTimeStampField;
    qry_usersADDF: TStringField;
    qry_usersEDITF: TStringField;
    qry_usersDELETEF: TStringField;
    qry_usersCREATEDDATETIME: TSQLTimeStampField;
    procedure Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure searchPropertiesChange(Sender: TObject);
    procedure btnProvidersClick(Sender: TObject);
    procedure btnlistofsubsClick(Sender: TObject);
    procedure btnPanelClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  f_addsubs,
  f_providers,
  f_users;


{$R *.dfm}

procedure TForm1.btnDeleteClick(Sender: TObject);
begin
  // Make sure there is something to delete
  if not brw_subs.IsEmpty then
  begin
    if MessageDlg('Are you sure you want to delete this record?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      qry_subs.Close;
      qry_subs.SQL[1] := 'WHERE ID = ' + brw_subs.FieldByName('ID').AsString;
      qry_subs.Open;

      qry_subs.Delete;
      qry_subs.ApplyUpdates;

      brw_subs.Close;
      brw_subs.Open;
    end;
  end
  else
    ShowMessage('No record selected to delete.');
end;


procedure TForm1.btnEditClick(Sender: TObject);
begin
  // Make sure we have a record selected
  if not brw_subs.IsEmpty then
  begin
    qry_subs.Close;
    qry_subs.SQL[1] := 'WHERE ID = ' + brw_subs.FieldByName('ID').AsString;
    qry_subs.Open;

    // Put the dataset in edit mode
    qry_subs.Edit;

    if faddsubs.ShowModal = mrOk then
    begin
      qry_subs.Post;
      qry_subs.ApplyUpdates();

      brw_subs.Close;
      brw_subs.Open;
    end
    else
    begin
      qry_subs.Cancel;
    end;
  end
  else
    ShowMessage('No record selected to edit.');
end;

procedure TForm1.btnlistofsubsClick(Sender: TObject);
begin
  frxReportSubs.ShowReport();
end;

procedure TForm1.btnPanelClick(Sender: TObject);
begin
  qry_users.Close;
  qry_users.SQL.Clear;
  qry_users.SQL.Add('SELECT * FROM users WHERE ID = 0');
  qry_users.Open;

  qry_users.Append;

  fusers.Show;
end;

procedure TForm1.btnProvidersClick(Sender: TObject);
begin
  if not brw_subs.IsEmpty then
  begin
    qry_subsdetails.Close;
    qry_subsdetails.SQL.Clear;
    qry_subsdetails.SQL.Add('SELECT * FROM subsdetails WHERE headerid = :headerid');
    qry_subsdetails.ParamByName('headerid').AsInteger :=
      brw_subs.FieldByName('ID').AsInteger;
    qry_subsdetails.Open;

    fprovider := Tfprovider.Create(Self);
    try
      // Pass subscriber details
      fprovider.lblAddress.Caption := brw_subs.FieldByName('ADDRESS').AsString;
      fprovider.lblLastname.Caption := brw_subs.FieldByName('LASTNAME').AsString;
      fprovider.lblFirstname.Caption := brw_subs.FieldByName('FIRSTNAME').AsString;

      fprovider.DataSource1.DataSet := qry_subsdetails;

      fprovider.ShowModal;
    finally
      fprovider.Free;
    end;
  end
  else
    ShowMessage('No Recorded Providers.');
end;



procedure TForm1.searchPropertiesChange(Sender: TObject);
var
  SearchText: string;
begin
  SearchText := Trim(search.Text);

  brw_subs.Close;
  brw_subs.SQL.Clear;
  brw_subs.SQL.Add('SELECT * FROM subs');

  if SearchText <> '' then
    brw_subs.SQL.Add('WHERE UPPER(FIRSTNAME) LIKE ' + QuotedStr('%' + UpperCase(SearchText) + '%'));

  brw_subs.Open;
end;

procedure TForm1.Click(Sender: TObject);
begin
  qry_subs.close;
  qry_subs.SQL[1] := 'WHERE ID = 0';
  qry_subs.open;

  if faddsubs.ShowModal = mrOk then
  begin
    qry_subs.Post;
    qry_subs.ApplyUpdates();

    brw_subs.Close;

    brw_subs.Open();
  end;
end;


procedure TForm1.FormShow(Sender: TObject);
begin
  brw_subs.Close;
  brw_subs.Open;
end;



end.
