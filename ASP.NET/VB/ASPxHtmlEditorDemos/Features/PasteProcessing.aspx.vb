Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Features_PasteProcessing
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditor.Html = HtmlEditorUtils.GetHtml(Me, "Overview/Blueberry.html", False)
            End If

            HtmlEditor.Settings.AllowSaveBinaryImageToServer = AllowSaveBinaryImageToServerCb.Checked
            HtmlEditor.SettingsHtmlEditing.ProcessRtfContentPastingOnServer = ProcessRtfContentPastingOnServerCb.Checked

            HtmlEditor.SettingsHtmlEditing.PasteFiltering.StyleAttributes = StyleAttributesTokenBox.Tokens.ToArray()
            HtmlEditor.SettingsHtmlEditing.PasteFiltering.StyleAttributeFilterMode = CType(CInt((StyleAttributeFilterModeComboBox.Value)), HtmlEditorFilterMode)
        End Sub

        Protected Sub DemoHtmlEditor_RtfContentPastingProcessed(ByVal sender As Object, ByVal e As RtfContentPastingProcessedEventArgs)
            ' TODO: to demonstrate server side RTF paste processing
            System.Threading.Thread.Sleep(2000)
        End Sub
    End Class
End Namespace
