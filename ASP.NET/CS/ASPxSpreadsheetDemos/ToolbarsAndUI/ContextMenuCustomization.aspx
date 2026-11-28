<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ToolbarsAndUI_ContextMenuCustomization" Codebehind="ContextMenuCustomization.aspx.cs" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomTopHeadHolder">
    <script type="text/javascript" src="<%= Page.ResolveClientUrl("~/Scripts/ContextMenuCustomization.js") %>"></script>
    <script type="text/javascript">
        function PerformCallback(hintElement) {
            Callback.PerformCallback("", function(result) {
                ShowCallbackResultInHint(hintElement, result);
            });
        }
    </script>
    <style type="text/css">
        .cellHint {
            z-index: 100;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSpreadsheet runat="server" ID="Spreadsheet" ClientInstanceName="Spreadsheet"
            Width="100%" Height="550px" ShowConfirmOnLosingChanges="false"
            ShowFormulaBar="false" RibbonMode="None" ShowSheetTabs="false">
            <ClientSideEvents 
                PopupMenuShowing="function(s, e) { SpreadsheetPopupMenuShowing(s, e); }" 
                CustomCommandExecuted ="function(s, e) { SpreadsheetCustomCommandExecuted(s, e); }" />
        </dx:ASPxSpreadsheet>
    <dx:ASPxCallback runat="server" ID="Callback" ClientInstanceName="Callback" OnCallback="Callback_Callback" />
</asp:Content>
