Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.XtraPrinting

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_Toolbar
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal args As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
            Dim toolbar = Grid.Toolbars.FindByName("toolbar")
            Dim toolbarSearchItem = toolbar.Items.FindByName("toolbarItemSearch")
            Dim searchButtonEdit = CType(toolbarSearchItem.FindControl("tbToolbarSearch"), ASPxButtonEdit)
            searchButtonEdit.Buttons(0).Image.IconID = If(ASPxWebControl.GlobalTheme <> "Office365Dark", "dashboards_zoom_svg_gray_16x16", "dashboards_zoom_svg_white_16x16")
        End Sub
        Protected Sub Grid_ToolbarItemClick(ByVal source As Object, ByVal e As ASPxGridToolbarItemClickEventArgs)

            Dim grid_Renamed As ASPxGridView = DirectCast(source, ASPxGridView)
            Select Case e.Item.Name
                Case "CustomExportToXLS"
                    grid_Renamed.ExportXlsToResponse(New XlsExportOptions())
                Case "CustomExportToXLSX"
                    grid_Renamed.ExportXlsxToResponse(New XlsxExportOptions())
                Case Else
            End Select
        End Sub
    End Class
End Namespace
