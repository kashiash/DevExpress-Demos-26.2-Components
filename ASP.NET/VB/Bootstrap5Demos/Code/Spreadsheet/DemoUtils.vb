Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Linq
Imports DevExpress.Spreadsheet
Imports DevExpress.Web
Imports DevExpress.Web.ASPxSpreadsheet
Imports DevExpress.Web.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Public NotInheritable Class SpreadsheetDemoUtils

        Private Sub New()
        End Sub

        Public Shared Sub HideFileTab(ByVal spreadsheet As BootstrapSpreadsheet)
            spreadsheet.CreateDefaultRibbonTabs(True)
            RemoveRibbonTab(spreadsheet, GetType(BSSRFileTab))
        End Sub

        Public Shared Sub CreateOverviewRibbon(ByVal spreadsheet As BootstrapSpreadsheet)
            spreadsheet.CreateDefaultRibbonTabs(True)
            RemoveRibbonTab(spreadsheet, GetType(BSSRFileTab))
            RemoveRibbonTab(spreadsheet, GetType(BSSRPageLayoutTab))
        End Sub

        Private Shared Sub RemoveRibbonTab(ByVal spreadsheet As BootstrapSpreadsheet, ByVal tabTypeToRemove As Type)
            For Each tab As RibbonTab In spreadsheet.RibbonTabs
                If tabTypeToRemove.IsAssignableFrom(tab.GetType()) Then
                    spreadsheet.RibbonTabs.Remove(tab)
                    Exit For
                End If
            Next tab
        End Sub

        Public Shared Sub HideAllTabsExceptFileAndPageLayout(ByVal spreadsheet As BootstrapSpreadsheet)
            spreadsheet.CreateDefaultRibbonTabs(True)

            ShowRibbonItemsOnly(spreadsheet, New Type() { GetType(BSSRFilePrintCommand), GetType(BSSRPageSetupMarginsCommand), GetType(BSSRPageSetupOrientationCommand), GetType(BSSRPageSetupPaperKindCommand), GetType(BSSRPrintGridlinesCommand), GetType(BSSRPrintHeadingsCommand) })
        End Sub

        Public Shared Sub HideAllTabsExceptHomeAndView(ByVal spreadsheet As BootstrapSpreadsheet)
            HideAllTabsExceptTabs(spreadsheet, New Type() { GetType(BSSRHomeTab), GetType(BSSRViewTab) })
        End Sub

        Public Shared Sub HideAllTabsExceptHomeAndFormulas(ByVal spreadsheet As BootstrapSpreadsheet)
            HideAllTabsExceptTabs(spreadsheet, New Type() { GetType(BSSRHomeTab), GetType(BSSRFormulasTab) })
        End Sub

        Public Shared Sub HideAllTabsExceptReview(ByVal spreadsheet As BootstrapSpreadsheet)
            HideAllTabsExceptTabs(spreadsheet, New Type() { GetType(BSSRReviewTab) })
        End Sub

        Public Shared Sub HideAllTabsExceptTabs(ByVal spreadsheet As BootstrapSpreadsheet, ByVal exceptTabs() As Type)
            spreadsheet.CreateDefaultRibbonTabs(True)
            Dim allTabs() As Type = { GetType(BSSRHomeTab), GetType(BSSRFileTab), GetType(BSSRInsertTab), GetType(BSSRPageLayoutTab), GetType(BSSRFormulasTab), GetType(BSSRDataTab), GetType(BSSRViewTab), GetType(BSSRReviewTab) }
            For Each tabType In allTabs
                If Not exceptTabs.Contains(tabType) Then
                    RemoveRibbonTab(spreadsheet, tabType)
                End If
            Next tabType
        End Sub

        Public Shared Sub HidePageLayoutTab(ByVal spreadsheet As BootstrapSpreadsheet)
            RemoveRibbonTab(spreadsheet, GetType(BSSRPageLayoutTab))
        End Sub

        Public Shared Sub HideFormulasTab(ByVal spreadsheet As BootstrapSpreadsheet)
            RemoveRibbonTab(spreadsheet, GetType(BSSRFormulasTab))
        End Sub

        Private Shared Sub HideRibbonItems(ByVal spreadsheet As BootstrapSpreadsheet, ByVal itemTypes() As Type)
            ProcessRibbonItems(spreadsheet, itemTypes, False)
        End Sub
        Private Shared Sub ShowRibbonItemsOnly(ByVal spreadsheet As BootstrapSpreadsheet, ByVal itemTypes() As Type)
            ProcessRibbonItems(spreadsheet, itemTypes, True)
        End Sub
        Private Shared Sub ProcessRibbonItems(ByVal spreadsheet As BootstrapSpreadsheet, ByVal targetTypes() As Type, ByVal removeNotInList As Boolean)
            Dim groups = New List(Of RibbonGroup)()
            Dim items = New List(Of RibbonItemBase)()

            Dim tabs As List(Of RibbonTab) = spreadsheet.RibbonTabs.ToList()
            For Each tab As RibbonTab In tabs
                groups.AddRange(tab.Groups)
            Next tab
            For Each group As RibbonGroup In groups
                items.AddRange(group.Items)
            Next group

            RemoveItemsByTypes(items, targetTypes, removeNotInList)
            RemoveEmptyGroups(groups)
            RemoveEmptyTabs(spreadsheet, tabs)
        End Sub

        Private Shared Sub RemoveItemsByTypes(ByVal items As List(Of RibbonItemBase), ByVal targetTypes() As Type, ByVal removeNotInList As Boolean)
            Dim targetItem = New List(Of RibbonItemBase)()
            Dim itemsNotInList = New List(Of RibbonItemBase)()
            GroupItemsByType(items, targetTypes, targetItem, itemsNotInList)

            If removeNotInList Then
                RemoveItems(itemsNotInList)
            Else
                RemoveItems(targetItem)
            End If

        End Sub

        Private Shared Sub GroupItemsByType(ByVal items As List(Of RibbonItemBase), ByVal targetTypes() As Type, ByVal targetItem As List(Of RibbonItemBase), ByVal itemsNotInList As List(Of RibbonItemBase))
            For Each item As RibbonItemBase In items
                If targetTypes.Contains(item.GetType()) Then
                    targetItem.Add(item)
                Else
                    itemsNotInList.Add(item)
                End If
            Next item
        End Sub

        Private Shared Sub RemoveItems(ByVal items As List(Of RibbonItemBase))
            For Each item As RibbonItemBase In items
                item.Group.Items.Remove(item)
            Next item
        End Sub
        Private Shared Sub RemoveEmptyGroups(ByVal groups As List(Of RibbonGroup))
            For Each group As RibbonGroup In groups
                If group.Items.IsEmpty Then
                    group.Tab.Groups.Remove(group)
                End If
            Next group
        End Sub
        Private Shared Sub RemoveEmptyTabs(ByVal spreadsheet As BootstrapSpreadsheet, ByVal tabs As List(Of RibbonTab))
            For Each tab As RibbonTab In tabs
                If tab.Groups.IsEmpty Then
                    spreadsheet.RibbonTabs.Remove(tab)
                End If
            Next tab
        End Sub
    End Class
End Namespace
