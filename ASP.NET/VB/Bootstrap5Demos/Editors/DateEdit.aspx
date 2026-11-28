<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_DateEdit" Codebehind="DateEdit.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultDateEdit">
        <dx:BootstrapDateEdit ID="DateEditDefault" runat="server" Date="1.1.2017">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TimeSection">
        <dx:BootstrapDateEdit ID="DateEditTimeSection" runat="server" Date="1.1.2017 8:00" EditFormat="DateTime">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <TimeSectionProperties Visible="true" />
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultiMonthView">
        <dx:BootstrapDateEdit ID="DateEditMultiMonthView" runat="server">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <CalendarProperties Columns="2"></CalendarProperties>
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisabledDates">
        <script type="text/javascript">
            function onCustomDisabledDate(s, e) {
                if(e.date.getDay() == 3)
                    e.isDisabled = true;
            }
        </script>
        <dx:BootstrapDateEdit ID="DateEditDisabledDates" runat="server" OnCalendarCustomDisabledDate="DateEdit_CustomDisabledDate" DateOnError="Null">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents CalendarCustomDisabledDate="onCustomDisabledDate" />
        </dx:BootstrapDateEdit>
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                DateEditDisabledDates.DisabledDates.AddRange(GetDisabledDates())
            End Sub
            Public Function GetDisabledDates() As IEnumerable(Of Date)
                Dim disabledDates As New List(Of Date)()
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 7))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 11))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 13))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 17))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 19))
                Return disabledDates
            End Function
            Protected Sub DateEdit_CustomDisabledDate(ByVal sender As Object, ByVal e As CalendarCustomDisabledDateEventArgs)
                If e.Date.DayOfWeek = DayOfWeek.Wednesday Then
                    e.IsDisabled = True
                End If
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapDateEdit ID="DateEditNullText" runat="server" NullText="Enter Your Birth Date">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Mask">
        <dx:BootstrapDateEdit ID="DateEditMask" runat="server" Date="1.1.2017" EditFormat="Custom" EditFormatString="MMMM dd, yyyy" UseMaskBehavior="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisplayFormat">
        <dx:BootstrapDateEdit ID="DateEditDisplayFormat" runat="server" Date="1.1.2017" DisplayFormatString="D">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapDateEdit ID="DateEditCaptionAndHelpText" runat="server" Caption="Birthday" HelpText="Enter your birthday">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
        </dx:BootstrapDateEdit>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="PickerType">
        <div class="pb-3">
            <dx:BootstrapDateEdit ID="DateEditPickerType1" runat="server" PickerType="Months">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
            </dx:BootstrapDateEdit>
            <%--BeginCollapse--%>
            <div class="col-md-12">
                PickerType="Months"
            </div>
            <%--EndCollapse--%>
        </div>
        <div class="pb-3">
            <dx:BootstrapDateEdit ID="DateEditPickerType2" runat="server" PickerType="Months">
                <CalendarProperties>
                    <FastNavProperties InitialView="Years" MaxView="Years" />
                </CalendarProperties>
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
            </dx:BootstrapDateEdit>
            <%--BeginCollapse--%>
            <div class="col-md-12">
                PickerType="Months"<br />
                InitialView="Years"<br />
                MaxView="Years"<br />
            </div>
            <%--EndCollapse--%>
        </div>
        <div class="pb-3">
            <dx:BootstrapDateEdit ID="DateEditPickerType3" runat="server" PickerType="Years">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
            </dx:BootstrapDateEdit>
            <%--BeginCollapse--%>
            <div class="col-md-12">
                PickerType="Years"
            </div>
            <%--EndCollapse--%>
        </div>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Adaptivity">
        <demo:IFrameViewer runat="server" DemoUrl="~/Editors/DateEdit_Adaptivity.ascx" Orientation="Vertical" Large="true" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ScrollPicker">
        <demo:IFrameViewer runat="server" DemoUrl="~/Editors/DateEdit_ScrollPicker.ascx" Orientation="Vertical" Large="true" />
    </demo:BootstrapDemoItem>
</asp:Content>