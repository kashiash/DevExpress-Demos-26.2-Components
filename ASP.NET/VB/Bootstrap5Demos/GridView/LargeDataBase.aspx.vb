Imports System
Imports System.Linq
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_LargeDataBase
        Inherits System.Web.UI.Page

        Public Property IsDatabaseCreated() As Boolean

        Shared Sub New()
            EmailDataGenerator.Register()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            IsDatabaseCreated = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ExamplePlaceHolder.Visible = IsDatabaseCreated
            CreateDatabaseControl.Visible = Not IsDatabaseCreated
        End Sub
    End Class
End Namespace
