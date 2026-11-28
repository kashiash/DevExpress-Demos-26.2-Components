<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoContextMenuCustomization" Codebehind="ContextMenuCustomization.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" Width="100%" Height="600px" ActiveTabIndex="0"
        ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender" RibbonMode="OneLineRibbon">
        <ClientSideEvents
            PopupMenuShowing="function(s, e) { RichEditPopupMenuShowing(s, e); }" 
            CustomCommandExecuted="function(s, e) { RichEditCustomCommandExecuted(s, e); }">
        </ClientSideEvents>
    </dx:ASPxRichEdit>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/ContextMenuCustomization.js") %>"></script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="chbShowContextMenu" ClientInstanceName="chbShowContextMenu" Text="Show Context Menu" Checked="true">
                <ClientSideEvents CheckedChanged="function(s,e) {
                    chbShowDefaultItems.SetEnabled(s.GetChecked());
                    }" />
            </dx:ASPxCheckBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chbShowDefaultItems" ClientInstanceName="chbShowDefaultItems" Text="Show Default Items" runat="server" Checked="false">
            </dx:ASPxCheckBox>
        </div>
    </div>
</asp:Content>
