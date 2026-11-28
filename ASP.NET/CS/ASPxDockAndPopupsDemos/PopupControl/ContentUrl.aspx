<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PopupControl_ContentUrl" Codebehind="ContentUrl.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script type="text/javascript">
        function onPopupShown(s, e) {
            var windowInnerWidth = window.innerWidth;
            if(s.GetWidth() > windowInnerWidth) {
                s.SetWidth(windowInnerWidth - 4);
                s.UpdatePosition();
            }
        }
    </script>
    <table style="width: 100%; height:300px" id="popupArea">
        <tr>
            <td style="text-align: center; cursor: pointer">
                <dx:ASPxImage ID="Image1" runat="server" BackColor="Transparent" Height="32px" ImageUrl="~/PopupControl/Images/mail32x32.gif"
                    Width="32px" style="margin: -10px 8px" />Click here to send us a message...
            </td>
        </tr>
    </table>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" AllowDragging="True" AllowResize="True"
        CloseAction="CloseButton" ContentUrl="~/PopupControl/ContentUrlFeedForm.aspx"
        EnableViewState="False" PopupElementID="popupArea" PopupHorizontalAlign="Center"
        PopupVerticalAlign="Middle" ShowFooter="True" ShowOnPageLoad="True" 
        Width="400px" Height="325px" MinWidth="310px" MinHeight="280px" 
        FooterText="Try to resize the control using the resize grip or the control's edges"
        HeaderText="Feedback form" ClientInstanceName="FeedPopupControl" EnableHierarchyRecreation="True" FooterStyle-Wrap="True">
        <ContentStyle Paddings-Padding="0" />
        <ClientSideEvents Shown="onPopupShown"/>
    </dx:ASPxPopupControl>
</asp:Content>
