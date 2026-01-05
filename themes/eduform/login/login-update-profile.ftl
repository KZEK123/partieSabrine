<#import "template.ftl" as layout>
<#import "user-profile-commons.ftl" as userProfileCommons>
<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
    <#if section = "header">
        <#-- On laisse vide car on gère le titre dans le formulaire -->
    <#elseif section = "form">
        <div style="text-align: center; margin-bottom: 2rem;">
             <div style="display: flex; align-items: center; justify-content: center; font-size: 2rem; background-color: #eff6ff; color: #2563eb; width: 60px; height: 60px; border-radius: 12px; margin: 0 auto 20px auto;">
                📖
            </div>
            <h2 style="font-size: 1.5rem; font-weight: 700; color: #0f172a; margin: 0;">Smart Learning</h2>
            <p style="color: #64748b; margin-top: 10px;">Finalisez votre inscription</p>
        </div>

        <form id="kc-update-profile-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">


            <div class="user-profile-fields">
                <@userProfileCommons.userProfileFormFields; callback, attribute>
                    <#if callback = "afterField">
                    </#if>
                </@userProfileCommons.userProfileFormFields>
            </div>


            <div class="form-group" style="margin-top: 25px; text-align: left;">
                <label for="user.attributes.selected_role" style="display: block; font-weight: 600; color: #334155; margin-bottom: 8px;">
                    Je suis un :
                </label>
                <select id="user.attributes.selected_role"
                        name="user.attributes.selected_role"
                        class="form-control"
                        style="background-color: #f8fafc; border: 1px solid #e2e8f0; border-radius: 8px; height: 45px; width: 100%; padding-left: 1rem; color: #0f172a;">
                    <option value="APPRENANT">🎓 Apprenant (Étudiant)</option>
                    <option value="FORMATEUR">👨‍🏫 Formateur (Professeur)</option>
                </select>
            </div>

            <#-- BOUTON VALIDATION -->
            <div style="margin-top: 30px;">
                <input class="${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonBlockClass!} ${properties.kcButtonLargeClass!}"
                       type="submit"
                       value="Accéder à mon espace"
                       style="background-color: #1e3a8a; color: white; border: none; border-radius: 8px; height: 48px; width: 100%; font-weight: 600; cursor: pointer;" />
            </div>
        </form>


        <style>

           body {
             background-color: #eff6ff !important;
             background-image: none !important;
             color: #0f172a !important;
             font-family: 'Inter', system-ui, sans-serif !important;
             min-height: 100vh !important;
             height: auto !important;
             display: flex !important;
             flex-direction: column !important;
             align-items: center !important;
             justify-content: flex-start !important;
             padding: 40px 10px !important;
             box-sizing: border-box !important;
           }

         .login-pf-page .card-pf {
             background: #ffffff !important;
             padding: 3rem !important;
             border-radius: 20px !important;
             box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05) !important;
             border: 1px solid #f1f5f9 !important;
             max-width: 450px !important;
             width: 100% !important;
             margin: auto !important;
         }

         #kc-header, .login-pf-header { display: none !important; }
         .login-pf body { background: none !important; }

         input.form-control {
             background-color: #f8fafc !important;
             border: 1px solid #e2e8f0 !important;
             border-radius: 8px !important;
             height: 45px !important;
             width: 100% !important;
             color: #0f172a !important;
         }

         input.form-control:focus {
             border-color: #2563eb !important;
             background-color: #fff !important;
         }

         input[type="submit"], button[type="submit"] {
             background-color: #1e3a8a !important;
             color: white !important;
             font-weight: 600;
             height: 48px !important;
             border-radius: 8px !important;
             border: none !important;
             width: 100% !important;
             margin-top: 20px !important;
             cursor: pointer;
         }
        </style>
    </#if>
</@layout.registrationLayout>