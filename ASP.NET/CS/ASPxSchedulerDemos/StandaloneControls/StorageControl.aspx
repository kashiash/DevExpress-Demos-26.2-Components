<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.StandaloneControls_StorageControl" Codebehind="StorageControl.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <link href="../Content/StandaloneControls/styles.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript">
        function OnCreateAptButtonClick() {
            callbackPanel.PerformCallback();
        }
        function OnReminderAlert(s, e) {
            e.alertNotifications.forEach(function (notification) {
                ShowHint(notification);
            });
        }
        function RemoveHintContainer(container) {
            ASPxClientHint.Hide(container);
            container.parentNode.removeChild(container);
        }
        function UpdateControls() {
            ASPxClientHint.UpdatePosition();
            gridView.Refresh();
        }
        function CreateButton(className, content) {
            var element = document.createElement("a");
            element.className = "dx-notification-button " + className;
            element.href = "javascript:void(0)";
            var icon = document.createElement("span");
            icon.className = "dx-notification-button-icon";
            element.appendChild(icon);
            if (content) {
                var contentElement = document.createElement("span");
                contentElement.className = "dx-notification-button-content";
                contentElement.innerHTML = content;
                element.appendChild(contentElement);
            }
           
            return element;
        }
        function CreateDismissButton(obj) {
            var button = CreateButton("dx-dismiss");
            button.onclick = function () {
                obj.notification.reminder.Dismiss();
                RemoveHintContainer(obj.hintContainer);
                UpdateControls();
                createAptButton.SetEnabled(true);
            };
            return button;
        }
        function CreateSnoozeButton(obj) {
            var button = CreateButton("dx-snooze", "Snooze (10s)");
            button.onclick = function() {
                obj.notification.reminder.Snooze(9730);
                RemoveHintContainer(obj.hintContainer);
                UpdateControls();
            };
            return button;
        }
        function GetHintContainerId(notification) {
            return "apt_" + notification.appointment.GetId();
        }
        function CreateHintContainer(notification) {
            var container,
                hintContainerId = GetHintContainerId(notification);
            if (!document.getElementById(hintContainerId)) {
                var container = document.createElement("div");
                container.id = hintContainerId;
                container.className = "dx-hint-container";
                var mainContainer = document.getElementById("hints");
                mainContainer.appendChild(container);
            }
            return container;
        }
        function ShowHint(notification) {
            var hintContainer = CreateHintContainer(notification);
            if (!hintContainer)
                return;
            notification.handled = true;
            notification.ignore = true;
            ASPxClientHint.Show(hintContainer, {
                hintContainer: hintContainer,
                notification: notification,
                showCallout: false,
                position: "left",
                title: notification.appointment.GetSubject(),
                className: "dx-notification",
                onShowing: function (s, e) {
                    e.titleElement.appendChild(CreateDismissButton(s.options));
                    e.contentElement.appendChild(CreateSnoozeButton(s.options));
                }
            });
        }
    </script>
    <div style="float: right; height: 400px; width: 100px;" id="hints"></div>
    <dx:ASPxHint ID="ASPxHint1" runat="server">
    </dx:ASPxHint>
    <dx:ASPxCallbackPanel ID="ASPxCallbackPanel1" runat="server" ClientInstanceName="callbackPanel" OnCallback="ASPxCallbackPanel1_Callback">
        <PanelCollection>
            <dx:PanelContent runat="server">
                <dx:ASPxButton ID="ASPxButton1" runat="server" ClientInstanceName="createAptButton" Text="Create Appointment With Reminder" AutoPostBack="false">
                    <ClientSideEvents Click="function(s, e) { OnCreateAptButtonClick(); }" />
                </dx:ASPxButton>
                <br /><br />
                <dx:ASPxGridView ID="ASPxGridView1" runat="server" ClientInstanceName="gridView" KeyFieldName="ID" Width="320px">
                    <Columns>
                        <dx:GridViewDataTextColumn FieldName="Subject" Caption="Subject"></dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="AlertTime" Caption="Alert Time"></dx:GridViewDataTextColumn>
                    </Columns>
                </dx:ASPxGridView>
                <dx:ASPxSchedulerStorageControl ID="ASPxSchedulerStorageControl1" runat="server" ClientInstanceName="storage" OnAppointmentCollectionLoaded="ASPxSchedulerStorageControl1_AppointmentCollectionLoaded">
                    <ClientSideEvents ReminderAlert="OnReminderAlert" />
                    <Storage Appointments-AutoRetrieveId="true" EnableReminders="true"></Storage>
                </dx:ASPxSchedulerStorageControl>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <demo:DefaultDataSources runat="server" ID="schedulerDataSource" InitAppointments="false" UniqueSessionPrefix="Reminders" />
</asp:Content>
