<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Layout_CallbackPanel" Codebehind="CallbackPanel.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem ID="DefaultCallbackPanel" runat="server">
        <script type="text/javascript">
            function onUpdateClick(s, e) {
                callbackPanel.PerformCallback("caused on the button click");
            }
        </script>
        <script runat="server">
            Protected Sub CallbackPanel_Callback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
                If Not String.IsNullOrEmpty(e.Parameter) Then
                    passedInfo.InnerText = "Passed information: """ & e.Parameter & """"
                End If
            End Sub
        </script>
        <dx:BootstrapCallbackPanel runat="server" ID="CallbackPanelDefault" ClientInstanceName="callbackPanel" OnCallback="CallbackPanel_Callback">
            <%--BeginHide--%>
            <CssClasses Control="callback-panel" />
            <%--EndHide--%>
            <ContentCollection>
                <dx:ContentControl>
                    <div class="card">
                        <div class="card-body">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                            <p><span class="badge bg-info"><%=If(IsCallback, "The content was updated at " & Date.Now.ToLongTimeString(), "")%></span></p>
                            <small runat="server" id="passedInfo"></small>
                        </div>
                    </div>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapCallbackPanel>
        <dx:BootstrapButton ID="UpdateButton1" Text="Update" AutoPostBack="false" UseSubmitBehavior="false" runat="server">
            <ClientSideEvents Click="onUpdateClick" />
            <SettingsBootstrap RenderOption="Primary" />
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="CallbackAnimation" runat="server">
        <dx:BootstrapCallbackPanel runat="server" ID="CallbackPanelAnimation" EnableCallbackAnimation="true" ClientInstanceName="callbackPanelAnimation">
            <%--BeginHide--%>
            <CssClasses Control="callback-panel" />
            <%--EndHide--%>
            <ContentCollection>
                <dx:ContentControl>
                    <div class="card">
                        <div class="card-body">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                            <span class="badge bg-info"><%=If(IsCallback, "The content was updated at " & Date.Now.ToLongTimeString(), "")%></span>
                        </div>
                    </div>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapCallbackPanel>
        <dx:BootstrapButton ID="UpdateButton2" Text="Update" AutoPostBack="false" UseSubmitBehavior="false" runat="server">
            <ClientSideEvents Click="function(s, e) { callbackPanelAnimation.PerformCallback(); }" />
            <SettingsBootstrap RenderOption="Primary" />
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
            function onBeginCallback(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'BeginCallback');
            }
            function onEndCallback(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'EndCallback');
            }
            function onCallbackError(s, e) {
                s.SetContentHtml('<div class="alert alert-danger">' + e.message + '</div>');
                e.handled = true;
                dxbsDemo.eventMonitor.trace(s, e, 'CallbackError');
            }
            function updateCallbackPanel(throwError) {
                callbackPanelClientSideEvents.PerformCallback(!!throwError);
            }
        </script>
        <script runat="server">
            Protected Sub CallbackPanelClientSideEvents_Callback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
                Dim forceError As Boolean = Boolean.Parse(e.Parameter)
                If forceError Then
                    Throw New Exception("An error occured while updating the content")
                End If
            End Sub
        </script>
        <dx:BootstrapCallbackPanel runat="server" ID="CallbackPanelClientSideEvents" ClientInstanceName="callbackPanelClientSideEvents" OnCallback="CallbackPanelClientSideEvents_Callback">
            <%--BeginHide--%>
            <CssClasses Control="callback-panel" />
            <%--EndHide--%>
            <ClientSideEvents Init="onInit" BeginCallback="onBeginCallback" EndCallback="onEndCallback" CallbackError="onCallbackError" />
            <ContentCollection>
                <dx:ContentControl>
                    <div class="card">
                        <div class="card-body">
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse sem lorem, rutrum at tincidunt aliquam, vulputate sit amet tellus. In hac habitasse platea dictumst. Morbi in dui a massa volutpat tristique. Aenean ultrices, elit ac commodo vestibulum, nisl neque pharetra est, id egestas neque leo dignissim augue. Vestibulum sodales metus at est maximus dictum. Quisque cursus felis id nisi auctor, volutpat imperdiet neque feugiat. Sed aliquet elit sem, ut vulputate lectus ultricies sit amet.</p>
                            <span class="badge bg-info"><%=If(IsCallback, "The content was updated at " & Date.Now.ToLongTimeString(), "")%></span>
                        </div>
                    </div>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapCallbackPanel>
        <dx:BootstrapButton ID="UpdateButton3" Text="Update" AutoPostBack="false" UseSubmitBehavior="false" runat="server">
            <ClientSideEvents Click="function(s, e) { updateCallbackPanel(); }" />
            <SettingsBootstrap RenderOption="Primary" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ForceErrorButton" Text="Force Error" AutoPostBack="false" UseSubmitBehavior="false" runat="server">
            <ClientSideEvents Click="function(s, e) { updateCallbackPanel(true); }" />
            <SettingsBootstrap RenderOption="Primary" />
        </dx:BootstrapButton>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init BeginCallback EndCallback CallbackError" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>