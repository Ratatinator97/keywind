<#import "template.ftl" as layout>
<@layout.emailLayout>
  <h2 style="margin:0 0 20px;font-size:20px;font-weight:bold;color:#333333">
    ${kcSanitize(msg(subjectKey))?no_esc}
  </h2>

  <#if customMessage == "workflowInactive6mBody">
    <!-- Hero image for the 6-month re-engagement email -->
    <table border="0" cellpadding="0" cellspacing="0" role="presentation" style="margin:0 0 24px;width:100%">
      <tbody>
        <tr>
          <td align="center">
            <img src="https://directus.gandi.asidiras.dev/assets/b153dc3d-03cc-4ead-bb1b-d3aee3baf2e6.webp?width=1946&height=1563" alt="Pictalk Buddy" style="display:block;max-width:100%;height:auto;border:0;border-radius:8px" width="520">
          </td>
        </tr>
      </tbody>
    </table>
  </#if>

  <#assign bodyText = msg(customMessage)>
  <#list bodyText?split("\n") as line>
    <#if line?starts_with("⭐")>
      <p style="margin:16px 0 4px;font-size:16px;font-weight:bold;color:#333333">${kcSanitize(line)?no_esc}</p>
    <#elseif line?trim?length == 0>
    <#else>
      <p style="margin:0 0 8px">${kcSanitize(line)?no_esc}</p>
    </#if>
  </#list>

  <!-- CTA Button -->
  <table border="0" cellpadding="0" cellspacing="0" role="presentation" style="margin:28px auto">
    <tbody>
      <tr>
        <td align="center" style="background-color:#e75b3c;border-radius:8px">
          <a href="https://buddy.pictalk.org" target="_blank" style="display:inline-block;padding:14px 32px;font-family:'Helvetica Neue',Helvetica,Arial,sans-serif;font-size:16px;font-weight:bold;color:#ffffff;text-decoration:none;border-radius:8px">
            <#if customMessage == "workflowInactive6mBody">
              ${msg("workflowCtaButton6m")}
            <#else>
              ${msg("workflowCtaButton")}
            </#if>
          </a>
        </td>
      </tr>
    </tbody>
  </table>
</@layout.emailLayout>
