Imports System
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Features_ToolbarMode
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "ToolbarItems/ComboBox.html")
            Else
                Dim toolbarMode As String = cbToolbarMode.Value.ToString()
                DemoHtmlEditor.Settings.SettingsRibbonToolbar.OneLineMode = toolbarMode = "OneLineRibbon"
                If DemoHtmlEditor.Settings.SettingsRibbonToolbar.OneLineMode Then
                    DemoHtmlEditor.ToolbarMode = HtmlEditorToolbarMode.Ribbon
                Else
                    DemoHtmlEditor.ToolbarMode = DirectCast(System.Enum.Parse(GetType(HtmlEditorToolbarMode), toolbarMode), HtmlEditorToolbarMode)
                End If
            End If
            cbToolbarMode.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
