<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_AutoCorrection" Codebehind="AutoCorrection.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="AutoCorrection">
        <script type="text/javascript">
            function OnAutoCorrect(s, e) { 
                switch (e.text) {
                    case "dxlogo":
                        s.selection.intervals = [e.interval];
                        s.commands.insertPicture.execute("../Content/logo.png");
                        e.handled = true;
                        break;
                    case "bldtxt":
                        s.selection.intervals = [e.interval];
                        s.commands.changeFontBold.execute(true);
                        s.commands.insertText.execute("Bold Text");
                        s.commands.changeFontBold.execute(false);
                        e.handled = true;
                        break;
                }
            }
        </script>
        <dx:BootstrapRichEdit ID="RichEditAutoCorrect" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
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
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
