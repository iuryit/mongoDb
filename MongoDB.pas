unit MongoDB;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MongoDB,
  FireDAC.Phys.MongoDBDef, System.Rtti, System.JSON.Types, System.JSON.Readers,
  System.JSON.BSON, System.JSON.Builders, FireDAC.Phys.MongoDBWrapper,
  FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client, Vcl.ExtCtrls, Vcl.StdCtrls,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Phys.MongoDBDataSet, Vcl.Grids, Vcl.DBGrids, DBAccess, Uni,
  UniProvider, MongoDBUniProvider, MemDS;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Button2: TButton;
    Memo1: TMemo;
    Button3: TButton;
    DBGrid1: TDBGrid;
    UniConnection1: TUniConnection;
    MongoDBUniProvider1: TMongoDBUniProvider;
    UniQuery1: TUniQuery;
    UniDataSource1: TUniDataSource;
    QueryInsert: TUniQuery;
    Button4: TButton;
    Button5: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  try
      Memo1.Lines.Add('1');
    if Assigned(UniQuery1) and UniQuery1.Active then
      UniQuery1.Close;
      Memo1.Lines.Add('2');
    UniQuery1.SQL.Clear;
      Memo1.Lines.Add('3');

    if Assigned(QueryInsert) and QueryInsert.Active then
      QueryInsert.Close;
      Memo1.Lines.Add('4');
    QueryInsert.SQL.Clear;
      Memo1.Lines.Add('5');

    if UniConnection1.Connected then
    begin
      Memo1.Lines.Add('6');
      UniConnection1.Connected := False;
    end
    else
      Memo1.Lines.Add('7');

    Memo1.Lines.Add('8');
    UniConnection1.Database := 'dfe';
    Memo1.Lines.Add('9');
    uniConnection1.Connected := True;
    Memo1.Lines.Add('10');

    Panel1.Caption := 'Conexão efetuada com sucesso';
  except
    try
      UniConnection1.Connected := False;
      Panel1.Caption := 'Conexão efetuada com sucesso';
    except
      on E: Exception do
      begin

        UniConnection1.Connected := False;
        Panel1.Caption := 'Erro ao conectar ao banco de dados';
        Memo1.Lines.Add(Format('%s - Erro: %s', [DateTimeToStr(Now), E.Message]));
      end;
    end;
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if Assigned(UniQuery1) and UniQuery1.Active then
    UniQuery1.Close;
  UniQuery1.SQL.Clear;
  if Assigned(QueryInsert) and QueryInsert.Active then
    QueryInsert.Close;
  QueryInsert.SQL.Clear;
  UniConnection1.Connected := false;
  Panel1.Caption := 'Efetuado desconexão do MongoDB';
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  UniQuery1.cLOSE;
  UniQuery1.SQL.Text := 'SELECT * FROM parametro where nome = :NomeParametro';
  UniQuery1.ParamByName('NomeParametro').AsString := 'CNPJ';
  UniQuery1.Open;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  // Insert
  QueryInsert.SQL.Text := 'INSERT INTO clientes (Nome, Idade, Cidade, Documento) ' +
                        'VALUES (''Ornei'', 57, ''Três Pontas'', ''525.528.806-80'');';
  QueryInsert.Execute;

  // Update
  // QueryInsert.SQL.Text := 'UPDATE clientes set Nome = ''Ornei Pereira'' WHERE Documento = ''525.528.806-80'';';
  // QueryInsert.Execute;

  // delete
  // QueryInsert.SQL.Text := 'DELETE FROM clientes WHERE Documento = ''525.528.806-80'';';
  // QueryInsert.Execute;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  // Insert
  QueryInsert.SQL.Text := '{"insert":"Clientes", "documents":[{ '+Memo1.LINES.TEXT+'}]}';
  Memo1.LINES.ADD(QueryInsert.SQL.Text);
  QueryInsert.Execute;
//       {"insert":"employee", "documents":[{ "_id":1,"name":"Jordan Sanders", "position":"Manager", "department_id":1           }]}
//       {"insert":"clientes", "documents":[{ "Nome": "Gabriel","Idade": 20,"Cidade": "Três Pontas","Documento": "305.458.706-70"}]}
  // EX: {"insert":"clientes", "documents":[{ "Nome": "Natali" ,"Idade": 34,"Cidade": "Três Pontas","Documento": "305.458.806-70"

  // Update
  // QueryInsert.SQL.Text := '{"update":"clientes", "updates":[{'+Memo1.TEXT+'}]}';
  // QueryInsert.Execute;
  // EX: "q":{"name":"Jordan Sanders"},"u":{"$set":{"position":"Senior Manager"}}

  // delete
  // QueryInsert.SQL.Text := '{"delete":"clientes", "deletes":[{'+Memo1.TEXT+'}]}';
  // QueryInsert.Execute;
  // EX:"q":{"name":"Jordan Sanders"}

end;

end.
