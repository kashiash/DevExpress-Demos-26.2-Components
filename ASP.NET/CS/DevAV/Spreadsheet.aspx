<%@ Page Language="C#" MasterPageFile="~/Root.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Spreadsheet" Codebehind="Spreadsheet.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="RootPlaceHolder" Runat="Server">
<div class="spreadsheetContainer">
    <dx:ASPxSpreadsheet ID="SpreadsheetControl" runat="server" ClientInstanceName="spreadsheet" Height="800" OnCallback="SpreadsheetControl_Callback" />
</div>
</asp:Content>
