unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, VCLTee.Series,
  VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, Vcl.StdCtrls, dspinterface, Math,
  Vcl.ComCtrls, Vcl.Menus, unit2, Vcl.ShellAnimations;

type
arraybaru = array[-99999..99999] of real;

  TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    GroupBox2: TGroupBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Button1: TButton;
    GroupBox3: TGroupBox;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    Button2: TButton;
    Button3: TButton;
    Chart1: TChart;
    Chart2: TChart;
    Chart3: TChart;
    OpenDialog1: TOpenDialog;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TLineSeries;
    Series4: TLineSeries;
    Series5: TLineSeries;
    Series6: TLineSeries;
    Series7: TLineSeries;
    Series8: TLineSeries;
    Series10: TLineSeries;
    GroupBox4: TGroupBox;
    RadioButton7: TRadioButton;
    RadioButton8: TRadioButton;
    RadioButton9: TRadioButton;
    GroupBox5: TGroupBox;
    RadioButton2: TRadioButton;
    RadioButton6: TRadioButton;
    RadioButton10: TRadioButton;
    RadioButton11: TRadioButton;
    GroupBox6: TGroupBox;
    RadioButton5: TRadioButton;
    RadioButton12: TRadioButton;
    Series9: TBarSeries;
    Series11: TLineSeries;
    TrackBar1: TTrackBar;
    Series12: TLineSeries;
    TrackBar2: TTrackBar;
    Label9: TLabel;
    Label10: TLabel;
    MainMenu1: TMainMenu;
    SpectrumAnalysis1: TMenuItem;
    QRSAnalysis1: TMenuItem;
    CheckBox1: TCheckBox;
    Series13: TLineSeries;
    procedure Button1Click(Sender: TObject);
    procedure dataecg(nm_file:string);
    procedure datawave(nm_file:string);
    procedure datafantasia(nm_file:string);
    procedure inputsignal;
    procedure prosesdft(inp: vektor; data: integer; fsd: extended);
    procedure prosesfft(inp: vektor; data: integer; fsd: extended);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure prosesidft(data: integer; re1, im2: vektor; fsd: extended);
    procedure prosesifft(data: integer; re1, im2: vektor; fsd: extended);
    procedure hanning(data: integer; inp: vektor);
    procedure hamming(data: integer; inp: vektor);
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar2Change(Sender: TObject);
    procedure SpectrumAnalysis1Click(Sender: TObject);
    procedure QRSAnalysis1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  i, j, k, n: integer;
  a1, f1, a2, f2, mean, stdev: extended;
  t, t2, t3, fs, fsecg, fsfantasia, fswave: extended;
  jmldata, jmldatafantasia, jmldataecg, jmldatawave: integer;
  filename, filename1, filename2, filename3:textfile;  //DATA
  sampleecg, xecg, xresp, samplefantasia, xfantasia1, xfantasia2, xfantasia1new, xfantasia2new, sinus, x, w, whan, wham, whan1, wham1, wham11, whan11: vektor;
  samplewave, xwave1, xwave2, xwave3, xwave4, xwave5, xwave6, xwave7, xwave8: vektor;
  sl, sl1, sl2, sl3: tstringlist;
  re, im, mag, mag1, hasilidft, re2, im2, mag2: vektor;
  hasilfft, hasilifft, hasildft: matrik;
  index, dat1, sh, sh2, sc, sc2: integer;
  cek: vektor;

implementation

{$R *.dfm}



