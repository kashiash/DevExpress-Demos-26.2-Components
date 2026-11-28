<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ApplicationScenarios_DocumentBrowsing" Codebehind="DocumentBrowsing.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" Runat="Server">
    <script type="text/javascript">
        var postponedCallbackRequired = false;
        function OnSelectedFileChanged(s, e) {
            if(e.file) {
                if(!spreadsheet.InCallback())
                    spreadsheet.PerformCallback();
                else
                    postponedCallbackRequired = true;
            }
        }
        function OnSpreadsheetEndCallback(s, e) {
            if(postponedCallbackRequired) {
                spreadsheet.PerformCallback();
                postponedCallbackRequired = false;
            }
        }
        function OnExceptionOccurred(s, e) {
            e.handled = true;
            alert(e.message);
            window.location.reload();
        }
    </script>
    <div style="padding-bottom:5px;">
        <dx:ASPxLabel ID="info" runat="server" Text="Navigate through folders and select a document to open with the Spreadsheet." />
    </div>
    <dx:ASPxFileManager ID="FileManager" runat="server" Height="250px" Width="100%" OnFileUploading="FileManager_FileUploading">
        <Settings AllowedFileExtensions=".xlsx,.xls,.xlsb,.csv" InitialFolder="XLSX" />
        <SettingsEditing AllowDownload="true" />
        <ClientSideEvents SelectedFileChanged="OnSelectedFileChanged" CallbackError="OnExceptionOccurred"></ClientSideEvents>
    </dx:ASPxFileManager>
    <br />
    <dx:ASPxSpreadsheet ID="Spreadsheet" ClientInstanceName="spreadsheet" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false"
        Width="100%" Height="700px" ShowFormulaBar="false" RibbonMode="OneLineRibbon" OnCallback="Spreadsheet_Callback">
        <ClientSideEvents EndCallback="OnSpreadsheetEndCallback"></ClientSideEvents>
    </dx:ASPxSpreadsheet>
</asp:Content>
