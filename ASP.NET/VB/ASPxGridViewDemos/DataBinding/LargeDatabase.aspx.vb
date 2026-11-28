Imports System
Imports System.Web.UI.WebControls
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_LargeDatabase
        Inherits Page

        Shared Sub New()
            EmailDataGenerator.Register()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1450)
            Dim ready As Boolean = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not ready
            Demo.Visible = ready
            DemoTopOptions.Visible = ready
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            grid.DataSourceID = If(rbEntityDevExpress.Checked, "EntityServerModeDataSource", "EntityDataSource")
            rbEntityMS2008.Theme = DemoHelper.Instance.Theme
            rbEntityDevExpress.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub grid_CustomColumnDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewColumnDisplayTextEventArgs)
            If e.Column.FieldName = "Size" Then
                e.DisplayText = Utils.FormatSize(e.Value)
            End If
        End Sub

        Protected Sub grid_SummaryDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewSummaryDisplayTextEventArgs)
            If e.Item.FieldName = "Size" Then
                e.Text = String.Format("Sum = {0}", Utils.FormatSize(e.Value))
            End If
        End Sub
    End Class
End Namespace
