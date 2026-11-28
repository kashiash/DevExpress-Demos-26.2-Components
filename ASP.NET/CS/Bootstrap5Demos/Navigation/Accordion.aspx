<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Accordion" MaintainScrollPositionOnPostback="true" Codebehind="Accordion.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultAccordion">
        <dx:BootstrapAccordion ID="AccordionDefault" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <dx:BootstrapAccordionGroup Text="Tables">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Users" IconCssClass="fa fa-user">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Tasks" IconCssClass="fa fa-tasks">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Scheduler" IconCssClass="fa fa-calendar">
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Analysis">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Dashboard" IconCssClass="fa fa-tachometer-alt">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="KPI" IconCssClass="fa fa-percent">
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
            </Groups>
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ItemsSelection">
        <script type="text/javascript">
            function onItemClick_ItemsSelection(s, e) {
                dxbsDemo.showToast("The '" + s.GetSelectedItem().GetText() + "' item has been selected.");
            }
        </script>
        <dx:BootstrapAccordion ID="AccordionSelection" runat="server" AllowSelectItem="true">
            <ClientSideEvents ItemClick="onItemClick_ItemsSelection" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Text=".NET Controls">
                    <Items>
                        <dx:BootstrapAccordionItem Text="WinForms" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET" Selected="true">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET MVC" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="WPF" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Document Server" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoCollapse">
        <dx:BootstrapAccordion ID="AccordionAutoCollapse" runat="server" AutoCollapse="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Text=".NET Controls">
                    <Items>
                        <dx:BootstrapAccordionItem Text="WinForms" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET MVC" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="WPF" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Document Server" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadContentOnCallbacks">
        <dx:BootstrapAccordion ID="AccordionCallbacks" runat="server" EnableCallBacks="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Text=".NET Controls" Expanded="false">
                    <Items>
                        <dx:BootstrapAccordionItem Text="WinForms" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET MVC" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="WPF" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform" Expanded="false">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Document Server" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <script type="text/javascript">
            function onItemWithBadgeClick(s, e) {
                if(e.item.GetBadgeText())
                    e.item.SetBadgeText("");
            }
            function onGroupWithHeaderBadgeExpanded(s, e) {
                var group = e.group;
                if(group.GetExpanded() && group.GetHeaderBadgeText())
                    group.SetHeaderBadgeText("");
            }
        </script>
        <dx:BootstrapAccordion ID="AccordionBadges" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <dx:BootstrapAccordionGroup Text=".NET Controls">
                    <Items>
                        <dx:BootstrapAccordionItem Text="WinForms" >
                            <Badge Text="160+" />
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET" >
                            <Badge Text="100+" />
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET MVC" >
                            <Badge Text="65+" />
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="WPF" >
                            <Badge Text="110+" />
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform" Expanded="false">
                    <HeaderBadge Text="2" />
                    <%--BeginCollapse--%>
                    <Items>                        
                        <dx:BootstrapAccordionItem Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Document Server" >
                        </dx:BootstrapAccordionItem>                        
                    </Items>
                    <%--EndCollapse--%>
                </dx:BootstrapAccordionGroup>
            </Groups>
            <ClientSideEvents ItemClick="onItemWithBadgeClick" ExpandedChanged="onGroupWithHeaderBadgeExpanded" />
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="RenderOption" ClientInstanceName="accordionRenderOption" runat="server" >
        <dx:BootstrapAccordion ID="AccordionRenderOption" runat="server" AutoCollapse="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width acc-render-opt" />
            <%--EndHide--%>
            <Groups>
                <dx:BootstrapAccordionGroup Text="Dashboard">
                    <SettingsBootstrap RenderOption="Primary" />
                    <%--BeginCollapse--%>
                    <Items>
                        <dx:BootstrapAccordionItem Text="Tools" />
                        <dx:BootstrapAccordionItem Text="Reports" />
                        <dx:BootstrapAccordionItem Text="Analytics" />
                    </Items>
                    <%--EndCollapse--%>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Sales">
                    <SettingsBootstrap RenderOption="Dark" />
                    <%--BeginCollapse--%>
                    <Items>
                        <dx:BootstrapAccordionItem Text="New Sales" />
                        <dx:BootstrapAccordionItem Text="Sales Reports" />
                        <dx:BootstrapAccordionItem Text="Deliveries" />
                    </Items>
                    <%--EndCollapse--%>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Messages">
                    <SettingsBootstrap RenderOption="Light" />
                    <%--BeginCollapse--%>
                    <Items>
                        <dx:BootstrapAccordionItem Text="Inbox" />
                        <dx:BootstrapAccordionItem Text="Outbox" />
                        <dx:BootstrapAccordionItem Text="Sent" />
                    </Items>
                    <%--EndCollapse--%>
                </dx:BootstrapAccordionGroup>
            </Groups>
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostBack">
        <dx:BootstrapAccordion ID="AccordionAutoPostBack" runat="server" AutoPostBack="true" OnItemClick="AccordionAutoPostBack_ItemClick" OnHeaderClick="AccordionAutoPostBack_HeaderClick">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Text=".NET Controls">
                    <Items>
                        <dx:BootstrapAccordionItem Text="WinForms" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET MVC" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="WPF" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Document Server" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
        <script runat="server">
            protected void AccordionAutoPostBack_ItemClick(object source, DevExpress.Web.Bootstrap.BootstrapAccordionItemEventArgs e) {
                DemoUtils.ShowToast(AutoPostBack, string.Format("The '{0}' item has been clicked.", e.Item.Text));
            }
            protected void AccordionAutoPostBack_HeaderClick(object source, DevExpress.Web.Bootstrap.BootstrapAccordionGroupCancelEventArgs e) {
                DemoUtils.ShowToast(AutoPostBack, string.Format("The '{0}' group header has been clicked.", e.Group.Text));
            }
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapAccordion ID="AccordionDataBinding" runat="server" DataSourceID="AccordionDataSource" AutoCollapse="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <GroupDataFields TextField="Title" />
            <ItemDataFields TextField="Title" />
        </dx:BootstrapAccordion>
        <asp:XmlDataSource runat="server" ID="AccordionDataSource" DataFile="~/App_Data/xcrm.xml" XPath="/XCRM/*"></asp:XmlDataSource>
    </demo:BootstrapDemoItem>
    
    <demo:BootstrapDemoItem ID="Templates" runat="server">
        <dx:BootstrapAccordion ID="AccordionTemplates" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width nav-templated" />
            <%--EndHide--%>
            <GroupContentTemplate>
                <div class="list-group list-group-flush">
                    <asp:Repeater runat="server" DataSource="<%# Container.Group.Items %>">
                        <ItemTemplate>
                            <a href="javascript:;" class="list-group-item list-group-item-action">
                                <h4 class="list-group-item-heading"><%# Eval("Text") %></h4>
                                <p class="list-group-item-text">
                                    DevExpress <%# Eval("Text") + " " + (Eval("Group.Name").ToString() == "UIControls" 
                                        ? (Eval("Name").ToString() == "MVC" ? "Extensions" : "Controls and Libraries") 
                                        : "") %> for the .NET Framework.
                                </p>
                            </a>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </GroupContentTemplate>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Name="UIControls" Text=".NET Controls">
                    <Items>                        
                        <dx:BootstrapAccordionItem Name="WIN" Text="WinForms">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Name="ASP" Text="ASP.NET">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Name="MVC" Text="ASP.NET MVC" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Name="WPF" Text="WPF" >
                        </dx:BootstrapAccordionItem>                        
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform" Expanded="false">
                    <Items>
                        <dx:BootstrapAccordionItem Name="Reporting" Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Name="DocumentServer" Text="Document Server" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onExpandedChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ExpandedChanged');
            }
            function onExpandedChanging(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ExpandedChanging');
            }
            function onHeaderClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'HeaderClick');
            }
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
            function onItemClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ItemClick');
            }
        </script>
        <dx:BootstrapAccordion ID="AccordionClientSideEvents" runat="server">
            <ClientSideEvents 
                ExpandedChanged="onExpandedChanged"
                ExpandedChanging="onExpandedChanging"
                HeaderClick="onHeaderClick" 
                Init="onInit"
                ItemClick="onItemClick" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Text=".NET Controls">
                    <Items>
                        <dx:BootstrapAccordionItem Text="WinForms" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET" Selected="true">
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="ASP.NET MVC" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="WPF" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Cross Platform">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Reporting" >
                        </dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Document Server" >
                        </dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init ItemClick HeaderClick ExpandedChanging ExpandedChanged" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="ClientSideAPI" runat="server">
        <dx:BootstrapAccordion ID="AccordionClientSideAPI" ClientInstanceName="accordion" AllowSelectItem="true" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Groups>
                <%--BeginCollapse--%>
                <dx:BootstrapAccordionGroup Text="Group 1">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Item 1"></dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Item 2"></dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Item 3" IconCssClass="fa fa-cogs"></dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Group 2" Expanded="false">
                    <Items>
                        <dx:BootstrapAccordionItem Text="Item 1"></dx:BootstrapAccordionItem>
                        <dx:BootstrapAccordionItem Text="Item 2"></dx:BootstrapAccordionItem>
                    </Items>
                </dx:BootstrapAccordionGroup>
                <dx:BootstrapAccordionGroup Text="Group 3" Expanded="false"></dx:BootstrapAccordionGroup>
                <%--EndCollapse--%>
            </Groups>
        </dx:BootstrapAccordion>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
