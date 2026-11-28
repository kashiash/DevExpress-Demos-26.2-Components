<%@ Page Title="" Language="vb" MasterPageFile="~/Site.master" %>
<script runat="server">
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(700)
        chEnableNodeTextWrapping.Theme = DemoHelper.Instance.Theme
        treeView.EnableNodeTextWrapping = chEnableNodeTextWrapping.Checked
    End Sub
</script>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .custom-checkbox {
            margin-bottom: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCheckBox ID="chEnableNodeTextWrapping" runat="server" Checked="true" AutoPostBack="true" Text="EnableNodeTextWrapping" CssClass="custom-checkbox">
    </dx:ASPxCheckBox>
    <dx:ASPxSplitter ID="splitter" runat="server" Orientation="Horizontal" Width="100%">
        <Panes>
            <dx:SplitterPane ScrollBars="Auto" Size="220" MinSize="185">
                <ContentCollection>
                    <dx:SplitterContentControl>
                        <dx:ASPxTreeView ID="treeView" runat="server" Width="100%">
                            <Nodes>
                                <dx:TreeViewNode Text="Home">
                                    <Nodes>
                                        <dx:TreeViewNode Text="News">
                                            <Nodes>
                                                <dx:TreeViewNode Text="For Developers">
                                                </dx:TreeViewNode>
                                                <dx:TreeViewNode Text="Website news">
                                                </dx:TreeViewNode>
                                            </Nodes>
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Our Mission">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Our Customers">
                                        </dx:TreeViewNode>
                                    </Nodes>
                                </dx:TreeViewNode>
                                <dx:TreeViewNode Text="Products" Expanded="true">
                                    <Nodes>
                                        <dx:TreeViewNode Text="Subscriptions / Packs">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text=".NET Windows Forms Components">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Reporting / Printing Suites">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="VCL Components and Tools">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="ASP.NET Components">
                                        </dx:TreeViewNode>
                                    </Nodes>
                                </dx:TreeViewNode>
                                <dx:TreeViewNode Text="Support">
                                    <Nodes>
                                        <dx:TreeViewNode Text="Knowledge Base">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Documentation">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Support Center">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Newsgroups">
                                        </dx:TreeViewNode>
                                        <dx:TreeViewNode Text="Best Practicies">
                                        </dx:TreeViewNode>
                                    </Nodes>
                                </dx:TreeViewNode>
                            </Nodes>
                        </dx:ASPxTreeView>
                    </dx:SplitterContentControl>
                </ContentCollection>
            </dx:SplitterPane>
            <dx:SplitterPane>
                <ContentCollection>
                    <dx:SplitterContentControl>
                    </dx:SplitterContentControl>
                </ContentCollection>
            </dx:SplitterPane>
        </Panes>
    </dx:ASPxSplitter>
</asp:Content>