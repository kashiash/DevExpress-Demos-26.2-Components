<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_TreeView" MaintainScrollPositionOnPostback="true" Codebehind="TreeView.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultTreeView">
        <dx:BootstrapTreeView ID="TreeViewDefault" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <dx:BootstrapTreeViewNode Text="Home" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="News">
                            <Nodes>
                                <dx:BootstrapTreeViewNode Text="For Developers">
                                </dx:BootstrapTreeViewNode>
                                <dx:BootstrapTreeViewNode Text="Website news">
                                </dx:BootstrapTreeViewNode>
                            </Nodes>
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Our Mission">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Products">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Subscriptions / Packs">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text=".NET Windows Forms Components">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Support">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Knowledge Base">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Documentation">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
            </Nodes>
        </dx:BootstrapTreeView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NodesSelection">
        <dx:BootstrapTreeView ID="TreeViewSelection" runat="server" AllowSelectNode="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <%--BeginCollapse--%>
                <dx:BootstrapTreeViewNode Text="Home" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="News">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Our Mission">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Products" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Subscriptions / Packs">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text=".NET Windows Forms Components">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <%--EndCollapse--%>
            </Nodes>
        </dx:BootstrapTreeView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadNodesOnCallbacks">
        <dx:BootstrapTreeView ID="TreeViewCallbacks" runat="server" EnableCallBacks="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <%--BeginCollapse--%>
                <dx:BootstrapTreeViewNode Text="Home">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="News">
                            <Nodes>
                                <dx:BootstrapTreeViewNode Text="For Developers">
                                </dx:BootstrapTreeViewNode>
                                <dx:BootstrapTreeViewNode Text="Website news">
                                </dx:BootstrapTreeViewNode>
                            </Nodes>
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Our Mission">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Products">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Subscriptions / Packs">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text=".NET Windows Forms Components">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <%--EndCollapse--%>
            </Nodes>
        </dx:BootstrapTreeView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HideExpandButtons">
        <dx:BootstrapTreeView ID="TreeViewHideButtons" runat="server" ShowExpandButtons="false">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <%--BeginCollapse--%>
                <dx:BootstrapTreeViewNode Text="Home" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="News" Expanded="true">
                            <Nodes>
                                <dx:BootstrapTreeViewNode Text="For Developers">
                                </dx:BootstrapTreeViewNode>
                                <dx:BootstrapTreeViewNode Text="Website news">
                                </dx:BootstrapTreeViewNode>
                            </Nodes>
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Our Mission">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Products" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Subscriptions / Packs">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text=".NET Windows Forms Components">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <%--EndCollapse--%>
            </Nodes>
        </dx:BootstrapTreeView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <script type="text/javascript">
            function onNodeWithBadgeClick(s, e) {
                var node = e.node;
                var emailsCount = parseInt(node.GetBadgeText());
                if(!isNaN(emailsCount) && !node.GetNodeCount()) {
                    node.SetBadgeText("");
                    if(node.parent) {
                        var inboxCount = parseInt(node.parent.GetBadgeText());
                        if(!isNaN(inboxCount))
                            node.parent.SetBadgeText((inboxCount - emailsCount) || "");
                    }
                }
            }
        </script>
        <dx:BootstrapTreeView runat="server" ID="TreeViewBadges" ShowExpandButtons="false">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <dx:BootstrapTreeViewNode Text="Inbox" Expanded="true">
                    <Badge Text="10" />
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Work">
                            <Badge Text="8" />
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Personal" />
                        <dx:BootstrapTreeViewNode Text="Other">
                            <Badge Text="2" />
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Sent Items" />
                <dx:BootstrapTreeViewNode Text="Drafts">
                    <Badge Text="1" />
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Spam">
                    <Badge Text="3" />
                </dx:BootstrapTreeViewNode>
            </Nodes>
            <ClientSideEvents NodeClick="onNodeWithBadgeClick" />
        </dx:BootstrapTreeView> 
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AutoPostBack">
        <dx:BootstrapTreeView ID="TreeViewAutoPostBack" runat="server" AutoPostBack="true" OnNodeClick="TreeViewAutoPostBack_NodeClick">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <%--BeginCollapse--%>
                <dx:BootstrapTreeViewNode Text="Home" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="News">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Our Mission">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Products" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Subscriptions / Packs">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text=".NET Windows Forms Components">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <%--EndCollapse--%>
            </Nodes>
        </dx:BootstrapTreeView>
        <script runat="server">
            protected void TreeViewAutoPostBack_NodeClick(object source, DevExpress.Web.Bootstrap.BootstrapTreeViewNodeEventArgs e) {
                DemoUtils.ShowToast(AutoPostBack, string.Format("The '{0}' node has been clicked.", e.Node.Text));
            }
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapTreeView ID="TreeViewDataBinding" runat="server" TextField="Title" DataSourceID="TreeViewDataSource">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTreeView>
        <asp:XmlDataSource ID="TreeViewDataSource" runat="server" DataFile="~/App_Data/HelpNav.xml" XPath="/namespace/*">
        </asp:XmlDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="VirtualMode">
        <dx:BootstrapTreeView ID="TreeViewVirtual" runat="server" EnableCallBacks="true" OnVirtualModeCreateChildren="treeView_VirtualModeCreateChildren">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTreeView>
        <script runat="server">
            protected void treeView_VirtualModeCreateChildren(object sender, BootstrapTreeViewVirtualModeCreateChildrenEventArgs e) {
                var path = string.IsNullOrEmpty(e.NodeName) ? Page.MapPath("~/") : e.NodeName;
                var directory = new DirectoryInfo(path);
                if(directory.Exists) {
                    e.Children = directory.GetFileSystemInfos()
                        .Where(i => !i.Name.StartsWith("app_", StringComparison.CurrentCultureIgnoreCase))
                        .Where(i => !i.Name.Equals("bin", StringComparison.CurrentCultureIgnoreCase))
                        .Select(i => new BootstrapTreeViewVirtualNode(i.FullName, i.Name) {
                            IsLeaf = i is FileInfo
                        })
                        .OrderBy(n => n.IsLeaf)
                        .ToList();
                }
            }
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="Templates" runat="server">
        <dx:BootstrapTreeView ID="TreeViewTemplates" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width ctrl-fixed-width-lg nav-templated" />
            <%--EndHide--%>
            <NodeTextTemplate>
                <div class="d-flex">
                    <div class="me-3">
                        <span class="fa fa-circle"></span>
                    </div>
                    <div>
                        <h5><%# Container.Node.Text %></h5>
                        <p class="text-justify">
                            DevExpress <%# Container.Node.Text + " " + (Container.Node.Parent.Name == "UIControls" 
                                ? (Container.Node.Name == "MVC" ? "Extensions" : "Controls and Libraries") 
                                : "") %> for the .NET Framework.
                        </p>
                    </div>
                </div>
            </NodeTextTemplate>
            <Nodes>
                <dx:BootstrapTreeViewNode Name="UIControls" Text=".NET Controls" Expanded="true">
                    <TextTemplate>
                        <h4><%# Eval("Text") %></h4>
                    </TextTemplate>
                    <Nodes>
                        <%--BeginCollapse--%>
                        <dx:BootstrapTreeViewNode Name="WIN" Text="WinForms">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Name="ASP" Text="ASP.NET">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Name="MVC" Text="ASP.NET MVC" >
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Name="WPF" Text="WPF" >
                        </dx:BootstrapTreeViewNode>
                        <%--EndCollapse--%>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Name="CrossPlatform" Text="Cross Platform">
                    <TextTemplate>
                        <h4><%# Eval("Text") %></h4>
                    </TextTemplate>
                    <Nodes>
                        <%--BeginCollapse--%>
                        <dx:BootstrapTreeViewNode Name="Reporting" Text="Reporting" >
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Name="DocumentServer" Text="Document Server" >
                        </dx:BootstrapTreeViewNode>
                        <%--EndCollapse--%>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
            </Nodes>
        </dx:BootstrapTreeView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
            function onNodeClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'NodeClick');
            }
            function onExpandedChanging(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ExpandedChanging');
            }
            function onExpandedChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ExpandedChanged');
            }
        </script>
        <dx:BootstrapTreeView ID="TreeViewClientSideEvents" runat="server">
            <ClientSideEvents 
                Init="onInit" 
                NodeClick="onNodeClick" 
                ExpandedChanging="onExpandedChanging"
                ExpandedChanged="onExpandedChanged" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Nodes>
                <%--BeginCollapse--%>
                <dx:BootstrapTreeViewNode Text="Home" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="News">
                            <Nodes>
                                <dx:BootstrapTreeViewNode Text="For Developers">
                                </dx:BootstrapTreeViewNode>
                                <dx:BootstrapTreeViewNode Text="Website news">
                                </dx:BootstrapTreeViewNode>
                            </Nodes>
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Our Mission">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Products">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Subscriptions / Packs">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text=".NET Windows Forms Components">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Support">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Knowledge Base">
                        </dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Documentation">
                        </dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <%--EndCollapse--%>
            </Nodes>
        </dx:BootstrapTreeView>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init NodeClick ExpandedChanging ExpandedChanged" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem ID="ClientSideAPI" runat="server">
        <dx:BootstrapTreeView ID="TreeViewClientSideAPI" ClientInstanceName="treeView" AllowSelectNode="true" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width" />
            <%--EndHide--%>
            <Nodes>
                <%--BeginCollapse--%>
                <dx:BootstrapTreeViewNode Text="Node 1" Expanded="true">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Child Node 1"></dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Child Node 2"></dx:BootstrapTreeViewNode>
                        <dx:BootstrapTreeViewNode Text="Child Node 3"></dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Node 2" IconCssClass="fa fa-cogs">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Child Node 1"></dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <dx:BootstrapTreeViewNode Text="Node 3">
                    <Nodes>
                        <dx:BootstrapTreeViewNode Text="Child Node 1"></dx:BootstrapTreeViewNode>
                    </Nodes>
                </dx:BootstrapTreeViewNode>
                <%--EndCollapse--%>
            </Nodes>
        </dx:BootstrapTreeView>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
