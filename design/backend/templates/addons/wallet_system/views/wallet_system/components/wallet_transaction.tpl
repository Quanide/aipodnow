<div class="sidebar-row">
<h6>{__("transaction_search")}</h6>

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

<div class="sidebar-field">
    <label for="wallet_credit_or_debit_id">{__("wallet_credit_or_debit_id")}:</label>
    <input type="number" name="wallet_credit_or_debit_id" id="wallet_credit_or_debit_id" value="{$search.wallet_credit_or_debit_id}" style="width: -webkit-fill-available;">
</div>
<div class="sidebar-field">
    <label for="wallet_credit_type">{__("credit_type")}:</label>
    <select name="credit_type" id="wallet_credit_type">
        <option value="" {if $search.credit_type==''} selected {/if}>{__("both")}</option>
        <option value="credit" {if isset($search.credit_type) && $search.credit_type=='credit'} selected {/if}>{__("credit")}</option>
        <option value="debit" {if isset($search.credit_type) && $search.credit_type=='debit'} selected {/if}>{__("debit")}</option>
    </select>
</div>
 {include file="common/period_selector.tpl" period=$search.period display="form"}
{/capture}


{include file="common/advanced_search.tpl" simple_search=$smarty.capture.simple_search advanced_search=$smarty.capture.advanced_search dispatch=$dispatch view_type="products"}

</form>

</div><hr>
