Imports DevExpress.Web.Demos
Imports DevExpress.Web.Office
Imports DevExpress.XtraRichEdit
Imports System
Imports System.IO
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class RichEditDemoDocumentProtection
        Inherits System.Web.UI.Page

        Private documentName As String = "DocumentProtection.docx"

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Settings.Authentication.UserName = cmbUser.Value.ToString()
            DemoRichEdit.Settings.RangePermissions.Visibility = If(chbVisibility.Checked, RichEditRangePermissionVisibility.Visible, RichEditRangePermissionVisibility.Hidden)
            DemoRichEdit.Settings.RangePermissions.HighlightBracketsColor = ceHighlightBracketsColor.Color
            DemoRichEdit.Settings.RangePermissions.HighlightColor = ceHighlightColor.Color
            If Not IsPostBack Then
                RichEditDemoUtils.HideFileTab(DemoRichEdit)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, documentName))
            End If
        End Sub
        Protected Sub cmbUser_ValueChanged(ByVal sender As Object, ByVal e As EventArgs)
            If Not String.IsNullOrEmpty(DemoRichEdit.DocumentId) Then
                DocumentManager.CloseDocument(DemoRichEdit.DocumentId)
            End If
            DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, documentName))
        End Sub
        Protected Sub DemoRichEdit_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Focus()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
    End Class
End Namespace
