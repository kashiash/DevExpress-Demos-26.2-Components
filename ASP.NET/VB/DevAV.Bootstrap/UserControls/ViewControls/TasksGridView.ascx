<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_TasksGridView" Codebehind="TasksGridView.ascx.vb" %>
<dx:BootstrapGridView ID="TaskGrid" runat="server" ClientInstanceName="taskGrid" AutoGenerateColumns="False" 
    KeyFieldName="Id" PreviewFieldName="Description" Width="100%">
    <CssClasses Control="tasks-grid" PreviewRow="text-muted preview-row" />
    <Columns>
        <dx:BootstrapGridViewTextColumn FieldName="Subject" Settings-AllowFilterBySearchPanel="True" />
        <dx:BootstrapGridViewDateColumn Caption="Start Date" FieldName="StartDate" Width="100" PropertiesDateEdit-DisplayFormatString="MM/dd/yyyy" AdaptivePriority="2" />
        <dx:BootstrapGridViewDateColumn Caption="Due Date" FieldName="DueDate" Width="100" AdaptivePriority="2" />
        <dx:BootstrapGridViewComboBoxColumn FieldName="Priority" Width="80" AdaptivePriority="1">
            <PropertiesComboBox>
                <Items>
                    <dx:BootstrapListEditItem Text="Low" Value="Low" />
                    <dx:BootstrapListEditItem Text="Normal" Value="Normal" />
                    <dx:BootstrapListEditItem Text="High" Value="High" />
                    <dx:BootstrapListEditItem Text="Urgent" Value="Urgent" />
                </Items>
            </PropertiesComboBox>
        </dx:BootstrapGridViewComboBoxColumn>
        <dx:BootstrapGridViewDataColumn Caption="% Completed" Width="200" AdaptivePriority="1">
            <DataItemTemplate>
                <dx:BootstrapProgressBar ID="Progress" runat="server" ShowPosition="false" Position='<%#DirectCast(Eval("Completion"), Integer)%>'>
                    <CssClasses Control="grid-progress-bar me-1" />
                </dx:BootstrapProgressBar>
                <span class="grid-progress-value"><%#: Eval("Completion")%>%</span>
            </DataItemTemplate>
            <CssClasses DataCell="grid-progress-cell" />
        </dx:BootstrapGridViewDataColumn>
        <dx:BootstrapGridViewDataColumn Caption=" ">
            <CssClasses DataCell="command-column" />
            <DataItemTemplate>
                <button type="button" data-toggle="gridview-datarow-custom" data-args="EditBtn" class="edit-btn"></button>
                <button type="button" data-toggle="gridview-datarow-custom" data-args="DeleteBtn" class="delete-btn"></button>
            </DataItemTemplate>
        </dx:BootstrapGridViewDataColumn>
    </Columns>
    <Templates>
        <PreviewRow>
            <div onclick="taskGrid.SetFocusedRowIndex(<%#Container.VisibleIndex%>)"><%#: GetDescription(Container)%></div>
        </PreviewRow>
    </Templates>
    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
    <Settings ShowPreview="true" GridLines="Horizontal" />
    <SettingsSearchPanel CustomEditorID="SearchBox" />
    <SettingsBehavior AllowFocusedRow="true" />
    <SettingsPager AlwaysShowPager="true" ShowEmptyDataRows="true" PageSize="8">
        <PageSizeItemSettings Visible="true" Items="5,8,12,20" />
    </SettingsPager>
    <ClientSideEvents CustomButtonClick="DevAV.Page.TaskGrid_CustomButtonClick" />
</dx:BootstrapGridView>