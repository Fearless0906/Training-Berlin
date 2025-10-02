program Project3;

uses
  Vcl.Forms,
  System.UITypes, // <-- ensures mrOk, mrCancel are defined
  fom4 in 'fom4.pas' {Form1},
  dm_1 in 'dm_1.pas' {dm1: TDataModule},
  f_addsubs in 'f_addsubs.pas' {faddsubs},
  f_providers in 'f_providers.pas' {fprovider},
  f_addprovider in 'f_addprovider.pas' {faddprovider},
  f_users in 'f_users.pas' {fusers},
  f_addusers in 'f_addusers.pas' {faddusers},
  f_login in 'f_login.pas' {flogin};

{$R *.res}

var
  flogin: Tflogin;
begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  flogin := Tflogin.Create(nil);
  try
    if flogin.ShowModal = mrOk then
    begin
      Application.CreateForm(Tdm1, dm1);
      Application.CreateForm(TForm1, Form1);
      Application.CreateForm(Tfaddsubs, faddsubs);
      Application.CreateForm(Tfprovider, fprovider);
      Application.CreateForm(Tfaddprovider, faddprovider);
      Application.CreateForm(Tfusers, fusers);
      Application.CreateForm(Tfaddusers, faddusers);

      Application.Run;
    end
    else
      Application.Terminate;
  finally
    flogin.Free;
  end;
end.

