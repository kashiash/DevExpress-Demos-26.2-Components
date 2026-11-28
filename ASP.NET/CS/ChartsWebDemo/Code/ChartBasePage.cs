using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class ChartBasePage : Page {
        const string ContentPlaceholderID = "ContentHolder";
        const string TopOptionsPlaceholderID = "ControlOptionsTopHolder";

        Control GetContentHolder(string placeholderID) {
            return Form.FindControl(placeholderID);
        }
        protected virtual int OptionsColumnMinWidth { get { return OptionsRightBlockWidth - 20; } }
        protected virtual int OptionsRightBlockWidth { get { return 300; } }
        protected virtual int OptionsControlAreaMaxWidth { get { return 764; } }
        protected virtual bool SupportsTopOptions { get { return false; } }

        protected virtual RecalculateColumnCountMode GetOptionsColumnCountMode(ASPxFormLayout optionsLayout) {
            return optionsLayout.Items.Count > 1 ? RecalculateColumnCountMode.RootGroup : RecalculateColumnCountMode.ChildGroups;
        }
        protected override void OnInit(EventArgs e) {
            base.OnInit(e);
            if (FindWebChartControl() != null) {
                Control demoToolbar = LoadControl("~/UserControls/ChartDemoToolbar.ascx");
                if (demoToolbar != null) {
                    string placeholderID = SupportsTopOptions ? TopOptionsPlaceholderID : ContentPlaceholderID;
                    Control phContent = GetContentHolder(placeholderID);
                    if (phContent != null)
                        phContent.Controls.AddAt(0, demoToolbar);
                }
            }
        }
        protected override void OnLoad(EventArgs e) {
            base.OnLoad(e);
            if (!IsPostBack) {
                DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(OptionsControlAreaMaxWidth);
                Control optionsHolder = Form.FindControl("ControlOptionsHolder");
                if (optionsHolder != null) {
                    ASPxFormLayout optionsLayout = optionsHolder.FindControl("OptionsFormLayout") as ASPxFormLayout;
                    if (optionsLayout != null) {
                        DemoHelper.Instance.PrepareControlOptions(optionsLayout, new ControlOptionsSettings {
                            ColumnMinWidth = OptionsColumnMinWidth,
                            RightBlockWidth = OptionsRightBlockWidth,
                            ColumnCountMode = GetOptionsColumnCountMode(optionsLayout)
                        });
                    }
                }
            }
        }
        public virtual WebChartControl FindWebChartControl() {
            Control phContent = GetContentHolder(ContentPlaceholderID);
            if (phContent == null)
                return null;
            return phContent.FindControl("WebChartControl1") as WebChartControl;
        }
        public virtual bool ShowPaletteComboBox() {
            return true;
        }
        public virtual void OnPaletteChanged() {
            //do nothing;
        }
    }
}
