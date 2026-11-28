Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.ASPxHtmlEditor
Imports System.Linq
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_Placeholders
        Inherits Page

        Private Const SelectedIndex As Integer = 1

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 200, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                HtmlEditor.Html = HtmlEditorUtils.GetHtml(Me, "Features/TemplateHtml.html")
                HtmlEditor.Settings.AllowPreview = False
                InitListBox(ListBox)
            End If
        End Sub
        Protected Sub RoundPanel_ContentCallback(ByVal source As Object, ByVal e As RoundPanelContentCallbackEventArgs)

            Dim context_Renamed = New NorthwindContext()
            Dim employee As Employee = context_Renamed.Employees.First(Function(s) s.FirstName = e.Parameter)
            Dim html = ASPxHtmlEditor.ASPxHtmlEditor.ReplacePlaceholders(HtmlEditor.Html, employee)
            RoundPanel.Controls.Add(New LiteralControl(html))
        End Sub

        Private Sub InitListBox(ByVal ListBox As ASPxListBox)

            Dim context_Renamed = New NorthwindContext()
            For Each employee As Employee In context_Renamed.Employees
                ListBox.Items.Add(String.Format("{0}: {1}", employee.FirstName, employee.HomePhone), employee.FirstName)
            Next employee
            ListBox.ClientEnabled = False
            ListBox.SelectedIndex = SelectedIndex
        End Sub
    End Class
End Namespace
