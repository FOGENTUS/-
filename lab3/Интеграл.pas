program integral;
uses System,Crt;
function funkcia(x:double):double;
begin
  funkcia:=x*x*x+(-2)*x*x+2*x+17
end;
function koren(): double;
var
  l,r,m:double;
begin
  l :=-3;
  r :=0;
  while (r-l)>0.000001 do
  begin
    m :=(l+r)/2;
    if funkcia(l)*funkcia(m) <= 0 then
      r:=m
    else
      l:=m;
  end;
  
  koren := (l+r) / 2;
end;

procedure set_ab(var a,b:double);
var f:integer;
begin
  f:=0;
  while f=0 do
    begin 
    write('Введите a:');
    readln(a);
    write('Введите b:');
    readln(b);
    if a>=b then
      begin
      writeln('a должно быть меньше b');
      writeln('Нажмите любую клавишу для продолжения...');
      Console.ReadKey;
      end
    else
      f:=1;
    ClrScr;
    end;
end;
procedure set_n(var n:integer);
var f:integer;
    n1:double;
begin
  f:=0;
  while f=0 do
    begin
    write('Введите n:');
    readln(n1);
    if (n1<=0) or not(frac(n1)=0) then
      begin
      writeln('n-натуральное число, которое должно быть больше нуля');
      writeln('Нажмите любую клавишу для продолжения...');
      Console.ReadKey;
      end
    else
      begin
      f:=1;
      n:=Round(n1);
      end;
    ClrScr;
    end;
end;


function numbermetod(a,b:double;n:integer):double;
var h,s,integ,x,k:double;
    i,f:integer;
begin
  k:=koren();
  f:=0;
  s:=0;
  if a<k then
    begin
    if b<=k then
      f:=1
    else
      a:=k;
    end;
  h:=(b-a)/n;
  if f=0 then
    begin
    for i:=0 to n-1 do
      begin
        x:=a+i*h;
        s+=funkcia(x);
      end;
    integ:=h*s;
    end
  else
    integ:=0;
  numbermetod:=integ;
end;

function correctanswer(a,b:double):double;
  var f:integer;
  k,vb,va:double;
  begin
  f:=0;
  k:=koren();
  if a<k then
    begin
    if b<=k then
      f:=1
    else
      a:=k;
    end;
    if f=0 then
      begin
      vb:= (1/4)*b*b*b*b-(2/3)*b*b*b+b*b+17*b;
      va:= ((1/4)*a*a*a*a-(2/3)*a*a*a+a*a+17*a);
      correctanswer:=vb - va;
      end
    else correctanswer:=0;
  end;
  
const text:array[0..6] of string=(
'1.Ввести пределы интегрирования(a,b)',
'2.Ввод шага интегрирования(n)',
'3.Вывести информацию о функции',
'4.Вычисление площади методом левых прямоугольников',
'5.Расчёт точного значения',
'6.Оценка абсолютной и относительной погрешности',
'7.Выйти');
var h,a,integ,integ_correct,b:double;
    k:ConsoleKeyInfo;
    n,i,vibor,f1,f2,f4,f5:integer;
begin
  f1:=0;
  f2:=0;
  f4:=0;
  f5:=0;  
  vibor:=0;
  repeat
    gotoxy(1, 1);
    writeln('Меню');
    for i:=0 to 6 do
    begin
      gotoxy(1, i+2);
      if vibor=i then
      begin
        TextBackground(White);
        TextColor(Black);
      end;
      writeln(Text[i]);
      TextBackground(Black);
      TextColor(White);
    end;
    k:=Console.ReadKey(true);
    if k.key=ConsoleKey.Enter then
    begin
      case vibor of
        0:begin
          ClrScr;
          set_ab(a,b);
          f1:=1;
          f4:=0;
          f5:=0;
          end;
        1:begin
          ClrScr;
          set_n(n);
          f2:=1;
          f4:=0;
          end;
        2:begin
          ClrScr;
          writeln('Функция:x^3+(-2)x^2+2x+17');
          writeln('Текущие параметры:');
          if f1 = 1 then
          write('a = ',a,', b = ',b)
          else
          write('a = не задано, b = не задано');
          if f2 = 1 then
          writeln(', n = ',n)
          else
          writeln(', n = не задано');
          writeln('Нажмите любую клавишу для продолжения...');
          Console.ReadKey;
          ClrScr;
          end;
        3:begin
          ClrScr;
          if (f1=1) and (f2=1) then
            begin
            write('Результат:');
            integ:=numbermetod(a,b,n);
            writeln(integ);
            f4:=1;
            end
          else
            writeln('Сначала выполните пункты 1 и 2');
           writeln('Нажмите любую клавишу для продолжения...');
           Console.ReadKey;
           ClrScr;
          end;
        4:begin
          ClrScr;
          if f1=1 then
            begin
            write('Результат:');
            integ_correct:=correctanswer(a,b);
            writeln(integ_correct);
            f5:=1;
            end
          else
            writeln('Сначала выполните пункт 1');  
          writeln('Нажмите любую клавишу для продолжения...');
          Console.ReadKey;
          ClrScr
          end;
        5:begin
          ClrScr;
          if (f4=1) and (f5=1) then
            begin
          write('Абсолютная погрешность:');
          h:=integ_correct-integ;
          writeln(h);
          write('Относительная погрешность:');
          writeln((h/integ_correct)*100,'%');
            end
          else
              writeln('Сначала выполните пункты 4 и 5');
          writeln('Нажмите любую клавишу для продолжения...');
          Console.ReadKey;
          ClrScr
          end;
        6:begin
          exit
          end;
        end;
      end
      else if k.key=ConsoleKey.UpArrow then
        vibor:=(vibor+6) mod 7
      else if k.key=ConsoleKey.DownArrow then
        vibor:=(vibor+1) mod 7;
      until vibor=7;
end.
