<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Validation_Summary" Codebehind="Summary.aspx.cs" %>
<asp:Content runat="server" ID="Content1" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        #summaryContainer ul {
            list-style: disc;
        }
        #summaryContainer ol {
            list-style: decimal;
        }
        .mainContainer {
            display: table;
            padding-bottom: 5px;
        }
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
        .summaryIndent {
            margin-left:-7px;
        }
    </style>
    
    <script type="text/javascript">
        function onClearButtonClick(s, e) {            
            var container = document.getElementsByClassName("mainContainer")[0];
            ASPxClientEdit.ClearEditorsInContainer(container);
        }
        <%--start highlighted block--%>
        function onBirthdayValidation(s, e) {
            var birthday = e.value;
            if (!birthday)
                return;
            var today = new Date();
            var msecPerYear = 1000 * 60 * 60 * 24 * 365;
            var years = (today.getTime() - birthday.getTime()) / msecPerYear;
            if (years < 14) {
                e.isValid = false;
                e.errorText = "You should be at least 14 years old";
            }
        }
        <%--end highlighted block--%>
    </script>    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="mainContainer">
        <div class="content">
            <div class="container">
                <div class="caption">
                    <dx:ASPxLabel ID="lblName" runat="server" Text="Name:" AssociatedControlID="tbName" />
                </div>
                <div class="editor">
                    <dx:ASPxTextBox ID="tbName" runat="server" Width="100%">
                        <ValidationSettings>
                            <RequiredField IsRequired="True" ErrorText="Name is required" />
                            <RegularExpression ValidationExpression=".{2,}" ErrorText="Name should contain at least two letters" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                </div>
            </div>
            <div class="container">
                <div class="caption">
                    <dx:ASPxLabel ID="lblBirthday" runat="server" Text="Birthday:" AssociatedControlID="deBirthday" />
                </div>
                <div class="editor">
                    <dx:ASPxDateEdit ID="deBirthday" runat="server" Width="100%">
                        <ClientSideEvents Validation="onBirthdayValidation" />
                        <CalendarProperties>
                            <FastNavProperties DisplayMode="Inline" />
                        </CalendarProperties>
                        <ValidationSettings>
                            <RequiredField IsRequired="True" ErrorText="Birthday is required" />
                        </ValidationSettings>
                    </dx:ASPxDateEdit>
                </div>
            </div>
            <div class="container">
                <div class="caption">
                    <dx:ASPxLabel ID="lblOccupation" runat="server" Text="Occupation:" AssociatedControlID="cbOccupation" />
                </div>
                <div class="editor">
                    <dx:ASPxComboBox ID="cbOccupation" runat="server" Width="100%" DropDownStyle="DropDown"
                        DataSourceID="OccupationsDataSource" ValueField="OccupationName" TextField="OccupationName" MaxLength="128"
                        IncrementalFilteringMode="StartsWith">
                        <ValidationSettings>
                            <RequiredField IsRequired="True" ErrorText="Occupation is required" />
                        </ValidationSettings>
                    </dx:ASPxComboBox>
                </div>
            </div>
            <div class="container">
                <div class="caption">
                    <dx:ASPxLabel ID="lblEmail" runat="server" Text="Email:" AssociatedControlID="tbEmail" />
                </div>
                <div class="editor">
                    <dx:ASPxTextBox ID="tbEmail" runat="server" Width="100%">
                        <ValidationSettings>
                            <RequiredField IsRequired="True" ErrorText="E-mail is required" />
                            <RegularExpression ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                ErrorText="Invalid e-mail" />
                        </ValidationSettings>
                    </dx:ASPxTextBox>
                </div>
            </div>
        </div>
        <div class="summary" id="summaryContainer">
            <dx:ASPxValidationSummary ID="vsValidationSummary1" runat="server" RenderMode="BulletedList" CssClass="summaryIndent"
                Width="250px" ClientInstanceName="validationSummary">
            </dx:ASPxValidationSummary>
        </div>
        <div class="buttons" style="padding-top: 20px">
            <div style="float: right; padding-left: 8px">
                <dx:ASPxButton ID="btnClear" runat="server" Text="Clear" AutoPostBack="False" UseSubmitBehavior="False"
                    CausesValidation="False">
                    <ClientSideEvents Click="onClearButtonClick" />
                </dx:ASPxButton>
            </div>
            <div style="float: right;">
                <dx:ASPxButton ID="btnSubmit" runat="server" Text="Submit" />
            </div>
        </div>
    </div>
    <ef:EntityDataSource runat="server" ID="OccupationsDataSource" ContextTypeName="DevExpress.Web.Demos.EditorsSampleDBContext"
        EntitySetName="Occupations" OrderBy="it.OccupationName" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="RenderMode">
                <Items>
                    <dx:LayoutItem Caption="BulletedList">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="BulletedList" GroupName="DisplayMode" AutoPostBack="true" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="OrderedList">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="OrderedList" GroupName="DisplayMode" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Table">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton runat="server" ID="Table" GroupName="DisplayMode" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="ShowErrorAsLink">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowErrorAsLink" runat="server" AutoPostBack="True" Checked="True" />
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
