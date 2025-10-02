unit exercise;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxLabel, cxMemo,
  Vcl.StdCtrls, cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCheckBox;

type
  TForm1 = class(TForm)
    cxTextEdit: TcxTextEdit;
    btnShow: TcxButton;
    btnShowInMemo: TcxButton;
    cxLabel1: TcxLabel;
    Memo1: TcxMemo;
    edtValue1: TcxTextEdit;
    edtValue2: TcxTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    btnCalculate: TcxButton;
    cxComboBox1: TcxComboBox;
    btnAdd: TcxButton;
    cxTextEdit1: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    btnClear: TcxButton;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    DataSource1: TDataSource;
    FDMemTable1: TFDMemTable;
    cxGrid1DBTableView1value11: TcxGridDBColumn;
    cxGrid1DBTableView1value2: TcxGridDBColumn;
    cxGrid1DBTableView1results: TcxGridDBColumn;
    cxComboBox2: TcxComboBox;
    btnCal: TcxButton;
    cxGrid1DBTableView1Results_Calculated: TcxGridDBColumn;
    cxCheckBox1: TcxCheckBox;
    procedure btnShowClick(Sender: TObject);
    procedure btnShowInMemoClick(Sender: TObject);
//    procedure cxComboBox1PropertiesChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCalculateClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure FDMemTable1CalcFields(DataSet: TDataSet);
    procedure btnClearClick(Sender: TObject);
    procedure btnCalClick(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
//    procedure cxComboBox2PropertiesChange(Sender: TObject);
  private
    AutoCalculate: Boolean;
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  AutoCalculate := False;

  edtValue1.Text := '1';
  edtValue2.Text := '1';

  cxTextEdit1.Text := '1';
  cxTextEdit2.Text := '1';


  cxComboBox1.Properties.Items.Clear;
  cxComboBox1.Properties.Items.Add('+');
  cxComboBox1.Properties.Items.Add('-');
  cxComboBox1.Properties.Items.Add('*');
  cxComboBox1.Properties.Items.Add('%');
  cxComboBox1.ItemIndex := 0;

  cxComboBox2.Properties.Items.Clear;
  cxComboBox2.Properties.Items.Add('+');
  cxComboBox2.Properties.Items.Add('-');
  cxComboBox2.Properties.Items.Add('*');
  cxComboBox2.Properties.Items.Add('%');
  cxComboBox2.ItemIndex := 0;

//  cxComboBox1.Properties.OnChange := cxComboBox1PropertiesChange;
//  cxComboBox2.Properties.OnChange := cxComboBox2PropertiesChange;

  DataSource1.DataSet := FDMemTable1;
  cxGrid1DBTableView1.DataController.DataSource := DataSource1;

  // Hide the Results_Calculated column at startup
//  cxGrid1DBTableView1Results_Calculated.Visible := False;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  FDMemTable1.Close;
  FDMemTable1.FieldDefs.Clear;
  FDMemTable1.FieldDefs.Add('value1', ftFloat);
  FDMemTable1.FieldDefs.Add('value2', ftFloat);
  FDMemTable1.FieldDefs.Add('results', ftFloat);
  FDMemTable1.FieldDefs.Add('Results_Calculated', ftFloat);
  FDMemTable1.CreateDataSet;
end;


procedure TForm1.cxCheckBox1Click(Sender: TObject);
begin
  AutoCalculate := cxCheckBox1.Checked;
  cxGrid1DBTableView1Results_Calculated.Visible := cxCheckBox1.Checked;
  FDMemTable1.Refresh; // recalculates if needed
end;


procedure TForm1.btnAddClick(Sender: TObject);
var
  value1, value2, calcResults: Double;
  operatorSelected: string;
begin
  value1 := StrToFloatDef(cxTextEdit1.Text, 0);
  value2 := StrToFloatDef(cxTextEdit2.Text, 0);
  operatorSelected := Trim(cxComboBox2.Text);

  // Calculate results immediately with precision
  if operatorSelected = '+' then
    calcResults := value1 + value2
  else if operatorSelected = '-' then
    calcResults := value1 - value2
  else if operatorSelected = '*' then
    calcResults := value1 * value2
  else if operatorSelected = '%' then
  begin
    // Percentage calculation with safe division
    if (value1 <> 0) and (value2 <> 0) then
      calcResults := (value1 * value2) / 100
    else
      calcResults := 0;
  end
  else
    calcResults := 0;

  // Add to memtable without truncating values
  FDMemTable1.Append;
  FDMemTable1.FieldByName('value1').AsFloat := value1; // keep decimal
  FDMemTable1.FieldByName('value2').AsFloat := value2; // keep decimal
  FDMemTable1.FieldByName('results').AsFloat := 0;     // initialize as float
  FDMemTable1.FieldByName('Results_Calculated').AsFloat := calcResults;
  FDMemTable1.Post;

  // Clear input fields for next entry
  cxTextEdit1.Clear;
  cxTextEdit2.Clear;
  cxComboBox2.ItemIndex := -1;

//  ShowMessage(FloatToStr(calcResults));
end;


procedure TForm1.FDMemTable1CalcFields(DataSet: TDataSet);
var
  op: string;
  v1, v2: Double;
begin
  op := Trim(cxComboBox2.Text); // global operator
  v1 := DataSet.FieldByName('value1').AsFloat;
  v2 := DataSet.FieldByName('value2').AsFloat;

  if op = '+' then
    DataSet.FieldByName('Results_Calculated').AsFloat := v1 + v2
  else if op = '-' then
    DataSet.FieldByName('Results_Calculated').AsFloat := v1 - v2
  else if op = '*' then
    DataSet.FieldByName('Results_Calculated').AsFloat := v1 * v2
  else if op = '%' then
  begin
    // Percentage calculation (always safe, no division by zero risk)
    DataSet.FieldByName('Results_Calculated').AsFloat := (v1 * v2) / 100;
  end
  else
    DataSet.FieldByName('Results_Calculated').Clear;
end;


procedure TForm1.btnCalculateClick(Sender: TObject);
var
  value1, value2, results: Double;
  operatorSelected: string;
begin
  value1 := StrToFloatDef(edtValue1.Text, 0);
  value2 := StrToFloatDef(edtValue2.Text, 0);
  operatorSelected := cxComboBox1.Text;

  // Calculate results immediately
  if operatorSelected = '+' then
    results := value1 + value2
  else if operatorSelected = '-' then
    results := value1 - value2
  else if operatorSelected = '*' then
    results := value1 * value2
  else if operatorSelected = '%' then
  begin
    // percentage calculation with protection against division by zero
    if (value1 <> 0) and (value2 <> 0) then
      results := (value1 * value2) / 100
    else
      results := 0;
  end
  else
    results := 0;

    ShowMessage(FloatToStr(results));

end;

procedure TForm1.btnClearClick(Sender: TObject);
begin
  if FDMemTable1.Active then
    FDMemTable1.EmptyDataSet;

  cxTextEdit1.Clear;
  cxTextEdit2.Clear;
  cxComboBox2.ItemIndex := -1;
end;

procedure TForm1.btnCalClick(Sender: TObject);
begin
  FDMemTable1.DisableControls;
  try
    FDMemTable1.First;
    while not FDMemTable1.Eof do
    begin
      FDMemTable1.Edit;

      // Preserve full decimal precision instead of truncating
      FDMemTable1.FieldByName('results').AsFloat :=
        FDMemTable1.FieldByName('Results_Calculated').AsFloat;

      FDMemTable1.Post;
      FDMemTable1.Next;
    end;
  finally
    FDMemTable1.EnableControls;
  end;

  ShowMessage('Results field updated from calculation!');
end;






procedure TForm1.btnShowClick(Sender: TObject);
begin
  if cxTextEdit.Text = '' then
    ShowMessage('Please enter some text!')
  else
    ShowMessage(cxTextEdit.Text)
end;

procedure TForm1.btnShowInMemoClick(Sender: TObject);
begin
  if cxTextEdit.Text = '' then
    ShowMessage('Please type something first!')
  else
    Memo1.Lines.Add(cxTextEdit.Text)
end;

end.

