(function() {
    function DocumentsApp() {
        this.fileManager = fileManager;
        this.filterFolderMenu = filterFolderMenu;
        this.skipUpdateHistoryState = false;
        this.toolbarUpdateTimerID = -1;
        this.toolbarUpdateTimeout = 300;
        this.filterNames = ["Recent", "Docs", "Sheets", "Images", "Pdfs"];

        this.searchBoxActionsMap = this.createSearchBoxActionsMap();
        this.mobileSearchBoxActionsMap = this.createMobileSearchBoxActionsMap();

        App.call(this);
    }

    DocumentsApp.prototype = Object.create(App.prototype);
    DocumentsApp.prototype.constructor = DocumentsApp;

    /* Override */
    DocumentsApp.prototype.createMobileMenuVisibleItemNames = function() {
        return ['search'];
    };

    /* Override */
    DocumentsApp.prototype.initHistoryState = function () {
        App.prototype.initHistoryState.call(this);
        history.replaceState({ kind: 'path', filter: '', text: '', path: '' }, this.getAppTitle());
    };

    /* Override */
    DocumentsApp.prototype.getAppTitle = function() {
        return "Documents";
    };

    DocumentsApp.prototype.openFileById = function(id) {
        window.open("Apps/Documents/Document.aspx?id=" + id);
    };

    DocumentsApp.prototype.createFile = function(docType) {
        window.open("Apps/Documents/Document.aspx?new=" + docType +
            "&parentid=" + this.fileManager.GetCurrentFolderId()); 
        window.setTimeout(function() { this.fileManager.Refresh(); }, 2000);
    };

    DocumentsApp.prototype.openCurrentFolder = function() {
        this.fileManager.ExecuteCommand(ASPxClientFileManagerCommandConsts.Open);
    };

    DocumentsApp.prototype.updateToolbar = function() {
        if(this.toolbarUpdateTimerID !== -1)
            window.clearTimeout(this.toolbarUpdateTimerID);
        this.toolbarUpdateTimerID = window.setTimeout(function() { updateFileManagerToolbar(); }, this.toolbarUpdateTimeout);
    };

    /* override */
    DocumentsApp.prototype.adjustLayout = function(s, e) {
        this.fileManager.AdjustControl();
    };

    DocumentsApp.prototype.search = function(value) {
        App.prototype.search.call(this, value);
        this.applyFilter("DONOTRESET", value);
    };

    DocumentsApp.prototype.createMobileSearchBoxActionsMap = function() {
        return {
            0: this.closeMobileSearch.bind(this),
            1: this.search.bind(this)
        };
    };
    DocumentsApp.prototype.createSearchBoxActionsMap = function() {
        return {
            0: this.closeMobileSearch.bind(this),
            1: this.search.bind(this)
        };
    };
    DocumentsApp.prototype.onMobileSearchBoxButtonClick = function(s, e) {
        this.mobileSearchBoxActionsMap[e.buttonIndex]();
    };
    DocumentsApp.prototype.onSearchBoxButtonClick = function(s, e) {
        this.search();
    };
    DocumentsApp.prototype.applyFilter = function (name, text) {
        var filterArg = name === 'All' ? '' : name + '|' + text;
        fileManager.PerformCallback(filterArg);
    };
    DocumentsApp.prototype.isFilterApplied = function() {
        return this.filterFolderMenu.GetSelectedItem().name !== 'All' || this.searchBox.GetText() || this.mobileSearchBox.GetText();
    };
    DocumentsApp.prototype.updateCounters = function(counters) {
        for(var i = 0; i < this.filterNames.length; i++) {
            var filterName = this.filterNames[i];
            var counter = counters[i];

            var uiElementID = "menuItemCount" + filterName;
            var uiElement = document.getElementById(uiElementID);
            uiElement.textContent = counter;
        }
    };


    /* override */
    DocumentsApp.prototype.onPopState = function(evt) {
        App.prototype.onPopState.call(this, evt);

        this.skipUpdateHistoryState = true; // Prevent repeated push to state in onFileManagerCurrentFolderChanged
        var state = evt.state;
        if (state.kind === 'path') {
            this.filterFolderMenu.SetSelectedItem(this.filterFolderMenu.GetItemByName('All'));
            this.fileManager.SetCurrentFolderPath(evt.state.path);
        } else {
            this.applyFilter(state.filter, state.text);
            this.filterFolderMenu.SetSelectedItem(this.filterFolderMenu.GetItemByName(state.filter));
        }
    };

    window.DocumentsApp = DocumentsApp;

    App.createInstance = function(s, e) {
        return new DocumentsApp();
    };

    /* Control event handlers */
    ControlHandlers.onFileManagerFiltersMenuItemClick = function(s, e) {
        var filterName = e.item.name;
        var filterText = e.item.GetText();
        app.applyFilter(filterName, filterText);
        app.setPanelVisible(app.currentExpandedPanel);
        app.searchBox.SetText('');
        app.mobileSearchBox.SetText('');

        // History API
        var kind = filterName === 'All' ? 'path' : 'filter';
        history.pushState({ kind: kind, filter: filterName, text: filterText, path: '' }, filterName);
        app.skipUpdateHistoryState = false;
    };

    var hasFolderInItems = function(items) {
        for(var i = 0, item; item = items[i]; i++) {
            if(item.isFolder)
                return true;
        }
        return false;
    };

    ControlHandlers.onFileManagerSelectedFileOpened = function(s, e) {
        app.openFileById(e.file.id);
    };

    ControlHandlers.onFileManagerCustomCommand = function(s, e) {
        switch(e.commandName) {
            case "Rtf":
            case "Sheet":
                app.createFile(e.commandName);
                break;
            case "CreateFolder":
                s.ExecuteCommand(ASPxClientFileManagerCommandConsts.Create);
                break;
            case "Rename":
                s.ExecuteCommand(ASPxClientFileManagerCommandConsts.Rename);
                break;
            case "Move":
                s.ExecuteCommand(ASPxClientFileManagerCommandConsts.Move);
                break;
            case "Copy":
                s.ExecuteCommand(ASPxClientFileManagerCommandConsts.Copy);
                break;
            case "Delete":
                s.ExecuteCommand(ASPxClientFileManagerCommandConsts.Delete);
                break;
            case "Download":
                s.ExecuteCommand(ASPxClientFileManagerCommandConsts.Download);
                break;
        }
    };

    ControlHandlers.onFileManagerToolbarUpdating = function(s, e) {
        if(window.app)
            app.updateToolbar();
        else
            updateFileManagerToolbar();
    };

    ControlHandlers.onFileManagerCurrentFolderChanged = function (s, e) {
        searchBox.SetText("");
        mobileSearchBox.SetText("");

        // History API
        if (!app.skipUpdateHistoryState)
            history.pushState({ kind: 'path', filter: '', text: '', path: s.GetCurrentFolderPath('/', true) }, e.name);
        app.skipUpdateHistoryState = false;
    };

    ControlHandlers.onFileManagerInit = function(s, e) {
        var action = fileManager.cpHasFilter ? ASPx.AddClassNameToElement : ASPx.RemoveClassNameFromElement;
        action(fileManager.GetMainElement(), "filtered");
    };
    ControlHandlers.onFileManagerEndCallback = function(s, e) {
        var action = fileManager.cpHasFilter ? ASPx.AddClassNameToElement : ASPx.RemoveClassNameFromElement;
        action(fileManager.GetMainElement(), "filtered");
    };
    ControlHandlers.onFileManagerEditingCompleted = function(s, e) {
        filterCountersCallback.PerformCallback();
    };

    ControlHandlers.onFilterCountersCallbackComplete = function(s, e) {
        var counters = e.result.split("|");
        app.updateCounters(counters);
    };

    var updateFileManagerToolbar = function() {
        var items = fileManager.GetSelectedItems();
        var hasItems = items.length > 0;
        var hasFolder = hasFolderInItems(items);
        fileManager.GetToolbarItemByCommandName("Rename").SetVisible(hasItems && items.length == 1);
        fileManager.GetToolbarItemByCommandName("Move").SetVisible(hasItems);
        fileManager.GetToolbarItemByCommandName("Copy").SetVisible(hasItems);
        fileManager.GetToolbarItemByCommandName("Delete").SetVisible(hasItems);
        fileManager.GetToolbarItemByCommandName("Download").SetVisible(hasItems && !hasFolder);
        fileManager.GetToolbarItemByCommandName("Upload").SetVisible(!window.app || !app.isFilterApplied());
    };

})();