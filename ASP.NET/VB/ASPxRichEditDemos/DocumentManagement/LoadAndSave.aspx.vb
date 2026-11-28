Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class RichEditDemoLoadAndSave
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                DemoRichEdit.WorkDirectory = DirectoryManagmentUtils.DocumentBrowsingFolderPath
                DemoRichEdit.SettingsDocumentSelector.UploadSettings.Enabled = Not Utils.IsSiteMode
            End If
            If DemoRichEdit.WorkDirectory <> DirectoryManagmentUtils.DocumentBrowsingFolderPath Then
                DirectoryManagmentUtils.AssertTimeout()
            End If
        End Sub
        Protected Sub DemoRichEdit_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Focus()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