procedure TForm1.Button1Click(Sender: TObject);
begin
series1.Clear;
series2.Clear;
series3.Clear;
series4.Clear;
series5.Clear;
series6.Clear;
series7.Clear;
series8.Clear;
  if radiobutton1.Checked = true then
  begin
  inputsignal;
  series1.Title:= 'Sinus';
  radiobutton5.Visible := false;
  radiobutton12.Visible := false;
  end;

  if radiobutton11.Checked = true then
  begin

    if radiobutton2.Checked = true then      //ECG
    begin
      if opendialog1.Execute then
      begin
      dataecg(opendialog1.FileName);
        for i:= 0 to (jmldataecg-1) do begin
          series1.AddXY(i,xecg[i]);
        end;
      series1.Title:= 'ECG';
      end;
      radiobutton5.Visible := false;
      radiobutton12.Visible := false;
   end;


   if radiobutton6.Checked = true then
    begin
      if opendialog1.Execute then
      begin
      datawave(opendialog1.FileName);
        for i:= 0 to (jmldatawave-1) do begin
          series1.AddXY(i,xwave1[i]);
          series2.AddXY(i,xwave2[i]);
          series3.AddXY(i,xwave3[i]);
          series4.AddXY(i,xwave4[i]);
          series5.AddXY(i,xwave5[i]);
          series6.AddXY(i,xwave6[i]);
          series7.AddXY(i,xwave7[i]);
          series8.AddXY(i,xwave8[i]);
        end;
      series1.Title:= 'Lead I';
      series2.Title:= 'Lead II';
      series3.Title:= 'Lead V';
      series4.Title:= 'ART';
      series5.Title:= 'PAP';
      series6.Title:= 'CVP';
      series7.Title:= 'P. Imp';
      series8.Title:= 'CO2';
      end;
      radiobutton5.Visible := true;
      radiobutton12.Visible := true;
    end;

    if radiobutton10.Checked = true then
    begin
      if opendialog1.Execute then
        begin
        datafantasia(opendialog1.FileName);
          if checkbox1.Checked=true then
          begin
            for i:= 0 to (jmldatafantasia-1) do
            begin
            series1.AddXY(i,(xfantasia1new[i]));
            series2.AddXY(i,(xfantasia2new[i]));
            end;
          end;
      series1.Title:= 'RESP';
      series2.Title:= 'ECG';
      end;
      radiobutton5.Visible := true;
      radiobutton12.Visible := true;
    end;

  end;

end;

procedure Tform1.inputsignal;
begin
  a1:= strtofloat(edit1.Text);
  f1:= strtofloat(edit2.Text);
  a2:= strtofloat(edit3.Text);
  f2:= strtofloat(edit4.Text);
  mean:= strtofloat(edit5.Text);
  stdev:= strtofloat(edit6.Text);
  jmldata:= strtoint(edit7.Text);
  fs:= strtofloat(edit8.Text);

  for i:= 0 to jmldata-1 do
  begin
   w[i]:= randg(mean, stdev);
   sinus[i]:= a1*sin(2*pi*f1*i/fs) + a2*sin(2*pi*f2*i/fs);
   x[i]:= w[i] + sinus[i];
   series1.AddXY(i,x[i]);
  end;
end;


