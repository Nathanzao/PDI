unit uprincipal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls, Math;

type

  { TForm1 }

  TForm1 = class(TForm)
    BtnRGBtoHSL: TButton;
    BtnHSLtoRGB: TButton;
    EditS: TEdit;
    EditL: TEdit;
    EditR: TEdit;
    EditB: TEdit;
    EditG: TEdit;
    EditH: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    ShapeCor: TShape;
    procedure BtnRGBtoHSLClick(Sender: TObject);
    procedure BtnHSLtoRGBClick(Sender: TObject);
  private
    procedure ConverterParaHSL(vRed, vGreen, vBlue: Byte; out vMatiz, vSat, vLum: Integer);
    procedure ConverterParaRGB(vMatiz, vSat, vLum: Integer; out vRed, vGreen, vBlue: Byte);
    function CalculaMatiz(aux1, aux2, matizRef: Double): Double;
    procedure PintarRetangulo(vRed, vGreen, vBlue: Byte);
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

// Converte RGB (0-255) para HSL (0-240)
procedure TForm1.ConverterParaHSL(vRed, vGreen, vBlue: Byte; out vMatiz, vSat, vLum: Integer);
var
  vMinimo, vMaximo, diferenca: Double;
  rNorm, gNorm, bNorm, tempH, tempS, tempL: Double;
begin
  rNorm := vRed / 255.0;
  gNorm := vGreen / 255.0;
  bNorm := vBlue / 255.0;

  vMaximo := Max(rNorm, Max(gNorm, bNorm));
  vMinimo := Min(rNorm, Min(gNorm, bNorm));
  diferenca := vMaximo - vMinimo;
  tempL := (vMaximo + vMinimo) / 2.0;

  if diferenca = 0 then
  begin
    tempH := 0;
    tempS := 0;
  end
  else
  begin
    if tempL < 0.5 then
      tempS := diferenca / (vMaximo + vMinimo)
    else
      tempS := diferenca / (2.0 - vMaximo - vMinimo);

    if rNorm = vMaximo then
      tempH := (gNorm - bNorm) / diferenca
    else if gNorm = vMaximo then
      tempH := 2.0 + (bNorm - rNorm) / diferenca
    else
      tempH := 4.0 + (rNorm - gNorm) / diferenca;

    tempH := tempH / 6.0;
    if tempH < 0 then
      tempH := tempH + 1.0;
  end;

  vMatiz := Round(tempH * 240) mod 240;
  vSat := Round(tempS * 240);
  vLum := Round(tempL * 240);
end;

// Função auxiliar para HSLtoRGB
function TForm1.CalculaMatiz(aux1, aux2, matizRef: Double): Double;
begin
  if matizRef < 0 then matizRef := matizRef + 1.0;
  if matizRef > 1 then matizRef := matizRef - 1.0;

  if (6.0 * matizRef) < 1.0 then
    Result := aux1 + (aux2 - aux1) * 6.0 * matizRef
  else if (2.0 * matizRef) < 1.0 then
    Result := aux2
  else if (3.0 * matizRef) < 2.0 then
    Result := aux1 + (aux2 - aux1) * ((2.0 / 3.0) - matizRef) * 6.0
  else
    Result := aux1;
end;

// Converte HSL (0-240) para RGB (0-255)
procedure TForm1.ConverterParaRGB(vMatiz, vSat, vLum: Integer; out vRed, vGreen, vBlue: Byte);
var
  aux1, aux2, matizNorm, satNorm, lumNorm: Double;
begin
  matizNorm := vMatiz / 240.0;
  satNorm := vSat / 240.0;
  lumNorm := vLum / 240.0;

  if satNorm = 0 then
  begin
    vRed := Round(lumNorm * 255);
    vGreen := vRed;
    vBlue := vRed;
  end
  else
  begin
    if lumNorm < 0.5 then
      aux2 := lumNorm * (1.0 + satNorm)
    else
      aux2 := (lumNorm + satNorm) - (satNorm * lumNorm);

    aux1 := 2.0 * lumNorm - aux2;

    vRed := Round(255 * CalculaMatiz(aux1, aux2, matizNorm + (1.0 / 3.0)));
    vGreen := Round(255 * CalculaMatiz(aux1, aux2, matizNorm));
    vBlue := Round(255 * CalculaMatiz(aux1, aux2, matizNorm - (1.0 / 3.0)));
  end;
end;

procedure TForm1.PintarRetangulo(vRed, vGreen, vBlue: Byte);
begin
  ShapeCor.Brush.Color := RGBToColor(vRed, vGreen, vBlue);
end;

procedure TForm1.BtnRGBtoHSLClick(Sender: TObject);
var
  cRed, cGreen, cBlue: Byte;
  cMatiz, cSat, cLum: Integer;
begin
  cRed := EnsureRange(StrToIntDef(EditR.Text, 0), 0, 255);
  cGreen := EnsureRange(StrToIntDef(EditG.Text, 0), 0, 255);
  cBlue := EnsureRange(StrToIntDef(EditB.Text, 0), 0, 255);

  ConverterParaHSL(cRed, cGreen, cBlue, cMatiz, cSat, cLum);

  EditH.Text := IntToStr(cMatiz);
  EditS.Text := IntToStr(cSat);
  EditL.Text := IntToStr(cLum);

  PintarRetangulo(cRed, cGreen, cBlue);
end;

procedure TForm1.BtnHSLtoRGBClick(Sender: TObject);
var
  cRed, cGreen, cBlue: Byte;
  cMatiz, cSat, cLum: Integer;
begin
  cMatiz := EnsureRange(StrToIntDef(EditH.Text, 0), 0, 240);
  cSat := EnsureRange(StrToIntDef(EditS.Text, 0), 0, 240);
  cLum := EnsureRange(StrToIntDef(EditL.Text, 0), 0, 240);

  ConverterParaRGB(cMatiz, cSat, cLum, cRed, cGreen, cBlue);

  EditR.Text := IntToStr(cRed);
  EditG.Text := IntToStr(cGreen);
  EditB.Text := IntToStr(cBlue);

  PintarRetangulo(cRed, cGreen, cBlue);
end;

end.
