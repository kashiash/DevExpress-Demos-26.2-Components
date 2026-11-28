Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_ImportExport
        Inherits Page

        Private Const DocumentUrl As String = "~/Content/Demo/SampleImportDocument.rtf"
        Private Const ContentFolder As String = "~/UploadFiles/Imported"

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(900)
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Features/ImportExport.html")
                DocumentHyperLink.NavigateUrl = DocumentUrl
                DocumentHyperLink.Text = DocumentUrl
                ContentFolderLabel.Text = ContentFolder
            End If
            ASPxButton1.Theme = DemoHelper.Instance.Theme
            ASPxLabel1.Theme = DemoHelper.Instance.Theme
            ASPxLabel2.Theme = DemoHelper.Instance.Theme
            DocumentHyperLink.Theme = DemoHelper.Instance.Theme
            ASPxLabel3.Theme = DemoHelper.Instance.Theme
            ContentFolderLabel.Theme = DemoHelper.Instance.Theme
            ImportStylesComboBox.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub ImportButton_Click(ByVal sender As Object, ByVal e As EventArgs)
            DemoHtmlEditor.Import(DocumentUrl, ImportStylesComboBox.Value.ToString() = "inline", ContentFolder)
        End Sub
    End Class
End Namespace