procedure TForm1.Button2Click(Sender: TObject);
var
dt: integer;
begin
  if radiobutton1.Checked = true then     //sinus
  begin
    if radiobutton3.Checked =true then      //dft sinus
    begin
      if radiobutton7.Checked = true then
      begin
        hanning(jmldata, x);
        prosesdft(whan, jmldata, fs);
      end;
      if radiobutton8.Checked = true then
      begin
         hamming(jmldata, x);
         prosesdft(wham, jmldata, fs);
      end;
      if radiobutton9.Checked = true  then
       begin
          prosesdft(x,jmldata, fs);
       end;
    end;

    if radiobutton4.Checked = true then       //fft sinus
    begin
      if radiobutton7.Checked = true then
      begin
        hanning(jmldata, x);
        prosesfft(whan, jmldata, fs);
      end;
      if radiobutton8.Checked = true then
      begin
         hamming(jmldata, x);
         prosesfft(wham, jmldata, fs);
      end;
      if radiobutton9.Checked = true  then
       begin
          prosesfft(x,jmldata, fs);
       end;
    end;
  end;

  if radiobutton11.Checked = true then   //from file
  begin

    if radiobutton2.Checked = true then     //ECG ONLY ANALISIS
    begin
      if radiobutton3.Checked =true then        //dft ecg
      begin
        if radiobutton7.Checked = true then
         begin
         hanning(jmldataecg, xecg);
         prosesdft(whan, jmldataecg, fsecg);
        end;
       if radiobutton8.Checked = true then
        begin
         hamming(jmldataecg, xecg);
         prosesdft(wham, jmldataecg, fsecg);
        end;
       if radiobutton9.Checked = true  then
        begin
          prosesdft(xecg,jmldataecg, fsecg);
        end;
      end;

      if radiobutton4.Checked = true then         //fft ecg
      begin
        if radiobutton7.Checked = true then
        begin
        hanning(jmldataecg, xecg);
        prosesfft(whan, jmldataecg, fsecg);
        end;
        if radiobutton8.Checked = true then
        begin
         hamming(jmldataecg, xecg);
         prosesfft(wham, jmldataecg, fsecg);
        end;
        if radiobutton9.Checked = true  then
        begin
          prosesfft(xecg,jmldataecg, fsecg);
        end;
      end;
    end;

    if radiobutton6.Checked = true then    //MGH WAVE FORM ANALISIS//
    begin

      if radiobutton5.Checked = true then          //ANALISIS ECG
      begin
        if radiobutton3.Checked =true then        //dft ecg mgh
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatawave, xwave2);
           prosesdft(whan, jmldatawave, fswave);
          end;
        if radiobutton8.Checked = true then
         begin
          hamming(jmldatawave, xwave2);
          prosesdft(wham, jmldatawave, fswave);
         end;
        if radiobutton9.Checked = true  then
         begin
          prosesdft(xwave2,jmldatawave, fswave);
          end;
        end;

        if radiobutton4.Checked = true then         //fftecg mgh
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatawave, xwave2);
           prosesfft(whan, jmldatawave, fswave);
          end;
          if radiobutton8.Checked = true then
          begin
           hamming(jmldatawave, xwave2);
           prosesfft(wham, jmldatawave, fswave);
          end;
          if radiobutton9.Checked = true  then
          begin
           prosesfft(xwave2,jmldatawave, fswave);
          end;
        end;
      end;

      if radiobutton12.Checked = true then          //ANALISIS RESP
      begin
        if radiobutton3.Checked =true then        //dft resp mgh
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatawave, xwave7);
           prosesdft(whan, jmldatawave, fswave);
          end;
        if radiobutton8.Checked = true then
         begin
          hamming(jmldatawave, xwave7);
          prosesdft(wham, jmldatawave, fswave);
         end;
        if radiobutton9.Checked = true  then
         begin
          prosesdft(xwave7,jmldatawave, fswave);
          end;
        end;

        if radiobutton4.Checked = true then         //fft resp mgh
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatawave, xwave7);
           prosesfft(whan, jmldatawave, fswave);
          end;
          if radiobutton8.Checked = true then
          begin
           hamming(jmldatawave, xwave7);
           prosesfft(wham, jmldatawave, fswave);
          end;
          if radiobutton9.Checked = true  then
          begin
           prosesfft(xwave7,jmldatawave, fswave);
          end;
        end;
      end;
    end;

    if radiobutton10.Checked = true then  //FANTASIA DATA ANALISIS//
    begin
       if radiobutton5.Checked = true then          //ANALISIS ECG
      begin
        if radiobutton3.Checked =true then        //dft ecg fantasia
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatafantasia, xfantasia2new);
           prosesdft(whan, jmldatafantasia, fsfantasia);
          end;
        if radiobutton8.Checked = true then
         begin
          hamming(jmldatafantasia, xfantasia2new);
          prosesdft(wham, jmldatafantasia, fsfantasia);
         end;
        if radiobutton9.Checked = true  then
         begin
          prosesdft(xfantasia2new,jmldatafantasia, fsfantasia);
          end;
        end;

        if radiobutton4.Checked = true then         //fft ecg fantasia
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatafantasia, xfantasia2new);
           prosesfft(whan, jmldatafantasia, fsfantasia);
          end;
          if radiobutton8.Checked = true then
          begin
           hamming(jmldatafantasia, xfantasia2new);
           prosesfft(wham, jmldatafantasia, fsfantasia);
          end;
          if radiobutton9.Checked = true  then
          begin
           prosesfft(xfantasia2new,jmldatafantasia, fsfantasia);
          end;
        end;
      end;

      if radiobutton12.Checked = true then          //ANALISIS RESP
      begin
        if radiobutton3.Checked =true then        //dft resp mgh
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatafantasia, xfantasia1new);
           prosesdft(whan, jmldatafantasia, fsfantasia);
          end;
        if radiobutton8.Checked = true then
         begin
          hamming(jmldatafantasia, xfantasia1new);
          prosesdft(wham, jmldatafantasia, fsfantasia);
         end;
        if radiobutton9.Checked = true  then
         begin
          prosesdft(xfantasia1new,jmldatafantasia, fsfantasia);
          end;
        end;

        if radiobutton4.Checked = true then         //fft resp mgh
        begin
          if radiobutton7.Checked = true then
          begin
           hanning(jmldatafantasia, xfantasia1new);
           prosesfft(whan, jmldatafantasia, fsfantasia);
          end;
          if radiobutton8.Checked = true then
          begin
           hamming(jmldatafantasia, xfantasia1new);
           prosesfft(wham, jmldatafantasia, fsfantasia);
          end;
          if radiobutton9.Checked = true  then
          begin
           prosesfft(xfantasia1new,jmldatafantasia, fsfantasia);
          end;
        end;
      end;
    end;

  end;

