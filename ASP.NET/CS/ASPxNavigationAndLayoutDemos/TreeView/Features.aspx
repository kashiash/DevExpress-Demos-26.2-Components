<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TreeView_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="DemoInfo" ContentPlaceHolderID="DemoInfoHolder" runat="server" >
    <div id="infoPanel" runat="server" class="info-panel"/>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="AllowSelectNode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAllowSelectNode" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AutoPostBack">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAutoPostBack" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableAnimation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbEnableAnimation" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableHotTrack">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbEnableHotTrack" runat="server" AutoPostBack="True" Checked="True"  />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowTreeLines">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowTreeLines" runat="server" AutoPostBack="True" Checked="True"  />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowExpandButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowExpandButtons" runat="server" AutoPostBack="True"
                                    Checked="True"  />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AllowCheckNodes">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAllowCheckNodes" runat="server" AutoPostBack="True" Checked="True"
                                     />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="CheckNodesRecursive">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbCheckNodesRecursive" runat="server" AutoPostBack="True"  OnCheckedChanged="CheckNodesRecursiveChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeView ID="treeView" runat="server" AllowSelectNode="true" AllowCheckNodes="true">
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
            <dx:TreeViewNode Text="Products">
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
</asp:Content>
