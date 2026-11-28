<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Popup" Codebehind="Popup.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultPopupControl">
        <div id="default-popup-control-1" class="popup-target popup-target-sm"></div>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlDefault" ShowOnPageLoad="true" PopupElementCssSelector="#default-popup-control-1" 
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px" CloseAction="CloseButton">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HeaderAndFooter">
        <%--BeginCollapse--%>
        <div id="default-popup-control-2" class="popup-target"></div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlHeaderFooter" ShowOnPageLoad="true" PopupElementCssSelector="#default-popup-control-2" 
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px" CloseAction="CloseButton" ShowFooter="true" ShowHeader="true" 
            HeaderText="Header text" FooterText="Footer text">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Dragging">
        <%--BeginCollapse--%>
        <div id="default-popup-control-3" class="popup-target popup-target-sm"></div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlDragging" ShowOnPageLoad="true" PopupElementCssSelector="#default-popup-control-3" 
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px" CloseAction="CloseButton" 
            AllowDragging="true">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Resizing">
        <%--BeginCollapse--%>
        <div id="default-popup-control-4" class="popup-target popup-target-sm"></div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlResizing" ShowOnPageLoad="true" PopupElementCssSelector="#default-popup-control-4" 
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px" CloseAction="CloseButton" 
            AllowResize="true">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadContentOnCallbacks">
        <%--BeginCollapse--%>
        <div id="default-popup-control-8" class="popup-target popup-target-sm"></div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlCallbacks" LoadContentViaCallback="OnFirstShow" ClientInstanceName="popup" ShowFooter="true"
            PopupElementCssSelector="#default-popup-control-8" PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" 
            Width="500px" Height="220px" CloseAction="CloseButton">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                    <span class="badge bg-info"><%= IsCallback ? "The content was updated at " + DateTime.Now.ToLongTimeString() : "" %></span>
                </dx:ContentControl>
            </ContentCollection>
            <FooterTemplate>
                <dx:BootstrapButton ID="UpdateButton" Text="Update Content" AutoPostBack="false" UseSubmitBehavior="false" runat="server">
                    <ClientSideEvents Click="function(s, e) { popup.PerformCallback(); }" />
                    <SettingsBootstrap RenderOption="Primary" />
                </dx:BootstrapButton>
            </FooterTemplate>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ModalMode">
        <%--BeginCollapse--%>
        <div id="default-popup-control-5" class="popup-target popup-target-sm"></div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlModal" PopupElementCssSelector="#default-popup-control-5" 
            PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Width="500px" CloseAction="CloseButton" 
            Modal="true">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveMode">
        <demo:IFrameViewer runat="server" DemoUrl="~/Layout/Popup_AdaptiveMode.ascx" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AnimationTypes">
        <%--BeginCollapse--%>
        <div class="row target-group">
            <div class="col-md-6 text-center position-relative">
                <div id="default-popup-control-6" class="popup-target popup-target-sm">
                    <h5>Fade animation</h5>
                </div>
            </div>
            <div class="col-md-6 text-center position-relative">
                <div id="default-popup-control-7" class="popup-target popup-target-sm">
                    <h5>Slide animation</h5>
                </div>
            </div>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlFade" PopupElementCssSelector="#default-popup-control-6" PopupAnimationType="Fade" CloseAnimationType="Fade">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlSlide" PopupElementCssSelector="#default-popup-control-7" PopupAnimationType="Slide" CloseAnimationType="Slide">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Templates">
        <%--BeginCollapse--%>
        <div id="info-popup-control" class="popup-target info-popup-target">
            <h4 class="fa fa-info-circle text-info"></h4>
        </div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlTemplates" ShowFooter="true"
            ClientInstanceName="infoPopup" PopupElementCssSelector="#info-popup-control" CloseAction="None"
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px">
            <HeaderTemplate>
                <h4 class="text-primary">
                    <span class="fa fa-info-circle"></span> Information
                </h4>
            </HeaderTemplate>
            <FooterTemplate>
                <dx:BootstrapButton runat="server" ID="OKButton" Text="OK" AutoPostBack="false" UseSubmitBehavior="false">
                    <ClientSideEvents Click="function(s, e) { infoPopup.Hide(); }" />
                    <SettingsBootstrap RenderOption="Primary" />
                </dx:BootstrapButton>
            </FooterTemplate>
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <%--BeginCollapse--%>
        <div id="default-popup-control-9" class="popup-target popup-target-sm"></div>
        <%--EndCollapse--%>
        <script type="text/javascript">
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
            function onPopUp(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'PopUp');
            }
            function onCloseUp(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'CloseUp');
            }
        </script>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlClientSideEvents" ShowOnPageLoad="true" PopupElementCssSelector="#default-popup-control-9" 
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px" CloseAction="CloseButton" >
            <ClientSideEvents 
                Init="onInit"
                PopUp="onPopUp"
                CloseUp="onCloseUp" />
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init PopUp CloseUp" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="ClientSideAPI" runat="server">
        <%--BeginCollapse--%>
        <div id="default-popup-control-10" class="popup-target popup-target-sm"></div>
        <%--EndCollapse--%>
        <dx:BootstrapPopupControl runat="server" ID="PopupControlClientSideAPI" ClientInstanceName="popupControl" PopupElementCssSelector="#default-popup-control-10" 
            ShowFooter="true" ShowHeader="true" HeaderText="Header text" FooterText="Footer text"
            PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" Width="500px" CloseAction="CloseButton">
            <ContentCollection>
                <dx:ContentControl>
                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet metus vel nisi blandit tincidunt vel efficitur purus. Nunc nec turpis tempus, accumsan orci auctor, imperdiet mauris. Fusce id purus magna.</p>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapPopupControl>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
