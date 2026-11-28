Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class GroupingSorting_MergingGroups
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            Grid.SettingsBehavior.MergeGroupsMode = If(hMergedGroupsCheckBox.Checked, GridViewMergeGroupsMode.Always, GridViewMergeGroupsMode.Disabled)

            hMergedGroupsCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
