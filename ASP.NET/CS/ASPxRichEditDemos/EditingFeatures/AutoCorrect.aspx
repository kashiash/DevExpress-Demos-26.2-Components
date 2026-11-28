<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoAutoCorrect" Codebehind="AutoCorrect.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnAutoCorrect(s, e) {           
            switch (e.text) {
                case "dxlogo":
                    DemoRichEdit.selection.intervals = [e.interval];
                    DemoRichEdit.commands.insertPicture.execute("../Content/logo.png");
                    e.handled = true;
                    break;
                case "bldtxt":
                    DemoRichEdit.selection.intervals = [e.interval];
                    DemoRichEdit.commands.changeFontBold.execute(true);
                    DemoRichEdit.commands.insertText.execute("Bold Text");
                    DemoRichEdit.commands.changeFontBold.execute(false);
                    e.handled = true;
                    break;
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRichEdit ID="DemoRichEdit" ClientInstanceName="DemoRichEdit" runat="server" Width="100%" Height="700px"
        ActiveTabIndex="0" ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender">
        <ClientSideEvents AutoCorrect="OnAutoCorrect" />
        <Settings>
            <AutoCorrect CorrectTwoInitialCapitals="true" DetectUrls="true" EnableAutomaticNumbering="true" ReplaceTextAsYouType="true">
                <ReplaceInfoCollectionSettings CaseSensitive="false">
                    <AutoCorrectReplaceInfoCollection>
                        <dx:ASPxRichEditAutoCorrectReplaceInfo What="(c)" With="©" />
                        <dx:ASPxRichEditAutoCorrectReplaceInfo What="wnwd" With="well-nourished, well-developed" />
                        <dx:ASPxRichEditAutoCorrectReplaceInfo What="pctus" With="Please do not hesitate to contact us again in case of any further questions" />
                    </AutoCorrectReplaceInfoCollection>
                </ReplaceInfoCollectionSettings>
            </AutoCorrect>
        </Settings>
    </dx:ASPxRichEdit>
</asp:Content>
