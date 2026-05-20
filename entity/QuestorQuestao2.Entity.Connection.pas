unit QuestorQuestao2.Entity.Connection;

interface

uses
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  Data.DB,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  FireDAC.UI.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Phys,
  FireDAC.VCLUI.Wait,
  FireDAC.Phys.FBDef,
  FireDAC.Phys.IBBase,
  FireDAC.Phys.FB,
  System.IniFiles;

type
  TConnection = class
  private
    class var FConnection: TFDConnection;

  public
    class function GetInstance: TFDConnection;
    class procedure Close;
  end;

implementation

uses
  System.SysUtils;

class function TConnection.GetInstance: TFDConnection;
var
  ini: TIniFile;

  ADriver, AServer, ADatabase, AUserName, APassword: string;
  APort: Integer;
begin
  if not Assigned(FConnection) then
  begin
    try
      ini := TIniFile.Create('.\QuestorTest.ini');

      ADriver := ini.ReadString('config', 'driver', '');
      AServer := ini.ReadString('config', 'server', '');
      ADatabase := ini.ReadString('config', 'database', '');
      AUserName := ini.ReadString('config', 'username', '');
      APassword := ini.ReadString('config', 'password', '');
    except
      on Exception do
        raise Exception.Create
          ('Não foi possível abri o arquivo de configurações');
    end;

    FConnection := TFDConnection.Create(nil);

    FConnection.Params.Clear;
    FConnection.Params.Add('DriverID=' + ADriver);
    FConnection.Params.Add('Database=' + ADatabase);
    FConnection.Params.Add('User_name=' + AUserName);
    FConnection.Params.Add('Password=' + APassword);
//    FConnection.Params.Add('Server=' + AServer);
    FConnection.Params.Add('Port=' + IntToStr(APort));

    try
      FConnection.Open;
    except
      on Exception do
        raise EDatabaseError.Create
            ('Verifique as configurações do arquvo CONFIG.ini');
    end;

    Result := FConnection;
  end;
end;

class procedure TConnection.Close;
begin
  if Assigned(FConnection) then
  begin
    FConnection.Close;
    FConnection.Free;
  end;
end;


end.
