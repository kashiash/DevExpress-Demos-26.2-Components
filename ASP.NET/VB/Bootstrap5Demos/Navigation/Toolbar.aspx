<%@ Page Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Toolbar" Codebehind="Toolbar.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultToolbar">
        <script type="text/javascript">
            function onDefaultToolbarItemClick(s, e) {
                dxbsDemo.showToast("The '" + e.item.name + "' button has been clicked.");
            }
        </script>
        <dx:BootstrapToolbar ID="ToolbarDefault" runat="server">
            <Items>
                <dx:BootstrapToolbarItem Name="Copy" IconCssClass="fa fa-copy" />
                <dx:BootstrapToolbarItem Name="Paste" IconCssClass="fa fa-paste" />
                <dx:BootstrapToolbarItem Name="Item1" Text="Item" />
                <dx:BootstrapToolbarItem Name="Link" Text="Link" NavigateUrl="#DefaultToolbar" />
                <dx:BootstrapToolbarItem Name="Left" BeginGroup="true" IconCssClass="fa fa-align-left" />
                <dx:BootstrapToolbarItem Name="Center" IconCssClass="fa fa-align-center" />
                <dx:BootstrapToolbarItem Name="Right" IconCssClass="fa fa-align-right" />
            </Items>
            <ClientSideEvents ItemClick="onDefaultToolbarItemClick" />
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DropDown">
        <dx:BootstrapToolbar ID="ToolbarDropDown" runat="server">
            <Items>
                <dx:BootstrapToolbarItem IconCssClass="fa fa-copy">
                </dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="DropDown">
                    <Items>
                        <dx:BootstrapToolbarMenuItem Text="Keep Formatting"></dx:BootstrapToolbarMenuItem>
                        <dx:BootstrapToolbarMenuItem Text="Keep Text Only"></dx:BootstrapToolbarMenuItem>
                        <dx:BootstrapToolbarMenuItem Text="Paste Special">
                            <Items>
                                <dx:BootstrapToolbarMenuItem Text="Option 1"></dx:BootstrapToolbarMenuItem>
                                <dx:BootstrapToolbarMenuItem Text="Option 2"></dx:BootstrapToolbarMenuItem>
                            </Items>
                        </dx:BootstrapToolbarMenuItem>
                    </Items>
                </dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="DropDownMode=True" DropDownMode="true">
                    <Items>
                        <dx:BootstrapToolbarMenuItem Text="Option 1"></dx:BootstrapToolbarMenuItem>
                        <dx:BootstrapToolbarMenuItem Text="Option 2"></dx:BootstrapToolbarMenuItem>
                    </Items>
                </dx:BootstrapToolbarItem>
            </Items>
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="RenderOption">
        <dx:BootstrapToolbar ID="ToolbarRenderOption" runat="server">
            <Items>
                <dx:BootstrapToolbarItem Text="Info">
                    <SettingsBootstrap RenderOption="Info" />
                </dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="Success">
                    <SettingsBootstrap RenderOption="Success" />
                </dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem IconCssClass="fa fa-exclamation-triangle" BeginGroup="true">
                    <SettingsBootstrap RenderOption="Danger" />
                </dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem IconCssClass="fa fa-exclamation-triangle" />
                <dx:BootstrapToolbarItem IconCssClass="fa fa-exclamation-triangle">
                    <SettingsBootstrap RenderOption="Warning" />
                </dx:BootstrapToolbarItem>
            </Items>
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemSelection">
        <dx:BootstrapToolbar ID="ToolbarSelection" runat="server" AllowSelectItem="true">
            <Items>
                <dx:BootstrapToolbarItem Name="Copy" IconCssClass="fa fa-copy" />
                <dx:BootstrapToolbarItem Name="Paste" IconCssClass="fa fa-paste">
                    <Items>
                        <dx:BootstrapToolbarMenuItem Text="Option 1"></dx:BootstrapToolbarMenuItem>
                        <dx:BootstrapToolbarMenuItem Text="Option 2"></dx:BootstrapToolbarMenuItem>
                    </Items>
                </dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Name="Item1" Text="Item" Selected="true" />
            </Items>
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemChecking">
        <dx:BootstrapToolbar runat="server" ID="ToolbarChecking">
            <Items>
                <dx:BootstrapToolbarItem GroupName="align" IconCssClass="fa fa-align-left" />
                <dx:BootstrapToolbarItem GroupName="align" IconCssClass="fa fa-align-center" />
                <dx:BootstrapToolbarItem GroupName="align" IconCssClass="fa fa-align-right" />
                <dx:BootstrapToolbarItem BeginGroup="true" Checked="true" GroupName="group2" IconCssClass="fa fa-adjust" />
                <dx:BootstrapToolbarItem IconCssClass="fa fa-bell">
                    <Items>
                        <dx:BootstrapToolbarMenuItem Text="Option 1" GroupName="group3"></dx:BootstrapToolbarMenuItem>
                        <dx:BootstrapToolbarMenuItem Text="Option 2" GroupName="group3"></dx:BootstrapToolbarMenuItem>
                    </Items>
                </dx:BootstrapToolbarItem>
            </Items>
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostback">
        <script runat="server">
            Protected Sub ToolbarAutoPostBack_ItemClick(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapToolbarItemEventArgs)
                DemoUtils.ShowToast(AutoPostback, String.Format("The '{0}' button has been clicked.", e.Item.Text))
            End Sub
        </script>
        <dx:BootstrapToolbar ID="ToolbarAutoPostBack" runat="server" AutoPostBack="true" OnItemClick="ToolbarAutoPostBack_ItemClick">
            <Items>
                <dx:BootstrapToolbarItem Text="Item 1" Name="Item 1"></dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="Item 2" Name="Item 2"></dx:BootstrapToolbarItem>
            </Items>
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapToolbar ID="ToolbarDataBinding" runat="server" DataSourceID="ToolbarDataSource" TextField="Text" NameField="Name" BeginGroupField="BeginGroup" IconCssClassField="Icon">
        </dx:BootstrapToolbar>
        <asp:XmlDataSource ID="ToolbarDataSource" runat="server" DataFile="~/App_Data/ToolbarItems.xml" XPath="/Toolbar/*"></asp:XmlDataSource>
    </demo:BootstrapDemoItem>

    <demo:BootstrapDemoItem ID="Templates" runat="server">
        <script type="text/javascript">
            function onClipboardToolbarInit(s, e) {
                <%--BeginHide--%>
                try {
                <%--EndHide--%>
                $('[data-toggle="tooltip"]').tooltip();
                <%--BeginHide--%>
                } catch(e) { }
                <%--EndHide--%>
            }
        </script>
        <dx:BootstrapToolbar runat="server" ID="ToolbarTemplates">
            <ItemTemplate>
                <span class="<%#Eval("IconCssClass")%>" data-toggle="tooltip" title="<%#Eval("Text")%>"></span>
            </ItemTemplate>
            <ClientSideEvents Init="onClipboardToolbarInit" />
            <Items>
                <dx:BootstrapToolbarItem Name="Paste" Text="Paste" IconCssClass="fa fa-2x fa-paste" />
                <dx:BootstrapToolbarItem Name="Cut" Text="Cut" IconCssClass="fa fa-2x fa-cut fa-rotate-270" />
                <dx:BootstrapToolbarItem Name="Copy" Text="Copy" IconCssClass="fa fa-2x fa-copy" />
            </Items>
        </dx:BootstrapToolbar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptivitySettings">
        <demo:IFrameViewer runat="server" DemoUrl="~/Navigation/Toolbar_AdaptivitySettings.ascx" Large="true" Orientation="Horizontal" />        
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onPopUp(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'PopUp');
            }
            function onCloseUp(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'CloseUp');
            }
            function onItemMouseOver(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemMouseOver');
            }
            function onItemMouseOut(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemMouseOut');
            }
            function onItemClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemClick');
            }
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
        </script>
        <dx:BootstrapToolbar ID="ToolbarClientSideEvents" runat="server">
            <ClientSideEvents
                PopUp="onPopUp"
                CloseUp="onCloseUp"
                ItemMouseOver="onItemMouseOver"
                ItemMouseOut="onItemMouseOut"
                ItemClick="onItemClick"
                Init="onInit" />
            <Items>
                <dx:BootstrapToolbarItem Name="Copy" IconCssClass="fa fa-copy" />
                <dx:BootstrapToolbarItem Name="Paste" IconCssClass="fa fa-paste">
                    <Items>
                        <dx:BootstrapToolbarMenuItem Text="Option 1" Name="Option 1"></dx:BootstrapToolbarMenuItem>
                        <dx:BootstrapToolbarMenuItem Text="Option 2" Name="Option 2"></dx:BootstrapToolbarMenuItem>
                    </Items>
                </dx:BootstrapToolbarItem>
            </Items>
        </dx:BootstrapToolbar>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init ItemClick ItemMouseOver ItemMouseOut PopUp CloseUp" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="ClientSideAPI" runat="server">
        <dx:BootstrapToolbar ID="ToolbarClientSideAPI" ClientInstanceName="toolbar" AllowSelectItem="true" runat="server">
            <Items>
                <dx:BootstrapToolbarItem Text="Item 1"></dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="Item 2"></dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="Item 3" IconCssClass="fa fa-cogs"></dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="Item 4"></dx:BootstrapToolbarItem>
                <dx:BootstrapToolbarItem Text="Item 5"></dx:BootstrapToolbarItem>
            </Items>
        </dx:BootstrapToolbar>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>