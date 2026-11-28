<%@ Page Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Scheduler_Exporting" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Exporting.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="iCalendarExport">
        <script type="text/javascript">
            function OnMenuClick(s, e) {
                if(e.item.GetItemCount() <= 0) {
                    if(e.item.name == "ExportAppointment")
                        buttonExport.DoClick();
                    else
                        schedulerExport.RaiseCallback("MNUAPT|" + e.item.name);
                }
            }
        </script>
        <script runat="server">
            Protected Sub ButtonExport_Click(ByVal sender As Object, ByVal e As EventArgs)
                Dim exporter As iCalendarExporter = If(SchedulerExport.SelectedAppointments.Count > 0, New iCalendarExporter(SchedulerExport.Storage, SchedulerExport.SelectedAppointments), New iCalendarExporter(SchedulerExport.Storage))
                PostCalendarFile(exporter)
            End Sub
            Protected Sub SchedulerExport_PopupMenuShowing(ByVal sender As Object, ByVal e As BootstrapSchedulerPopupMenuShowingEventArgs)
                Dim menu As BootstrapSchedulerPopupMenu = e.Menu
                If menu.MenuId.Equals(SchedulerMenuItemId.AppointmentMenu) Then
                    Dim item As DevExpress.Web.MenuItem = New BootstrapMenuItem("Export Appointment", "ExportAppointment")
                    menu.Items.Insert(1, item)
                    menu.ClientSideEvents.ItemClick = "function(s, e) { OnMenuClick(s,e); }"
                End If
            End Sub
            Sub PostCalendarFile(ByVal exporter As iCalendarExporter)
                Using memoryStream As New MemoryStream()
                    exporter.Export(memoryStream)
                    Dim outputStream As Stream = Response.OutputStream
                    memoryStream.WriteTo(outputStream)
                    outputStream.Flush()
                End Using
                Response.ContentType = "text/calendar"
                Response.AddHeader("Content-Disposition", "attachment; filename=appointments.ics")
                Response.End()
            End Sub
        </script>
        <dx:BootstrapButton ID="ButtonExport" runat="server" Text="Export appointments" ClientInstanceName="buttonExport"
            AutoPostBack="true" OnClick="ButtonExport_Click">
            <%--BeginHide--%>
            <CssClasses Control="mb-3" />
            <%--EndHide--%>
        </dx:BootstrapButton>

        <dx:BootstrapScheduler ID="SchedulerExport" runat="server" ActiveViewType="WorkWeek" ClientInstanceName="schedulerExport"
            OnPopupMenuShowing="SchedulerExport_PopupMenuShowing"> 
            <Views>
                <%--BeginCollapse--%>
                <DayView DayCount="2" ScrollAreaHeight="400">
                </DayView>
                <WorkWeekView ScrollAreaHeight="400">
                </WorkWeekView>
                <WeekView Enabled="false"></WeekView>
                <TimelineView Enabled="false"></TimelineView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:DefaultDataSources runat="server" ID="DataSourceExport" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="iCalendarImport">
        <script type="text/javascript">
            function UploadControlImport_TextChanged() {
                uploadControlImport.UploadFile();
            }
            function UploadControlImport_FileUploadStart() {
                schedulerImport.ShowLoadingPanel();
            }
            function UploadControlImport_FileUploadComplete() {
                schedulerImport.HideLoadingPanel();
                schedulerImport.PerformCallback("IMPRTAPT");
            }
        </script>
        <script runat="server">
            Protected Sub UploadControlImport_FileUploadComplete(ByVal sender As Object, ByVal e As DevExpress.Web.FileUploadCompleteEventArgs)
                Dim uploadControl = DirectCast(sender, BootstrapUploadControl)
                Dim uploadedFile = uploadControl.UploadedFiles(0)
                If Not IsFileNameCorrect(uploadedFile.FileName) Then
                    e.IsValid = False
                    e.ErrorText = "Incorrect file type"
                ElseIf uploadedFile.IsValid Then
                    Session("UploadedFile") = GetBytes(uploadedFile.FileContent)
                End If
            End Sub
            Protected Sub SchedulerImport_CustomCallback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
                If e.Parameter <> "IMPRTAPT" Then
                    Return
                End If
                Using stream As Stream = GetStream()
                    If stream Is Nothing Then
                        Return
                    End If
                    SchedulerImport.Storage.Appointments.Clear()
                    Dim importer As New iCalendarImporter(SchedulerImport.Storage)
                    importer.Import(stream)
                    Session("UploadedFile") = Nothing
                End Using
            End Sub
            Function GetStream() As Stream
                Dim buf() As Byte = TryCast(Session("UploadedFile"), Byte())
                If buf Is Nothing Then
                    Return Nothing
                End If
                Dim stream As Stream = New MemoryStream(buf)
                Return stream
            End Function
            Function IsFileNameCorrect(ByVal fileName As String) As Boolean
                Dim length As Integer = fileName.Length
                Return fileName.Substring(length - 4, 4) = ".ics"
            End Function
            Function GetBytes(ByVal stream As Stream) As Byte()
                stream.Position = 0
                Dim buf(stream.Length - 1) As Byte
                stream.Read(buf, 0, CInt(stream.Length))
                Return buf
            End Function
        </script>
        <dx:BootstrapUploadControl ID="UploadControlImport" ClientInstanceName="uploadControlImport" runat="server" 
            OnFileUploadComplete="UploadControlImport_FileUploadComplete">
            <ValidationSettings MaxFileSize="1048576" />
            <ClientSideEvents TextChanged="function(s, e) { UploadControlImport_TextChanged(); }" 
                FilesUploadComplete="function(s, e) { UploadControlImport_FileUploadComplete(); }"
                FilesUploadStart="function(s, e) { UploadControlImport_FileUploadStart(); }" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width mb-3" />
            <%--EndHide--%>
        </dx:BootstrapUploadControl>
        <dx:BootstrapScheduler ID="SchedulerImport" ClientInstanceName="schedulerImport" runat="server" ActiveViewType="WorkWeek"
            OnCustomCallback="SchedulerImport_CustomCallback">
            <Views>
                <%--BeginCollapse--%>
                <DayView DayCount="2" ScrollAreaHeight="400">
                </DayView>
                <WorkWeekView ScrollAreaHeight="400">
                </WorkWeekView>
                <WeekView Enabled="false"></WeekView>
                <TimelineView Enabled="false"></TimelineView>
                <%--EndCollapse--%>
            </Views>
        </dx:BootstrapScheduler>
        <%--BeginHide--%>
        <demo:DefaultDataSources runat="server" ID="DataSourceImport" UniqueSessionPrefix="iCalendarImport" InitAppointments="false" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>