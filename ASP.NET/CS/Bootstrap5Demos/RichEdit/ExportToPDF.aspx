<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_ExportToPDF" Codebehind="ExportToPDF.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ExportToPDF">
        <script runat="server">
            protected void ButtonPDF_Click(object sender, EventArgs e) {
                using(MemoryStream stream = new MemoryStream()) {
                    RichEditExportToPDF.ExportToPdf(stream);
                    DevExpress.Web.Internal.HttpUtils.WriteFileToResponse(Page, stream, "ExportedDocument", true, "pdf");
                }
            }
        </script>
        <dx:BootstrapButton runat="server" Text="Export to PDF" ID="ButtonPDF" OnClick="ButtonPDF_Click">
            <CssClasses Icon="far fa-file-pdf" Control="mb-2" />
        </dx:BootstrapButton>
        <dx:BootstrapRichEdit ID="RichEditExportToPDF" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
