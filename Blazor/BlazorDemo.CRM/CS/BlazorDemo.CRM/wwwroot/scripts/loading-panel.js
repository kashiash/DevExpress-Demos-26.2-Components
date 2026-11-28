"use strict";

{
    const observer = new MutationObserver((mutations) => {
        const mutation = mutations.find(m => m.target.matches(".page"));
        if(mutation && mutation.type == "childList") {
            observer.disconnect();
            document.querySelector(".loading-panel")?.remove();
        }
    });
    observer.observe(document.body, {
        childList: true,
        subtree: true
    });
}
