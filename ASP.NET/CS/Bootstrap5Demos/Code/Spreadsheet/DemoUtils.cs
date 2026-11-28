using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using DevExpress.Spreadsheet;
using DevExpress.Web;
using DevExpress.Web.ASPxSpreadsheet;
using DevExpress.Web.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public static class SpreadsheetDemoUtils {
        public static void HideFileTab(BootstrapSpreadsheet spreadsheet) {
            spreadsheet.CreateDefaultRibbonTabs(true);
            RemoveRibbonTab(spreadsheet, typeof(BSSRFileTab));
        }

        public static void CreateOverviewRibbon(BootstrapSpreadsheet spreadsheet) {
            spreadsheet.CreateDefaultRibbonTabs(true);
            RemoveRibbonTab(spreadsheet, typeof(BSSRFileTab));
            RemoveRibbonTab(spreadsheet, typeof(BSSRPageLayoutTab));
        }

        static void RemoveRibbonTab(BootstrapSpreadsheet spreadsheet, Type tabTypeToRemove) {
            foreach(RibbonTab tab in spreadsheet.RibbonTabs) {
                if(tabTypeToRemove.IsAssignableFrom(tab.GetType())) {
                    spreadsheet.RibbonTabs.Remove(tab);
                    break;
                }
            }
        }

        public static void HideAllTabsExceptFileAndPageLayout(BootstrapSpreadsheet spreadsheet) {
            spreadsheet.CreateDefaultRibbonTabs(true);

            ShowRibbonItemsOnly(spreadsheet,
                new Type[] {
                        typeof(BSSRFilePrintCommand),
                        typeof(BSSRPageSetupMarginsCommand),
                        typeof(BSSRPageSetupOrientationCommand),
                        typeof(BSSRPageSetupPaperKindCommand),
                        typeof(BSSRPrintGridlinesCommand),
                        typeof(BSSRPrintHeadingsCommand)
                }
            );
        }

        public static void HideAllTabsExceptHomeAndView(BootstrapSpreadsheet spreadsheet) {
            HideAllTabsExceptTabs(spreadsheet, new Type[] { typeof(BSSRHomeTab), typeof(BSSRViewTab) });
        }

        public static void HideAllTabsExceptHomeAndFormulas(BootstrapSpreadsheet spreadsheet) {
            HideAllTabsExceptTabs(spreadsheet, new Type[] { typeof(BSSRHomeTab), typeof(BSSRFormulasTab) });
        }

        public static void HideAllTabsExceptReview(BootstrapSpreadsheet spreadsheet) {
            HideAllTabsExceptTabs(spreadsheet, new Type[] { typeof(BSSRReviewTab) });
        }

        public static void HideAllTabsExceptTabs(BootstrapSpreadsheet spreadsheet, Type[] exceptTabs) {
            spreadsheet.CreateDefaultRibbonTabs(true);
            Type[] allTabs = {
                    typeof(BSSRHomeTab),
                    typeof(BSSRFileTab),
                    typeof(BSSRInsertTab),
                    typeof(BSSRPageLayoutTab),
                    typeof(BSSRFormulasTab),
                    typeof(BSSRDataTab),
                    typeof(BSSRViewTab),
                    typeof(BSSRReviewTab)
                };
            foreach(var tabType in allTabs) {
                if(!exceptTabs.Contains(tabType))
                    RemoveRibbonTab(spreadsheet, tabType);
            }
        }

        public static void HidePageLayoutTab(BootstrapSpreadsheet spreadsheet) {
            RemoveRibbonTab(spreadsheet, typeof(BSSRPageLayoutTab));
        }

        public static void HideFormulasTab(BootstrapSpreadsheet spreadsheet) {
            RemoveRibbonTab(spreadsheet, typeof(BSSRFormulasTab));
        }

        private static void HideRibbonItems(BootstrapSpreadsheet spreadsheet, Type[] itemTypes) {
            ProcessRibbonItems(spreadsheet, itemTypes, false);
        }
        private static void ShowRibbonItemsOnly(BootstrapSpreadsheet spreadsheet, Type[] itemTypes) {
            ProcessRibbonItems(spreadsheet, itemTypes, true);
        }
        private static void ProcessRibbonItems(BootstrapSpreadsheet spreadsheet, Type[] targetTypes, bool removeNotInList) {
            var groups = new List<RibbonGroup>();
            var items = new List<RibbonItemBase>();

            List<RibbonTab> tabs = spreadsheet.RibbonTabs.ToList();
            foreach(RibbonTab tab in tabs) {
                groups.AddRange(tab.Groups);
            }
            foreach(RibbonGroup group in groups) {
                items.AddRange(group.Items);
            }

            RemoveItemsByTypes(items, targetTypes, removeNotInList);
            RemoveEmptyGroups(groups);
            RemoveEmptyTabs(spreadsheet, tabs);
        }

        private static void RemoveItemsByTypes(List<RibbonItemBase> items, Type[] targetTypes, bool removeNotInList) {
            var targetItem = new List<RibbonItemBase>();
            var itemsNotInList = new List<RibbonItemBase>();
            GroupItemsByType(items, targetTypes, targetItem, itemsNotInList);

            if(removeNotInList)
                RemoveItems(itemsNotInList);
            else
                RemoveItems(targetItem);

        }

        private static void GroupItemsByType(List<RibbonItemBase> items, Type[] targetTypes, List<RibbonItemBase> targetItem, List<RibbonItemBase> itemsNotInList) {
            foreach(RibbonItemBase item in items) {
                if(targetTypes.Contains(item.GetType()))
                    targetItem.Add(item);
                else
                    itemsNotInList.Add(item);
            }
        }

        private static void RemoveItems(List<RibbonItemBase> items) {
            foreach(RibbonItemBase item in items)
                item.Group.Items.Remove(item);
        }
        private static void RemoveEmptyGroups(List<RibbonGroup> groups) {
            foreach(RibbonGroup group in groups) {
                if(group.Items.IsEmpty)
                    group.Tab.Groups.Remove(group);
            }
        }
        private static void RemoveEmptyTabs(BootstrapSpreadsheet spreadsheet, List<RibbonTab> tabs) {
            foreach(RibbonTab tab in tabs) {
                if(tab.Groups.IsEmpty)
                    spreadsheet.RibbonTabs.Remove(tab);
            }
        }
    }
}
