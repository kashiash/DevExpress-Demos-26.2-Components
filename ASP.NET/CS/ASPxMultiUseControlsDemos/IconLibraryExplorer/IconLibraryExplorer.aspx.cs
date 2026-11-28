using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;
using DevExpress.Web.Internal;

namespace DevExpress.Web.Demos {
    public partial class Features_IconLibraryExplorer : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            if(!IsPostBack) Session.Clear();
            cardViewIcons.DataBind();
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1040);
        }

        protected void cardViewIcons_DataBinding(object sender, EventArgs e) {
            if(Session["ListOfIcons"] == null)
                Session["ListOfIcons"] = IconLibraryDataHelper.GenerateIconList();
            ((ASPxCardView)sender).DataSource = Session["ListOfIcons"];
        }

        protected void cardViewIconContainer_Init(object sender, EventArgs e) {
            HtmlGenericControl control = (HtmlGenericControl)sender;
            CardViewCardTemplateContainer container = control.NamingContainer as CardViewCardTemplateContainer;
            if(container != null) {
                var iconID = DataBinder.Eval(container.DataItem, "FullIconID");
                if(iconID != null && iconID.ToString().ToLower().Contains("svg_white"))
                    control.Attributes["class"] += " iconContainerGrayBackground";
            }
        }

        protected void cardViewIconID_Load(object sender, EventArgs e) {
            ASPxImage image = (ASPxImage)sender;
            CardViewCardTemplateContainer container = image.NamingContainer as CardViewCardTemplateContainer;
            if(container != null) {
                IconInfo currentDataItem = (IconInfo)container.CardView.GetRow(container.VisibleIndex);
                image.EmptyImage.IconID = currentDataItem.FullIconID;
            }
        }

        protected void listBoxIconDetails_Callback(object sender, CallbackEventArgsBase e) {
            List<IconInfo> iconDataSource = (List<IconInfo>)Session["ListOfIcons"];
            IconInfo currentIcon = cardViewIcons.GetRow(Convert.ToInt32(e.Parameter)) as IconInfo;
            if(currentIcon != null) {
                List<string> availableIDs = new List<string>() { currentIcon.FullIconID };
                availableIDs.AddRange(currentIcon.AdditionalIcons);

                ASPxListBox lb = (ASPxListBox)sender;
                lb.DataSource = availableIDs;
                lb.DataBindItems();
            }
        }

        protected void listBoxItemText_Load(object sender, EventArgs e) {
            ASPxTextBox tb = (ASPxTextBox)sender;
            ListEditItemTemplateContainer container = tb.NamingContainer as ListEditItemTemplateContainer;
            if(container != null) {
                var iconID = container.DataItem.ToString();
                tb.Text = iconID;
                tb.ClientInstanceName = "listBoxItemText_" + iconID;
            }
            tb.ClientSideEvents.Init = "onIconTextBoxInit";
        }

        protected void listBoxItemIcon_Load(object sender, EventArgs e) {
            ASPxImage image = (ASPxImage)sender;
            ListEditItemTemplateContainer container = image.NamingContainer as ListEditItemTemplateContainer;
            if(container != null) {
                string iconID = container.DataItem.ToString();
                image.EmptyImage.IconID = iconID;

                HtmlGenericControl parentDIV = image.Parent as HtmlGenericControl;
                if(parentDIV != null) {
                    parentDIV.Attributes["class"] = iconID.Contains("32x32") ? "height32" : "height16";
                    if(iconID != null && iconID.ToString().ToLower().Contains("svg_white"))
                        parentDIV.Attributes["class"] += " iconContainerGrayBackground";
                }
            }
        }

        protected void listBoxItemCopyButton_Load(object sender, EventArgs e) {
            ASPxButton button = (ASPxButton)sender;
            ListEditItemTemplateContainer container = button.NamingContainer as ListEditItemTemplateContainer;
            if(container != null) {
                string iconID = container.DataItem.ToString();
                button.ClientSideEvents.Click = "function (s, e) { listBoxItemText_" + iconID + ".SelectAll(); document.execCommand('copy'); hidePopupWindow(); }";
            }
        }
    }
}
