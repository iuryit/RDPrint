unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Datasnap.Provider, Datasnap.DBClient, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.StdCtrls, RDprint;

type
  TForm1 = class(TForm)
    FDConnection1: TFDConnection;
    FDQuery1: TFDQuery;
    DataSource1: TDataSource;
    ClientDataSet1: TClientDataSet;
    DataSetProvider1: TDataSetProvider;
    DBGrid1: TDBGrid;
    Button1: TButton;
    ClientDataSet1ID: TIntegerField;
    ClientDataSet1NOME: TStringField;
    ClientDataSet1DESCRICAO: TStringField;
    RDprintTeste2: TRDprint;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public     
    RDprintTeste: TRDprint;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
 var 
  linha : integer;
begin
  RDprintTeste := TRDprint.Create(nil);
  RDprintTeste.Acentuacao := Transliterate;
  RDprintTeste.Impressora := Epson;
  RDprintTeste.MostrarProgresso := True;
  RDprintTeste.ReduzParaCaber := True;  
  RDprintTeste.TamanhoQteLinhas      := ClientDataSet1.RecordCount+10;
  RDprintTeste.TamanhoQteColunas     := 135;
  RDprintTeste.FonteTamanhoPadrao    := S15cpp;
  RDprintTeste.OpcoesPreview.Preview := True;
  
  try
    RDprintTeste.Abrir;
    ClientDataSet1.First;
    linha := 1;                         
    // Titulo                                               
    RDprintTeste.Imp(linha,001,'---------------------------------------------------------------------------------------------------------------------------------------');
    inc(linha);                                                                                                                                              
    RDprintTeste.ImpF(linha,055,'Relatorio de Atendentes',[negrito]);
    inc(linha);                                                                                                                                              
    RDprintTeste.Imp(linha,001,'---------------------------------------------------------------------------------------------------------------------------------------');  
    inc(linha); 
    // SubTitulos
    RDprintTeste.ImpF(linha,002,'Id',[negrito]);
    RDprintTeste.ImpF(linha,009,'Nome',[negrito]);
    RDprintTeste.ImpF(linha,040,'Setor',[negrito]);                                                                                                                                    
    inc(linha);      
    RDprintTeste.Imp(linha,002,'---');
    RDprintTeste.Imp(linha,009,'-----');
    RDprintTeste.Imp(linha,040,'------');   
    while not ClientDataSet1.Eof do
    begin      
      inc(linha);                                                                          
      RDprintTeste.Imp(linha,002,FormatFloat('000',ClientDataSet1.FieldByName('ID').AsInteger));
      RDprintTeste.Imp(linha,009,ClientDataSet1.FieldByName('NOME').AsString);
      RDprintTeste.Imp(linha,040,ClientDataSet1.FieldByName('DESCRICAO').AsString);

      ClientDataSet1.Next;
    end;      
    inc(linha);         
    RDprintTeste.Imp(linha,001,'---------------------------------------------------------------------------------------------------------------------------------------');  
    RDprintTeste.gerarPDF('E:\Iury\temp\Atendentes.pdf');
  finally
    RDprintTeste.Fechar
  end;
end;

end.
