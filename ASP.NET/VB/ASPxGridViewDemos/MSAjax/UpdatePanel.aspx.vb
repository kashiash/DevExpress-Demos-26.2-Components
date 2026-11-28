Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web.UI
Imports System.Threading
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class MSAjax_UpdatePanel
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If IsPostBack Then
                Thread.Sleep(1500)
            End If

            cbYear.Theme = DemoHelper.Instance.Theme
            cbCountry.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub grid_CustomUnboundColumnData(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewColumnDataEventArgs)
            If e.Column.FieldName = "Total" Then
                Dim price As Decimal = CDec(e.GetListSourceFieldValue("UnitPrice"))
                Dim quantity As Integer = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"))
                e.Value = price * quantity
            End If
        End Sub
        Protected Sub cbCountry_DataBound(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                FillYears()
            End If
        End Sub
        Protected Sub cbCountry_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            Session("Country") = CStr(cbCountry.SelectedItem.Value)
            FillYears()
            grid.Selection.UnselectAll()
            grid.PageIndex = 0
            grid.DataBind()
        End Sub
        Protected Sub cbYear_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim year As Integer = 1995
            Session("AllYears") = Not Integer.TryParse(CStr(cbYear.SelectedItem.Value), year)
            Session("Year") = year
            grid.Selection.UnselectAll()
            grid.PageIndex = 0
            grid.DataBind()
        End Sub
        Public Function GetSelectedAmount() As String
            Dim result As Double = 0
            Dim totals As List(Of Object) = grid.GetSelectedFieldValues("Total")
            For i As Integer = 0 To totals.Count - 1
                If totals(i) Is Nothing OrElse totals(i) Is DBNull.Value Then
                    Continue For
                End If
                result += DirectCast(totals(i), Double)
            Next i
            Return String.Format("{0:c}", result)
        End Function
        Private Sub FillYears()
            Using context = New NorthwindContext()
                Dim countryName = CStr(cbCountry.SelectedItem.Value)
                Dim years = context.Orders.Where(Function(o) o.ShipCountry Is countryName).Select(Function(o) o.OrderDate.Value.Year.ToString()).Distinct().ToList()
                years.Insert(0, "All")
                cbYear.DataSource = years
                cbYear.DataBind()
            End Using
        End Sub
    End Class
End Namespace
