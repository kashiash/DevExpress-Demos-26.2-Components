<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxTrackBar_Scale" Codebehind="Scale.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .center {
            margin: 0 auto 20px;            
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function CheckValueRange() {
            var maxValue = maxSpinEdit.GetValue(),
                minValue = minSpinEdit.GetValue();
            return maxValue <= minValue ? "MaxValue must be great or equal of MinValue" : null;
        }
        function CheckLargeTickValue(value) {
            var maxValue = maxSpinEdit.GetValue(),
                minValue = minSpinEdit.GetValue();
            return value < minValue || value > maxValue ? 'Value must be in the range ' + minValue + '...' + maxValue : null;
        }
        function CheckTickCount() {
            var maxValue = maxSpinEdit.GetValue(),
                minValue = minSpinEdit.GetValue();
            smallTickFrequency = smallTickFrequencySpinEdit.GetValue(),
            largeTickInterval = largeTickIntervalSpinEdit.GetValue();
            var tickCount = ((maxValue - minValue) / largeTickInterval) * smallTickFrequency;
            return tickCount >= 50 ? "The number of ticks is too large. Please correct settings " : null;
        }
        function CheckLargeTickInterval() {
            var maxValue = maxSpinEdit.GetValue(),
                minValue = minSpinEdit.GetValue(),
                value = largeTickIntervalSpinEdit.GetValue();
            return value > maxValue - minValue ? "LargeTickInterval must be less than the track bar value range" : null;
        }
        function OnRangeValidation(s, e) {
            var errorText = CheckTickCount();
            if (!errorText)
                errorText = CheckValueRange();
            if (errorText) {
                e.isValid = false;
                e.errorText = errorText;
            }
        }
        function OnLargeTickValueValidation(s, e) {
            var errorText = CheckLargeTickValue();
            if (errorText) {
                e.isValid = false;
                e.errorText = errorText;
            }
        }
        function OnSmallTickFrequencyValidation(s, e) {
            var errorText = CheckTickCount();
            if (errorText) {
                e.isValid = false;
                e.errorText = errorText;
            }
        }
        function OnLargeTickIntervalValidation(s, e) {
            var errorText = CheckTickCount();
            if (!errorText)
                errorText = CheckLargeTickInterval();
            if (errorText) {
                e.isValid = false;
                e.errorText = errorText;
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <%--start highlighted block--%>
    <dx:ASPxTrackBar ID="trackBar" CssClass="center" runat="server" EnableViewState="false" ScalePosition="Both" Width="256" />
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Predefined Settings">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="predefinedSettingsComboBox" runat="server" AutoPostBack="true" Width="100%"
                                    OnValueChanged="OnPredefinedSettingsComboBoxValueChanged">
                                    <Items>
                                        <dx:ListEditItem Text="Simple" Value="0" />
                                        <dx:ListEditItem Text="Offsets" Value="1" />
                                        <dx:ListEditItem Text="Large Ticks Only" Value="2" />
                                        <dx:ListEditItem Text="Unbalanced" Value="3" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="MinValue">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="minValueSpinEdit" runat="server" NumberType="Float" Number="0" Width="100%" ClientInstanceName="minSpinEdit" AllowNull="false">
                                    <ClientSideEvents Validation="OnRangeValidation" />
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="MaxValue">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="maxValueSpinEdit" runat="server" NumberType="Float" Number="50" Width="100%" ClientInstanceName="maxSpinEdit" AllowNull="false">
                                    <ClientSideEvents Validation="OnRangeValidation" />
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="LargeTickInterval">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="largeTickIntervalSpinEdit" runat="server" MinValue="0.1" Width="100%" MaxValue="1000" NumberType="Float" Number="10" ClientInstanceName="largeTickIntervalSpinEdit" AllowNull="false">
                                    <ClientSideEvents Validation="OnLargeTickIntervalValidation" />
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="SmallTickFrequency">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="smallTickFrequencySpinEdit" runat="server" NumberType="Integer" Width="100%" MinValue="1" MaxValue="20" Number="2" ClientInstanceName="smallTickFrequencySpinEdit" AllowNull="false">
                                    <ClientSideEvents Validation="OnSmallTickFrequencyValidation" />
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="LargeTickStartValue">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="largeTickStartValueSpinEdit" runat="server" NumberType="Float" Width="100%" Number="0" ClientInstanceName="largeTickStartValueSpinEdit" AllowNull="false">
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                    <ClientSideEvents Validation="OnLargeTickValueValidation" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="LargeTickEndValue">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="largeTickEndValueSpinEdit" runat="server" NumberType="Float" Width="100%" Number="50" ClientInstanceName="largeTickEndValueSpinEdit" AllowNull="false">
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                    <ClientSideEvents Validation="OnLargeTickValueValidation" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Step">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="stepSpinEdit" runat="server" MinValue="0.5" MaxValue="2" Width="100%" NumberType="Float" Number="1" AllowNull="false">
                                    <ValidationSettings Display="Dynamic" ErrorDisplayMode="ImageWithTooltip" ValidateOnLeave="false">
                                        <RequiredField IsRequired="true" ErrorText="Please, set value" />
                                    </ValidationSettings>
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton runat="server" ID="ApplyButton" Text="Apply" AutoPostBack="true" CausesValidation="true" />
    </div>
</asp:Content>
