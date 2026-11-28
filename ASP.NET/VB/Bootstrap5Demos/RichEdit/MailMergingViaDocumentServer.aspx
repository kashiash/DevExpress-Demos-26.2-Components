<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_MailMergingViaDocumentServer" Codebehind="MailMergingViaDocumentServer.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MailMergingViaDocumentServer">
        <script runat="server">
            Dim documentId As String = "mailMergeDocId"
            Protected Sub RichEditMailMergeViaDocumentServer_Load(ByVal sender As Object, ByVal e As EventArgs)
                If Not IsPostBack Then
                    Dim documentServer As New RichEditDocumentServer()
                    documentServer.LoadDocument(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\MailMergeTemplate.docx"))
                    documentServer.Options.MailMerge.DataSource = GetData()
                    Using stream As New MemoryStream()
                        documentServer.MailMerge(stream, DevExpress.XtraRichEdit.DocumentFormat.OpenXml)
                        stream.Position = 0
                        DevExpress.Web.Office.DocumentManager.CloseDocument(documentId)
                        RichEditMailMergeViaDocumentServer.Open(documentId, DevExpress.XtraRichEdit.DocumentFormat.OpenXml, Function() stream)
                    End Using
                End If
            End Sub
            Function GetData() As List(Of Employee)
                Return (New NorthwindContextSL()).Employees.ToList()
            End Function
        </script>
        <dx:BootstrapRichEdit ID="RichEditMailMergeViaDocumentServer" runat="server" ReadOnly="true" RibbonMode="None" ShowStatusBar="false"
            Settings-HorizontalRuler-Visibility="Hidden" ShowConfirmOnLosingChanges="false" OnLoad="RichEditMailMergeViaDocumentServer_Load">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>