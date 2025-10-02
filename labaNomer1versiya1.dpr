program labaNomer1versiya1;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils;
var a, b, h, ya, yb, sya, syb, null, eps : real;

begin
  //ввод переменных
  Write('Введите a: ');
  Readln(a);
  Write('Введите b: ');
  Readln(b);
  Write('Введите h: ');
  Readln(h);
  //начало заполнения значений
  Writeln('    Значения х    Значения y');
  //значения функции
  null := 0;
  eps := 1e-10;
  ya := ((Exp(ln(a) / 5)) + Sin(Pi * a / 1.7)) / (Sqrt(Cos(a) + 1) * Exp(a));
  yb := ((Exp(ln(b) / 5)) + Sin(Pi * b / 1.7)) / (Sqrt(Cos(b) + 1) * Exp(b));
  sya := ((-1 * Exp(ln(abs(a)) / 5))  + Sin(Pi * a / 1.7)) / (Sqrt(Cos(a) + 1) * Exp(a));
  syb := ((-1 * Exp(ln(abs(b)) / 5))  + Sin(Pi * b / 1.7)) / (Sqrt(Cos(b) + 1) * Exp(b));
  //условия не вошедшие в циклы
  if (h = 0) or (a = b) or ((a < b) and (h < 0)) or ((a > b) and (h > 0)) then begin
    if (Cos(a) = -1) then writeln(a:12:3, '     Не существует')
    else begin
      if (a > 0) then writeln(a:12:3, '    ', ya:12:4)
      else if (a = null) then writeln(null:12:3, '    ', null:12:4)
      else writeln(a:12:3, '    ', sya:12:4);
    end;
    if (Cos(b) = -1) then writeln(b:12:3, '    Не существует')
    else begin
      if (b > 0) then writeln(b:12:3, '    ', yb:12:4)
      else if (b = null) then writeln(null:12:3, '    ', null:12:4)
      else writeln(b:12:3, '    ', syb:12:4);
    end;
  end
  //цикл если a < b
  else if (a < b) then begin
    while (a <= b) do begin
      if (Cos(a) = -1) then begin
        writeln(a:12:3, '    Не существует');
        a := a + h;
      end
      else begin
        if (a > 0) then begin
          ya := ((Exp(ln(a) / 5)) + Sin(Pi * a / 1.7)) / (Sqrt(Cos(a) + 1) * Exp(a));
          writeln(a:12:3, '    ', ya:12:4);
          a := a + h;
        end
        else if (abs(a) < eps) then begin
          writeln(null:12:3, '    ', null:12:4);
          a := a + h;
        end
        else begin
          sya := ((-1 * Exp(ln(abs(a)) / 5))  + Sin(Pi * a / 1.7)) / (Sqrt(Cos(a) + 1) * Exp(a));
          writeln(a:12:3, '    ', sya:12:4);
          a := a + h;
        end;
      end;
    end;
    //если шаг перескочил b
    if (a - b < h - h / 10000) then begin
      if (Cos(b) = -1) then writeln(b:12:3, '    Не существует')
      else begin
        if (b > 0) then writeln(b:12:3, '    ', yb:12:4)
        else if (abs(b) < eps) then writeln(null:12:3, '    ', null:12:4)
        else writeln(b:12:3, '    ', syb:12:4);
      end;
    end;
  end
  //цикл если a > b
  else if (a > b) then begin
    while (a >= b) do begin
      if (Cos(a) = -1) then begin
        writeln(a:12:3, '    Не существует');
        a := a + h;
      end
      else begin
        if (a > 0) then begin
          ya := ((Exp(ln(a) / 5)) + Sin(Pi * a / 1.7)) / (Sqrt(Cos(a) + 1) * Exp(a));
          writeln(a:12:3, '    ', ya:12:4);
          a := a + h;
        end
        else if (abs(a) < eps) then begin
          writeln(null:12:3, '    ', null:12:4);
          a := a + h;
        end
        else begin
          sya := ((-1 * Exp(ln(abs(a)) / 5))  + Sin(Pi * a / 1.7)) / (Sqrt(Cos(a) + 1) * Exp(a));
          writeln(a:12:3, '    ', sya:12:4);
          a := a + h;
        end;
      end;
    end;
    //если шаг перескочил b
    if (a - b > h - h / 10000) then begin
      if (Cos(b) = -1) then writeln(b:12:3, '    Не существует')
      else begin
        if (b > 0) then writeln(b:12:3, '    ', yb:12:4)
        else if (abs(b) < eps) then writeln(null:12:3, '    ', null:12:4)
        else writeln(b:12:3, '    ', syb:12:4);
      end;
    end;
  end;
  Readln
end.
