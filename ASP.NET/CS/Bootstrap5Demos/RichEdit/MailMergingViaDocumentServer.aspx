<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_MailMergingViaDocumentServer" Codebehind="MailMergingViaDocumentServer.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MailMergingViaDocumentServer">
        <script runat="server">
            string documentId = "mailMergeDocId";
            protected void RichEditMailMergeViaDocumentServer_Load(object sender, EventArgs e) {
                if(!IsPostBack) {
                    RichEditDocumentServer documentServer = new RichEditDocumentServer();
                    documentServer.LoadDocument(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\MailMergeTemplate.docx"));
                    documentServer.Options.MailMerge.DataSource = GetData();
                    using(MemoryStream stream = new MemoryStream()) {
                        documentServer.MailMerge(stream, DevExpress.XtraRichEdit.DocumentFormat.OpenXml);
                        stream.Position = 0;
                        DevExpress.Web.Office.DocumentManager.CloseDocument(documentId);
                        RichEditMailMergeViaDocumentServer.Open(documentId, DevExpress.XtraRichEdit.DocumentFormat.OpenXml, () => {
                            return stream;
                        });
                    }
                }
            }
            List<Employee> GetData() {
                return new NorthwindContextSL().Employees.ToList();
            }
        </script>
        <dx:BootstrapRichEdit ID="RichEditMailMergeViaDocumentServer" runat="server" ReadOnly="true" RibbonMode="None" ShowStatusBar="false"
            Settings-HorizontalRuler-Visibility="Hidden" ShowConfirmOnLosingChanges="false" OnLoad="RichEditMailMergeViaDocumentServer_Load">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
