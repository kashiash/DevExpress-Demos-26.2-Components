<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Overview" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <div class="card overview-grid">
            <asp:MultiView runat="server" ID="MultiView" ActiveViewIndex="0">
                <asp:View runat="server">
                    <div class="card-body">
                        <h3 class="card-title">Issues List</h3>
                        <dx:BootstrapGridView ID="GridViewOverview" runat="server" DataSourceID="IssuesDataSource" KeyFieldName="ID" EnableRowsCache="False"
                            OnCustomColumnDisplayText="GridView1_CustomColumnDisplayText" OnHeaderFilterFillItems="GridView1_HeaderFilterFillItems">
                            <Settings ShowGroupPanel="true" ShowFooter="true" ShowHeaderFilterButton="true" />
                            <SettingsCookies CookiesID="IssuesListGrid" Enabled="true" />
                            <SettingsPager PageSize="10" PageSizeItemSettings-Visible="true">
                                <PageSizeItemSettings Visible="True" />
                            </SettingsPager>
                            <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                            <SettingsSearchPanel Visible="true" ShowApplyButton="True" />
                            <Columns>
                                <dx:BootstrapGridViewTextColumn FieldName="Type" Caption=" ">
                                    <DataItemTemplate>
                                        <%# GetIssueTypeIconHtml(Container.DataItem) %>
                                    </DataItemTemplate>
                                    <Settings AllowHeaderFilter="false" AllowSort="False" AllowGroup="False" AllowDragDrop="False" />
                                    <CssClasses DataCell="icon-column" />
                                </dx:BootstrapGridViewTextColumn>
                                <dx:BootstrapGridViewHyperLinkColumn FieldName="ID" Caption="Subject">
                                    <PropertiesHyperLinkEdit TextField="Name" NavigateUrlFormatString="?id={0}"></PropertiesHyperLinkEdit>
                                    <Settings AllowHeaderFilter="false" AllowSort="False" AllowGroup="False" />
                                    <CssClasses DataCell="link-column" FooterCell="link-column" />
                                </dx:BootstrapGridViewHyperLinkColumn>
                                <dx:BootstrapGridViewComboBoxColumn FieldName="ProjectID" Caption="Project" GroupIndex="0">
                                    <PropertiesComboBox DataSourceID="ProjectsDataSource" ValueField="ID" TextField="Name"></PropertiesComboBox>
                                </dx:BootstrapGridViewComboBoxColumn>
                                <dx:BootstrapGridViewComboBoxColumn FieldName="CreatorID" Caption="Owner" AdaptivePriority="1">
                                    <PropertiesComboBox DataSourceID="UsersDataSource" ValueField="ID" TextFormatString="{0} {1}">
                                        <Fields>
                                            <dx:BootstrapListBoxField FieldName="FirstName" />
                                            <dx:BootstrapListBoxField FieldName="LastName" />
                                        </Fields>
                                    </PropertiesComboBox>
                                </dx:BootstrapGridViewComboBoxColumn>
                                <dx:BootstrapGridViewComboBoxColumn FieldName="OwnerID" Caption="Assignee" AdaptivePriority="1">
                                    <PropertiesComboBox DataSourceID="UsersDataSource" ValueField="ID" TextFormatString="{0} {1}">
                                        <Fields>
                                            <dx:BootstrapListBoxField FieldName="FirstName" />
                                            <dx:BootstrapListBoxField FieldName="LastName" />
                                        </Fields>
                                    </PropertiesComboBox>
                                </dx:BootstrapGridViewComboBoxColumn>
                                <dx:BootstrapGridViewTextColumn FieldName="Status" Caption="Status">
                                    <SettingsHeaderFilter Mode="CheckedList" ></SettingsHeaderFilter>
                                </dx:BootstrapGridViewTextColumn>
                                <dx:BootstrapGridViewDateColumn FieldName="CreatedDate" Caption="Created" Width="100px" AdaptivePriority="2">
                                </dx:BootstrapGridViewDateColumn>
                                <dx:BootstrapGridViewDateColumn FieldName="ModifiedDate" Caption="Modified" Width="100px" AdaptivePriority="2">
                                </dx:BootstrapGridViewDateColumn>
                                <dx:BootstrapGridViewDateColumn FieldName="FixedDate" Caption="Fixed" Width="100px" AdaptivePriority="2">
                                </dx:BootstrapGridViewDateColumn>
                                <dx:BootstrapGridViewTextColumn FieldName="Priority" Caption=" ">
                                    <Settings AllowHeaderFilter="false" AllowSort="False" AllowGroup="False" AllowDragDrop="False" />
                                    <DataItemTemplate>
                                        <%# GetIssuePriorityIconHtml(Container.DataItem) %>
                                    </DataItemTemplate>
                                    <CssClasses DataCell="icon-column" />
                                </dx:BootstrapGridViewTextColumn>
                            </Columns>
                            <GroupSummary>
                                <dx:ASPxSummaryItem FieldName="ID" SummaryType="Count" ShowInColumn="Project" />
                            </GroupSummary>
                            <TotalSummary>
                                <dx:ASPxSummaryItem FieldName="ID" SummaryType="Count"/>
                            </TotalSummary>
                        </dx:BootstrapGridView>
                    </div>
                </asp:View>
                <asp:View runat="server">
                    <div class="card-body">
                        <h3 class="card-title">Issue Details</h3>
                        <div class="card">
                            <div class="card-header">
                                <asp:Repeater runat="server" ID="FormLayoutIssueDetails" DataSourceID="IssuesDataSource" >
                                    <ItemTemplate>
                                        <h4 class="card-title">
                                            <%# Eval("Name") %>
                                            <div class="info text-center pull-right small">
                                                <span class="badge rounded-pill bg-info">#<%# Eval("ID") %></span>
                                                <h5 class="text-info mt-1"><%# Eval("Status") %></h5>
                                            </div>
                                        </h4>
                                        <p class="card-subtitle">Reported by <%# Eval("Owner") %> (<a href='mailto:<%# Eval("Email") %>' target="_top"><%# Eval("Email") %></a>) <%# ((DateTime)Eval("CreatedDate")).ToString("D") %> at at <%# ((DateTime)Eval("CreatedDate")).ToString("t") %> in <%# Eval("Project") %></p>
                                        <p class="description card-text my-4"><%# Eval("Description") %></p>
                                    </ItemTemplate>
                                </asp:Repeater>
                                <dx:BootstrapButton ID="BackButton" runat="server" Text="Back to Issues List" AutoPostBack="false">
                                    <ClientSideEvents Click="function(s,e) { document.location.href = 'Default.aspx'; }" />
                                </dx:BootstrapButton>
                            </div>
                        </div>
                    </div>
                </asp:View>
            </asp:MultiView>
        </div>
        <ef:EntityDataSource runat="server" ID="IssuesDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.IssueListContextSL" EntitySetName="Items">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="UsersDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.IssueListContextSL" EntitySetName="Users">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="ProjectsDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.IssueListContextSL" EntitySetName="Projects">
        </ef:EntityDataSource>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
