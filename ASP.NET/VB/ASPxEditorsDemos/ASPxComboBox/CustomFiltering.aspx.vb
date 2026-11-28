Imports DevExpress.Data.Filtering
Imports DevExpress.Web.Demos
Imports System
Imports System.Linq
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxComboBox_CustomFiltering
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(350)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800)
        End Sub

        Protected Sub CmbWithServerFiltering_CustomFiltering(ByVal sender As Object, ByVal e As DevExpress.Web.ListEditCustomFilteringEventArgs)
            Dim words() As String = e.Filter.Split(New Char() { " "c }, StringSplitOptions.RemoveEmptyEntries)
            Dim columns() As String = { "CompanyName", "Country" }
            e.FilterExpression = GroupOperator.And(words.Select(Function(w) GroupOperator.Or(columns.Select(Function(c) New FunctionOperator(FunctionOperatorType.Contains, New OperandProperty(c), w))))).ToString()
            e.CustomHighlighting = columns.ToDictionary(Function(c) c, Function(c) words)
        End Sub
    End Class
End Namespace
