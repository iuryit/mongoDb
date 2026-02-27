object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 403
  ClientWidth = 447
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 8
    Top = 324
    Width = 75
    Height = 25
    Caption = 'Conectar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 447
    Height = 81
    Align = alTop
    TabOrder = 1
  end
  object Button2: TButton
    Left = 89
    Top = 324
    Width = 75
    Height = 25
    Caption = 'Desconectar'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Memo1: TMemo
    Left = 0
    Top = 201
    Width = 447
    Height = 117
    Align = alTop
    TabOrder = 3
  end
  object Button3: TButton
    Left = 8
    Top = 370
    Width = 75
    Height = 25
    Caption = 'Consultar'
    TabOrder = 4
    OnClick = Button3Click
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 81
    Width = 447
    Height = 120
    Align = alTop
    DataSource = UniDataSource1
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object Button4: TButton
    Left = 89
    Top = 370
    Width = 75
    Height = 25
    Caption = 'Inserir SQL'
    TabOrder = 6
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 170
    Top = 370
    Width = 75
    Height = 25
    Caption = 'Inserir CMD'
    Enabled = False
    TabOrder = 7
    OnClick = Button5Click
  end
  object UniConnection1: TUniConnection
    ProviderName = 'MongoDB'
    Port = 27017
    SpecificOptions.Strings = (
      'MongoDB.SQLEngine=True')
    Server = '192.168.1.5'
    Left = 256
    Top = 8
  end
  object MongoDBUniProvider1: TMongoDBUniProvider
    Left = 256
    Top = 80
  end
  object UniQuery1: TUniQuery
    Connection = UniConnection1
    Left = 256
    Top = 144
  end
  object UniDataSource1: TUniDataSource
    DataSet = UniQuery1
    Left = 256
    Top = 216
  end
  object QueryInsert: TUniQuery
    Connection = UniConnection1
    Left = 256
    Top = 272
  end
end
