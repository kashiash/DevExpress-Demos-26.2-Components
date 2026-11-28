<%@ Control Language="vb" %>
<script runat="server">
    Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
        If HttpContext.Current IsNot Nothing AndAlso HttpContext.Current.Items("ExtraSuiteSpreadsheet") IsNot Nothing Then
            styleSheetManager.Items.Add(New ResourceStyleSheet() With {.Suite = Suite.Spreadsheet, .AccessibilityCompliant = True})
            scriptManager.Items.Add(New ResourceScript() With {.Suite = Suite.Spreadsheet})
        End If
    End Sub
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