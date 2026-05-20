object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Listagem de Produtos'
  ClientHeight = 335
  ClientWidth = 573
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 0
    Width = 48
    Height = 15
    Caption = 'Produtos'
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 24
    Width = 557
    Height = 272
    DataSource = dsProduto
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object Panel1: TPanel
    Left = 0
    Top = 302
    Width = 573
    Height = 33
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 0
    object BitBtn1: TBitBtn
      Left = 490
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Incluir'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
  end
  object qProdutos: TFDQuery
    Left = 256
    Top = 128
  end
  object dsProduto: TDataSource
    DataSet = qProdutos
    Left = 336
    Top = 128
  end
end
