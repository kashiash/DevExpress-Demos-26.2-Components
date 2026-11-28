Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_LargeDatabase
        Inherits Page

        Shared Sub New()
            EmailDataGenerator.Register()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            rbEntityMS2008.Theme = DemoHelper.Instance.Theme
            rbEntityDevExpress.Theme = DemoHelper.Instance.Theme
            Dim ready As Boolean = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not ready
            Demo.Visible = ready
            DemoTopOptions.Visible = ready
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            VerticalGrid.Settings.HeaderAreaWidth = If(Utils.IsLargeTheme, 130, 100)
            VerticalGrid.DataSourceID = If(rbEntityDevExpress.Checked, "EntityServerModeDataSource", "EntityDataSource")
        End Sub

        Protected Sub grid_CustomRowDisplayText(ByVal sender As Object, ByVal e As ASPxVerticalGridRowDisplayTextEventArgs)
            If e.Row.FieldName = "Size" Then
                e.DisplayText = Utils.FormatSize(e.Value)
            End If
        End Sub
    End Class
End Namespace
