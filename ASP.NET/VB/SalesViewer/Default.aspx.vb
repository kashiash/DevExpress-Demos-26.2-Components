Imports System
Imports System.Threading.Tasks
Imports System.Web.Hosting
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Internal

Namespace DevExpress.Web.Demos
    Partial Public Class _Default
        Inherits BasePage

        Protected Overrides ReadOnly Property IsPopulateDatabasePage() As Boolean
            Get
                Return True
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ' The settings are defined in the Page_Load event to override ASPxProgressBar skin's settings specified in the MetropolisBlue theme
            Progress.ShowPosition = True
            Progress.Height = Unit.Pixel(32)
        End Sub

        Protected Sub Callback_Callback(ByVal source As Object, ByVal e As CallbackEventArgs)
            e.Result = HtmlConvertor.ToJSON(GetCallbackResult(e.Parameter))
        End Sub
        Private Function GetCallbackResult(ByVal parameter As String) As Object
            If parameter = "create" Then
                If Not IsDatabasePopulating Then
                    IsDatabasePopulating = True
                    HostingEnvironment.QueueBackgroundWorkItem(Sub(t)
                        DataContext.SalesContext.PopulateDatabaseIfNecessary()
                        IsDatabasePopulated = True
                        IsDatabasePopulating = False
                    End Sub)
                    Return True
                Else
                    Return False
                End If
            ElseIf parameter = "progress" Then
                Return If((Not IsDatabasePopulated), DataContext.SalesContext.DatabasePopulatingProgressPercentValue, -1)
            End If
            Throw New ArgumentException("Wrong parameter")
        End Function
    End Class
End Namespace
