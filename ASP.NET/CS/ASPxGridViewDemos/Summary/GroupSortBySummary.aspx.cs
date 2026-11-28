using System;
using System.Linq;
using System.Collections.Generic;
using System.Web.UI;
using DevExpress.Data;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Summary_SoryBySummary : Page {

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(!IsPostBack) {
                FillGroupSummarySortInfo(grid);
                grid.JSProperties["cpGroupInfoSortState"] = SerializeGroupInfoSortState(grid.GroupSummarySortInfo.ToList());
            }        
        }

        protected void grid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e) {
            if(e.Column.FieldName == "Total") {
                decimal price = (decimal)e.GetListSourceFieldValue("UnitPrice");
                int quantity = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"));
                e.Value = price * quantity;
            }
        }

        protected void grid_Init(object sender, EventArgs e) {
            var gridView = (ASPxGridView)sender;
            if(hiddenFieldState.Contains("GroupSummarySortState") && hiddenFieldState["GroupSummarySortState"] != null) {
                RestoreGroupInfoSortState(gridView, hiddenFieldState["GroupSummarySortState"].ToString());
            }
        }

        protected void grid_AfterPerformCallback(object sender, ASPxGridViewAfterPerformCallbackEventArgs e) {
            if(e.CallbackName == "SORT") {
                var gridView = (ASPxGridView)sender;
                FillGroupSummarySortInfo(gridView);
                gridView.JSProperties["cpGroupInfoSortState"] = SerializeGroupInfoSortState(gridView.GroupSummarySortInfo.ToList());
            }
        }


        public void AddGroupSummarySortInfo(ASPxGridView gridView, string sortColumnName, string groupColumnName, DevExpress.Data.ColumnSortOrder sortOrder) {
            var sortInfo = new ASPxGroupSummarySortInfo();
            sortInfo.SortOrder = sortOrder;

            sortInfo.SummaryItem = gridView.GroupSummary[sortColumnName];
            sortInfo.GroupColumn = groupColumnName;
            gridView.GroupSummarySortInfo.AddRange(sortInfo);
        }

        public void FillGroupSummarySortInfo(ASPxGridView gridView) {
            gridView.GroupSummarySortInfo.Clear();
            var sortedColumns = gridView.GetSortedColumns();
            var groupedColumns = gridView.GetGroupedColumns();

            foreach(var sortColumn in sortedColumns) {
                if(sortColumn.GroupIndex < 0 && gridView.GroupSummary[sortColumn.FieldName] != null) {
                    foreach(var groupColumn in groupedColumns) {
                        AddGroupSummarySortInfo(gridView, sortColumn.FieldName, groupColumn.FieldName, sortColumn.SortOrder);
                    }
                }
            }
        }

        public string SerializeGroupInfoSortState(List<ASPxGroupSummarySortInfo> sortInfo) {
            List<string> serializedSortInfoValues = new List<string>();
            foreach(var item in sortInfo) {
                serializedSortInfoValues.Add(String.Format("{0},{1},{2}", item.GroupColumn, item.SummaryItem.FieldName, item.SortOrder));
            }
            return String.Join("|", serializedSortInfoValues);
        }

        public void RestoreGroupInfoSortState(ASPxGridView gridView, string serializedString) {
            string[] serializedSortInfoCollection = serializedString.Split(new char[] { '|' }, StringSplitOptions.RemoveEmptyEntries);
            for(int i = 0; i < serializedSortInfoCollection.Length; i++) {
                string[] serializedSortInfoParams = serializedSortInfoCollection[i].Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
                if(serializedSortInfoParams.Length > 2) {
                    AddGroupSummarySortInfo(gridView, serializedSortInfoParams[1], serializedSortInfoParams[0], serializedSortInfoParams[2] == "Ascending" ? DevExpress.Data.ColumnSortOrder.Ascending : DevExpress.Data.ColumnSortOrder.Descending);
                }
            }
        }
    }
}
