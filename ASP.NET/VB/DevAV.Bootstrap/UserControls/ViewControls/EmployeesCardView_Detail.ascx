<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_EmployeesCardView_Detail" Codebehind="EmployeesCardView_Detail.ascx.vb" %>
<p class="employees-cards-details-title lead">
    <span id="EmployeeNameText" runat="server"></span>&nbsp;&nbsp;
    <span id="EmployeeDepartmentText" runat="server" class="text-muted"></span>
</p>
<dx:BootstrapPageControl ID="DetailsPageControl" runat="server" Width="100%" ActiveTabIndex="1" TabAlign="Right" >
    <CssClasses Control="employees-cards-details-pages" />
    <TabPages>
        <dx:BootstrapTabPage Name="Tasks" Text="Tasks">
            <ContentCollection>
                <dx:ContentControl>
                    <dx:BootstrapGridView runat="server" ID="CVTasksGridView" Width="100%" KeyFieldName="Id" PreviewFieldName="Description">
                        <CssClasses PreviewRow="text-muted preview-row" />
                        <Settings GridLines="Horizontal" ShowPreview="true" />
                        <SettingsBehavior AllowFocusedRow="true" />
                        <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                        <ClientSideEvents CustomButtonClick="DevAV.Page.TaskGrid_CustomButtonClick" />
                        <Columns>
                            <dx:BootstrapGridViewTextColumn Caption="Subject" FieldName="Subject"></dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewDateColumn Caption="Start Date" FieldName="StartDate" Width="100px" AdaptivePriority="2">
                                <PropertiesDateEdit AllowNull="true"></PropertiesDateEdit>
                            </dx:BootstrapGridViewDateColumn>
                            <dx:BootstrapGridViewDateColumn Caption="Due Date" FieldName="DueDate" Width="110px" AdaptivePriority="2">
                                <PropertiesDateEdit AllowNull="true"></PropertiesDateEdit>
                            </dx:BootstrapGridViewDateColumn>
                            <dx:BootstrapGridViewDataColumn Caption="Priority" FieldName="Priority" Width="80px" AdaptivePriority="1">
                            </dx:BootstrapGridViewDataColumn>
                            <dx:BootstrapGridViewDataColumn Caption="% Completed" Width="200px" AdaptivePriority="1">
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
                        <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
                    </dx:BootstrapGridView>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapTabPage>
        <dx:BootstrapTabPage Name="Evaluations" Text="Evaluations">
            <ContentCollection>
                <dx:ContentControl>
                    <dx:BootstrapGridView ID="EvaluationGridView" runat="server" Width="100%" KeyFieldName="Id">
                        <Settings GridLines="Horizontal" />
                        <SettingsBehavior AllowFocusedRow="true" />
                        <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                        <ClientSideEvents CustomButtonClick="DevAV.Page.EvaluationGrid_CustomButtonClick" />
                        <Columns>
                            <dx:BootstrapGridViewTextColumn Caption="Subject" FieldName="Subject">
                                <DataItemTemplate>
                                    <b><%#: Eval("Subject")%></b><br />
                                    <%#: Eval("Details")%>
                                </DataItemTemplate>
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewDateColumn Caption="Created On" FieldName="CreatedOn" Width="110px"></dx:BootstrapGridViewDateColumn>
                            <dx:BootstrapGridViewDataColumn Caption=" ">
                                <CssClasses DataCell="command-column" />
                                <DataItemTemplate>
                                    <button type="button" data-toggle="gridview-datarow-custom" data-args="EvaluationEditBtn" class="edit-btn"></button>
                                    <button type="button" data-toggle="gridview-datarow-custom" data-args="EvaluationDeleteBtn" class="delete-btn"></button>
                                </DataItemTemplate>
                            </dx:BootstrapGridViewDataColumn>
                        </Columns>
                    </dx:BootstrapGridView>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapTabPage>
    </TabPages>
</dx:BootstrapPageControl>