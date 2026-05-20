program questorTestQuestao3;

uses
  Vcl.Forms,
  uQuestao3 in 'uQuestao3.pas' {Form1},
  questorQuestao2.entity.PRODUTO in 'entity\questorQuestao2.entity.PRODUTO.pas',
  QuestorQuestao2.Entity.Connection in 'entity\QuestorQuestao2.Entity.Connection.pas',
  questorQuestao2.entity.PRODUTOREGRA in 'entity\questorQuestao2.entity.PRODUTOREGRA.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
