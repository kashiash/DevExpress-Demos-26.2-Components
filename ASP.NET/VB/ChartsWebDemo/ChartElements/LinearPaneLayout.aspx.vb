Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class LinearPaneLayout
        Inherits ChartBasePage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            WebChartControl1.DataSource = WebSitePerformanceIndicator.Data
            WebChartControl1.DataBind()
        End Sub
    End Class
End Namespace
