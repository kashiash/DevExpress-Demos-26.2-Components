Imports System
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_RevenueAnalisysChart
        Inherits ViewUserControl

        Public Property UseFilter() As Boolean
        Public ReadOnly Property FilterExpression() As String
            Get
                Return If(UseFilter, Filter.GetExpression(False), String.Empty)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RevenueAnalysisChart.DataSource = DataProvider.GetRevenueAnalisysData(FilterExpression)
        End Sub
        Public Overrides Sub Update()
        End Sub
    End Class
End Namespace
