<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ToolbarsAndUI_ReadingViewMode" Codebehind="ReadingViewMode.aspx.cs" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomTopHeadHolder">
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSpreadsheet ID="Spreadsheet" runat="server" ClientInstanceName="Spreadsheet"
        Width="100%" Height="700px" ShowConfirmOnLosingChanges="False" RibbonMode="Ribbon"
        OnViewModeChanging="Spreadsheet_ViewModeChanging">
        <SettingsView Mode="Reading" />
    </dx:ASPxSpreadsheet>
</asp:Content>
