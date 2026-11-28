Imports System
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_Categories
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1046)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            If IsCallback Then
                System.Threading.Thread.Sleep(1000)
            End If

            VerticalGrid.SettingsBehavior.AllowExpandAnimation = chbEnableAnimation.Checked
            VerticalGrid.SettingsBehavior.AllowRowExpanding = chbAllowExpanding.Checked
            VerticalGrid.Settings.MergeHeaderIndents = chbShowIndents.Checked
            VerticalGrid.Settings.ShowCategoryIndents = VerticalGrid.Settings.MergeHeaderIndents
            VerticalGrid.Settings.RecordWidth = If(Utils.IsLargeTheme, 200, 185)

            Dim rowLoadingMode = If(chbEnableCallbackMode.Checked, VerticalGridRowLoadingMode.Callback, VerticalGridRowLoadingMode.Full)
            If (Not VerticalGrid.Settings.RowLoadingMode.Equals(rowLoadingMode)) AndAlso rowLoadingMode.Equals(VerticalGridRowLoadingMode.Callback) Then ' TODO VG instant vb
                CollapseCategoriesForCallbackMode()
            End If

            VerticalGrid.Settings.RowLoadingMode = rowLoadingMode
            Dim headphones = DevExpress.Web.Demos.HeadphonesDataProvider.SelectHeadphones().Take(4)
            VerticalGrid.DataSource = headphones
            VerticalGrid.DataBind()
        End Sub

        Protected Sub CollapseCategoriesForCallbackMode()
            Dim categories = VerticalGrid.Rows.OfType(Of VerticalGridCategoryRow)()
            For Each category In categories
                category.Expanded = False
            Next category
        End Sub
    End Class
End Namespace
