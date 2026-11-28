unit View.Boletos.Generic;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls;

type
  TForm_Generic = class(TForm)
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
  protected
    procedure SetEnterAsTab;
    procedure ShowWarning(AMessage: String; AColor: TColor; AField: TLabel);
    procedure SetInitialState; virtual; abstract;
  end;

implementation

uses
  System.Rtti;

{$R *.dfm}

procedure TForm_Generic.FormActivate(Sender: TObject);
begin
  Self.SetInitialState;
end;

procedure TForm_Generic.FormKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_RETURN:
    begin
      if not (Shift = [ssCtrl]) then
      begin
        SetEnterAsTab;
      end;
    end;
  end;
end;

procedure TForm_Generic.SetEnterAsTab;
var
  lContext: TRttiContext;
  lType: TRttiType;
  lField: TRttiField;
  lFieldPointer: Pointer;
  lWinControl: TWinControl;
begin
  lContext := TRttiContext.Create();
  try
    lType := lContext.GetType(Self.ClassType);
    for lField in lType.GetFields do
    begin
      lFieldPointer := Self.FieldAddress(lField.Name);

      if lFieldPointer = nil then continue;
      if not (TObject(lFieldPointer^) is TWinControl) then continue;

      lWinControl := TWinControl(lFieldPointer^);

      if not lWinControl.Focused then continue;

      SelectNext(lWinControl, True, True);
      break
    end;
  finally
    lContext.Free;
  end;
end;


procedure TForm_Generic.ShowWarning(AMessage: String; AColor: TColor;
  AField: TLabel);
begin
  AField.Visible := True;
  AField.Font.Color := AColor;
  AField.Caption := AMessage;
end;

end.
