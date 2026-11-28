Imports System
Imports System.IO
Imports DevExpress.Web.Demos
Imports DevExpress.XtraRichEdit
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class EditingFeatures_HyperlinksAndBookmarks
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Hyperlinks.rtf"))
            End If

            DemoRichEdit.Settings.Bookmarks.Visibility = If(chShowBookmarks.Checked, RichEditBookmarkVisibility.Visible, RichEditBookmarkVisibility.Hidden)
            DemoRichEdit.Settings.Bookmarks.Color = ColorEdit.Color
            ColorEdit.Theme = DemoHelper.Instance.Theme
            chShowBookmarks.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub DemoRichEdit_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Focus()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(DemoRichEdit)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

        End Sub
    End Class
End Namespace
