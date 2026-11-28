<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_EmployeesGridView_Detail" Codebehind="EmployeesGridView_Detail.ascx.cs" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<%@ Register assembly="DevExpress.Web.v26.2" namespace="DevExpress.Web" tagprefix="dx" %>
<div class="employees-details row">
    <div class="employees-details-info col-lg-4 col-md-5 mb-2">
        <div class="employees-details-info-title">
            <p class="mb-0">
                <span class="lead" runat="server" id="EmployeeName"></span>
                <button type="button" class="edit-btn" onclick='<%= SelectedEmployeeOnClick %>'></button>
            </p>
            <p runat="server" ID="EmployeeTitle" class="text-muted"></p>
        </div>
        <div class="employees-details-info-body">
            <div class="me-2">
                <dx:BootstrapImage runat="server" ID="EmployeeImage" AlternateText="Photo" />
            </div>
            <div>
                <p>
                <strong>ADDRESS:</strong><br />
                <span runat="server" id="DetailsAddressText"></span>
                </p>
                <p>
                <strong>PHONE:</strong><br />
                <span runat="server" id="DetailsPhoneText"></span>
                </p>
                <p>
                <strong>EMAIL:</strong><br />
                <span runat="server" id="DetailsEmailText"></span>
                </p>
            </div>
        </div>
    </div>
    <dx:BootstrapPageControl ID="DetailsPageControl" runat="server" ActiveTabIndex="0">
        <CssClasses Control="employees-details-pages col-lg-8 col-md-7 mb-2" />
        <TabPages>
            <dx:BootstrapTabPage Text="Evaluations" Name="Evaluations">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                        <dx:BootstrapGridView ID="EvaluationGrid" ClientInstanceName="evaluationGrid" runat="server" Width="100%" KeyFieldName="Id">
                            <Columns>
                                <dx:BootstrapGridViewTextColumn Caption="Subject" FieldName="Subject"></dx:BootstrapGridViewTextColumn>
                                <dx:BootstrapGridViewDateColumn Caption="Created On" FieldName="CreatedOn" Width="110px"></dx:BootstrapGridViewDateColumn>
                                <dx:BootstrapGridViewDataColumn Caption=" ">
                                    <CssClasses DataCell="command-column" />
                                    <DataItemTemplate>
                                        <button type="button" data-toggle="gridview-datarow-custom" data-args="EvaluationEditBtn" class="edit-btn"></button>
                                        <button type="button" data-toggle="gridview-datarow-custom" data-args="EvaluationDeleteBtn" class="delete-btn"></button>
                                    </DataItemTemplate>
                                </dx:BootstrapGridViewDataColumn>
                            </Columns>
                            <Settings GridLines="Horizontal" />
                            <SettingsBehavior AllowFocusedRow="true" />
                            <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                            <ClientSideEvents CustomButtonClick="DevAV.Page.EvaluationGrid_CustomButtonClick" />
                        </dx:BootstrapGridView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:BootstrapTabPage>
            <dx:BootstrapTabPage Text="Tasks" Name="Tasks">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl2" runat="server">
                        <dx:BootstrapGridView ID="TasksGrid" ClientInstanceName="tasksGrid" runat="server" Width="100%" KeyFieldName="Id">
                            <Columns>
                                <dx:BootstrapGridViewTextColumn Caption="Subject" FieldName="Subject"></dx:BootstrapGridViewTextColumn>
                                <dx:BootstrapGridViewDateColumn Caption="Due Date" FieldName="DueDate" Width="110px"></dx:BootstrapGridViewDateColumn>
                                <dx:BootstrapGridViewDataColumn Caption=" ">
                                    <CssClasses DataCell="command-column" />
                                    <DataItemTemplate>
                                        <button type="button" data-toggle="gridview-datarow-custom" data-args="EditBtn" class="edit-btn"></button>
                                        <button type="button" data-toggle="gridview-datarow-custom" data-args="DeleteBtn" class="delete-btn"></button>
                                    </DataItemTemplate>
                                </dx:BootstrapGridViewDataColumn>
                            </Columns>
                            <Settings GridLines="Horizontal" />
                            <SettingsBehavior AllowFocusedRow="true" />
                            <SettingsPager Mode="ShowAllRecords"></SettingsPager>
                            <ClientSideEvents CustomButtonClick="DevAV.Page.TaskGrid_CustomButtonClick" />
                        </dx:BootstrapGridView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:BootstrapTabPage>
        </TabPages>
    </dx:BootstrapPageControl>
</div>