end;


procedure TForm1.Button3Click(Sender: TObject);
begin
  if radiobutton1.Checked = true then     //MANUAL DATA
  begin
    if radiobutton3.Checked = true then        //idft sinus
    begin
      if radiobutton7.Checked = true then
      begin
        prosesidft(jmldata,re,im,fs);
      end;
      if radiobutton8.Checked = true then
      begin
        prosesidft(jmldata,re,im,fs);
      end;
      if radiobutton9.Checked = true then
      begin
        prosesidft(jmldata,re,im,fs);
      end;
    end;

    if radiobutton4.Checked =true then         //ifft sinus
    begin
       if radiobutton7.Checked = true then
      begin
        prosesifft(jmldata,re2,im2,fs);
      end;
      if radiobutton8.Checked = true then
      begin
        prosesifft(jmldata,re2,im2,fs);
      end;
      if radiobutton9.Checked = true then
      begin
        prosesifft(jmldata,re2,im2,fs);
      end;
    end;
  end;

  if radiobutton11.Checked = true then   //DATA FROM FILE
  begin

    if radiobutton2.Checked = true then      //ECG  ONLY DATA
    begin
        if radiobutton3.Checked = true then          //idft ecg
        begin
            if radiobutton7.Checked = true then
            begin
               prosesidft(jmldataecg,re,im,fsecg);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesidft(jmldataecg,re,im,fsecg);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesidft(jmldataecg,re,im,fsecg);
            end;
        end;

        if radiobutton4.Checked = true then          //ifft ecg
        begin
            if radiobutton7.Checked = true then
            begin
               prosesifft(jmldataecg,re2,im2,fsecg);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesifft(jmldataecg,re2,im2,fsecg);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesifft(jmldataecg,re2,im2,fsecg);
            end;
        end;
      end;

    if radiobutton6.Checked = true then      //MGH DATA
    begin
       if radiobutton5.Checked = true then             //ECG ANALISIS
       begin
          if radiobutton3.Checked = true then          //idft ecg mgh
          begin
            if radiobutton7.Checked = true then
            begin
               prosesidft(jmldatawave,re,im,fswave);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesidft(jmldatawave,re,im,fswave);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesidft(jmldatawave,re,im,fswave);
            end;
          end;

        if radiobutton4.Checked = true then          //ifft ecg mgh
          begin
            if radiobutton7.Checked = true then
            begin
               prosesifft(jmldatawave,re2,im2,fswave);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesifft(jmldatawave,re2,im2,fswave);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesifft(jmldatawave,re2,im2,fswave);
            end;
          end;
       end;

       if radiobutton12.Checked = true then             //RESP ANALISIS
       begin
          if radiobutton3.Checked = true then          //idft resp mgh
          begin
            if radiobutton7.Checked = true then
            begin
               prosesidft(jmldatawave,re,im,fswave);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesidft(jmldatawave,re,im,fswave);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesidft(jmldatawave,re,im,fswave);
            end;
          end;

        if radiobutton4.Checked = true then          //ifft resp mgh
          begin
            if radiobutton7.Checked = true then
            begin
               prosesifft(jmldatawave,re2,im2,fswave);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesifft(jmldatawave,re2,im2,fswave);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesifft(jmldatawave,re2,im2,fswave);
            end;
          end;
       end;
    end;

    if radiobutton10.Checked = true then      //DATA FANTASIA
    begin
      if radiobutton5.Checked = true then             //ECG ANALISIS
       begin
          if radiobutton3.Checked = true then          //idft ecg  fantasia
          begin
            if radiobutton7.Checked = true then
            begin
               prosesidft(jmldatafantasia,re,im,fsfantasia);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesidft(jmldatafantasia,re,im,fsfantasia);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesidft(jmldatafantasia,re,im,fsfantasia);
            end;
          end;

        if radiobutton4.Checked = true then          //ifft ecg  fantasia
          begin
            if radiobutton7.Checked = true then
            begin
               prosesifft(jmldatafantasia,re2,im2,fsfantasia);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesifft(jmldatafantasia,re2,im2,fsfantasia);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesifft(jmldatafantasia,re2,im2,fsfantasia);
            end;
          end;
       end;

       if radiobutton12.Checked = true then             //RESP ANALISIS
       begin
          if radiobutton3.Checked = true then          //idft resp  fantasia
          begin
            if radiobutton7.Checked = true then
            begin
               prosesidft(jmldatafantasia,re,im,fsfantasia);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesidft(jmldatafantasia,re,im,fsfantasia);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesidft(jmldatafantasia,re,im,fsfantasia);
            end;
          end;

        if radiobutton4.Checked = true then          //ifft resp   fantasia
          begin
            if radiobutton7.Checked = true then
            begin
               prosesifft(jmldatafantasia,re2,im2,fsfantasia);
            end;
            if radiobutton8.Checked = true then
            begin
               prosesifft(jmldatafantasia,re2,im2,fsfantasia);
            end;
            if radiobutton9.Checked = true then
            begin
               prosesifft(jmldatafantasia,re2,im2,fsfantasia);
            end;
          end;
       end;
    end;

  end;

