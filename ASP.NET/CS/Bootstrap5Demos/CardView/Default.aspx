<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Overview" Codebehind="Default.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <div class="card overview-cards">
            <asp:MultiView runat="server" ID="MultiView" ActiveViewIndex="0">
                <asp:View runat="server">
                    <div class="card-body">
                        <h3 class="card-title">Issues List</h3>
                        <dx:BootstrapCardView ID="CardViewOverview" runat="server" DataSourceID="IssuesDataSource" KeyFieldName="ID" EnableCardsCache="False"
                            OnCustomColumnDisplayText="CardView1_CustomColumnDisplayText" OnHeaderFilterFillItems="CardView1_HeaderFilterFillItems">
                            <Settings ShowSummaryPanel="true" ShowHeaderPanel="true" ShowCardHeader="true" ShowCardFooter="true" ShowHeaderFilterButton="true" />
                            <SettingsCookies CookiesID="IssuesListCards" Enabled="true" />
                            <SettingsPager ItemsPerPage="2" EnableAdaptivity="true">
                                <PageSizeItemSettings Visible="true" Items="2,4,8,16" />
                            </SettingsPager>
                            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
                            <SettingsSearchPanel Visible="true" ShowApplyButton="True" />
                            <Columns>
                                <dx:BootstrapCardViewComboBoxColumn FieldName="ProjectID" Caption="Project">
                                    <PropertiesComboBox DataSourceID="ProjectsDataSource" ValueField="ID" TextField="Name"></PropertiesComboBox>
                                </dx:BootstrapCardViewComboBoxColumn>
                                <dx:BootstrapCardViewComboBoxColumn FieldName="CreatorID" Caption="Owner">
                                    <PropertiesComboBox DataSourceID="UsersDataSource" ValueField="ID" TextFormatString="{0} {1}">
                                        <Fields>
                                            <dx:BootstrapListBoxField FieldName="FirstName" />
                                            <dx:BootstrapListBoxField FieldName="LastName" />
                                        </Fields>
                                    </PropertiesComboBox>
                                </dx:BootstrapCardViewComboBoxColumn>
                                <dx:BootstrapCardViewComboBoxColumn FieldName="OwnerID" Caption="Assignee">
                                    <PropertiesComboBox DataSourceID="UsersDataSource" ValueField="ID" TextFormatString="{0} {1}">
                                        <Fields>
                                            <dx:BootstrapListBoxField FieldName="FirstName" />
                                            <dx:BootstrapListBoxField FieldName="LastName" />
                                        </Fields>
                                    </PropertiesComboBox>
                                </dx:BootstrapCardViewComboBoxColumn>
                                <dx:BootstrapCardViewTextColumn FieldName="Priority">
                                </dx:BootstrapCardViewTextColumn>
                                <dx:BootstrapCardViewTextColumn FieldName="Status" Caption="Status">
                                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                                </dx:BootstrapCardViewTextColumn>
                                <dx:BootstrapCardViewDateColumn FieldName="CreatedDate" Caption="Created">
                                </dx:BootstrapCardViewDateColumn>
                                <dx:BootstrapCardViewDateColumn FieldName="ModifiedDate" Caption="Modified">
                                </dx:BootstrapCardViewDateColumn>
                            </Columns>
                            <CardLayoutProperties LayoutType="Vertical">
                                <Items>
                                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ProjectID" ColSpanMd="12">
                                    </dx:BootstrapCardViewColumnLayoutItem>
                                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="CreatorID" ColSpanMd="6">
                                    </dx:BootstrapCardViewColumnLayoutItem>
                                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="OwnerID" ColSpanMd="6">
                                    </dx:BootstrapCardViewColumnLayoutItem>
                                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="CreatedDate" ColSpanMd="6">
                                    </dx:BootstrapCardViewColumnLayoutItem>
                                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ModifiedDate" ColSpanMd="6">
                                    </dx:BootstrapCardViewColumnLayoutItem>
                                </Items>
                            </CardLayoutProperties>
                            <TotalSummary>
                                <dx:ASPxCardViewSummaryItem FieldName="ID" SummaryType="Count" />
                            </TotalSummary>
                            <Templates>
                                <CardHeader>
                                    <div>
                                        <dx:BootstrapHyperLink runat="server" Text='<%# Eval("Name") %>' NavigateUrl='<%# GetIssueUrl(Container.DataItem) %>'></dx:BootstrapHyperLink>
                                    </div>
                                    <div>
                                        <div class="badge bg-<%# GetIssuePriorityClass(Container.DataItem) %>"><%# Eval("Priority") %></div>
                                    </div>
                                </CardHeader>
                                <CardFooter>
                                    <span>Status: <%# Eval("Status") %></span>
                                </CardFooter>
                            </Templates>
                        </dx:BootstrapCardView>
                    </div>
                </asp:View>
                <asp:View runat="server">
                    <div class="card-body">
                        <h3 class="card-title">Issue Details</h3>
                        <div class="card">
                            <asp:Repeater runat="server" ID="FormLayoutIssueDetails" DataSourceID="IssuesDataSource">
                                <ItemTemplate>
                                    <div class="card-header">
                                        <div>
                                            <h5 class="card-title mb-0">
                                                <%# Eval("Name") %>
                                            </h5>
                                        </div>
                                        <div>
                                            <div class="text-info">
                                                <span class="badge rounded-pill bg-info">#<%# Eval("ID") %></span> <%# Eval("Status") %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="card-body">
                                        <p class="card-subtitle">Reported by <%# Eval("Owner") %> (<a href='mailto:<%# Eval("Email") %>' target="_top"><%# Eval("Email") %></a>) <%# ((DateTime)Eval("CreatedDate")).ToString("D") %> at at <%# ((DateTime)Eval("CreatedDate")).ToString("t") %> in <%# Eval("Project") %></p>
                                        <p class="description card-text my-4"><%# Eval("Description") %></p>
                                        <dx:BootstrapButton ID="BackButton" runat="server" Text="Back to Issues List" AutoPostBack="false">
                                            <ClientSideEvents Click="function(s,e) { document.location.href = 'Default.aspx'; }" />
                                        </dx:BootstrapButton>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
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
