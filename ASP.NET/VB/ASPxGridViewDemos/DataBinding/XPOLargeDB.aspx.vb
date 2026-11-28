Imports System
Imports System.Web.UI.WebControls
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_XPOLargeDB
        Inherits Page

        Shared Sub New()
            EmailDataGenerator.Register()
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            Dim ready As Boolean = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not ready
            GridContainer.Visible = ready
            OptionsFormLayout.Visible = ready
            XpoDataSource1.Session = XpoHelper.GetNewSession()

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1450)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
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
