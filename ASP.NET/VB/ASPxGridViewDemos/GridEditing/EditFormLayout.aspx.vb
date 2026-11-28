Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_EditFormLayout
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1300)
            If Not IsPostBack Then
                grid.StartEdit(2)
            End If
        End Sub

        Protected Sub grid_EditFormLayoutCreated(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewEditFormLayoutEventArgs)
            Dim gridView As ASPxGridView = TryCast(sender, ASPxGridView)
            Dim layoutGroupDismissal As LayoutGroup = CType(e.FindLayoutItemOrGroup("DismissalInformation"), LayoutGroup)

            If layoutGroupDismissal Is Nothing Then
                Return
            End If

            If gridView.IsNewRowEditing Then
                layoutGroupDismissal.Visible = False
                Return
            End If
            Dim fireDate = gridView.GetRowValues(e.RowVisibleIndex, "FireDate")
            layoutGroupDismissal.ClientVisible = fireDate IsNot Nothing AndAlso CDate(fireDate) <> Date.MinValue
        End Sub

        Protected Sub grid_CellEditorInitialize(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewEditorEventArgs)
            Dim gridView As ASPxGridView = TryCast(sender, ASPxGridView)
            If e.Column.FieldName = "FireDate" Then
                Dim fireDateEditor As ASPxDateEdit = TryCast(e.Editor, ASPxDateEdit)
                fireDateEditor.ClientEnabled = Not grid.IsNewRowEditing
                fireDateEditor.ClearButton.DisplayMode = ClearButtonDisplayMode.OnHover
                fireDateEditor.ClientSideEvents.ValueChanged = "onDismissalDateChanged"
            End If
        End Sub
    End Class
End Namespace
