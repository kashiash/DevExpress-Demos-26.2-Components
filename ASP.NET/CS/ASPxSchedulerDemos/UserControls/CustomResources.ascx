<%@ Control Language="C#" %>
<dx:ASPxStyleSheetManager ID="styleSheetManager" runat="server">
    <Items>
        <dx:ResourceStyleSheet Suite="Editors" Theme = "Default" />
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" Theme="Default" />
        <dx:ResourceStyleSheet Suite="Editors" />
        <dx:ResourceStyleSheet Suite="Editors" Theme = "MaterialCompactOrange" />
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" />
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" Theme="Metropolis" />
        <dx:ResourceStyleSheet Suite="NavigationAndLayout" Theme="MaterialCompactOrange" />
        <dx:ResourceStyleSheet Suite="Scheduling" />
        <dx:ResourceStyleSheet Suite="Reporting" />
    </Items>
</dx:ASPxStyleSheetManager>
<dx:ASPxScriptManager ID="scriptManager" runat="server">
    <Items>            
        <dx:ResourceScript Suite="Editors" />
        <dx:ResourceScript Suite="NavigationAndLayout" />
        <dx:ResourceScript Suite="Scheduling" />
        <dx:ResourceScript Suite="Reporting" />
    </Items>
</dx:ASPxScriptManager>
