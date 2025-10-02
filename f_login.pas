unit f_login;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxLabel, cxButtons, System.UITypes, Data.DB, dxBarBuiltInMenu, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, Vcl.Menus, cxDBEdit, Vcl.StdCtrls, cxPC;

type
  Tflogin = class(TForm)
    procedure FormShow(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    function ValidateUser(const User, Pass: string): Boolean;
  public
  end;

var
  flogin: Tflogin;

implementation

{$R *.dfm}

uses fom4; // Form1, your dataset is here

procedure Tflogin.FormShow(Sender: TObject);
begin
  edtUsername.SetFocus;
  edtPassword.Properties.PasswordChar := '*'; // mask password
end;

procedure Tflogin.btnLoginClick(Sender: TObject);
begin
  if ValidateUser(edtUsername.Text, edtPassword.Text) then
  begin
    ShowMessage('Welcome ' + edtUsername.Text + '!');
    ModalResult := mrOk; // closes form and returns mrOk
  end
  else
  begin
    ShowMessage('Invalid username or password.');
    edtPassword.SetFocus;
  end;
end;

procedure Tflogin.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

function Tflogin.ValidateUser(const User, Pass: string): Boolean;
begin
  // Query your users table
  Form1.qry_users.Close;
  Form1.qry_users.SQL.Text :=
    'SELECT * FROM users WHERE loginname = :uname AND loginpassword = :pwd';
  Form1.qry_users.ParamByName('uname').AsString := User;
  Form1.qry_users.ParamByName('pwd').AsString := Pass;
  Form1.qry_users.Open;

  Result := not Form1.qry_users.IsEmpty;
end;

end.

