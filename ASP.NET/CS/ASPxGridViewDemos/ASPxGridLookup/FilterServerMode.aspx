<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" 
    Inherits="DevExpress.Web.Demos.ASPxGridLookup_FilterServerMode" EnableSessionState="ReadOnly" Codebehind="FilterServerMode.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <script type="text/javascript">
        var startTime;
        function OnBeginCallback(s, e) {
            startTime = new Date();
        }
        function OnEndCallback(s, e) {
            var result = new Date() - startTime;
            result /= 1000;
            result = result.toString();
            if(result.length > 4)
                result = result.substr(0, 4);
            ClientTimeLabel.SetText("Time to retrieve the last data: <b>" + result.toString() + " sec</b>");
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">    
    <dx:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedPersonTable" />
    <div runat="server" id="Demo">
        <dx:ASPxLabel ID="TimeLabel" runat="server" ClientInstanceName="ClientTimeLabel" /><br /><br />
        <dx:ASPxLabel ID="GridLookupCaptionLabel" runat="server" Text="" AssociatedControlID="GridLookup" />
        <dx:ASPxGridLookup ID="GridLookup" runat="server" DataSourceID="XpoDataSource" KeyFieldName="ID" SelectionMode="Single" OnInit="ASPxGridLookup_Init" 
            TextFormatString="{0} {1}" Width="200px" ClientInstanceName="ClientGridLookup">
            <ClearButton DisplayMode="OnHover" />
            <Columns>
                <dx:GridViewDataTextColumn FieldName="FirstName" Width="100px" />          
                <dx:GridViewDataTextColumn FieldName="LastName" Width="100px" />
                <dx:GridViewDataTextColumn FieldName="Phone" />
            </Columns>
            <ClientSideEvents BeginCallback="OnBeginCallback" EndCallback="OnEndCallback" />
            <GridViewProperties>
                <SettingsBehavior AllowDragDrop="False" EnableRowHotTrack="True" />
                <SettingsPager NumericButtonCount="3" EnableAdaptivity="true" />
            </GridViewProperties>
        </dx:ASPxGridLookup>
    </div>
    <dx:XpoDataSource ID="XpoDataSource" runat="server" ServerMode="True" TypeName="DevExpress.Web.Demos.XpoPersonEntity" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Incremental filtering">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList ID="rblFiltering" runat="server" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Contains" Selected="true" />
                                        <dx:ListEditItem Value="StartsWith" />
                                        <dx:ListEditItem Value="Filter Row" />
                                    </Items>
                                </dx:ASPxRadioButtonList>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
