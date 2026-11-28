using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxCaptcha_Features : Page {
        const int MaxCharacterSetLength = 50;
        const string CaptchaCssPostfixSessionName = "6aad54c0-25ef-11df-8a39-0800200c9a66";
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 370,
                RightBlockWidth = 420,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                Session[CaptchaCssPostfixSessionName] = Captcha.CssPostfix;
                tbCharacterSet.Text = Captcha.CharacterSet;
                seCodeLength.Value = Captcha.CodeLength;
                cbFontFamily.Value = Captcha.ChallengeImage.FontFamily;
                InitializeAppearanceEditors();
            }
            if (Captcha.CssPostfix != (string)Session[CaptchaCssPostfixSessionName]) {
                InitializeAppearanceEditors();
                Captcha.IsValid = true;
                Session[CaptchaCssPostfixSessionName] = Captcha.CssPostfix;
            }
            ASPxButtonApply.Theme = DemoHelper.Instance.Theme;
        }

        protected void btnApply_Click(object sender, EventArgs e) {
            int parseResult = 0;
            if(tbCharacterSet.IsValid)
                Captcha.CharacterSet = tbCharacterSet.Text;
            if (int.TryParse(seCodeLength.Text, out parseResult))
                Captcha.CodeLength = parseResult;
            Captcha.ChallengeImage.FontFamily = cbFontFamily.Value.ToString();
            Captcha.ChallengeImage.ForegroundColor = ceForegroundColor.Color;
            Captcha.ChallengeImage.BackgroundColor = ceBackgroundColor.Color;
            Captcha.ChallengeImage.BorderColor = ceBorderColor.Color;
            if (int.TryParse(seBorderWidth.Text, out parseResult))
                Captcha.ChallengeImage.BorderWidth = parseResult;
            Captcha.ValidationSettings.SetFocusOnError = chbSetFocusOnError.Checked;
            Captcha.IsValid = true;
        }

        protected void InitializeAppearanceEditors() {
            ceForegroundColor.Color = Captcha.ChallengeImage.ForegroundColor;
            ceBackgroundColor.Color = Captcha.ChallengeImage.BackgroundColor;
            ceBorderColor.Color = Captcha.ChallengeImage.BorderColor;
            seBorderWidth.Value = Captcha.ChallengeImage.BorderWidth;
        }
    }
}
