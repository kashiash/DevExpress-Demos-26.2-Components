Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.XtraPrinting

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_ContextMenu
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal args As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
            If Not IsPostBack Then
                Grid.DataBind()
                Grid.ExpandRow(1)
            End If
        End Sub
        Protected Sub Grid_ContextMenuInitialize(ByVal sender As Object, ByVal e As ASPxGridViewContextMenuInitializeEventArgs)
            If e.MenuType = GridViewContextMenuType.Rows Then
                Dim exportMenuItem = e.ContextMenu.Items.FindByCommand(GridViewContextMenuCommand.ExportMenu)
                exportMenuItem.Items.Add("Custom export to XLS(WYSIWYG)", "CustomExportToXLS").Image.IconID = "export_exporttoxls_16x16"
            End If
        End Sub
        Protected Sub Grid_ContextMenuItemClick(ByVal sender As Object, ByVal e As ASPxGridViewContextMenuItemClickEventArgs)
            If e.Item.Name = "CustomExportToXLS" Then
                Grid.ExportXlsToResponse(New XlsExportOptions())
            End If
        End Sub
    End Class
End Namespace