end;



procedure Tform1.dataecg(nm_file:string);          //DATA INPUT ECG ONLY PROCEDURE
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
  edit7.Text:= inttostr(jmldataecg);
  edit8.Text:= floattostr(fsecg);
end;


procedure Tform1.datawave(nm_file:string);          //DATA INPUT WAVE PROCEDURE
var
  buang1: string;
  buang2: string;
  i: integer;
begin
  sl2:= tstringlist.Create;
  i:=0;
  assignfile(filename2,nm_file);
  reset(filename2);
  readln(filename2, buang1);
  sl2.delimiter:= '(';
  readln(filename2, buang2);
  sl2.delimitedtext:= buang2;
  t2:= (strtofloat(sl2[1]));
  while not eof(filename2) do
  begin
    readln(filename2,samplewave[i],xwave1[i], xwave2[i], xwave3[i], xwave4[i], xwave5[i], xwave6[i], xwave7[i], xwave8[i]);
    inc(i);
  end;
  jmldatawave:= i;
  fswave:= 1/t2;
  edit7.Text:= inttostr(jmldatawave);
  edit8.Text:= floattostr(fswave);
end;

procedure Tform1.datafantasia(nm_file:string);    //DATA INPUT FANTASIA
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
    readln(filename3,samplefantasia[i],xfantasia1[i], xfantasia2[i]);
    inc(i);
  end;
  jmldatafantasia:= i;
  fsfantasia:= 1/t3;
  edit7.Text:= inttostr(jmldatafantasia);
  edit8.Text:= floattostr(fsfantasia);
  for j := 0 to jmldatafantasia do
    begin
      xfantasia1new[j]:= xfantasia1[j]-8;
      xfantasia2new[j]:= xfantasia2[j]-8;
    end;
end;

procedure Tform1.prosesdft(inp: vektor; data: integer; fsd: extended);
var
 index: integer;
