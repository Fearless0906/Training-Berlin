program Project1;

uses
  Vcl.Forms,
  Form2 in 'Form2.pas' {Form1},
  Form3 in 'Form3.pas' {DataModule1: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.Run;
end.
