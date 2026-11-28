<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_WorksheetDisplayArea" Codebehind="WorksheetDisplayArea.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="WorksheetDisplayArea">
        <script runat="server">
            Protected Sub SpreadsheetWorksheetDisplayArea_Load(ByVal sender As Object, ByVal e As EventArgs)
                SpreadsheetDisplayArea.WorksheetDisplayArea.SetSize(0, 6, 20)
            End Sub
        </script>
        <dx:BootstrapSpreadsheet ID="SpreadsheetDisplayArea" runat="server" ShowConfirmOnLosingChanges="false"
            OnLoad="SpreadsheetWorksheetDisplayArea_Load">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>