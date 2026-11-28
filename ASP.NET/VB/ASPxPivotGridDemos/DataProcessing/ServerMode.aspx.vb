Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ServerModeDemo
        Inherits Page

        Shared Sub New()
            PivotGridServerModeDataGenerator.Register()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim ready As Boolean = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not ready
            Demo.Visible = ready
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ASPxLabel3.Theme = DemoHelper.Instance.Theme
            ASPxLabel4.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub ASPxPivotGrid1_CustomCallback(ByVal sender As Object, ByVal e As PivotGridCustomCallbackEventArgs)
            ASPxPivotGrid1.ReloadData()
        End Sub

        Protected Sub EntityServerModeDataSource_Selecting(ByVal sender As Object, ByVal e As DevExpress.Data.Linq.LinqServerModeDataSourceSelectEventArgs)
            e.KeyExpression = "SaleID"
        End Sub
    End Class
End Namespace
