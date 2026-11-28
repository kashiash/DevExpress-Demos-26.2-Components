Imports System
Imports DevExpress.Web
Imports System.Web.UI
Imports System.Linq
Imports DevExpress.Web.ASPxTreeList
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_DateRangeHeaderFilter
        Inherits Page

        Private Shared WideThemes() As String = { "iOS", "Material", "Metropolis", "MetropolisBlue", "Moderno", "Mulberry", "SoftOrange" }

        Protected ReadOnly Property HeaderFilterMode() As GridHeaderFilterMode
            Get
                Return CType(cmbHeaderFilterMode.Value, GridHeaderFilterMode)
            End Get
        End Property
        Private ReadOnly Property IsWideHeaderFilterPopupContent() As Boolean
            Get
                Return Object.Equals(HeaderFilterMode, GridHeaderFilterMode.DateRangeCalendar) AndAlso WideThemes.Contains(Utils.CurrentTheme)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal r As EventArgs)
            CType(treeList.Columns("Date"), TreeListDataColumn).SettingsHeaderFilter.Mode = HeaderFilterMode
            treeList.SettingsPopup.HeaderFilter.Width = If(IsWideHeaderFilterPopupContent, 360, 300)
            treeList.SettingsPopup.HeaderFilter.Height = If(IsWideHeaderFilterPopupContent, 510, 320)
            cmbHeaderFilterMode.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub NewsGroupsDataSource_Init(ByVal sender As Object, ByVal e As EventArgs)
            NewsGroupDataProvider.RequireActualizeDates = True
        End Sub
    End Class
End Namespace
