<%@ Control Language="C#" %>
<script runat="server">
    protected void Page_Init(object sender, EventArgs e) {
        if(HttpContext.Current != null && HttpContext.Current.Items["ExtraSuiteSpreadsheet"] != null) {
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.Spreadsheet, AccessibilityCompliant = true });
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.Spreadsheet });
        }
    }
</script>
<dx:ASPxStyleSheetManager ID="styleSheetManager" runat="server">
    <Items>
        <dx:ResourceStyleSheet Suite="Icons" IconType="Icons16x16" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="Icons" IconType="Icons16x16gray" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="Icons" IconType="Icons16x16office2013" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="Editors" Theme="Default" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" Theme="Default" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="Editors" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="Editors" Theme="MaterialCompactOrange" AccessibilityCompliant="true"/>
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" Theme="Metropolis" AccessibilityCompliant="true"/>
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" Theme="MaterialCompactOrange" AccessibilityCompliant="true" />
        <dx:ResourceStyleSheet Suite="Grid" AccessibilityCompliant="true" />
    </Items>
</dx:ASPxStyleSheetManager>
<dx:ASPxScriptManager ID="scriptManager" runat="server">
    <Items>            
        <dx:ResourceScript Suite="Editors" />
        <dx:ResourceScript Suite="NavigationAndLayout" />
        <dx:ResourceScript Suite="Grid" />
    </Items>
</dx:ASPxScriptManager>
