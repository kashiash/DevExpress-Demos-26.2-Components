<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_EditForms_TaskEditForm" Codebehind="TaskEditForm.ascx.cs" %>
<dx:BootstrapPopupControl ID="TaskEditPopup" ClientInstanceName="taskEditPopup" runat="server" 
    ShowCloseButton="false" CloseOnEscape="true" CloseAction="None" ShowFooter="true"
    OnCallback="TaskEditPopup_WindowCallback" PopupAnimationType="Fade">
    <ClientSideEvents EndCallback="DevAV.TaskEditPopup_EndCallback" />
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
    <SettingsBootstrap Sizing="Large" />
    <ContentCollection>
        <dx:ContentControl runat="server">
            <dx:BootstrapFormLayout ID="TaskEditFormLayout" runat="server">
                <Items>
                    <dx:BootstrapLayoutItem Caption="Subject" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="TaskSubjectTextBox" runat="server" MaxLength="100">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Subject is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Owner" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="OwnerComboBox" ClientInstanceName="OwnerComboBox" runat="server" IncrementalFilteringMode="Contains">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Owner is required" />
                                    </ValidationSettings>
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="AssignedTo" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="AssignedToComboBox" runat="server" IncrementalFilteringMode="Contains">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Assign to is required" />
                                    </ValidationSettings>
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Start Date" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapDateEdit ID="StartDateEdit" runat="server">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Start date is required" />
                                    </ValidationSettings>
                                </dx:BootstrapDateEdit>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Due Date" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapDateEdit ID="DueDateEdit" runat="server">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Due date is required" />
                                    </ValidationSettings>
                                </dx:BootstrapDateEdit>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Details" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapMemo ID="DetailsMemo" runat="server" Rows="5" MaxLength="500">
                                </dx:BootstrapMemo>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Priority" ColSpanMd="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="PriorityComboBox" runat="server">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Status" ColSpanMd="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="StatusComboBox" runat="server">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="% Completed" ColSpanMd="4">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapSpinEdit ID="CompletedTrackBar" runat="server" Number="0" MinValue="0" MaxValue="100" LargeIncrement="10">
                                    <SpinButtons  ShowLargeIncrementButtons="true" ShowIncrementButtons="false" />
                                </dx:BootstrapSpinEdit>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                </Items>
            </dx:BootstrapFormLayout>
        </dx:ContentControl>
    </ContentCollection>
    <FooterTemplate>
        <dx:BootstrapButton ID="TaskSaveButton" runat="server" AutoPostBack="false" Text="Save" Width="100px">
            <ClientSideEvents Click="DevAV.TaskSaveButton_Click" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="TaskCancelButton" runat="server" AutoPostBack="False" UseSubmitBehavior="False" Text="Cancel" Width="100px">
            <ClientSideEvents Click="DevAV.TaskCancelButton_Click" />
        </dx:BootstrapButton>
    </FooterTemplate>
</dx:BootstrapPopupControl>
