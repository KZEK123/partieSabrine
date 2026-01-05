document.addEventListener("DOMContentLoaded", function() {
    const params = new URLSearchParams(window.location.search);
    const targetRole = params.get('user_role');

    if (targetRole) {

        const registerLink = document.querySelector('div#kc-registration a');
        if (registerLink) {
            const currentHref = registerLink.getAttribute('href');
            const separator = currentHref.includes('?') ? '&' : '?';
            registerLink.setAttribute('href', currentHref + separator + 'user_role=' + targetRole);
        }


        const selectField = document.querySelector('select[name="user.attributes.selected_role"]');
        if (selectField) {
            selectField.value = targetRole;
        }
    }
});