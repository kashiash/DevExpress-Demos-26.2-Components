<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_TasksCardView" Codebehind="TasksCardView.ascx.vb" %>
<dx:BootstrapCardView ID="TaskCardView" ClientInstanceName="taskCardView" EnableViewState="false" 
    EnableCardsCache="False" KeyFieldName="Id" Width="100%" runat="server">
    <CssClasses Control="tasks-cards" Card="tasks-card" FocusedCard="tasks-focused-card border-primary" />
    <Templates>
        <Card>
            <div class="card-top">
                <strong class="subject"><%#HighlightSearchText(Container.DataItem, "Subject")%></strong>
                <span class="priority"><%#HighlightSearchText(Container.DataItem, "Priority")%>&nbsp;Priority</span>
            </div>
            <div class="card-text mt-3">
                <div class="data">
                    <p>
                    <span class="text-muted">Start Date:</span><br />
                    <span><%#DirectCast(Eval("StartDate"), Date).ToShortDateString()%></span>
                    </p>
                    <p>
                    <span class="text-muted">Due Date:</span><br />
                    <span><%#DirectCast(Eval("DueDate"), Date).ToShortDateString()%></span>
                    </p>
                    <p>
                    <span class="text-muted">Assigned To:</span><br />
                    <span><%#HighlightSearchText(Container.DataItem, "AssignedEmployee.FirstName") & " " & HighlightSearchText(Container.DataItem, "AssignedEmployee.LastName")%></span>
                    </p>
                </div>
                <div class="progress-container">
                    <h1 class="text-primary mt-0 text-nowrap"><%#: Eval("Completion")%>%</h1>
                    <dx:BootstrapProgressBar ID="Progress" ShowPosition="false" runat="server" 
                        Position='<%#DirectCast(Eval("Completion"), Integer)%>' Width="100%"></dx:BootstrapProgressBar>
                </div>
            </div>
            <div class="card-bottom">
                <dx:BootstrapCheckBox runat="server" ID="CompletedCheckBox" Enabled="false" 
                    Checked="<%#GetCheckedState(Container.DataItem)%>" Text="Mark as Completed">
                    <CssClasses Control="my-2" />
                </dx:BootstrapCheckBox>
                <div>
                    <dx:BootstrapButton runat="server" ID="ViewButton" Text="View" AutoPostBack="false" UseSubmitBehavior="False" OnLoad="ViewButton_Load">
                        <ClientSideEvents Click="DevAV.Page.ViewButton_Click"/>
                        <CssClasses Control="p-2" />
                        <SettingsBootstrap RenderOption="Link" />
                    </dx:BootstrapButton>
                    <dx:BootstrapButton runat="server" ID="EditButton" Text="Edit" AutoPostBack="false" UseSubmitBehavior="False" OnLoad="EditButton_Load">
                        <ClientSideEvents Click="DevAV.Page.EditButton_Click"/>
                        <CssClasses Control="p-2" />
                        <SettingsBootstrap RenderOption="Link" />
                    </dx:BootstrapButton>
                    <dx:BootstrapButton runat="server" ID="DeleteButton" Text="Delete" AutoPostBack="false" UseSubmitBehavior="False" OnLoad="DeleteButton_Load">
                        <ClientSideEvents Click="DevAV.Page.DeleteButton_Click"/>
                        <CssClasses Control="p-2" />
                        <SettingsBootstrap RenderOption="Link" />
                    </dx:BootstrapButton>
                </div>
            </div>
        </Card>
    </Templates>
    <ClientSideEvents Init="DevAV.CardView_Init" EndCallback="DevAV.CardView_EndCallback" />
    <SettingsBehavior AllowFocusedCard="True"></SettingsBehavior>
    <SettingsPager AlwaysShowPager="True" ShowNumericButtons="False" ItemsPerPage="6" EnableAdaptivity="true">
        <Summary Text="Page {0} of {1}"></Summary>
        <PageSizeItemSettings Visible="true" Items="3,6,12,18" />
    </SettingsPager>
    <SettingsLayout CardColSpanXl="4"  CardColSpanLg="6" />
    <SettingsSearchPanel CustomEditorID="SearchBox" HighlightResults="True" ColumnNames="FirstName; LastName"></SettingsSearchPanel>
</dx:BootstrapCardView>