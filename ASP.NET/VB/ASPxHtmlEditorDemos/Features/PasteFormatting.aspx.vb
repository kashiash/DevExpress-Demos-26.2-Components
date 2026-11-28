Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_PasteFormatting
        Inherits Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditorUtils.SetHtml(Me, DemoHtmlEditor, "Features/PasteFormatting.html")
                cbEnablePasteOptions.Checked = DemoHtmlEditor.SettingsHtmlEditing.EnablePasteOptions
                cbPasteMode.Value = CInt((DemoHtmlEditor.SettingsHtmlEditing.PasteMode))
            Else
                DemoHtmlEditor.SettingsHtmlEditing.EnablePasteOptions = cbEnablePasteOptions.Checked
                DemoHtmlEditor.SettingsHtmlEditing.PasteMode = CType(CInt((cbPasteMode.Value)), HtmlEditorPasteMode)
            End If
            cbPasteMode.Theme = DemoHelper.Instance.Theme
            cbEnablePasteOptions.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
