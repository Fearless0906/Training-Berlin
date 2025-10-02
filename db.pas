unit db;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.IB,
  FireDAC.Phys.IBDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TDataModule1 = class(TDataModule)
    conn: TFDConnection;
    qry_subs: TFDQuery;
    brw_subs: TFDQuery;
    qry_users: TFDQuery;
    brw_users: TFDQuery;
    qry_subsdetails: TFDQuery;
    brw_subsdetails: TFDQuery;
    brw_subsID: TSingleField;
    brw_subsLASTNAME: TStringField;
    brw_subsFIRSTNAME: TStringField;
    brw_subsMIDDLENAME: TStringField;
    brw_subsADDRESS: TStringField;
    brw_subsGENDER: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule1: TDataModule1;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
