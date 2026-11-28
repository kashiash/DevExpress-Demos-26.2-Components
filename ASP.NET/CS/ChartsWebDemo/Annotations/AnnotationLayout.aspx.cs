using System;
using DevExpress.XtraCharts;

namespace DevExpress.Web.Demos {
    public partial class AnnotationLayout : ChartBasePage {
        protected void Page_Load(object sender, EventArgs e) {
            ImageAnnotation annotation = (ImageAnnotation)WebChartControl1.AnnotationRepository.GetElementByName("Mars");
            annotation.Image.ImageUrl = "~/Content/Demo/Mars.png";
        }
    }
}
