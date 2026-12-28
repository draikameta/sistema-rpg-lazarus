program rpg;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  {$IFDEF HASAMIGA}
  athreads,
  {$ENDIF}
  Interfaces, // this includes the LCL widgetset
  SysUtils, Forms, utokens_visual, UPrincipal, Ucore;

{$R *.res}

begin
  InicializarFontesVisuais(ExtractFilePath(ParamStr(0)), DetectarFlagFontFallback);
  RequireDerivedFormResource:=True;
  Application.Scaled:=True;
  {$PUSH}{$WARN 5044 OFF}
  Application.MainFormOnTaskbar:=True;
  {$POP}
  Application.Initialize;
  InicializarTemaInputsOS;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.

