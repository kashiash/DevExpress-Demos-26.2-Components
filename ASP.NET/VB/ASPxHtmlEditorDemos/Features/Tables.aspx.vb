Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_SpellChecking
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Features/Tables.html")

                DemoHtmlEditor.Toolbars.Add(HtmlEditorToolbar.CreateStandardToolbar1())
                DemoHtmlEditor.Toolbars.Add(HtmlEditorToolbar.CreateStandardToolbar2())
                DemoHtmlEditor.Toolbars.Add(HtmlEditorToolbar.CreateTableToolbar())

                UpdateVisibility()
            End If
            rbTableToolbar.Theme = DemoHelper.Instance.Theme
            rbTableOperationsBtn.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub rbTable_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            UpdateVisibility()
        End Sub

        Protected Sub UpdateVisibility()
            Dim showTableToolbar As Boolean = rbTableToolbar.Checked
            DemoHtmlEditor.Toolbars("TableToolbar").Visible = showTableToolbar
            DemoHtmlEditor.Toolbars("StandardToolbar1").Items.FindByText("Insert Table").Visible = Not showTableToolbar
        End Sub
    End Class
End Namespace
