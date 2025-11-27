program CiotApp;

uses
  Vcl.Forms,
  view.frmPrincipal in 'view\view.frmPrincipal.pas' {FormPrincipal},
  service.ciotservice in 'Service\service.ciotservice.pas',
  data.conexao in 'Data\data.conexao.pas' {Conexao: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormPrincipal, FormPrincipal);
  Application.Run;
end.
