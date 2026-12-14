unit View.Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage, Vcl.StdCtrls, ShellAPI;

type
  TPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastros1: TMenuItem;
    Movimentaes1: TMenuItem;
    Movimentaes2: TMenuItem;
    Fiscal1: TMenuItem;
    Empresas1: TMenuItem;
    Empresas2: TMenuItem;
    Pessoas1: TMenuItem;
    Pessoas2: TMenuItem;
    Subgruposdeprodutos1: TMenuItem;
    Subgruposdeprodutos2: TMenuItem;
    Vendas1: TMenuItem;
    Contasareceber1: TMenuItem;
    Configuraes1: TMenuItem;
    Configuraes2: TMenuItem;
    Panel1: TPanel;
    Panel2: TPanel;
    Image1: TImage;
    Panel3: TPanel;
    Link: TLabel;
    Label1: TLabel;
    procedure LinkClick(Sender: TObject);
    procedure LinkMouseEnter(Sender: TObject);
    procedure LinkMouseLeave(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Principal: TPrincipal;

implementation

{$R *.dfm}

procedure TPrincipal.LinkClick(Sender: TObject);
begin
  ShellExecute(0, nil, PChar(TLabel(Sender).Caption), '', '', SW_SHOWNORMAL);
end;

procedure TPrincipal.LinkMouseEnter(Sender: TObject);
begin
  TLabel(Sender).Font.Color := clRed;
end;

procedure TPrincipal.LinkMouseLeave(Sender: TObject);
begin
  TLabel(Sender).Font.Color := clDefault;
end;

end.
