unit uQuestao3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  questorQuestao2.entity.PRODUTOREGRA, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids,
  QuestorQuestao2.Entity.Connection;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    DBGrid1: TDBGrid;
    qProdutos: TFDQuery;
    dsProduto: TDataSource;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    Procedure Gravar(const AMarca, AModelo: string; const AAno_Fabricacao, AId_Regra: Integer);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  questorQuestao2.entity.PRODUTO, System.Generics.Collections;

{$R *.dfm}

Procedure Gravar(const AMarca, AModelo: string; const AAno_Fabricacao, AId_Regra: Integer);
var
  AProduto: TProduto;
begin
  AProduto := TProduto.Create(AMarca, AModelo, AAno_Fabricacao, AId_Regra);
  AProduto.GravarProduto;
  AProduto.Free;
end;

procedure TForm1.BitBtn1Click(Sender: TObject);
var
  AProduto: TProduto;
  ARegra: TProdutoRegra;
  i: Integer;
begin

  For i := 1 to 10 do
  begin
    ARegra := TProdutoRegra.Create('Regra ' + i.ToString);
    ARegra.GravaDados;
    ARegra.Free;
  end;

  Gravar('VOLKSVAGEN', 'GOL', 2026, 0);
  Gravar('CHEVROLET', 'CORSA', 2007, 1);
  Gravar('CHEVROLET', 'CHEVETE', 2000, 2);
  Gravar('FORD', 'KA', 1990, 3);
  Gravar('JEEP', 'COMPASS', 2026, 4);
  Gravar('VOLKSVAGEN', 'T-CROSS', 2024, 5);
  Gravar('VOLKSVAGEN', 'TAOS', 2023,6);
  Gravar('JEEP', 'RENEGADE', 2024, 7);
  Gravar('FIAT', '147', 1980, 8);
  Gravar('FIAT', 'PALIO', 2001, 9);
  BitBtn1.Visible := False;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  qProdutos.Close;
  qProdutos.Connection := TConnection.GetInstance;
  QProdutos.SQL.Clear;
  QProdutos.SQL.Add('select' +
                    '  from PRODUTO p' +
                    ' inner join PRODUTOREGRA r' +
                    '    on p.Id_Regra = r.Id';
  QProdutos.Open;
end;

end.
