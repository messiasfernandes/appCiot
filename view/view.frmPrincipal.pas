unit view.frmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, REST.Json, System.Json, service.ciotservice;

type
  TFormPrincipal = class(TForm)
    Memo1: TMemo;
    Button2: TButton;
    Memo2: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
    serviceCiot: TServiceEnviarCiot;

  public
    { Public declarations }
      procedure  autenticar;
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.dfm}

{ TFormPrincipal }

procedure TFormPrincipal.autenticar;
var
  dados: string;
  LJsonRetorno: TJSONObject; // Variável para segurar o objeto
begin
  serviceCiot := TServiceEnviarCiot.Create;
  try
    // 1. Captura o objeto retornado
  // LJsonRetorno := serviceCiot.logar;

    try
      if Assigned(LJsonRetorno) then
      begin
        // 2. Usa o objeto
       // dados := LJsonRetorno.Format();
       dados:=serviceCiot.logar.Format();
        Memo1.Text := dados;
      end
      else
      begin
        Memo1.Text := 'Nenhum JSON retornado.';
      end;
    finally
      // 3. Destrói o objeto retornado (CRUCIAL)
    //  LJsonRetorno.Free;
    end;

  finally
    serviceCiot.Free;
  end;
end;

procedure TFormPrincipal.Button1Click(Sender: TObject);
begin
      autenticar;
end;

procedure TFormPrincipal.Button2Click(Sender: TObject);
var
  LJsonLogin: TJSONObject;
  sTokenPuro,token: String;
  sRetorno: String;
begin
  serviceCiot := TServiceEnviarCiot.Create;
  try
    // 1. Faz o Login
    LJsonLogin := serviceCiot.logar;


    try
      if Assigned(LJsonLogin) and (LJsonLogin.GetValue('access_token') <> nil) then
      begin

         sTokenPuro := LJsonLogin.GetValue<String>('access_token');

        // Debug para você ver que agora limpou
        Memo1.Lines.Add('Token Limpo: ' + sTokenPuro);
            sRetorno := serviceCiot.EnviarCiotMock(sTokenPuro);
        Memo2.Lines.Add(sRetorno);
        // 3. Envia usando o token limpo
     //  sRetorno := serviceCiot.EnviarCiotMock(sTokenPuro);
      //  Memo2.Lines.Add(sRetorno);
      end
      else
      begin
        Memo1.Lines.Add('Erro: Login não retornou access_token.');
      end;
    finally
      LJsonLogin.Free; // Destroi o JSON do login
    end;

  finally
    serviceCiot.Free;
  end;
end;

initialization ReportMemoryLeaksOnShutdown:=True;
end.
