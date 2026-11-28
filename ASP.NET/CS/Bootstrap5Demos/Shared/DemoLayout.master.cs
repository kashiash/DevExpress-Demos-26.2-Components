using System;
using System.Collections.Generic;
using System.Web;
using System.Linq;
using System.Xml.Linq;
using DevExpress.Web.Bootstrap;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System.Web.UI;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class DemoLayout : System.Web.UI.MasterPage {
        public class ThemeGroupItemTemplate : ITemplate {
            string Text { get; set; }
            public ThemeGroupItemTemplate(string text) {
                Text = text;
            }
            void ITemplate.InstantiateIn(Control container) {
                container.Controls.Add(new LiteralControl(Text));
            }
        }
        protected void Page_Load(object sender, EventArgs e) {
            Page.Header.DataBind();

            FillSectionsMenu();
            FillThemesMenu();
            FillResolutions();

            themeLink.Attributes["href"] = string.Format("../Content/{0}bootstrap.min.css", DemoUtils.CurrentTheme.ToLowerInvariant().Contains(DemoUtils.DefaultTheme) ? "" : (DemoUtils.CurrentTheme + "/"));
            body.Attributes["class"] = string.Format("theme-{0}{1}", DemoUtils.CurrentTheme.ToLower().Replace("/", "-"), DemoUtils.NeedCollapseNav ? " collapse-nav" : "");
        }

        protected void FillSectionsMenu() {
            if(BootstrapUtils.CurrentDemoSections == null || BootstrapUtils.CurrentDemoSections.Count() < 2)
                submenubar.Visible = false;
            else {
                foreach(var section in BootstrapUtils.CurrentDemoSections) {
                    var item = subMenu.Items.Add(section.Title, section.Key);
                    if(section.IsNew)
                        item.Badge.Text = "New";
                    if(section.IsUpdated)
                        item.Badge.Text = "Upd";
                }
            }
        }
        public string GetBadgeMarkup(BootstrapMenuItem item) {
#pragma warning disable DX0025 // not a path (and no traversal here)
            if(!string.IsNullOrEmpty(item.Badge.Text))
                return string.Format("<span class=\"badge-secondary badge\"><span>{0}</span></span>", item.Badge.Text);
#pragma warning restore DX0025
            return string.Empty;
        }
        protected void FillThemesMenu() {
            var currentTheme = DemoUtils.CurrentTheme;
            foreach(var theme in BootstrapThemesModel.Current.Themes4) {
                var item = themesMenu.Items.Add(theme.Title, theme.Name);
                if(!theme.IsGroup) {
                    item.IconCssClass = theme.Name.Replace("/", "-");
                    if(theme.Name == currentTheme)
                        item.Selected = true;
                }
                else {
                    item.CssClass = "theme-group";
                    item.Template = new ThemeGroupItemTemplate(item.Text);
                }
            }
        }
        protected void FillResolutions() {
            var currentResolution = DemoUtils.CurrentResolution;
            screenSizeLbl.Visible = !DemoUtils.IsMobileDevice;
            screenSizeCmb.Visible = !DemoUtils.IsMobileDevice;
            foreach(Resolution resolution in Enum.GetValues(typeof(Resolution)))
                screenSizeCmb.Items.Add(DemoUtils.GetResolutionDescription(resolution), resolution);
            screenSizeCmb.Value = DemoUtils.CurrentResolution.ToString();
        }
    }
}
