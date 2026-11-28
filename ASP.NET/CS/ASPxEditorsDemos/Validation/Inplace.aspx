<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Validation_Inplace" Codebehind="Inplace.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        .container {
            display: table;
            padding-bottom: 5px;
        }
            .container > * {
                display: table-cell;
                vertical-align: top;
            }
        .caption {
            vertical-align: middle;
            width: 100px;
        }
        .editor {
            vertical-align: middle;
            width: 185px;
        }
        .widthRadioButtonList {
            width: auto !important;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function onNameValidation(s, e) {
            var name = e.value;
            if (name == null)
                return;
            if (name.length < 2)
                e.isValid = false;
        }
        function onAgeValidation(s, e) {
            var age = e.value;
            if (age == null || age == "")
                return;
            var digits = "0123456789";
            for (var i = 0; i < age.length; i++) {
                if (digits.indexOf(age.charAt(i)) == -1) {
                    e.isValid = false;
                    break;
                }
            }
            if (e.isValid && age.charAt(0) == '0') {
                age = age.replace(/^0+/, "");
                if (age.length == 0)
                    age = "0";
                e.value = age;
            }
            if (age < 18)
                e.isValid = false;
        }
        function onArrivalDateValidation(s, e) {
            var selectedDate = s.date;
            if (selectedDate == null || selectedDate == false)
                return;
            var currentDate = new Date();
            if (currentDate.getFullYear() != selectedDate.getFullYear() || currentDate.getMonth() != selectedDate.getMonth())
                e.isValid = false;
        }
        function clearEditors(s, e) {
            var container = document.getElementsByClassName("clientContainer")[0];
            ASPxClientEdit.ClearEditorsInContainer(container);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div id="ServerContainer" class="clientContainer" style="width: 285px" runat="server">
        <div class="container">
            <div class="caption">
                <dx:ASPxLabel runat="server" ID="NameLabel" AssociatedControlID="NameTextBox" Text="Name:" />
            </div>
            <div class="editor">
                <dx:ASPxTextBox runat="server" EnableClientSideAPI="True" Width="100%" ID="NameTextBox" EncodeHtml="false"
                    ClientInstanceName="Name" OnValidation="NameTextBox_Validation">
                    <ValidationSettings SetFocusOnError="True" ErrorText="Name must be at least <br /> two characters long" Display="Dynamic" ErrorTextPosition="Bottom">
                        <RequiredField IsRequired="True" ErrorText="Name is required" />
                    </ValidationSettings>
                    <ClientSideEvents Validation="onNameValidation" />
                    <InvalidStyle BackColor="LightPink" />
                </dx:ASPxTextBox>
            </div>
        </div>
        <div class="container">
            <div class="caption">
                <dx:ASPxLabel runat="server" ID="AgeLabel" AssociatedControlID="AgeTextBox" Text="Age:" />
            </div>
            <div class="editor">
                <dx:ASPxTextBox runat="server" EnableClientSideAPI="True" Width="100%" ID="AgeTextBox"
                    ClientInstanceName="Age" OnValidation="AgeTextBox_Validation" EncodeHtml="false">
                    <ValidationSettings SetFocusOnError="True" ErrorText="Age must be greater <br /> than or equal 18" Display="Dynamic" ErrorTextPosition="Bottom" />
                    <ClientSideEvents Validation="onAgeValidation" />
                    <InvalidStyle BackColor="LightPink" />
                </dx:ASPxTextBox>
            </div>
        </div>
        <div class="container">
            <div class="caption">
                <dx:ASPxLabel runat="server" ID="EmailLabel" AssociatedControlID="EmailTextBox" Text="E-mail:" />
            </div>
            <div class="editor">
                <dx:ASPxTextBox runat="server" EnableClientSideAPI="True" Width="100%" ID="EmailTextBox"
                    ClientInstanceName="Email">
                    <ValidationSettings SetFocusOnError="True" Display="Dynamic" ErrorTextPosition="Bottom">
                        <RegularExpression ErrorText="Invalid e-mail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                        <RequiredField IsRequired="True" ErrorText="E-mail is required" />
                    </ValidationSettings>
                    <InvalidStyle BackColor="LightPink" />
                </dx:ASPxTextBox>
            </div>
        </div>
        <div class="container">
            <div class="caption">
                <dx:ASPxLabel runat="server" ID="ArrivalLabel" AssociatedControlID="ArrivalDateEdit"
                    Text="Arrival date:" />
            </div>
            <div class="editor">
                <dx:ASPxDateEdit runat="server" Width="100%" ID="ArrivalDateEdit"
                    ClientInstanceName="ArrivalDate" OnValidation="ArrivalDateEdit_Validation" EncodeHtml="false">
                    <CalendarProperties>
                        <FastNavProperties DisplayMode="Inline" />
                    </CalendarProperties>
                    <ValidationSettings SetFocusOnError="True" ErrorText="Arrival date must belong <br /> to the current month" ErrorTextPosition="Bottom" Display="Dynamic">
                        <RequiredField IsRequired="True" ErrorText="Arrival date is required" />
                    </ValidationSettings>
                    <ClientSideEvents Validation="onArrivalDateValidation" />
                    <InvalidStyle BackColor="LightPink" />
                </dx:ASPxDateEdit>
            </div>
        </div>
        <div style="padding-top: 20px">
            <div style="float: right; padding-left: 8px">
                <dx:ASPxButton ID="btnClear" runat="server" AutoPostBack="False" Text="Clear"
                    CausesValidation="False">
                    <ClientSideEvents Click="clearEditors" />
                </dx:ASPxButton>
            </div>
            <div style="float: right;">
                <dx:ASPxButton ID="btnSubmit" runat="server" Text="Submit" />
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="ErrorDisplayMode">
                <Items>
                    <dx:LayoutItem Caption="ImageWithText">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="ImageWithText" GroupName="DisplayMode" AutoPostBack="true" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ImageWithTooltip">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="ImageWithTooltip" GroupName="DisplayMode" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Text">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="Text" GroupName="DisplayMode" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="None">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="None" GroupName="DisplayMode" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="ValidateOnLeave">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbValidateOnLeave" runat="server" Checked="True" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="SetFocusOnError">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbSetFocusOnError" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