begin
   series9.Clear;
    for i := 0 to data do
      begin
        mag[i]:= 0;
        re[i]:= 0;
        im[i]:= 0;
      end;

   hasildft:=dft(data,inp);
   { for i:=0 to data do begin
      re[i]:=hasildft[i,1];
      im[i]:=hasildft[i,2];
      mag[i]:=sqrt(sqr(re[i])+sqr(im[i]));
    end;

    for i := 1 to ((data-1)div 2) do
    begin
      series9.addxy(i*fsd/data,mag[i]/(data div 2));
    end;}

   index:= round (data div 2);

   for i := index to data do
    begin
      re[i]:=hasildft[i,1];
      im[i]:=hasildft[i,2];
      mag[i-index]:= sqrt(sqr(re[i]) + sqr(im[i]));
    end;

    for i := 0 to index do
    begin
      re[i]:=hasildft[i,1];
      im[i]:=hasildft[i,2];
      mag[i+index]:= sqrt(sqr(re[i]) + sqr(im[i]));
    end;

    for i := 0 to data-1 do
    begin
      mag[i]:= mag[i]/ (index div 2);
      // i= index-1 then mag[i]:= mag[i]/2 ;
      if i= 0 then
      begin
        mag[i]:= mag[i]/2;
      end;
    end;

    for i := -((data div 2)-1) to 0 do
    begin
      series9.AddXY(i*fsd/data, mag[i+index]/2);
    end;
    for i := 0 to ((data div 2)-1) do
    begin
      series9.AddXY(i*fsd/data, mag[i+index]/2);
    end;

end;

procedure Tform1.prosesfft(inp: vektor; data: integer; fsd: extended);
var
distortion, index2, datazp: integer;
begin
    series9.Clear;
    mag1[0]:=0;
    for i := 0 to data do
      begin
        mag2[i]:= 0;
        re2[i]:= 0;
        im2[i]:= 0;
      end;


   datazp:= 1;
    while (datazp<= data) do
    begin
      datazp:= datazp*2;
    end;

    for i := data to datazp-1 do
    begin
      inp[i]:= 0;
    end;

    hasilfft:=fft(1,datazp,inp,mag1);
    index2:= datazp div 2;

    for i := index2 to datazp-1 do
     begin
      re2[i]:=hasilfft[i,1];
      im2[i]:=hasilfft[i,2];
      mag2[i-index2]:= sqrt(sqr(re2[i]) + sqr(im2[i]));
     end;

     for i := 0 to index2-1 do
     begin
      re2[i]:=hasilfft[i,1];
      im2[i]:=hasilfft[i,2];
      mag2[i+index2]:= sqrt(sqr(re2[i]) + sqr(im2[i]));
     end;

     for i := 0 to datazp-1 do
     begin
      mag2[i]:= mag2[i]/ (index2 div 2);
      //if i= index2-1 then mag2[i]:= mag2[i]/2 ;
      if i= 0 then
      begin
        mag2[i]:= mag2[i]/2;
      end;
     end;

     for i := -((datazp div 2)-1) to 0 do
     begin
      series9.AddXY(i*fsd/datazp, mag2[i+index2]/2);
     end;
     for i := 0 to ((data div 2)-1) do
     begin
      series9.AddXY(i*fsd/datazp, mag2[i+index2]/2);
     end;


      {hasilfft:=fft(1,data,inp,mag1);
      for i:=0 to data do
      begin
        re2[i]:=hasilfft[i,1];
        im2[i]:=hasilfft[i,2];
        mag2[i]:=sqrt(sqr(re2[i])+sqr(im2[i]));
      end;
      for i := 1 to ((data-1)div 2) do
      begin
        series9.addxy(i*fsd/data, mag2[i]/(data div 2));
      end; }
end;

procedure Tform1.prosesidft(data:integer; re1, im2:vektor ; fsd:extended);
begin
series10.Clear;
   hasilidft:=invdft(data,re1,im2);
   for i:=1 to data do
    begin
     mag[i]:=0;
     mag[i]:=hasilidft[i];
     series10.addxy(i,mag[i]);
    end;
end;

procedure Tform1.prosesifft(data: integer; re1, im2: vektor; fsd: extended);
begin
series10.Clear;
   hasilifft:=fft(-1,data,re1,im2);
   for i:=1 to data do
   begin
        mag[i]:=0;
        mag[i]:=hasilifft[i,1];
        series10.addxy(i,mag[i]);
   end;
end;

procedure TForm1.QRSAnalysis1Click(Sender: TObject);
begin
  //form1.Close;
  //form1.Visible:= false;
  form2.Visible:= true;
end;

