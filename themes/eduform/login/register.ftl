<#import "template.ftl" as layout>
<#import "user-profile-commons.ftl" as userProfileCommons>
<#import "register-commons.ftl" as registerCommons>

<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
    <#if section = "header">
        ${msg("registerTitle")}
    <#elseif section = "form">

        <#-- STYLE INTÉGRÉ : Pour garder ton beau design bleu -->
        <style>
            /* Fond bleu et correction du scroll */
            body, .login-pf body {
                background-color: #eff6ff !important;
                background-image: none !important;
                background: #eff6ff !important;
                font-family: 'Inter', sans-serif !important;
                min-height: 160vh;
                display: flex;
                flex-direction: column;
                align-items: center;
            }

            /* Carte blanche */
            .login-pf-page .card-pf {
                background: #ffffff !important;
                border-radius: 20px !important;
                box-shadow: 0 10px 25px rgba(0,0,0,0.05) !important;
                border: 1px solid #f1f5f9 !important;
                max-width: 500px !important;
                width: 100% !important;
                margin: 40px auto !important;
                padding: 40px !important;
            }

            #kc-header, .login-pf-header { display: none !important; }

            /* Style des champs (Inputs et Selects générés par Keycloak) */
            input.form-control, input[type="text"], input[type="password"], select.form-control {
                background-color: #f8fafc !important;
                border: 1px solid #e2e8f0 !important;
                border-radius: 8px !important;
                height: 45px !important;
                width: 100% !important;
                padding-left: 10px;
                color: #0f172a;
            }

            /* Bouton */
            input[type="submit"], button[type="submit"] {
                background-color: #1e3a8a !important;
                color: white !important;
                height: 48px !important;
                border-radius: 8px !important;
                border: none !important;
                width: 100% !important;
                margin-top: 20px !important;
                cursor: pointer;
                font-weight: 600;
            }

            /* Petite marge pour les labels */
            .control-label {
                font-weight: 500;
                margin-bottom: 5px;
                display: block;
                color: #334155;
            }
        </style>

        <form id="kc-register-form" class="${properties.kcFormClass!}" action="${url.registrationAction}" method="post">

            <#-- Keycloak va générer TOUS les champs ici (y compris selected_role en Select) -->
            <@userProfileCommons.userProfileFormFields; callback, attribute>
                <#if callback = "afterField">
                    <#if passwordRequired?? && (attribute.name == 'username' || (attribute.name == 'email' && realm.registrationEmailAsUsername))>
                        <div class="${properties.kcFormGroupClass!}">
                            <div class="${properties.kcLabelWrapperClass!}">
                                <label for="password" class="${properties.kcLabelClass!}">${msg("password")}</label> *
                            </div>
                            <div class="${properties.kcInputWrapperClass!}">
                                <input type="password" id="password" class="${properties.kcInputClass!}" name="password" autocomplete="new-password"/>
                            </div>
                        </div>
                        <div class="${properties.kcFormGroupClass!}">
                            <div class="${properties.kcLabelWrapperClass!}">
                                <label for="password-confirm" class="${properties.kcLabelClass!}">${msg("passwordConfirm")}</label> *
                            </div>
                            <div class="${properties.kcInputWrapperClass!}">
                                <input type="password" id="password-confirm" class="${properties.kcInputClass!}" name="password-confirm" />
                            </div>
                        </div>
                    </#if>
                </#if>
            </@userProfileCommons.userProfileFormFields>

            <@registerCommons.termsAcceptance/>

            <div class="${properties.kcFormGroupClass!}">
                <div id="kc-form-buttons" class="${properties.kcFormButtonsClass!}">
                    <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}" type="submit" value="${msg("doRegister")}"/>
                </div>
                <div style="text-align: center; margin-top: 15px;">
                    <a href="${url.loginUrl}" style="color: #2563eb; text-decoration: none;">&laquo; Retour à la connexion</a>
                </div>
            </div>
        </form>
    </#if>
</@layout.registrationLayout>