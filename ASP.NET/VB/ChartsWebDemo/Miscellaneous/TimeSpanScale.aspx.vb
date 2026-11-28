Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class TimeSpanScale
        Inherits ChartBasePage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            WebChartControl1.DataSource = XMLUtils.LoadDataTableFromXml("BostonMarathon.xml", "Athlete")
            WebChartControl1.DataBind()
        End Sub
    End Class
End Namespace