procedure TForm1.SpectrumAnalysis1Click(Sender: TObject);
begin
 //form2.Close;
 form1.Visible:= true;
// form2.Visible:= false;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
label9.Caption:= 'Shift = '+inttostr(trackbar1.Position);
 for i := 0 to jmldata do
 begin
   cek[i]:= 0;
 end;

 if radiobutton7.Checked = true then
 begin
  if radiobutton1.Checked = true then
  begin
     hanning(jmldata, cek);
  end;
  if radiobutton11.Checked = true then
  begin
    if radiobutton2.Checked = true then
    begin
      hanning(jmldataecg, cek);
    end;
    if radiobutton6.Checked then
    begin
      hanning(jmldatawave, cek);
    end;
    if radiobutton10.Checked = true then
    begin
      hanning(jmldatafantasia, cek);
    end;
  end;
 end;

  if radiobutton8.Checked = true then
 begin
  if radiobutton1.Checked = true then
  begin
     hamming(jmldata, cek);
  end;
  if radiobutton11.Checked = true then
  begin
    if radiobutton2.Checked = true then
    begin
      hamming(jmldataecg, cek);
    end;
    if radiobutton6.Checked then
    begin
      hamming(jmldatawave, cek);
    end;
    if radiobutton10.Checked = true then
    begin
      hamming(jmldatafantasia, cek);
    end;
  end;
 end;

end;

procedure TForm1.TrackBar2Change(Sender: TObject);
begin
label10.Caption:= 'Scale = '+inttostr(trackbar2.Position);
  for i := 0 to jmldata do
 begin
   cek[i]:= 0;
 end;

 if radiobutton7.Checked = true then
 begin
  if radiobutton1.Checked = true then
  begin
     hanning(jmldata, cek);
  end;
  if radiobutton11.Checked = true then
  begin
    if radiobutton2.Checked = true then
    begin
      hanning(jmldataecg, cek);
    end;
    if radiobutton6.Checked then
    begin
      hanning(jmldatawave, cek);
    end;
    if radiobutton10.Checked = true then
    begin
      hanning(jmldatafantasia, cek);
    end;
  end;
 end;

  if radiobutton8.Checked = true then
 begin
  if radiobutton1.Checked = true then
  begin
     hamming(jmldata, cek);
  end;
  if radiobutton11.Checked = true then
  begin
    if radiobutton2.Checked = true then
    begin
      hamming(jmldataecg, cek);
    end;
    if radiobutton6.Checked then
    begin
      hamming(jmldatawave, cek);
    end;
    if radiobutton10.Checked = true then
    begin
      hamming(jmldatafantasia, cek);
    end;
  end;
 end;
end;

procedure Tform1.hanning(data: integer; inp: vektor);
var
temp, scale: integer;
begin
series12.Clear;
  for i := 0 to data do
    begin
      whan1[i]:=0;
      whan11[i]:= 0;
      whan[i]:= 0;
    end;
sc:= trackbar2.Position;
sh:= trackbar1.Position;
scale:= sc div 2;

  for n:= 0 to sc do
  begin
     whan1[n]:=(0.5-(0.5*cos(n*pi/scale)));
  end;

  for n := 0 to data-1 do
  begin
    temp:= (n-sh);
    whan11[n]:= whan1[temp];
    series12.AddXY(n,whan11[n]);
    whan[n]:= whan11[n] * inp[n];
    series13.AddXY(n, whan[n]);
  end;
end;

procedure Tform1.hamming(data: integer; inp: vektor);
var
scale2, temp2: integer;
begin
series12.Clear;
  for i := 0 to data do
    begin
      wham1[i]:=0;
      wham11[i]:= 0;
      wham[i]:= 0;
    end;
sc2:= trackbar2.Position;
sh2:= trackbar1.Position;
scale2:= sc2 div 2;

  for n:= 0 to sc2 do
  begin
     wham1[n]:=(0.54-((0.46*cos(n*pi/scale2))));
  end;

  for n := 0 to data-1 do
  begin
    temp2:= (n-sh2);
    wham11[n]:= wham1[temp2];
    series12.AddXY(n,wham11[n]);
    wham[n]:= wham11[n] * inp[n];
    series13.AddXY(n, wham[n]);
  end;
end;


end.
