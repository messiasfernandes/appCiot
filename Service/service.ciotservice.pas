unit service.ciotservice;

interface
          uses  System.JSON, REST.JSON, System.SysUtils,    RESTRequest4D,
  vcl.Dialogs, db, data.conexao;

  type TServiceEnviarCiot = class(TObject)
       private
        con: TConexao;
         { private declarations }
       protected
         { protected declarations }
       public
        constructor Create;
            destructor Destroy; override;


       published
         function logar: TJSONObject;

     function    LogarRetornandoString: string;
     function GerarJsonMock: TJSONObject;
   function  EnviarCiotMock(Token: String): String;
         { published declarations }
       end;
implementation

{ TServiceEnviarCiot }

constructor TServiceEnviarCiot.Create;
begin
     con := TConexao.Create(nil);
end;

destructor TServiceEnviarCiot.Destroy;
begin
       con.Free;
  inherited;
end;

function TServiceEnviarCiot.logar: TJSONObject;
var
  lResponse: IResponse;
  jsonUsuario: TJSONObject;
  url:string;
begin
//  Result := nil; // 1. Garante que começa nulo
  jsonUsuario := TJSONObject.Create;
  try
    jsonUsuario.AddPair('email', con.usuario_api);
    jsonUsuario.AddPair('password', con.senha_api);
       url:='https://api.staging.truckpad.io/auth/v1/jwt';

    try
      lResponse := TRequest.New
        .BaseURL(con.urlLogin)
        .Resource('/auth/v1/jwt')
        .AcceptCharset('application/json')
        .AddBody(jsonUsuario)
        .Post; // Tenta fazer o POST
    except
      on E: Exception do
      begin
        // Captura erros de conexão (ex: sem internet)
        raise Exception.Create('Falha na conexão com o servidor: ' + E.Message);
      end;
    end;

    // 2. VERIFICAÇÃO DE SEGURANÇA (Evita o Access Violation)
    // Só tenta ler o JSON se o Status for 200 (OK) ou 201 (Created) E se tiver JSON
    if (lResponse.StatusCode >= 200) and (lResponse.StatusCode < 300)  then
    begin
       Result := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(lResponse.jsonvalue.ToString), 0) as TJSONObject
       //lResponse.JSONValue.Clone as TJSONObject;
    end
    else
    begin
       // Se for erro 503, 404, 500, cai aqui e mostra mensagem amigável sem travar
       raise Exception.CreateFmt('Erro na API. Status: %d. Resposta: %s', [lResponse.StatusCode, lResponse.Content]);
    end;

  finally
  ///  jsonUsuario.Free;
  end;
end;



function TServiceEnviarCiot.LogarRetornandoString: string;
var lResponse: IResponse;
  jsonUsuario: TJSONObject;
begin
 begin
  jsonUsuario := TJSONObject.Create;
  try
     // ... configuração do jsonUsuario ...
      jsonUsuario.addPair('email', con.usuario_api);
    jsonUsuario.addPair('password', con.senha_api);
       lResponse := TRequest.New.BaseURL(con.url).Resource('/auth/v1/jwt').AcceptCharset('application/json')
       .AddBody(jsonUsuario).Post;

     // Retorna apenas o texto, o Response gerencia a memória do JSONValue interno dele
     Result := lResponse.Content;
  finally
    jsonUsuario.Free;
  end;
end;
end;

function TServiceEnviarCiot.GerarJsonMock: TJSONObject;
var
  JsonRoot, JsonOrigin, JsonDest, JsonHireds, JsonOwner, JsonPayment, JsonRecipient, JsonPersons: TJSONObject;
  JsonVehicles, JsonCargoes, JsonDrivers, JsonInstallments: TJSONArray;
  JsonDriverItem, JsonVehicleItem, JsonCargoItem, JsonInst1, JsonInst2: TJSONObject;
  DataInicio, DataFim: TDateTime;
  sDataInicio, sDataFim: String;
