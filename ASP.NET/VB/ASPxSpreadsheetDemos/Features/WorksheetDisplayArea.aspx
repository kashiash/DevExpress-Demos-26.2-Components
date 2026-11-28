<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_WorksheetDisplayArea" Codebehind="WorksheetDisplayArea.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSpreadsheet ID="Spreadsheet" runat="server" Width="100%" Height="700px" 
        RibbonMode="OneLineRibbon" ShowConfirmOnLosingChanges="false">
    </dx:ASPxSpreadsheet>
</asp:Content>