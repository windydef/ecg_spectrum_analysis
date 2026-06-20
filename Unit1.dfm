object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Spectrum Analysis'
  ClientHeight = 639
  ClientWidth = 804
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label9: TLabel
    Left = 8
    Top = 505
    Width = 33
    Height = 13
    Caption = 'Shift ='
  end
  object Label10: TLabel
    Left = 8
    Top = 551
    Width = 36
    Height = 13
    Caption = 'Scale ='
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 24
    Width = 73
    Height = 91
    Caption = 'Input Signal'
    TabOrder = 0
    object RadioButton1: TRadioButton
      Left = 3
      Top = 21
      Width = 113
      Height = 17
      Caption = 'Manual'
      TabOrder = 0
    end
    object RadioButton11: TRadioButton
      Left = 3
      Top = 44
      Width = 113
      Height = 17
      Caption = 'From file'
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 121
    Width = 201
    Height = 128
    Caption = 'Sinus'
    TabOrder = 1
    object Label1: TLabel
      Left = 6
      Top = 19
      Width = 20
      Height = 13
      Caption = 'A1 :'
    end
    object Label2: TLabel
      Left = 6
      Top = 43
      Width = 20
      Height = 13
      Caption = 'A2 :'
    end
    object Label3: TLabel
      Left = 11
      Top = 70
      Width = 15
      Height = 13
      Caption = 'M :'
    end
    object Label4: TLabel
      Left = 12
      Top = 97
      Width = 14
      Height = 13
      Caption = 'N :'
    end
    object Label5: TLabel
      Left = 108
      Top = 19
      Width = 19
      Height = 13
      Caption = 'F1 :'
    end
    object Label6: TLabel
      Left = 108
      Top = 43
      Width = 19
      Height = 13
      Caption = 'F2 :'
    end
    object Label7: TLabel
      Left = 107
      Top = 70
      Width = 20
      Height = 13
      Caption = 'SD :'
    end
    object Label8: TLabel
      Left = 109
      Top = 97
      Width = 18
      Height = 13
      Caption = 'Fs :'
    end
    object Edit1: TEdit
      Left = 32
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 133
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 1
    end
    object Edit3: TEdit
      Left = 32
      Top = 43
      Width = 57
      Height = 21
      TabOrder = 2
    end
    object Edit4: TEdit
      Left = 133
      Top = 43
      Width = 57
      Height = 21
      TabOrder = 3
    end
    object Edit5: TEdit
      Left = 32
      Top = 70
      Width = 57
      Height = 21
      TabOrder = 4
    end
    object Edit6: TEdit
      Left = 133
      Top = 70
      Width = 57
      Height = 21
      TabOrder = 5
    end
    object Edit7: TEdit
      Left = 32
      Top = 97
      Width = 57
      Height = 21
      TabOrder = 6
    end
    object Edit8: TEdit
      Left = 133
      Top = 97
      Width = 57
      Height = 21
      TabOrder = 7
    end
  end
  object Button1: TButton
    Left = 8
    Top = 282
    Width = 201
    Height = 34
    Caption = 'SET / OPEN FILE'
    TabOrder = 2
    OnClick = Button1Click
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 380
    Width = 201
    Height = 48
    Caption = 'Fourier Transform'
    TabOrder = 3
    object RadioButton3: TRadioButton
      Left = 14
      Top = 21
      Width = 113
      Height = 17
      Caption = 'DFT'
      TabOrder = 0
    end
    object RadioButton4: TRadioButton
      Left = 105
      Top = 21
      Width = 113
      Height = 17
      Caption = 'FFT'
      TabOrder = 1
    end
  end
  object Button2: TButton
    Left = 8
    Top = 597
    Width = 89
    Height = 34
    Caption = 'Spectrum'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 113
    Top = 597
    Width = 92
    Height = 34
    Caption = 'Inverse'
    TabOrder = 5
    OnClick = Button3Click
  end
  object Chart1: TChart
    Left = 224
    Top = 15
    Width = 572
    Height = 186
    BackWall.Brush.Gradient.Direction = gdBottomTop
    BackWall.Brush.Gradient.EndColor = clWhite
    BackWall.Brush.Gradient.StartColor = 15395562
    BackWall.Brush.Gradient.Visible = True
    BackWall.Transparent = False
    Foot.Font.Color = clBlue
    Foot.Font.Name = 'Verdana'
    Gradient.Direction = gdBottomTop
    Gradient.EndColor = clWhite
    Gradient.MidColor = 15395562
    Gradient.StartColor = 15395562
    Gradient.Visible = True
    LeftWall.Color = 14745599
    Legend.CheckBoxes = True
    Legend.Font.Name = 'Verdana'
    Legend.LegendStyle = lsSeries
    Legend.Shadow.Transparency = 0
    Legend.VertSpacing = -4
    RightWall.Color = 14745599
    Title.Font.Name = 'Verdana'
    Title.Text.Strings = (
      'Input Signals')
    BottomAxis.Axis.Color = 4210752
    BottomAxis.Grid.Color = 11119017
    BottomAxis.LabelsFormat.Font.Name = 'Verdana'
    BottomAxis.TicksInner.Color = 11119017
    BottomAxis.Title.Caption = 'Sequence [n]'
    BottomAxis.Title.Font.Name = 'Verdana'
    DepthAxis.Axis.Color = 4210752
    DepthAxis.Grid.Color = 11119017
    DepthAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthAxis.TicksInner.Color = 11119017
    DepthAxis.Title.Font.Name = 'Verdana'
    DepthTopAxis.Axis.Color = 4210752
    DepthTopAxis.Grid.Color = 11119017
    DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthTopAxis.TicksInner.Color = 11119017
    DepthTopAxis.Title.Font.Name = 'Verdana'
    LeftAxis.Axis.Color = 4210752
    LeftAxis.Grid.Color = 11119017
    LeftAxis.LabelsFormat.Font.Name = 'Verdana'
    LeftAxis.TicksInner.Color = 11119017
    LeftAxis.Title.Caption = 'Amplitude'
    LeftAxis.Title.Font.Name = 'Verdana'
    RightAxis.Axis.Color = 4210752
    RightAxis.Grid.Color = 11119017
    RightAxis.LabelsFormat.Font.Name = 'Verdana'
    RightAxis.TicksInner.Color = 11119017
    RightAxis.Title.Font.Name = 'Verdana'
    TopAxis.Axis.Color = 4210752
    TopAxis.Grid.Color = 11119017
    TopAxis.LabelsFormat.Font.Name = 'Verdana'
    TopAxis.TicksInner.Color = 11119017
    TopAxis.Title.Font.Name = 'Verdana'
    View3D = False
    TabOrder = 6
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series1: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series2: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series3: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series4: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series5: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series6: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series7: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series8: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series12: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series13: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Chart2: TChart
    Left = 224
    Top = 207
    Width = 572
    Height = 194
    BackWall.Brush.Gradient.Direction = gdBottomTop
    BackWall.Brush.Gradient.EndColor = clWhite
    BackWall.Brush.Gradient.StartColor = 15395562
    BackWall.Brush.Gradient.Visible = True
    BackWall.Transparent = False
    Foot.Font.Color = clBlue
    Foot.Font.Name = 'Verdana'
    Gradient.Direction = gdBottomTop
    Gradient.EndColor = clWhite
    Gradient.MidColor = 15395562
    Gradient.StartColor = 15395562
    Gradient.Visible = True
    LeftWall.Color = 14745599
    Legend.Font.Name = 'Verdana'
    Legend.Shadow.Transparency = 0
    Legend.Visible = False
    RightWall.Color = 14745599
    Title.Font.Name = 'Verdana'
    Title.Text.Strings = (
      'Spectrum Frequency')
    BottomAxis.Axis.Color = 4210752
    BottomAxis.Grid.Color = 11119017
    BottomAxis.LabelsFormat.Font.Name = 'Verdana'
    BottomAxis.TicksInner.Color = 11119017
    BottomAxis.Title.Caption = 'Frequency (Hz)'
    BottomAxis.Title.Font.Name = 'Verdana'
    DepthAxis.Axis.Color = 4210752
    DepthAxis.Grid.Color = 11119017
    DepthAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthAxis.TicksInner.Color = 11119017
    DepthAxis.Title.Font.Name = 'Verdana'
    DepthTopAxis.Axis.Color = 4210752
    DepthTopAxis.Grid.Color = 11119017
    DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthTopAxis.TicksInner.Color = 11119017
    DepthTopAxis.Title.Font.Name = 'Verdana'
    LeftAxis.Axis.Color = 4210752
    LeftAxis.Grid.Color = 11119017
    LeftAxis.LabelsFormat.Font.Name = 'Verdana'
    LeftAxis.TicksInner.Color = 11119017
    LeftAxis.Title.Caption = 'Amplitude'
    LeftAxis.Title.Font.Name = 'Verdana'
    RightAxis.Axis.Color = 4210752
    RightAxis.Grid.Color = 11119017
    RightAxis.LabelsFormat.Font.Name = 'Verdana'
    RightAxis.TicksInner.Color = 11119017
    RightAxis.Title.Font.Name = 'Verdana'
    TopAxis.Axis.Color = 4210752
    TopAxis.Grid.Color = 11119017
    TopAxis.LabelsFormat.Font.Name = 'Verdana'
    TopAxis.TicksInner.Color = 11119017
    TopAxis.Title.Font.Name = 'Verdana'
    View3D = False
    TabOrder = 7
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series9: TBarSeries
      HoverElement = []
      Marks.Visible = False
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object Chart3: TChart
    Left = 224
    Top = 407
    Width = 572
    Height = 194
    BackWall.Brush.Gradient.Direction = gdBottomTop
    BackWall.Brush.Gradient.EndColor = clWhite
    BackWall.Brush.Gradient.StartColor = 15395562
    BackWall.Brush.Gradient.Visible = True
    BackWall.Transparent = False
    Foot.Font.Color = clBlue
    Foot.Font.Name = 'Verdana'
    Gradient.Direction = gdBottomTop
    Gradient.EndColor = clWhite
    Gradient.MidColor = 15395562
    Gradient.StartColor = 15395562
    Gradient.Visible = True
    LeftWall.Color = 14745599
    Legend.Font.Name = 'Verdana'
    Legend.Shadow.Transparency = 0
    Legend.Visible = False
    RightWall.Color = 14745599
    Title.Font.Name = 'Verdana'
    Title.Text.Strings = (
      'Inverse Fourier Transform')
    BottomAxis.Axis.Color = 4210752
    BottomAxis.Grid.Color = 11119017
    BottomAxis.LabelsFormat.Font.Name = 'Verdana'
    BottomAxis.TicksInner.Color = 11119017
    BottomAxis.Title.Caption = 'Sequence [n]'
    BottomAxis.Title.Font.Name = 'Verdana'
    DepthAxis.Axis.Color = 4210752
    DepthAxis.Grid.Color = 11119017
    DepthAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthAxis.TicksInner.Color = 11119017
    DepthAxis.Title.Font.Name = 'Verdana'
    DepthTopAxis.Axis.Color = 4210752
    DepthTopAxis.Grid.Color = 11119017
    DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
    DepthTopAxis.TicksInner.Color = 11119017
    DepthTopAxis.Title.Font.Name = 'Verdana'
    LeftAxis.Axis.Color = 4210752
    LeftAxis.Grid.Color = 11119017
    LeftAxis.LabelsFormat.Font.Name = 'Verdana'
    LeftAxis.TicksInner.Color = 11119017
    LeftAxis.Title.Caption = 'Amplitude'
    LeftAxis.Title.Font.Name = 'Verdana'
    RightAxis.Axis.Color = 4210752
    RightAxis.Grid.Color = 11119017
    RightAxis.LabelsFormat.Font.Name = 'Verdana'
    RightAxis.TicksInner.Color = 11119017
    RightAxis.Title.Font.Name = 'Verdana'
    TopAxis.Axis.Color = 4210752
    TopAxis.Grid.Color = 11119017
    TopAxis.LabelsFormat.Font.Name = 'Verdana'
    TopAxis.TicksInner.Color = 11119017
    TopAxis.Title.Font.Name = 'Verdana'
    View3D = False
    TabOrder = 8
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series10: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series11: TLineSeries
      HoverElement = [heCurrent]
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 434
    Width = 201
    Height = 65
    Caption = 'Windowing'
    TabOrder = 9
    object RadioButton7: TRadioButton
      Left = 14
      Top = 16
      Width = 113
      Height = 17
      Caption = 'Hanning'
      TabOrder = 0
    end
    object RadioButton8: TRadioButton
      Left = 14
      Top = 39
      Width = 113
      Height = 17
      Caption = 'Hamming'
      TabOrder = 1
    end
    object RadioButton9: TRadioButton
      Left = 107
      Top = 16
      Width = 113
      Height = 17
      Caption = 'No Window'
      TabOrder = 2
    end
  end
  object GroupBox5: TGroupBox
    Left = 87
    Top = 24
    Width = 117
    Height = 91
    Caption = 'From File'
    TabOrder = 10
    object RadioButton2: TRadioButton
      Left = 3
      Top = 13
      Width = 113
      Height = 17
      Caption = 'ECG'
      TabOrder = 0
    end
    object RadioButton6: TRadioButton
      Left = 3
      Top = 36
      Width = 113
      Height = 17
      Caption = 'MGH/MF Waveform'
      TabOrder = 1
    end
    object RadioButton10: TRadioButton
      Left = 3
      Top = 62
      Width = 113
      Height = 17
      Caption = 'Fantasia File'
      TabOrder = 2
    end
  end
  object GroupBox6: TGroupBox
    Left = 8
    Top = 322
    Width = 201
    Height = 52
    Caption = 'Choose Spectrum Signal'
    TabOrder = 11
    object RadioButton5: TRadioButton
      Left = 14
      Top = 16
      Width = 113
      Height = 17
      Caption = 'ECG'
      TabOrder = 0
    end
    object RadioButton12: TRadioButton
      Left = 105
      Top = 16
      Width = 113
      Height = 17
      Caption = 'Respiratory'
      TabOrder = 1
    end
  end
  object TrackBar1: TTrackBar
    Left = 8
    Top = 516
    Width = 201
    Height = 29
    Max = 5000
    Min = 1
    Position = 1
    TabOrder = 12
    OnChange = TrackBar1Change
  end
  object TrackBar2: TTrackBar
    Left = 8
    Top = 562
    Width = 197
    Height = 29
    Max = 1000
    Min = 1
    Position = 1
    TabOrder = 13
    OnChange = TrackBar2Change
  end
  object CheckBox1: TCheckBox
    Left = 8
    Top = 259
    Width = 127
    Height = 17
    Caption = 'Baseline Restoration'
    TabOrder = 14
  end
  object OpenDialog1: TOpenDialog
    Left = 24
    Top = 576
  end
  object MainMenu1: TMainMenu
    Left = 192
    Top = 8
    object SpectrumAnalysis1: TMenuItem
      Caption = 'Spectrum Analysis'
      OnClick = SpectrumAnalysis1Click
    end
    object QRSAnalysis1: TMenuItem
      Caption = 'QRS Analysis Pantomkins'
      OnClick = QRSAnalysis1Click
    end
  end
end
