using System;
using System.Collections.Generic;
using System.Web.UI;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap {
    // TODO rename file
    public abstract class BasePage : System.Web.UI.Page {
        public abstract string PageName { get; }
        public abstract FilterBag FilterBag { get; }

        public abstract IEnumerable<FilterControlColumn> GetFilterColumns();
        public abstract void OnFilterChanged();

        public virtual bool ContentHasScroll { get { return false; } }
        public virtual bool ContentHasBorder { get { return true; } }
        public virtual bool HasSearchPanel { get { return true; } }

        public virtual void SaveEditFormChanges(string args) { }
        public virtual void DeleteEntry(string args) { }
        public virtual void PrepareToolbarItem(DevExpress.Web.MenuItem menuItem) { }

        public bool CanHighlightField(string fieldName) {
            return FilterBag.SearchFieldNames.Contains(fieldName);
        }
        public string HighlightSearchText(string text) {
            return !string.IsNullOrWhiteSpace(text) ? DemoUtils.HighlightSearchText(text, FilterBag.SearchText) : text;
        }
    }

    public abstract class MasterDetailPage : BasePage {
        public abstract MasterUserControl MasterUC { get; }
        public abstract DetailUserControl DetailUC { get; }

        public long SelectedItemID { get { return MasterUC.SelectedItemID; } }
        public void Update() {
            MasterUC.Update(); // should force update detail
        }
        public virtual void UpdateDetail() {
            if(DetailUC != null)
                DetailUC.Update();
        }
    }
    public abstract class MasterUserControl : ViewUserControl {
        public new MasterDetailPage OwnerPage { get { return Page as MasterDetailPage; } }

        protected virtual void UpdateDetail() {
            OwnerPage.UpdateDetail();
        }
    }
    public abstract class DetailUserControl : ViewUserControl {
        public new MasterDetailPage OwnerPage { get { return Page as MasterDetailPage; } }
        public override long SelectedItemID { get { return OwnerPage.SelectedItemID; } set { } }
    }

    public abstract class ViewUserControl : UserControl {
        public abstract void Update();

        public BasePage OwnerPage { get { return Page as BasePage; } }
        public virtual long SelectedItemID { get; set; }
        protected FilterBag Filter { get { return OwnerPage != null ? OwnerPage.FilterBag : null; } }
    }

    public abstract class EditFormUserControl : UserControl {
        public abstract long SaveChanges(string args);
    }
}
