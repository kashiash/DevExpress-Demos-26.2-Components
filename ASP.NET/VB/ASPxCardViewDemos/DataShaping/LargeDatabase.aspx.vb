Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Data_LargeDatabase
        Inherits System.Web.UI.Page

        Shared Sub New()
            EmailDataGenerator.Register()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            Dim ready As Boolean = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not ready
            Demo.Visible = ready
            DemoTopOptions.Visible = ready
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CardView.DataSourceID = If(rbEntityDevExpress.Checked, "EntityServerModeDataSource", "EntityDataSource")
            rbEntityMS2008.Theme = DemoHelper.Instance.Theme
            rbEntityDevExpress.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
