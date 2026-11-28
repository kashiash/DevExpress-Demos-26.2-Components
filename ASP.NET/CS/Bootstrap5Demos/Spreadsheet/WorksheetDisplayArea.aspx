<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_WorksheetDisplayArea" Codebehind="WorksheetDisplayArea.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="WorksheetDisplayArea">
        <script runat="server">
            protected void SpreadsheetWorksheetDisplayArea_Load(object sender, EventArgs e) {
                SpreadsheetDisplayArea.WorksheetDisplayArea.SetSize(0, 6, 20);
            }
        </script>
        <dx:BootstrapSpreadsheet ID="SpreadsheetDisplayArea" runat="server" ShowConfirmOnLosingChanges="false"
            OnLoad="SpreadsheetWorksheetDisplayArea_Load">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>
