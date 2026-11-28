Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_Resizing
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnCountMode = RecalculateColumnCountMode.ChildGroups, .ColumnMinWidth = 320, .RightBlockWidth = 250})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Features/Resizing.html")
            End If

            DemoHtmlEditor.SettingsResize.AllowResize = cbAllowResize.Checked
            DemoHtmlEditor.SettingsResize.MinWidth = Decimal.ToInt32(seMinWidth.Number)
            DemoHtmlEditor.SettingsResize.MaxWidth = Decimal.ToInt32(seMaxWidth.Number)
            DemoHtmlEditor.SettingsResize.MinHeight = Decimal.ToInt32(seMinHeight.Number)
            DemoHtmlEditor.SettingsResize.MaxHeight = Decimal.ToInt32(seMaxHeight.Number)
        End Sub
    End Class
End Namespace
