Imports System
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class DataFiltering
        Inherits ChartBasePage

        Private Const filterPrefix As String = "FILTER:"

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                CreateFilterColumns()
                filter.FilterExpression = WebChartControl1.SeriesTemplate.FilterString
            End If
        End Sub
        Private Sub CreateFilterColumns()
            filter.BindToSource(GetType(DevAVDataItem))
            filter.Columns.Remove("Cost")
            filter.Columns.Remove("ProductCategory")
            filter.Columns.Remove("SaleDate")
            filter.Columns.Remove("Region")
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If e.Parameter.StartsWith(filterPrefix) Then
                WebChartControl1.SeriesTemplate.FilterString = e.Parameter.Substring(filterPrefix.Length)
            End If
        End Sub
    End Class
End Namespace
