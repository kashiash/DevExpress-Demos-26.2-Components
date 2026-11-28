using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Shared_CodeSampleEditor : System.Web.UI.UserControl {
        class CodeSample {
            public CodeSample(string _scenario, string _codeSnippet) {
                Scenario = _scenario;
                CodeSnippet = _codeSnippet;
            }

            public string Scenario { get; set; } 
            public string CodeSnippet { get; set; }
        }

        public void SetCodeSamples(IEnumerable<object> codeSamples) {
            var codeSamplesList = new List<CodeSample>();
            foreach(var codeSample in codeSamples) {
                codeSamplesList.Add(new CodeSample(DataBinder.GetPropertyValue(codeSample, "Scenario").ToString(), 
                    DataBinder.GetPropertyValue(codeSample, "CodeSnippet").ToString()));
            }
            if(codeSamplesList.Count > 0) {
                CodeSampleRepeater.DataSource = codeSamplesList;
                CodeSampleRepeater.DataBind();
                DataBind();
            }
        }
    }
}
