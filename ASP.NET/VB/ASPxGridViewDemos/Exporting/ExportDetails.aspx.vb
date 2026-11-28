Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_ExportDetails
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not IsPostBack Then
                ddlExportMode.Items.AddRange(System.Enum.GetNames(GetType(GridViewDetailExportMode)))
                ddlExportMode.Text = GridViewDetailExportMode.Expanded.ToString()
                grid.DataBind()
                grid.DetailRows.ExpandRow(0)
            End If
            grid.SettingsDetail.ExportMode = DirectCast(System.Enum.Parse(GetType(GridViewDetailExportMode), ddlExportMode.Text), GridViewDetailExportMode)
            ddlExportMode.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub detailGrid_BeforePerformDataSelect(ByVal sender As Object, ByVal e As EventArgs)
            Session("CategoryID") = (TryCast(sender, ASPxGridView)).GetMasterRowKeyValue()
        End Sub
    End Class
End Namespace
