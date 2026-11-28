<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_ListBox" Codebehind="ListBox.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultListBox">
        <dx:BootstrapListBox ID="ListBoxDefault" runat="server" SelectedIndex="0" >
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="Item1" Value="Item1" />
                <dx:BootstrapListEditItem Text="Item2" Value="Item2" />
                <dx:BootstrapListEditItem Text="Item3" Value="Item3" />
                <dx:BootstrapListEditItem Text="Item4" Value="Item4" />
                <dx:BootstrapListEditItem Text="Item5" Value="Item5" />
            </Items>
        </dx:BootstrapListBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SelectionViaCheckBoxes">
        <dx:BootstrapListBox ID="ListBoxCheckBoxes" runat="server" SelectionMode="CheckColumn" EnableSelectAll="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="Item1" Value="Item1" Selected="true" />
                <dx:BootstrapListEditItem Text="Item2" Value="Item2" />
                <dx:BootstrapListEditItem Text="Item3" Value="Item3" Selected="true" />
                <dx:BootstrapListEditItem Text="Item4" Value="Item4" />
                <dx:BootstrapListEditItem Text="Item5" Value="Item5" />
            </Items>
        </dx:BootstrapListBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Badges">
        <dx:BootstrapListBox ID="ListBoxBadges" runat="server" Caption=".NET Controls" Rows="4">
            <%--BeginHide--%>
            <CaptionSettings ShowColon="false" />
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Value="WinForms">
                    <Badge Text="160+" />
                </dx:BootstrapListEditItem>
                <dx:BootstrapListEditItem Value="ASP.NET" Selected="true">
                    <Badge Text="100+" />
                </dx:BootstrapListEditItem>
                <dx:BootstrapListEditItem Value="ASP.NET MVC">
                    <Badge Text="65+" />
                </dx:BootstrapListEditItem>
                <dx:BootstrapListEditItem Value="WPF">
                    <Badge Text="110+" />
                </dx:BootstrapListEditItem>
            </Items>
        </dx:BootstrapListBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapListBox ID="ListBoxDataBinding" runat="server" DataSourceID="CountriesDataSource" 
            TextField="CountryName" ValueField="CountryName" SelectedIndex="0">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapListBox>
        <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL" 
            EntitySetName="Countries" OrderBy="it.CountryName">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Filtering">
        <dx:BootstrapListBox ID="ListBoxFiltering" runat="server" DataSourceID="CountriesDataSource" 
            TextField="CountryName" ValueField="CountryName">
            <FilteringSettings ShowSearchUI="true" EditorNullTextDisplayMode="Unfocused" />
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapListBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadItemsOnCallbacks">
        <dx:BootstrapListBox ID="ListBoxCallbacks" runat="server" DataSourceID="CountriesDataSource" 
            TextField="CountryName" ValueField="CountryName" SelectedIndex="0" CallbackPageSize="25" EnableCallbackMode="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapListBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultiColumn">
        <dx:BootstrapListBox ID="MultiColumnListBox" runat="server" DataSourceID="WWICountriesDataSource" EnableMultiColumn="true"  ValueField="CountryID">
            <Fields>
                <dx:BootstrapListBoxField FieldName="IsoAlpha3Code">
                    <SettingsMultiColumn Caption="Code" ToolTip="IsoAlpha3Code" Width="50px" />
                </dx:BootstrapListBoxField>
                <dx:BootstrapListBoxField FieldName="CountryName" />
                <dx:BootstrapListBoxField FieldName="Region" />
                <dx:BootstrapListBoxField FieldName="Subregion" />
            </Fields>
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapListBox>
        <%--BeginHide--%>
        <asp:ObjectDataSource ID="WWICountriesDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Country"
            SelectMethod="GetCountries" TypeName="DevExpress.Web.Demos.Bootstrap.CountryProvider" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>