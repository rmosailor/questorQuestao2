unit questorQuestao2.entity.PRODUTOREGRA;

interface

uses
  QuestorQuestao2.Entity.Connection;

type
  TProdutoRegra = class
    private
      fId: Integer;
      fMensagem: string;

      function GetId: Integer;

      function GetMensagem: string;
      procedure SetMensagem(const Value: string);

    public
      property Id: Integer read GetId;
      property Mensagem: string read GetMensagem write SetMensagem;

      class function RegraExists(ARegra: Integer): boolean;

      function ValidaDados: Boolean;
      procedure GravaDados;

      constructor Create; overload;
      constructor Create(AMensagem: string); overload;
  end;

implementation

uses
  System.SysUtils, FireDAC.Comp.Client;

{ TProdutoRegra }

constructor TProdutoRegra.Create;
begin
  fMensagem := '';
end;

constructor TProdutoRegra.Create(AMensagem: string);
begin
  if not ValidaDados then
    exit;

  fMensagem := AMensagem;
end;



function TProdutoRegra.ValidaDados: Boolean;
begin
  Result := False;
  if fMensagem = EmptyStr then
    raise Exception.Create('Mensagem não informada');

  Result := True;

end;

class function TProdutoRegra.RegraExists(ARegra: Integer): boolean;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := TConnection.GetInstance;
    qry.Close;
    qry.sql.Clear;
    qry.sql.text := 'select 1 from PRODUTOREGRA where Id = :Id';
    qry.Params[0].AsInteger := ARegra;
    qry.Open();
    Result := not qry.IsEmpty;
  finally
    qry.Close;
    qry.free;
  end;
end;

procedure TProdutoRegra.GravaDados;
var
  qry: TFDQuery;
begin
  if not ValidaDados then
    Exit;

  qry := TFDQuery.Create(nil);
  try
    try
      qry.Close;
      qry.SQL.Clear;
      qry.SQL.Add('insert into PRODUTOREGRA (Mensagem, :Mensagem)');
      qry.Params[0].AsString := fMensagem;
      qry.ExecSQL;
    except
      raise Exception.Create('Não foi possível gravar o registro da regra');
    end;
  finally
    qry.Close;
    qry.Free;
  end;
end;

function TProdutoRegra.GetId: Integer;
begin
  Result := fId;
end;

function TProdutoRegra.GetMensagem: string;
begin
  Result := fMensagem;
end;

procedure TProdutoRegra.SetMensagem(const Value: string);
begin
  fMensagem := Value;
end;

end.