begin
  // 1. DATAS DINÂMICAS (Para validar HOJE e não dar erro de data passada)
  // Se quiser usar as datas fixas do JSON, comente as linhas abaixo e force a string.
  DataInicio := Now;       // Hoje
  DataFim    := Now + 2;   // Daqui 2 dias

  sDataInicio := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss.zzz"Z"', DataInicio);
  sDataFim    := FormatDateTime('yyyy-mm-dd"T"hh:nn:ss.zzz"Z"', DataFim);

  // 2. RAIZ DO JSON
  JsonRoot := TJSONObject.Create;
  JsonRoot.AddPair('start_date', sDataInicio);
  JsonRoot.AddPair('end_date', sDataFim);

  // --- AQUI ESTAVA O ERRO DO 401 ---
  // Atualizado para o ID da empresa que você mandou agora:
  JsonRoot.AddPair('office_id', '46db030b-90ac-41cf-b85b-abd779564af7');

  JsonRoot.AddPair('office_name', 'TESTE NOVO MARA ');
  JsonRoot.AddPair('client_id', 'Teste C1');
  JsonRoot.AddPair('note', 'Campo de observações');

  // 3. ENDEREÇO ORIGEM
  JsonOrigin := TJSONObject.Create;
  JsonOrigin.AddPair('zip_code', '04852000');
  JsonOrigin.AddPair('state', 'SP');
  JsonOrigin.AddPair('city', 'São Paulo');
  JsonOrigin.AddPair('city_code', '3550308');
  JsonRoot.AddPair('origin_address', JsonOrigin);

  // 4. ENDEREÇO DESTINO
  JsonDest := TJSONObject.Create;
  JsonDest.AddPair('zip_code', '04852000');
  JsonDest.AddPair('state', 'SP');
  JsonDest.AddPair('city', 'São Paulo');
  JsonDest.AddPair('city_code', '3550308');
  JsonRoot.AddPair('destination_address', JsonDest);

  // ARRAYS VAZIOS
  JsonRoot.AddPair('events', TJSONArray.Create);
  JsonRoot.AddPair('taxes', TJSONArray.Create);

  // 5. CONTRATADOS (HIREDS) - DADOS ATUALIZADOS
  JsonHireds := TJSONObject.Create;
    // Dono (Owner)
    JsonOwner := TJSONObject.Create;
    JsonOwner.AddPair('id', '1a2c16d1-ae44-4eaf-8fbb-7e78736607c0'); // ID mantido (verifique se precisa mudar)
    JsonOwner.AddPair('name', 'Teste '); // Atualizado (sem "Mara")
    JsonOwner.AddPair('document', '01665070595'); // CPF Novo
    JsonOwner.AddPair('rntrc', '48326480');       // RNTRC Novo
    JsonOwner.AddPair('telephone_number', TJSONNull.Create);
    JsonHireds.AddPair('owner', JsonOwner);

    JsonHireds.AddPair('subcontractor', TJSONNull.Create);

    // Motoristas (Drivers)
    JsonDrivers := TJSONArray.Create;
      JsonDriverItem := TJSONObject.Create;
      JsonDriverItem.AddPair('name', 'Teste '); // Atualizado
      JsonDriverItem.AddPair('document', '65683846820'); // CPF Novo Motorista
      JsonDriverItem.AddPair('telephone_number', TJSONNull.Create);
    JsonDrivers.AddElement(JsonDriverItem);
    JsonHireds.AddPair('drivers', JsonDrivers);

  JsonRoot.AddPair('hireds', JsonHireds);

  // 6. VEÍCULOS - PLACA NOVA
  JsonVehicles := TJSONArray.Create;
    JsonVehicleItem := TJSONObject.Create;
    JsonVehicleItem.AddPair('category', '2');
    JsonVehicleItem.AddPair('plate', 'NZK8E62'); // Placa Nova
  JsonVehicles.AddElement(JsonVehicleItem);
  JsonRoot.AddPair('vehicles', JsonVehicles);

  // 7. CARGAS
  JsonCargoes := TJSONArray.Create;
    JsonCargoItem := TJSONObject.Create;
    JsonCargoItem.AddPair('load_weight', TJSONNumber.Create(10));
  JsonCargoes.AddElement(JsonCargoItem);
  JsonRoot.AddPair('cargoes', JsonCargoes);

  // 8. PAGAMENTO
  JsonPayment := TJSONObject.Create;
  JsonPayment.AddPair('type', 'bbc');

    JsonInstallments := TJSONArray.Create;
      // Parcela 1
      JsonInst1 := TJSONObject.Create;
      JsonInst1.AddPair('type', 'advance');
      JsonInst1.AddPair('value_money', TJSONNumber.Create(100099));
      JsonInst1.AddPair('status', 'pending');
      JsonInst1.AddPair('effectiveness', 'automatic');
      JsonInstallments.AddElement(JsonInst1);

      // Parcela 2
      JsonInst2 := TJSONObject.Create;
      JsonInst2.AddPair('type', 'stay');
      JsonInst2.AddPair('value_money', TJSONNumber.Create(100095));
      JsonInst2.AddPair('status', 'pending');
      JsonInst2.AddPair('effectiveness', 'manual');
      JsonInstallments.AddElement(JsonInst2);

  JsonPayment.AddPair('installments', JsonInstallments);
  JsonPayment.AddPair('bank_detail', TJSONNull.Create);
  JsonRoot.AddPair('payment', JsonPayment);

  // ROTAS E VALORES
  JsonRoot.AddPair('routes', TJSONArray.Create);
  JsonRoot.AddPair('gross_value_money', TJSONNumber.Create(3000));
  JsonRoot.AddPair('antt_protocol', TJSONNull.Create);
  JsonRoot.AddPair('ciot_value', TJSONNumber.Create(30));
  JsonRoot.AddPair('enabled_deposit', TJSONBool.Create(True));
  JsonRoot.AddPair('enabled_bbc', TJSONBool.Create(True));

  // 9. PESSOAS INTERESSADAS
  JsonPersons := TJSONObject.Create;
    JsonRecipient := TJSONObject.Create;
    JsonRecipient.AddPair('name', 'teste');
    JsonRecipient.AddPair('document', '32108132000128');
      // Endereço Recipient
      JsonDest := TJSONObject.Create; // Recriando objeto endereço
      JsonDest.AddPair('zip_code', '04852000');
      JsonDest.AddPair('state', 'SP');
      JsonDest.AddPair('city', 'São Paulo');
      JsonDest.AddPair('city_code', '3550308');
    JsonRecipient.AddPair('address', JsonDest);
  JsonPersons.AddPair('recipient', JsonRecipient);

  JsonRoot.AddPair('interested_persons', JsonPersons);

  Result := JsonRoot;
