Imports DevExpress.Data.Filtering
Imports DevExpress.Data.Filtering.Helpers
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_FilterBuilderCustomFunctions
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            IsSalesDiscountFunction.Register()
            DoesNotBeginWithFunction.Register()
            IsWeekendFunction.Register()
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1400)

            If Not IsPostBack Then
                grid.DataBind()
                grid.FilterExpression = "IsSalesDiscount([Discount])"
            End If
        End Sub
        Protected Sub grid_FilterControlOperationVisibility(ByVal sender As Object, ByVal e As FilterControlOperationVisibilityEventArgs)
            If e.PropertyInfo.PropertyName = "Discount" AndAlso e.FunctionType = FunctionOperatorType.Custom AndAlso e.CustomFunctionName = "IsSalesDiscount" Then
                e.Visible = True
            End If

            If e.PropertyInfo.PropertyName = "ProductName" OrElse e.PropertyInfo.PropertyName = "Country" Then
                Dim availableOperators As New List(Of ClauseType)() From {ClauseType.BeginsWith, ClauseType.Contains, ClauseType.DoesNotContain, ClauseType.Like}
                If availableOperators.Contains(e.Operation) OrElse (e.FunctionType = FunctionOperatorType.Custom AndAlso e.CustomFunctionName = "DoesNotBeginWith") Then
                    e.Visible = True
                Else
                    e.Visible = False
                End If
            End If

            If e.PropertyInfo.PropertyName = "OrderDate" AndAlso e.FunctionType = FunctionOperatorType.Custom AndAlso e.CustomFunctionName = "IsWeekend" Then
                e.Visible = True
            End If
        End Sub
        Protected Sub grid_DataBinding(ByVal sender As Object, ByVal e As EventArgs)
            DirectCast(sender, ASPxGridView).DataSource = NorthwindDemoDataProvider.GetInvoices()
        End Sub
    End Class
End Namespace
