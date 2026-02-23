{capture name="section"}

<div class="sidebar-row">
    <h6>{__("users_search")}</h6>
    {if $page_part}
        {assign var="_page_part" value="#`$page_part`"}
    {/if}

<form action="{""|fn_url}{$_page_part}" name="{$product_search_form_prefix}search_form" method="get" class="cm-disable-empty {$form_meta}">
<input type="hidden" name="type" value="{$search_type|default:"simple"}" />
{if $smarty.request.redirect_url}
    <input type="hidden" name="redirect_url" value="{$smarty.request.redirect_url}" />
{/if}
{if $selected_section != ""}
    <input type="hidden" id="selected_section" name="selected_section" value="{$selected_section}" />
{/if}

{if $put_request_vars}
    {array_to_fields data=$smarty.request skip=["callback"]}
{/if}

{$extra nofilter}
    {capture name="simple_search"}

        <div class="sidebar-field">
            <label for="wallet_email">{__("email")}:</label>
            <input type="text" name="email" id="wallet_email" value="{$search.email}" size="20">
        </div>

    {/capture}

    {include file="common/advanced_search.tpl" advanced_search=$smarty.capture.advanced_search simple_search=$smarty.capture.simple_search dispatch="wallet_system.wallet_users" view_type="events"}

    </form>
</div>

{/capture}
{include file="common/section.tpl" section_content=$smarty.capture.section}