end;
function TServiceEnviarCiot.EnviarCiotMock(Token: String): String;
var
  LJsonBody: TJSONObject;
  LResponse: IResponse;
  sUrlFinal, sUrlBase: String;
begin

        sUrlBase := 'https://ciot.api.staging.truckpad.io';


     ShowMessage(Token) ;
  LJsonBody := GerarJsonMock;
  try
    try
      LResponse := TRequest.New
        .BaseURL(con.url) // Sua URL base
        .Resource('/v1/ciot/default')
        .AddParam('locale','pt_BR')
        // Exemplo de endpoint, ajuste conforme sua API
        .AddHeader('Authorization', 'Bearer ' + Token)
        .TokenBearer(Token)

        .AcceptCharset('application/json')
        .AddBody(LJsonBody.ToString)
        .RaiseExceptionOn500(false) // Adiciona o JSON gigante criado acima
        .Post;

      if (LResponse.StatusCode >= 200) and (LResponse.StatusCode < 300) then
        Result := 'Sucesso: ' + LResponse.Content
      else
        Result := 'Erro API (' + IntToStr(LResponse.StatusCode) + '): ' + LResponse.Content;

    except
      on E: Exception do
        Result := 'Exceção no envio: ' + E.Message;
    end;
  finally
    // LJsonBody é o "dono" de todos os objetos filhos. Ao liberar ele, libera tudo.
    LJsonBody.Free;
  end;
end;


end.
