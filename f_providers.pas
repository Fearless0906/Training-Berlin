unit f_providers;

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
  dxSkinXmas2008Blue, cxPC, cxContainer, cxEdit, Data.DB, cxLabel, cxDBLabel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxDBEdit, cxTextEdit, Vcl.Menus, Vcl.StdCtrls, cxButtons;

type
  Tfprovider = class(TForm)
    cxPageControl1: TcxPageControl;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    DataSource1: TDataSource;
    FDMemTable1: TFDMemTable;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    lblAddress: TcxDBLabel;
    lblLastname: TcxDBLabel;
    lblFirstname: TcxDBLabel;
    cxGrid1DBTableView1PHONENO: TcxGridDBColumn;
    cxGrid1DBTableView1PROVIDER: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);

    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fprovider: Tfprovider;

implementation

uses fom4, f_addprovider;


{$R *.dfm}

procedure Tfprovider.cxButton1Click(Sender: TObject);
begin
  // Reload qry_subsdetails for the current subscriber
  Form1.qry_subsdetails.Close;
  Form1.qry_subsdetails.SQL.Clear;
  Form1.qry_subsdetails.SQL.Add('SELECT * FROM subsdetails WHERE headerid = :headerid');
  Form1.qry_subsdetails.ParamByName('headerid').AsInteger :=
  Form1.brw_subs.FieldByName('ID').AsInteger;
  Form1.qry_subsdetails.Open;

  // Start a new record for this subscriber
  Form1.qry_subsdetails.Append;
  Form1.qry_subsdetails.FieldByName('HEADERID').AsInteger :=
  Form1.brw_subs.FieldByName('ID').AsInteger;

  // Show modal to let the user input data
  if faddprovider.ShowModal = mrOk then
  begin
    Form1.qry_subsdetails.Post;
    Form1.qry_subsdetails.ApplyUpdates;

    // Refresh the browse dataset so grid updates
    Form1.brw_subsdetails.Close;
    Form1.brw_subsdetails.Open;
  end
  else
  begin
    Form1.qry_subsdetails.Cancel;
  end;
end;



procedure Tfprovider.cxButton2Click(Sender: TObject);
begin
  if not Form1.brw_subsdetails.IsEmpty then
  begin
    // Load the selected record by ID
    Form1.qry_subsdetails.Close;
    Form1.qry_subsdetails.SQL.Clear;
    Form1.qry_subsdetails.SQL.Add('SELECT * FROM subsdetails WHERE ID = :ID');
    Form1.qry_subsdetails.ParamByName('ID').AsInteger :=
    Form1.brw_subsdetails.FieldByName('ID').AsInteger;
    Form1.qry_subsdetails.Open;

    // Put dataset in edit mode
    Form1.qry_subsdetails.Edit;

    // Show modal to allow editing
    if faddprovider.ShowModal = mrOk then
    begin
      try
        // Save changes immediately
        Form1.qry_subsdetails.Post;
        Form1.qry_subsdetails.ApplyUpdates(0);

        // Refresh the grid so the changes are visible
        Form1.brw_subsdetails.Close;
        Form1.brw_subsdetails.Open;

        ShowMessage('Record updated successfully.');
      except
        on E: Exception do
        begin
          ShowMessage('Failed to update record: ' + E.Message);
          Form1.qry_subsdetails.Cancel;
        end;
      end;
    end
    else
    begin
      // Cancel edit if user presses Cancel
      Form1.qry_subsdetails.Cancel;
    end;
  end
  else
    ShowMessage('No record selected to edit.');
end;



procedure Tfprovider.cxButton3Click(Sender: TObject);
begin
  if not Form1.brw_subsdetails.IsEmpty then
  begin
    if MessageDlg('Are you sure you want to delete this record?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        Form1.qry_subsdetails.Close;
        Form1.qry_subsdetails.SQL.Clear;
        Form1.qry_subsdetails.SQL.Add('SELECT * FROM subsdetails WHERE ID = :ID');
        Form1.qry_subsdetails.ParamByName('ID').AsInteger :=
        Form1.brw_subsdetails.FieldByName('ID').AsInteger;
        Form1.qry_subsdetails.Open;

        // Delete the record
        Form1.qry_subsdetails.Delete;
        Form1.qry_subsdetails.ApplyUpdates(0);

        // Refresh the grid so it no longer shows the deleted record
        Form1.brw_subsdetails.Close;
        Form1.brw_subsdetails.Open;

        ShowMessage('Record deleted successfully.');
      except
        on E: Exception do
          ShowMessage('Failed to delete record: ' + E.Message);
      end;
    end;
  end
  else
    ShowMessage('No record selected to delete.');
end;


procedure Tfprovider.cxButton4Click(Sender: TObject);
begin
 Close;
end;

procedure Tfprovider.FormShow(Sender: TObject);
begin
  Form1.brw_subsdetails.Close;
  Form1.brw_subsdetails.Open;
end;


end.

