unit data.conexao;

interface

uses
  System.SysUtils, System.Classes, System.IniFiles;

type
  TConexao = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
  private
    Furl: string;
    Fsenha_api: string;
    Fusuario_api: string;
    FurlLogin: string;

    procedure Seturl(const Value: string);
    procedure Setsenha_api(const Value: string);
    procedure Setusario_api(const Value: string);
    procedure Setusuario_api(const Value: string);
    procedure SeturlLogin(const Value: string);
    { Private declarations }
  public
    { Public declarations }
     function lerConfiguracao: string;
         property PixelsPerInch;

    property url :string read Furl write Seturl;
    property urlLogin: string read FurlLogin write SeturlLogin;
    property usuario_api:string read Fusuario_api write Setusuario_api;
    property  senha_api:string read Fsenha_api write Setsenha_api;
  end;

var
  Conexao: TConexao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TConexao }

procedure TConexao.DataModuleCreate(Sender: TObject);
begin
        var
    retorno: string := lerConfiguracao;
  if retorno <> 'ok' then
  begin
    // ShowMessage(retorno);
  end;
end;

function TConexao.lerConfiguracao: string;
var
  arq_ini, base, usuario, driver, senha, porta, server: string;
  ini: TIniFile;
begin

  try
    arq_ini := System.SysUtils.GetCurrentDir + '\config.ini';
    if NOT FileExists(arq_ini) then
    begin
      Result := 'Arquivo INI não encontrado: ' + arq_ini;
      exit;
    end;
    ini := TIniFile.Create(arq_ini);

   // base    := ini.ReadString('Banco de Dados', 'Database', '');
   // usuario := ini.ReadString('Banco de Dados', 'User_Name','');
   // senha   := ini.ReadString('Banco de Dados', 'Password', '');
    driver  := ini.ReadString('Banco de Dados', 'DriverID', '');
    url     := ini.ReadString('Banco de Dados', 'url',      '');
    porta   := ini.ReadString('Banco de Dados', 'Porta',    '');
    server  := ini.ReadString('Banco de Dados', 'Server',   '');
     usuario_api:=ini.ReadString('Banco de Dados', 'usuario_api','');
    urlLogin:=ini.ReadString('Banco de Dados', 'urlLogin','') ;
    senha_api:=ini.ReadString('Banco de Dados', 'senha_api','');

    /// ShowMessage('minhabase'+ base);


    try

      Result := 'OK';
    except
      on ex: exception do
        Result := 'Erro ao conectar com o banco de dados: ' + ex.Message;
    end;
  finally
    ini.DisposeOf;
  end
end;

procedure TConexao.Setsenha_api(const Value: string);
begin
  Fsenha_api := Value;
end;

procedure TConexao.Seturl(const Value: string);
begin
  Furl := Value;
end;



procedure TConexao.SeturlLogin(const Value: string);
begin
  FurlLogin := Value;
end;

procedure TConexao.Setusario_api(const Value: string);
begin

end;

procedure TConexao.Setusuario_api(const Value: string);
begin
  Fusuario_api := Value;
end;

end.
