<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoSimpleView" Codebehind="SimpleView.aspx.vb" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        function onPaneInit(s, e) {
            if (window.matchMedia("screen and (max-width: 980px)").matches) {
                splitter.GetPaneByName('EmptyPane').Collapse(splitter.GetPaneByName('RichPane'))
                document.getElementById("ContentHolder_Splitter_1_S").style.display = "none";
            }
        }
    </script>
    <dx:ASPxSplitter ID="Splitter" runat="server" Height="600px" ClientInstanceName="splitter">
        <Styles 
            Pane-Paddings-Padding="0px"
            Pane-Paddings-PaddingRight="15px"
            Pane-Border-BorderWidth="0px"
            Separator-BackColor="#D0D0D0"
            Separator-HoverStyle-BackColor="#A0A0A0">
        </Styles>
        <panes>
            <dx:SplitterPane Size="90%" MinSize="150px" Name="RichPane">
                <ContentCollection>
                    <dx:SplitterContentControl runat="server" >
                        <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" ClientInstanceName="DemoRichEdit"
                            ActiveTabIndex="5" ShowConfirmOnLosingChanges="false"
                            Width="100%" Height="100%"
                            OnPreRender="DemoRichEdit_PreRender">
                            <Settings>
                                <Views ViewType="Simple"></Views>
                            </Settings>
                        </dx:ASPxRichEdit>
                    </dx:SplitterContentControl>
                </ContentCollection>
            </dx:SplitterPane>
            <dx:SplitterPane Name="EmptyPane">
                <ContentCollection>
                </ContentCollection>
            </dx:SplitterPane>
        </panes>
        <ClientSideEvents Init="onPaneInit" />
    </dx:ASPxSplitter>
</asp:Content>