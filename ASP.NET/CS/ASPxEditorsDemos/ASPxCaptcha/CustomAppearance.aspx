<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxCaptcha_CustomAppearance" Codebehind="CustomAppearance.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link rel="stylesheet" type="text/css" href="Css/CustomAppearance.css">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function getRefreshButton() {
            return document.getElementById("RefreshButton");
        }
        function onCaptchaBeginCallback(s,e) {
            var refreshButton = getRefreshButton();
            refreshButton.src="Images/refreshButtonAnimated.gif";
        }
        function onCaptchaEndCallback(s,e) {
            var refreshButton = getRefreshButton();
            refreshButton.src="Images/refreshButton.gif";
            document.getElementById("TbCode").value = "";
            document.querySelector("[id$='ValidateCodeMessage']").style.display = "none";
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <%--start highlighted block--%>
    <table class="horizontal-center-aligned">
        <tr>
            <td>
                <table class="mainTable">
                    <tr>
                        <td style="font-size: 0;">
                            <img id="RefreshButton" src="Images/refreshButton.gif" alt="Show another code" title="" class="refreshButton" onclick="captcha.Refresh();" />
                            <div class="captchaDiv">
                                <dx:ASPxCaptcha ID="Captcha" runat="server" SkinID="dummy" ClientInstanceName="captcha" CodeLength="6">
                                    <ChallengeImage BackgroundColor="Transparent" ForegroundColor="#676767" BorderWidth="0" Height="72" />
                                    <ValidationSettings EnableValidation="False"></ValidationSettings>
                                    <TextBox Visible="False" />
                                    <RefreshButton Visible="False"></RefreshButton>
                                    <LoadingPanel Enabled="False" />
                                    <ClientSideEvents BeginCallback="onCaptchaBeginCallback" EndCallback="onCaptchaEndCallback" />
                                </dx:ASPxCaptcha>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td class="labelCell">
                            <label for="TbCode">Type the code</label>
                        </td>
                    </tr>
                    <tr>
                        <td class="textBoxCell">
                            <input type="text" id="TbCode" name="tbCode" autocomplete="off" />
                        </td>
                    </tr>
                    <tr>
                        <td style="margin-top: 5px; height: 20px; vertical-align: middle; text-align: center">
                            <span id="ValidateCodeMessage" runat="server" enableviewstate="false"></span>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td style="padding-top: 10px; text-align: center;">
                <dx:ASPxButton ID="SubmitButton" runat="server" Text="Submit" Width="100" CssClass="submitButton" />
            </td>
        </tr>
    </table>
    <%--end highlighted block--%>
</asp:Content>
