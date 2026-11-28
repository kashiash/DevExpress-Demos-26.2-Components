Imports System
Imports System.Linq
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class CardView_LargeDataBase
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

        Protected Sub GridViewServerMode_CustomColumnDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewColumnDisplayTextEventArgs)
            If e.Column.FieldName = "Size" Then
                e.DisplayText = FormatByteSize(e.Value)
            End If
        End Sub

        Protected Sub GridViewServerMode_SummaryDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewSummaryDisplayTextEventArgs)
            If e.Item.FieldName = "Size" Then
                e.Text = String.Format("Sum = {0}", FormatByteSize(e.Value))
            End If
        End Sub

        Protected Function FormatByteSize(ByVal value As Object) As String
            Dim sizes() As String = { "B", "KB", "MB", "GB" }
            Dim len As Double = Convert.ToDouble(value)
            Dim order As Integer = 0
            order += 1
            Do While len >= 1024 AndAlso order < sizes.Length
                len = len / 1024
                order += 1
            Loop
            Return String.Format("{0:0.##} {1}", len, sizes(order))
        End Function
    End Class
End Namespace
