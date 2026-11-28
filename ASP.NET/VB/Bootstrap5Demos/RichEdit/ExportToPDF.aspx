<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_ExportToPDF" Codebehind="ExportToPDF.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ExportToPDF">
        <script runat="server">
            Protected Sub ButtonPDF_Click(ByVal sender As Object, ByVal e As EventArgs)
                Using stream As New MemoryStream()
                    RichEditExportToPDF.ExportToPdf(stream)
                    DevExpress.Web.Internal.HttpUtils.WriteFileToResponse(Page, stream, "ExportedDocument", True, "pdf")
                End Using
            End Sub
        </script>
        <dx:BootstrapButton runat="server" Text="Export to PDF" ID="ButtonPDF" OnClick="ButtonPDF_Click">
            <CssClasses Icon="far fa-file-pdf" Control="mb-2" />
        </dx:BootstrapButton>
        <dx:BootstrapRichEdit ID="RichEditExportToPDF" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>