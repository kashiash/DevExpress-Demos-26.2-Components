Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_Charts_ProductsOpportunitiesChart
        Inherits UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            OpportunitiesChart.DataSource = DataProvider.GetOpportunitiesChartData()
        End Sub
    End Class
End Namespace
