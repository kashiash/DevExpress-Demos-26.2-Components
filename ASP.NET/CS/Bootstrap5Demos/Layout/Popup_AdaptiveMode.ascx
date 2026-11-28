<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Popup_Adaptivity" Codebehind="Popup_AdaptiveMode.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapPopupControl runat="server" ID="PopupAdaptivity" ClientInstanceName="popupAdaptivity" 
    ShowHeader="true" ShowFooter="true" CloseAction="None" ShowCloseButton="false" ShowOnPageLoad="true">
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" 
        FixedHeader="true" FixedFooter="true" />
    <ContentCollection>
        <dx:ContentControl>
            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur gravida augue tellus, vel sagittis lacus venenatis eu. Donec dignissim sagittis neque id euismod. Nam porttitor, sem a pellentesque ultrices, nulla leo sagittis felis, eu blandit lacus nulla vitae sapien. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Fusce a elit ac eros tempus varius ut sit amet orci. Ut pharetra imperdiet faucibus. Nulla vitae turpis at leo finibus iaculis eu non ante.</p>
            <p>Vestibulum sed pretium risus, vel dictum justo. Vestibulum id elit augue. Suspendisse in mi faucibus, faucibus tellus ut, consectetur mi. Fusce egestas, diam in facilisis vulputate, felis nisi tristique ipsum, non faucibus dolor odio ac nulla. Phasellus non lorem id dui dapibus tristique at at massa. Proin dapibus vulputate mauris, sit amet molestie metus auctor ut. Nulla vel dui ut massa vehicula dictum. Sed nec sagittis nibh.</p>
        </dx:ContentControl>
    </ContentCollection>
</dx:BootstrapPopupControl>
