unit questorQuestao2.entity.PRODUTO;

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
  TProduto = class
    private
      fId: Integer;
      fMarca: string;
      fModelo: string;
      fId_Regra: integer;
      fAno_Fabricacao: integer;

      function GetId: Integer;

      function GetMarca: string;
      procedure SetMarca(const Value: string);

      function GetModelo: string;
      procedure SetModelo(const Value: string);

      function GetAno_Fabricacao: integer;
      procedure SetAno_Fabricacao(const Value: integer);
      function GetId_Regra: Integer;
      procedure SetId_Regra(const Value: Integer);

    public
      property Id: Integer read GetId;
      property Marca: string read GetMarca write SetMarca;
      property Modelo: string read GetModelo write SetModelo;
      property Ano_Fabricacao: integer read GetAno_Fabricacao write SetAno_Fabricacao;
      property Id_Regra: Integer read GetId_Regra write SetId_Regra;

      constructor Create; overload;
      constructor Create(const AMarca, AModelo: string; AAno_Frabricacao, AId_Regra: Integer); overload;

      function ValidaRegra: Boolean;
      function ValidaDados: Boolean;
      procedure GravarProduto;

  end;

implementation

uses
  QuestorQuestao2.Entity.Connection, System.SysUtils,
  questorQuestao2.entity.PRODUTOREGRA;

{ TProduto }

constructor TProduto.Create;
begin
  fMarca := EmptyStr;
  fModelo := EmptyStr;
  fAno_Fabricacao := -1;
  fId_Regra := -1;
end;

constructor TProduto.Create(const AMarca, AModelo: string; AAno_Frabricacao, AId_Regra: Integer);
begin
   fMarca := AMarca;
   fModelo := AModelo;
   fAno_Fabricacao := AAno_Frabricacao;
   fId_Regra := AId_Regra;
end;


function TProduto.GetAno_Fabricacao: integer;
begin
  Result := fAno_Fabricacao;
end;

function TProduto.GetId: Integer;
begin
  Result := fId;
end;


function TProduto.GetId_Regra: Integer;
begin
  Result := fId_Regra;
end;

function TProduto.GetMarca: string;
begin
  Result := fMarca;
end;

function TProduto.GetModelo: string;
begin
  Result := fModelo;
end;

procedure TProduto.SetAno_Fabricacao(const Value: integer);
begin
  fAno_Fabricacao := Value;
end;

procedure TProduto.SetId_Regra(const Value: Integer);
begin

end;

procedure TProduto.SetMarca(const Value: string);
begin
  fMarca := Value;
end;

procedure TProduto.SetModelo(const Value: string);
begin
  fModelo := Value;
end;

procedure TProduto.GravarProduto;
var
  Expr: string;
  qry: TFDQuery;
begin
  if not ValidaDados then
    exit;

  Expr := 'insert into PRODUTO (Marca, Modelo, Ano_Fabricacao, Id_Regra) values (:Marca, :Modelo, :Ano_Fabricacao, :Id_Regra)';

  qry := TFDQuery.Create(nil);
  qry.Connection := TConnection.GetInstance;
  try
    qry.SQL.Text := Expr;
    qry.Params[0].AsString := fMarca;
    qry.Params[1].AsString := fModelo;
    qry.Params[2].AsInteger := fAno_Fabricacao;
    qry.Params[3].AsInteger := fId_Regra;
    qry.ExecSQL;
  finally
    qry.Free;
  end;
end;

function TProduto.ValidaRegra: Boolean;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := TConnection.GetInstance;

  try
    qry.Close;
    qry.SQL.Text := 'select Id from PRODUTOREGRA where Id = :Id';
    qry.Params[0].AsInteger := fId_Regra;
    qry.Open;
    Result := qry.IsEmpty;

  finally
    qry.Close;
    qry.Free;
  end;
end;

function TProduto.ValidaDados: Boolean;
var
  qry: TFDQuery;
begin
  If fMarca = EmptyStr then
    raise Exception.Create('Marca não foi informada');

  if fModelo = EmptyStr then
    raise Exception.Create('Modelo não foi informado');

  if Ano_Fabricacao < 1900 then
    raise Exception.Create('Ano de fabricacao inválido');

  if not TProdutoRegra.RegraExists(fId_Regra) then
    raise Exception.Create('Código de regra inexistente');

end;


end.
