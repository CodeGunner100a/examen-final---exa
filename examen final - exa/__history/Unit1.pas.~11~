unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    MainMenu1: TMainMenu;
    EXAMENZ4SZ1251: TMenuItem;
    EXAMENZ4SZ1252: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N41: TMenuItem;
    procedure EXAMENZ4SZ1252Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N41Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
// EJERCICIO 1-------------------------------------------------------------------

function EsPrimo(d: integer): boolean;
begin
  EsPrimo := (d = 2) or (d = 3) or (d = 5) or (d = 7);
end;

function Invertir(n: integer): integer;
var
  r, dig: integer;
begin
  r := 0;
  while n > 0 do
  begin
    dig := n mod 10;
    r := r * 10 + dig;
    n := n div 10;
  end;
  Invertir := r;
end;

function Ejercicio1(a, b: integer): integer;
var
  r, dig: integer;
begin
  r := 0;
  a := Invertir(a);
  b := Invertir(b);

  while (a > 0) do
  begin
    if a > 0 then
    begin
      dig := a mod 10;
      if EsPrimo(dig) then
      begin
        r := r * 10 + dig;

      end;

      a := a div 10;
    end;

  end;
  while (b > 0) do
  begin

    if b > 0 then
    begin
      dig := b mod 10;
      if EsPrimo(dig) then
      begin
        r := r * 10 + dig;

      end;

      b := b div 10;
    end;
  end;

  Result := r;
end;

procedure TForm1.EXAMENZ4SZ1252Click(Sender: TObject);
begin

  // Llamada
  Edit3.Text := IntToStr(Ejercicio1(StrToInt(Edit1.Text),
    StrToInt(Edit2.Text)));

end;

// EJERCICIO 2-------------------------------------------------------------------

function ejercicio2(n: integer): String;
var
  a, b, t, i: integer;
  r: String;
begin
  a := 1;
  b := 0;
  r := '';
  for i := 1 to n do
  begin
    t := a + b; // 1+0 = 1
    a := b;
    b := t;
    r := IntToStr(t) + ',' + r;
  end;
  Result := r;
end;

procedure TForm1.N21Click(Sender: TObject);
begin
  // Llamada
  Edit3.Text := (ejercicio2(StrToInt(Edit1.Text)));
end;

// EJERCICIO 3-------------------------------------------------------------------

function EsV(ch: Char): boolean;
begin
  Result := (ch = 'a') or (ch = 'e') or (ch = 'i') or (ch = 'o') or (ch = 'u')
    or (ch = 'A') or (ch = 'E') or (ch = 'I') or (ch = 'O') or (ch = 'U') or
    (ch = 'á') or (ch = 'é') or (ch = 'í') or (ch = 'ó') or (ch = 'ú') or
    (ch = 'Á') or (ch = 'É') or (ch = 'Í') or (ch = 'Ó') or (ch = 'Ú');
end;

function CVoc(s: string): integer;
var
  k: integer;
begin
  Result := 0;
  k := 1;
  while k <= Length(s) do
  begin
    if EsV(s[k]) then
      Result := Result + 1;
    k := k + 1;
  end;
end;

function ejercicio3(s: string): integer;
var
  i, t: integer;
  P: string;
  x: Char;
begin
  s := s + ' ';
  P := '';
  t := 0;
  i := 1;
  while i <= Length(s) do
  begin
    x := s[i];
    if x <> ' ' then
      P := P + x
    else if P <> '' then
    begin
      if CVoc(P) < 3 then
        t := t + 1;
      P := '';
    end;
    i := i + 1;
  end;
  Result := t;
end;

procedure TForm1.N22Click(Sender: TObject);
begin
  // Llamada
  Edit3.Text := IntToStr(ejercicio3(Edit1.Text));
end;

// EJERCICIO 4-------------------------------------------------------------------

procedure TForm1.N41Click(Sender: TObject);
begin
  // 4
end;

end.
