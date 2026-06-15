<#import "/assets/icons/picmind.ftl" as picmindicon>
<#macro kw content="" footer="" header="">
  <div class="bg-white p-8 rounded-lg space-y-6">
    <#if header?has_content>
      <div class="space-y-4">
        <div class="p-4" id="kw-picmind-logo">
        <@picmindicon.kw />
        </div>
        ${header}
      </div>
    </#if>
    <#if content?has_content>
      <div class="space-y-4">
        ${content}
      </div>
    </#if>
    <#if footer?has_content>
      <div class="space-y-4">
        ${footer}
      </div>
    </#if>
  </div>
</#macro>
