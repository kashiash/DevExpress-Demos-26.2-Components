Imports System
Imports System.Linq
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.ASPxTreeList
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Editing_BatchEditing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200)

            treeList.SettingsEditing.BatchEditSettings.EditMode = DirectCast(System.Enum.Parse(GetType(GridViewBatchEditMode), EditModeCombo.Text, True), GridViewBatchEditMode)
            treeList.SettingsEditing.BatchEditSettings.StartEditAction = DirectCast(System.Enum.Parse(GetType(GridViewBatchStartEditAction), StartEditActionCombo.Text, True), GridViewBatchStartEditAction)

            If Not IsPostBack Then
                NewsGroupDataProvider.Restore()
                treeList.DataBind()
                treeList.ExpandToLevel(3)
            End If

            StartEditActionCombo.Theme = DemoHelper.Instance.Theme
            EditModeCombo.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub treeList_NodeInserted(ByVal sender As Object, ByVal e As DevExpress.Web.Data.ASPxDataInsertedEventArgs)
            Dim treeList = TryCast(sender, ASPxTreeList.ASPxTreeList)
            Dim threadID As Integer = NewsGroupDataProvider.Select().OfType(Of Threads)().Select(Function(t) t.ID).Max()
            treeList.SetBatchEditInsertedNodeKeyValue(threadID)
        End Sub
    End Class
End Namespace
