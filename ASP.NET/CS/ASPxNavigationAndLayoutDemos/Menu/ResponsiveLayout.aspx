<%@ Page Language="C#" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.ResponsiveLayout"  Codebehind="ResponsiveLayout.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .separator {
            background-color: #D0D0D0;
        }
        .separatorHover {
            background-color: #A0A0A0;
        }
        .dxTheme-Office365Dark .separator {
            background-color: #222222;
        }
        .dxTheme-Office365Dark .separatorHover {
            background-color: #181818;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div style="width:100%; padding-bottom: 10px">
        <dx:ASPxLabel runat="server" ID="dxDescription" Text="Drag the horizontal slider to resize the menu and see how it adapts to different width values." Width="100%" />
    </div>    
    <dx:ASPxSplitter ID="Splitter" runat="server" Height="330px" ResizingMode="Live" Width="100%" CssClass="dxs-splitter">
        <Styles Pane-Paddings-Padding="0px" Pane-Paddings-PaddingRight="15px"
            Pane-Border-BorderWidth="0px"
            Separator-CssClass="separator" Separator-HoverStyle-CssClass="separatorHover">
        </Styles>
        <Images>
            <VerticalSeparatorButton ToolTip="Drag the slider to resize the menu" />
        </Images>
        <Panes>
            <%--start highlighted block--%>
            <dx:SplitterPane Size="90%" MinSize="230px" ContentUrl="ResponsiveLayoutPage.aspx" PaneStyle-CssClass="dxs-contentPane">
            </dx:SplitterPane>
            <%--end highlighted block--%>
            <dx:SplitterPane PaneStyle-CssClass="dxs-resizePane">
            </dx:SplitterPane>
        </Panes>
    </dx:ASPxSplitter>
</asp:Content>
