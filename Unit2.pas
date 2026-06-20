unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, VCLTee.Series,
  VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, Vcl.StdCtrls, dspinterface, math,
  Vcl.ComCtrls;

type
arraybaru = array [-1000..99999] of extended;

  TForm2 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Edit1: TEdit;
    ListBox1: TListBox;
    Button3: TButton;
    Label2: TLabel;
    Edit2: TEdit;
    OpenDialog1: TOpenDialog;
    Chart3: TChart;
    Series7: TLineSeries;
    Chart2: TChart;
    Series2: TLineSeries;
    Series3: TLineSeries;
    Series4: TLineSeries;
    Series5: TLineSeries;
    Series6: TLineSeries;
    Chart1: TChart;
    Series1: TLineSeries;
    Series8: TPointSeries;
    Chart4: TChart;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    Series10: TLineSeries;
    Series11: TLineSeries;
    ScrollBar1: TScrollBar;
    ScrollBar2: TScrollBar;
    Chart5: TChart;
    Series12: TLineSeries;
    Chart6: TChart;
    Chart7: TChart;
    Series14: TLineSeries;
    Button4: TButton;
    SaveDialog1: TSaveDialog;
    Series9: TPointSeries;
    Label3: TLabel;
    Label4: TLabel;
    zero: TLineSeries;
    LabeledEdit1: TLabeledEdit;
    Series13: TLineSeries;
    ListBox2: TListBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    TabSheet3: TTabSheet;
    Chart8: TChart;
    ScrollBar3: TScrollBar;
    ScrollBar4: TScrollBar;
    Series15: TLineSeries;
    Series16: TLineSeries;
    Chart9: TChart;
    Chart10: TChart;
    Series17: TLineSeries;
    Button5: TButton;
    Series18: TBarSeries;
    Series19: TLineSeries;
    Label5: TLabel;
    Label6: TLabel;
    ListBox3: TListBox;
    Series20: TLineSeries;
    Series21: TLineSeries;
    Series22: TLineSeries;
    Button6: TButton;
    Label7: TLabel;
    Label8: TLabel;
    Series23: TPointSeries;
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure dataecg(nm_file:string);
    procedure datafantasia(nm_file:string);
    procedure filterecg(x: arraybaru);
    procedure FormCreate(Sender: TObject);
    procedure pole(rr: extended; tetaa: extended);
    procedure LPF(rr: extended; tetaa: extended; x: arraybaru);
    procedure hpf(rr: extended; tetaa: extended);
    procedure bsf(rr: extended; tetaa: extended);
    procedure bpf(rr: extended; tetaa: extended);
    procedure ScrollBar1Change(Sender: TObject);
    procedure ScrollBar2Change(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure window;
    procedure prosesdft;
    procedure ScrollBar4Change(Sender: TObject);
    procedure ScrollBar3Change(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure delay(lama:longint);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  filename, filename3: textfile;
  t, t3, fsecg, max, bpm: extended;
  sampleecg, xecg, outlpf, outhpf, outddt, outsqr, th, outp, outfil: arraybaru;
  xfantasia1, xfantasia1new, xecglama, samplefantasia, yforward: arraybaru;
  y11, y22, ybackward: vektor;
  sl, sl3: tstringlist;
  jmldataecg, i, j, n, k, ordemav, tt, jum, sc, sc2, sh, sh2: integer;

  //POLE ZERO
  xp, yp, xp1, yp1, xp11, yp11, teta, r, xx, teta1, r1: extended;
  fcut: extended;
  y0, num, denum, magnitude: arraybaru; //lpf
  y1, num1, denum1, magnitude1: arraybaru;  //hpf
  y2, num2, denum2, magnitude2: arraybaru;  //bsf
  y3, num3, denum3, magnitude3: arraybaru;  //bpf

  wham: vektor;
  hasildft: matrik;
  wham11, wham1: arraybaru;
  bpm1, bpm2, bpmfix, jarakr: arraybaru;
  lp, ln, thr: arraybaru;

implementation

{$R *.dfm}


procedure TForm2.Button1Click(Sender: TObject);
begin
series1.Clear;
series12.Clear;
series8.Clear;
series15.Clear;
jmldataecg:= 0;
fsecg:= 0;
for i := 0 to 5000 do
  begin
    xecg[i]:= 0;
  end;
if checkbox2.Checked= false then
  begin
   if opendialog1.Execute then
      begin
      dataecg(opendialog1.FileName);
        for i:= 0 to (jmldataecg-1) do begin
          series1.AddXY(i,xecg[i]);
          series12.AddXY(i, xecg[i]);
          series15.AddXY(i, xecg[i]);
        end;
      series1.Title:= 'ECG';
      end;
  end;
if checkbox2.Checked = true then
  begin
    if opendialog1.Execute then
        begin
        datafantasia(opendialog1.FileName);
          for i:= 0 to (jmldataecg-1) do begin
            series1.AddXY(i,(xecg[i]));
            series12.AddXY(i,(xecg[i]));
            series15.AddXY(i, xecg[i]);
          end;
          end;
      series1.Title:= 'ECG';
  end;

  end;

procedure TForm2.Button2Click(Sender: TObject);
begin
   filterecg(xecg);
end;

procedure TForm2.Button3Click(Sender: TObject);
var
rrinterval, rrintervalnew, temp, bpm22, bpm: extended;
begin
edit1.Clear;
edit2.Clear;
listbox3.Clear;
bpm:= 0;
bpm22:= 0;

   for i:=0 to 10000 do begin
    bpm1[i]:=0;
    bpm2[i]:=0;
    bpmfix[i]:=0;
   end;

   k:= 1;
   for i := 0 to jmldataecg-1 do
   begin
     if (outp[i]=1) and (outp[i+1]=0) then
     begin
       bpm1[k]:= i+1;
       for j := i+1 to jmldataecg-1 do
       begin
         if (outp[j]= 1) and (outp[j+1]=0) then
         begin
           bpm2[k]:= j;
           inc(k);
           break;
         end;
       end;
     end;
   end;

   listbox3.Items.Add('----R to R----');
   bpm:= 0;
   rrinterval:= 0;
   for i := 1 to k do
   begin
     //jarakr[i]:= (bpm2[i]-bpm1[i])/fsecg;
     bpmfix[i]:= 60/((bpm2[i]-bpm1[i])/fsecg);
    // rrinterval:= rrinterval + jarakr[i];
     listbox3.Items.Add('RtoR['+inttostr(i)+']= '+floattostr(bpmfix[i]));
     bpm:=(bpm + bpmfix[i]);
   end;

   if k>1 then bpm:=bpm/(k);
   bpm22:= 60/(jmldataecg/fsecg)*(k-1);
   edit2.Text:= floattostr(round(bpm22));
   edit1.Text:= inttostr(k-1);
end;


procedure TForm2.Button5Click(Sender: TObject);
begin
  prosesdft;
end;

procedure TForm2.delay(lama:longint);
var ref:longint;
begin
  ref:=gettickcount;
  repeat application.processmessages;
  until ((gettickcount-ref)>=lama);
end;

procedure TForm2.Button6Click(Sender: TObject);
var
temp, rpeak: extended;
begin
series1.Clear;
series2.Clear;
series3.Clear;
series4.Clear;
series5.Clear;
series6.Clear;
series7.Clear;
series8.Clear;
series20.Clear;
series21.Clear;
series22.Clear;
listbox1.Clear;
edit1.Clear;
edit2.Clear;
listbox3.Clear;
  for i := 0 to 5000 do
  begin
  outlpf[i]:= 0;
  outhpf[i]:= 0;
  outsqr[i]:= 0;
  outddt[i]:= 0;
  y11[i]:= 0;
  y22[i]:= 0;
  yforward[i]:= 0;
  ybackward[i]:= 0;
  outp[i]:= 0;
  end;

  for i := 0 downto -5000 do
  begin
  outlpf[i]:= 0;
  outhpf[i]:= 0;
  outsqr[i]:= 0;
  outddt[i]:= 0;
  y11[i]:= 0;
  y22[i]:= 0;
  yforward[i]:= 0;
  ybackward[i]:= 0;
  outp[i]:= 0;
  end;
   series1.Title:= 'ECG';
   series8.Title:= 'R Peak';
   series2.Title:= 'LPF';
   series3.Title:= 'HPF';
   series4.Title:= 'Derivative';
   series5.Title:= 'Squaring';
   series6.Title:= 'Filtered ECG';
   series20.Title:= 'Threshold';
   series21.Title:= 'LP';
   series22.Title:= 'LN';
   listbox1.Items.Add('  Threshold  ');
   listbox3.Items.Add('----R R Interval----');
   if button6.Caption='Online' then begin
    button6.Caption:='Stop';
    i:= 0;
    k:= 0;
    repeat
     label8.Caption:= inttostr(i);
     series1.AddXY(i, xecg[i]);
     outlpf[i]:= (2*outlpf[i-1])-outlpf[i-2]+ xecg[i]-(2*xecg[i-6])+ xecg[i-12];
     series2.AddXY(i, outlpf[i]);
     outhpf[i]:= outhpf[i-1]-(outlpf[i]/32)+outlpf[i-16]-outlpf[i-17]+(outlpf[i-32]/32);
     series3.AddXY(i, outhpf[i]);
     outfil:=outhpf;
     outddt[i]:= ((2*outfil[i]) + outfil[i-1]- outfil[i-3]-(2*outfil[i-4]))/8;
     series4.AddXY(i, outddt[i]);
     outsqr[i]:= sqr(outddt[i]);
     series5.AddXY(i, outsqr[i]);
     ordemav:=32;
     temp:= 0;
     j:= 0;
       repeat
          temp:= temp + outsqr[i-j];
          inc(j)
       until (j= ordemav-1);
     ybackward[i]:= (1/ordemav)*temp;
     temp:= 0;
     j:= 0;
       repeat
         temp:= temp +ybackward[i+j];
         inc(j);
       until (j= ordemav-1);
     yforward[i]:= (1/ordemav)*temp;
     series6.AddXY(i, yforward[i]);
     max:= yforward[0];
     if yforward[i]>= max then max:= yforward[i];


      lp[i]:= 0.98*lp[i-1]+(1-0.98)*max;
      series21.AddXY(i, lp[i]);
      ln[i]:= 0.98*ln[i-1]+(1-0.98)*0.015;
      series22.AddXY(i, ln[i]);
      thr[i]:= ln[i] + (0.4*(lp[i]-ln[i]));
      series20.AddXY(i, thr[i]);
      listbox1.Items.Add('th['+inttostr(i)+']='+floattostr(thr[i]));

      if yforward[i]> thr[i] then
      begin
      outp[i]:= 1;
      inc(k);
      end
      else outp[i]:= 0;
      series7.AddXY(i,outp[i]);
      rpeak:= maxvalue(xecg);
      k:= 0;
      if xecg[i]>= rpeak/1.5 then
      series8.AddXY(i,xecg[i]);
      if (i>70) and (outp[i]=1) and (outp[i-1]=0) then begin
          bpm1[k]:=i;
          inc(k);
          j:=i-1;
          repeat
            if (outp[j]=1) and (outp[j-1]=0) then begin
              bpm2[k]:=j;
            end;
            j:=j-1;
          until (j=i-350);
      end;
       j:=0;
      if (i>200) then begin         //200 biar ketemu 2 peak dulu
          bpmfix[j]:=60/((bpm1[j]-bpm2[j+1])/fsecg);
          listbox3.items.Add('RtoR['+inttostr(j)+']= '+floattostr(bpmfix[j]));
          bpm:=bpmfix[j];
          inc(j);
      end;
      edit2.Text:= floattostr(round(bpm));
      //edit1.Text:= inttostr(j-1);
      i:=i+1;
      delay(5);
    until (button6.Caption='Online') or (i=jmldataecg-1);
   end

    else if button6.Caption='Stop' then begin
    button6.Caption:='Online';
   end;
end;

procedure Tform2.dataecg(nm_file:string);          //DATA INPUT ECG ONLY PROCEDURE
var
  buang1: string;
  buang2: string;
  i: integer;
begin
  sl:= tstringlist.Create;
  i:=0;
  assignfile(filename,nm_file);
  reset(filename);
  readln(filename, buang1);
  sl.delimiter:= '(';
  readln(filename, buang2);
  sl.delimitedtext:= buang2;
  t:= (strtofloat(sl[1]));
  while not eof(filename) do
  begin
    readln(filename,sampleecg[i], xecg[i]);
    inc(i);
  end;
  jmldataecg:= i;
  fsecg:= 1/t;
end;

procedure Tform2.datafantasia(nm_file:string);    //DATA INPUT FANTASIA
var
  buang1, buang2: string;
  i: integer;
begin
  sl3:= tstringlist.Create;
  i:=0;
  assignfile(filename3,nm_file);
  reset(filename3);
  readln(filename3, buang1);
  sl3.delimiter:= '(';
  readln(filename3, buang2);
  sl3.delimitedtext:= buang2;
  t3:= (strtofloat(sl3[1]));
  while not eof(filename3) do
  begin
    readln(filename3,samplefantasia[i],xfantasia1[i], xecglama[i]);
    inc(i);
  end;
  jmldataecg:= i;
  fsecg:= 1/t3;
  for j := 0 to jmldataecg do
    begin
      xecg[j]:= xecglama[j]-8;
    end;
end;

procedure Tform2.filterecg(x: arraybaru);
var
rpeak, rpeak2: extended;
begin
series2.Clear;
series3.Clear;
series4.Clear;
series5.Clear;
series6.Clear;
series7.Clear;
series8.Clear;
series20.Clear;
series21.Clear;
series22.Clear;
series23.Clear;
listbox1.Clear;

for i := 0 to 5000 do
begin
  outlpf[i]:= 0;
  outhpf[i]:= 0;
  outsqr[i]:= 0;
  outddt[i]:= 0;
  y11[i]:= 0;
  y22[i]:= 0;
  yforward[i]:= 0;
  ybackward[i]:= 0;
  outp[i]:= 0;
end;
for i := 0 downto -5000 do
begin
  outlpf[i]:= 0;
  outhpf[i]:= 0;
  outsqr[i]:= 0;
  outddt[i]:= 0;
  y11[i]:= 0;
  y22[i]:= 0;
  yforward[i]:= 0;
  ybackward[i]:= 0;
  outp[i]:= 0;
end;

   for i := 0 to jmldataecg-1 do
   begin
      outlpf[i]:= (2*outlpf[i-1])-outlpf[i-2]+ xecg[i]-(2*x[i-6])+ xecg[i-12];
      series2.AddXY(i, outlpf[i]);
   end;
   for i := 0 to jmldataecg-1 do
   begin
     outhpf[i]:= outhpf[i-1]- (outlpf[i]/32) +outlpf[i-16]-outlpf[i-17]+ (outlpf[i-32]/32);
     series3.AddXY(i, outhpf[i]);
   end;
   for i := 0 to jmldataecg-1 do
   begin
     if checkbox1.Checked= true then
     begin
       if radiobutton1.Checked=true then
       begin
       series2.Clear;
       series3.Clear;
         outfil:= y0;
       end;
       if radiobutton2.Checked=true then
       begin
         series2.Clear;
         series3.Clear;
         outfil:= y1;
       end;
       if radiobutton3.Checked=true then
       begin
         series2.Clear;
         series3.Clear;
         outfil:= y2;
       end;
       if radiobutton4.Checked=true then
       begin
         series2.Clear;
         series3.Clear;
         outfil:= y3;
       end;
     end;
     if checkbox1.Checked=false then
     begin
       outfil:=outhpf;
     end;
     outddt[i]:= ((2*outfil[i]) + outfil[i-1]- outfil[i-3]-(2*outfil[i-4]))/8;
     series4.AddXY(i, outddt[i]);
   end;

    for i :=0 to jmldataecg-1 do
   begin
     outsqr[i]:= sqr(outddt[i]);
     series5.AddXY(i, outsqr[i]);
   end;
   series2.Title:= 'LPF';
   series3.Title:= 'HPF';
   series4.Title:= 'Derivative';
   series5.Title:= 'Squaring';

   ordemav:=32;
   for i := 0 to jmldataecg-1 do
   begin
     for j:= 0 to ordemav-1 do
     begin
       y11[i]:= y11[i] + outsqr[i-j];
     end;
     ybackward[i]:= y11[i]/ordemav;
   end;
   for i := 0 to jmldataecg-1 do
   begin
     for j:= 0 to ordemav-1 do
     begin
       y22[i]:= y22[i] +ybackward[i+j];
     end;
     yforward[i]:= y22[i]/ordemav;
     series6.AddXY(i, yforward[i]);
   end;
   series6.Title:= 'Filtered ECG';

   max:= yforward[0];
   rpeak:= maxvalue(xecg);
   rpeak2:= maxvalue(yforward);

   listbox1.Items.Add('  Threshold  ');

   for i := 0 to jmldataecg-1 do
   begin
     if yforward[i]>= max then max:= yforward[i];
     //th[i]:= thr[i]*max;
     //maxbr[i]:= th[i]/jmldataecg;
   end;

    for i := 0 to jmldataecg-1 do
   begin
      lp[i]:= 0.98*lp[i-1]+(1-0.98)*max;
      series21.AddXY(i, lp[i]);
      ln[i]:= 0.98*ln[i-1]+(1-0.98)*0.015;
      series22.AddXY(i, ln[i]);
      thr[i]:= ln[i] + (0.4*(lp[i]-ln[i]));
      series20.AddXY(i, thr[i]);
      listbox1.Items.Add('th['+inttostr(i)+']='+floattostr(thr[i]));
   end;
   series21.Title:= 'LP';
   series22.Title:= 'LN';
   series20.Title:= 'Threshold';

   for i := 0 to jmldataecg-1 do
   begin
     //th[i]:= 0.5*max;
     if yforward[i]< thr[i] then outp[i]:= 1 else outp[i]:= 0;
     series7.AddXY(i,outp[i]);
   end;


   for i := 0 to jmldataecg-1 do
   begin
      if xecg[i]>= rpeak/1.5 then
      series8.AddXY(i,xecg[i]);
      if (outp[i]=1)and (outp[i-1]=0) then
      begin
        series23.AddXY(i-17, yforward[i-17]);
      end;
   end;

   series8.Title:= 'R peak';
end;

procedure TForm2.FormCreate(Sender: TObject);
var
w: integer;
begin
 for w:=-1000 to 1000 do
   begin
   series9.AddXY(w/1000, abs(sqrt(1- power(w/1000,2))));
   end;

   for w:=1000 downto -1000 do
   begin
   series9.AddXY(w/1000, -abs(sqrt(1- power(w/1000,2))));
   end;
end;

procedure TForm2.ScrollBar1Change(Sender: TObject);
begin
  r:= 0.01*scrollbar1.Position;
  teta:= scrollbar2.Position*pi/180;
  pole(r, teta);
    if radiobutton1.Checked = true then
   begin
   lpf(r, teta, xecg);
   end else
   if radiobutton2.Checked= true then
   begin
   hpf(r, teta);
   end else
   if radiobutton3.Checked= true then
   begin
   bsf(r, teta);
   end else
   if radiobutton4.Checked= true then
   begin
   bpf(r, teta);
   end;
end;


procedure TForm2.ScrollBar2Change(Sender: TObject);
begin
  zero.Clear;
  r:= 0.01*scrollbar1.Position;
  teta:= scrollbar2.Position*pi/180;
  pole(r, teta);
   fcut:=scrollbar2.Position/(360/fsecg);
   labelededit1.Text:= floattostr(fcut);
  if radiobutton3.Checked= true then
  begin
   zero.AddXY(1*cos(scrollbar2.Position*pi/180),-1*sin(scrollbar2.Position*pi/180));
   zero.AddXY(1*cos(scrollbar2.Position*pi/180),1*sin(scrollbar2.Position*pi/180));
  end;
    if radiobutton1.Checked = true then
   begin
   lpf(r, teta, xecg);
   end else
   if radiobutton2.Checked= true then
   begin
   hpf(r, teta);
   end else
   if radiobutton3.Checked= true then
   begin
   bsf(r, teta);
   end else
   if radiobutton4.Checked= true then
   begin
   bpf(r, teta);
   end;
end;

procedure TForm2.ScrollBar3Change(Sender: TObject);
begin
  label6.Caption:= 'Scale = '+inttostr(scrollbar3.Position);
  window;
end;

procedure TForm2.ScrollBar4Change(Sender: TObject);
begin
 label5.Caption:= 'Shift = '+inttostr(scrollbar4.Position);
 window;
end;

procedure Tform2.pole(rr: extended; tetaa: extended);  //PLOT POLE
begin
   series11.Clear;
   series10.Clear;

   xp1:=rr*cos(tetaa);
   yp1:=rr*sin(tetaa);
   xp11:=rr*cos(-tetaa);
   yp11:=rr*sin(-tetaa);
   series10.AddXY(xx,0); //pole positif
   series10.AddXY(xp1,yp1);
   series11.AddXY(xx,0); //pole negatif
   series11.AddXY(xp11,yp11);
   label3.Caption:= 'R = '+floattostr(rr);
   label4.Caption:= 'Teta = '+inttostr(scrollbar2.Position);
end;

procedure TForm2.RadioButton1Click(Sender: TObject);
begin
  zero.Clear;
   zero.AddXY(-1,0);
   zero.AddXY(-1,0);
end;

procedure TForm2.RadioButton2Click(Sender: TObject);
begin
   zero.Clear;
   zero.AddXY(1,0);
   zero.AddXY(1,0);
end;

procedure TForm2.RadioButton3Click(Sender: TObject);
begin
   zero.Clear;
   zero.AddXY(1*cos(scrollbar2.Position*pi/180),-1*sin(scrollbar2.Position*pi/180));
   zero.AddXY(1*cos(scrollbar2.Position*pi/180),1*sin(scrollbar2.Position*pi/180));
end;

procedure TForm2.RadioButton4Click(Sender: TObject);
begin
   zero.Clear;
   zero.AddXY(-1,0);
   zero.AddXY(1,0);
end;

procedure Tform2.LPF(rr: extended; tetaa: extended; x: arraybaru);
begin
  series13.Clear;
  series14.Clear;
  listbox2.Clear;

   for i:= 0 to (jmldataecg-1) do
   begin
   y0[-i] := y0[0];
   x[-i] := xecg[0];
   y0[jmldataecg+i] := y0[jmldataecg-1];
   x[jmldataecg+i] := x[jmldataecg-1];
   end;

   for n:= 0 to (jmldataecg-1) do
   begin
    y0[n]:= x[n] + (2*x[n-1]) + x[n-2] + (2*cos(tetaa)*rr*y0[n-1]) - (sqr(rr)*y0[n-2]);
    //listbox2.Items.Add(floattostr(y3[n]));
    series13.AddXY(n, y0[n]);
   end;

   for j:= 0 to round(fsecg/2) do
   begin
    num[j]:= sqr(cos(2*2*pi*j/fsecg) + (2*cos(2*pi*j/fsecg)) + 1) + sqr(sin(2*2*pi*j/fsecg) + (2*sin(2*pi*j/fsecg)));
    denum[j]:= sqr(cos(2*2*pi*j/fsecg) - (2*rr*cos(tetaa)*cos(2*pi*j/fsecg)) + sqr(rr)) + sqr(sin(2*2*pi*j/fsecg) - (2*rr*cos(tetaa)*sin(2*pi*j/fsecg)));
    magnitude[j]:= (sqrt(num[j] / denum[j]));
    series14.AddXY(j, magnitude[j]);
   end;
end;

procedure Tform2.hpf(rr: extended; tetaa: extended);
var
i, n, j: integer;
begin
series13.Clear;
series14.Clear;
listbox2.Clear;
   for i:= 0 to (jmldataecg-1) do
   begin
   y1[-i] := y1[0];
   xecg[-i] := xecg[0];
   y1[jmldataecg+i] := y1[jmldataecg-1];
   xecg[jmldataecg+i] := xecg[jmldataecg-1];
   end;

   for n:= 0 to (jmldataecg-1) do
   begin
    y1[n]:= xecg[n] - (2*xecg[n-1]) + xecg[n-2] + (2*cos(tetaa)*rr*y1[n-1]) - sqr(rr)*y1[n-2];
    //listbox2.Items.Add(floattostr(y1[n]));
    series13.AddXY(n, y1[n]);
   end;

   for j:= 0 to round(fsecg/2) do
   begin
    num1[j]:= sqr(cos(4*pi*j/fsecg) - (2*cos(2*pi*j/fsecg)) + 1) + sqr(sin(4*pi*j/fsecg) - (2*sin(2*pi*j/fsecg)));
    denum1[j]:= sqr(cos(4*pi*j/fsecg) - (2*rr*cos(tetaa)*cos(2*pi*j/fsecg)) + sqr(rr)) + sqr(sin(4*pi*j/fsecg) - (2*rr*cos(tetaa)*sin(2*pi*j/fsecg)));
    magnitude1[j]:= (sqrt(num1[j]/ denum1[j]));
    series14.AddXY(j, magnitude1[j]);
    end;
end;

procedure Tform2.bsf(rr: extended; tetaa: extended);
begin
series13.Clear;
series14.Clear;
listbox2.Clear;
    for i:= 0 to (jmldataecg-1) do
   begin
   y2[-i] := y2[0];
   xecg[-i] := xecg[0];
   y2[jmldataecg+i] := y2[jmldataecg-1];
   xecg[jmldataecg+i] := xecg[jmldataecg-1];
   end;

   for n:= 0 to (jmldataecg-1) do
   begin
    y2[n]:= xecg[n] - (2*cos(tetaa)*xecg[n-1]) + xecg[n-2] + (2*cos(tetaa)*rr*y2[n-1]) - sqr(rr)*y2[n-2];
   // listbox2.Items.Add(floattostr(y3[n]));
    series13.AddXY(n, y2[n]);
   end;

   for j:= 0 to round(fsecg/2) do
   begin
    num2[j]:= sqr(cos(4*pi*j/fsecg) - (2*cos(2*pi*j/fsecg)*cos(tetaa)) + 1) + sqr(sin(4*pi*j/fsecg) - (2*sin(2*pi*j/fsecg)*cos(tetaa)));
    denum2[j]:= sqr(cos(4*pi*j/fsecg) - (2*rr*cos(tetaa)*cos(2*pi*j/fsecg)) + sqr(rr)) + sqr(sin(4*pi*j/fsecg) - (2*rr*cos(tetaa)*sin(2*pi*j/fsecg)));
    magnitude2[j]:= (sqrt(num2[j]/ denum2[j]));
    series14.AddXY(j, magnitude2[j]);
   end;
end;

procedure Tform2.bpf(rr: extended; tetaa: extended);
begin
series13.Clear;
series14.Clear;
listbox2.Clear;
   for i:= 0 to (jmldataecg-1) do
   begin
   y3[-i] := y3[0];
   xecg[-i] := xecg[0];
   y3[jmldataecg+i] := y3[jmldataecg-1];
   xecg[jmldataecg+i] := xecg[jmldataecg-1];
   end;

   for n:= 0 to (jmldataecg-1) do
   begin
    y3[n]:= xecg[n] - xecg[n-2]+ (2*cos(tetaa)*rr*y3[n-1]) - sqr(rr)*y3[n-2];
    series13.AddXY(n, y3[n]);
   // listbox2.Items.Add(floattostr(y3[n]));
   end;

   for j:= 0 to round(fsecg/2) do
   begin
    num3[j]:= sqr(cos(4*pi*j/fsecg) - 1) + sqr(sin(4*pi*j/fsecg));
    denum3[j]:= sqr(cos(4*pi*j/fsecg) - (2*rr*cos(tetaa)*cos(2*pi*j/fsecg)) + sqr(rr)) + sqr(sin(4*pi*j/fsecg) - (2*rr*cos(tetaa)*sin(2*pi*j/fsecg)));
    magnitude3[j]:= (sqrt(num3[j]/ denum3[j]));
    series14.AddXY(j, magnitude3[j]);
   end;
end;


procedure Tform2.window;
var
scale2, temp2, sc2, sh2, n: integer;
begin
series16.Clear;
series17.Clear;
  for i := 0 to jmldataecg do
    begin
      wham1[i]:=0;
      wham11[i]:= 0;
      wham[i]:= 0;
    end;

sc2:= scrollbar3.Position;
sh2:= scrollbar4.Position;
scale2:= sc2 div 2;

  for n:= 0 to sc2 do
  begin
     wham1[n]:=(0.54-((0.46*cos(n*pi/scale2))));
  end;

  for n := 0 to jmldataecg-1 do
  begin
    temp2:= (n-sh2);
    wham11[n]:= wham1[temp2];
    series16.AddXY(n,wham11[n]);
    wham[n]:= wham11[n] * xecg[n];
    series17.AddXY(n, wham[n]);
  end;
end;

procedure Tform2.prosesdft;
var
 index: integer;
 re, im, mag: vektor;
begin
   series18.Clear;
    for i := 0 to jmldataecg do
      begin
        mag[i]:= 0;
        re[i]:= 0;
        im[i]:= 0;
      end;

   hasildft:=dft(jmldataecg,wham);
    for i:=0 to jmldataecg do begin
      re[i]:=hasildft[i,1];
      im[i]:=hasildft[i,2];
      mag[i]:=sqrt(sqr(re[i])+sqr(im[i]));
    end;

    for i := 1 to ((jmldataecg-1)div 2) do
    begin
      series18.addxy(i*fsecg/jmldataecg,mag[i]/2);
      series19.addxy(i*fsecg/jmldataecg,mag[i]/2);
    end;

end;

end.
