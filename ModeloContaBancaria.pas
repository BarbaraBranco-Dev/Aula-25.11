unit ModeloContaBancaria;


interface
uses
  system.SysUtils;

Type
  TContaBancaria = class (Tobject)

 private
  FNumero: String;
  FTitular: String;
  FSaldo: Double;

 public
  procedure Sacar (AValor: Double);
  procedure Depositar (AValor: Double);
  function ExibirSaldo: Double;
  property Numero: String read FNumero write FNumero;
  property Titular: String read FTitular write FTitular;
  property Saldo: Double read FSaldo;

 end;


implementation

{ TContaBancaria }

procedure TContaBancaria.Depositar(AValor: Double);
begin
  FSaldo:= FSaldo + AValor;
end;

function TContaBancaria.ExibirSaldo: Double;
begin
  result:= FSaldo;
end;

procedure TContaBancaria.Sacar(AValor: Double);
begin
  if AValor > FSaldo then
    raise Exception.Create('Não foi possível realizar o saque, pois saldo insuficiente');
  if AValor < 0 then
    raise Exception.Create('O valor não pode ser negativo!');

  FSaldo:= FSaldo - AValor


end;

end.
