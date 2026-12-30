// Rebuilds the email address in the visitor's browser, so that it never
// appears in the page source where spam bots look. See profile-links.lua.
document.addEventListener("DOMContentLoaded", function () {
  document.querySelectorAll("a[data-contact]").forEach(function (link) {
    var address = atob(link.dataset.contact).split("").reverse().join("");
    link.href = "mailto:" + address;
    var text = link.querySelector(".contact-text");
    if (text) text.textContent = address;
  });
});
