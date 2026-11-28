unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Edit1: TEdit;
    Edit3: TEdit;
    MainMenu1: TMainMenu;
    EXAMENZ4SZ1251: TMenuItem;
    EXAMENZ4SZ1252: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    procedure EXAMENZ4SZ1252Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
// EJERCICIO 1


function EJERCICIO1(n: Integer): Integer;
var
  d, sp, si: Integer;
begin
  sp := 0;
  si := 0;

  while n > 0 do
  begin
    d := n mod 10;

    if d mod 2 = 0 then
      sp := sp + d
    else
      si := si + d;

    n := n div 10;
  end;

  Result := sp - si;
end;


procedure TForm1.EXAMENZ4SZ1252Click(Sender: TObject);
begin



    Edit3.Text := IntToStr(EJERCICIO1(StrToInt(Edit1.Text)));

end;











// EJERCICIO 2

function EJERCICIO2(n: Integer): String;
var
  c, b, i, t1, t2, t3: Integer;
begin
  c := 0;
  b := 1;
  t1 := 0;
  t2 := 0;
  t3 := 0;

  while (c < n) do
  begin
    i := 1;
    while (i <= b) and (c < n) do
    begin
      t1 := t2;
      t2 := t3;
      t3 := i;

      c := c + 1;
      i := i + 1;
    end;
    b := b + 1;
  end;

  Result := IntToStr(t1) + ',' + IntToStr(t2) + ',' + IntToStr(t3);
end;


procedure TForm1.N21Click(Sender: TObject);
begin


   Edit3.Text := EJERCICIO2(StrToInt(Edit1.Text));
end;










// EJERCICIO 3

function EJERCICIO3(x: String): String;
var
  i: Integer;
  c: String;
begin
  c := '';

  for i := 1 to Length(x) do
    if ((x[i] >= 'a') and (x[i] <= 'z')) or
       ((x[i] >= 'A') and (x[i] <= 'Z')) or
       (x[i] = ' ') then
      c := c + x[i];

  Result := c;
end;

procedure TForm1.N22Click(Sender: TObject);
begin


   Edit3.Text := EJERCICIO3(Edit1.Text);
end;









end.
