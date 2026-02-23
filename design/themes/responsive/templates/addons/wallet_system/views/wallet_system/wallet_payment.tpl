<style>

@media screen and (min-width: 480px) {

}

</style>
{if $smarty.session.auth}
    {if $smarty.session.auth.user_type && $smarty.session.auth.user_type eq 'C'}
        {assign var = "test_be_usergroup" value = $helper->fnGetWalletSystemAllUserGroupForWalletShow($smarty.session.auth.user_id)}
        {assign var = "test_be_setting_data" value = $helper->fnGetWalletSystemSettingDataForAll(0)}
        {* {assign var = "test_be_default_usergroup" value = 0|fn_get_default_usergroups} *}
        {* {assign 'test_be_all_usergroup' $test_be_default_usergroup|array_merge:$test_be_usergroup}   *}
        {assign 'test_be_final_value_data' $helper->fnGetWalletSystemTestFinalDataWithDiff($test_be_setting_data,$test_be_usergroup)} 
        {* {fn_print_r($test_be_setting_data)}  *}
        {if $test_be_setting_data.usergroup_ids}
        {if $test_be_final_value_data}
            {if isset($show_wallet)}
    
                <div class="litecheckout__item new_style_for_wallet" id="checkout_wallet_system" style="padding: inherit;
                border-style: inherit;
                border-radius: 1%;
                background-color: #f8f9f9;
                border-block-color: #e3e3e3;">
                    <img style="max-width: 25px;margin: 8px 8px 8px 8px;" src="data:image/png;base64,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"     alt="Girl in a jacket">
                    <h3 style="font-size: medium;margin-left: 10px;">{__("available_wallet_cash_new")}</h3>
                    <span style="font-size: 19px;
                    position: absolute;
                    margin-left: 31px;
                margin-top: 20px;"></i>&nbsp;&nbsp;&nbsp;&nbsp;{__("available_wallet_cash_new_balance")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.current_cash}</b></span>
                
                    {if isset($cart.wallet.used_cash)}
                    
                    <span style="color:green;margin-left: 158px;
                    margin-top: 24px;">&nbsp;&nbsp;&nbsp;&nbsp;<i class="ty-icon-ok" ></i>{__("applied_wallet_cash")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.used_cash}</b>&nbsp;<a href="{$config.customer_index}?dispatch=wallet_system.remove_wallet_cash" class="cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*"><i title="Remove" class="ty-icon-cancel-circle" style="color:red; font-size:16px"></i></a></span>
                    {else}
                        {if $cart.wallet.current_cash > 0.00}
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a style ="height: fit-content;
                        height: auto;
                margin-top: 20px;
                width:104px;
                margin-left: 158px;
                font-size: inherit;
                padding: 0.3%;
                border-radius: 5%;" href="{$config.customer_index}?dispatch=wallet_system.apply_wallet_cash" class="ty-btn ty-btn__secondary cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*">{__("use_wallet")}</a>
                        {/if}
                    {/if} 
                </div>
                
            {/if}
        {else}
            {if isset($show_wallet)}
                <div class="litecheckout__item new_style_for_wallet" id="checkout_wallet_system" style="padding: inherit;
                border-style: inherit;
                border-radius: 1%;
                background-color: #f8f9f9;
                border-block-color: #e3e3e3;">
                    <img style="max-width: 25px;margin: 8px 8px 8px 8px;" src="data:image/png;base64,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"     alt="Girl in a jacket">
                    <h3 style="font-size: medium;margin-left: 10px;">{__("available_wallet_cash_new")}</h3>
                    <span style="font-size: 19px;
                    position: absolute;
                    margin-left: 31px;
                margin-top: 20px;"></i>&nbsp;&nbsp;&nbsp;&nbsp;{__("available_wallet_cash_new_balance")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.current_cash}</b></span>
                
                </div>
                <div class="control-group">
                    <span>You don't have any valid user group for using the wallet payment. Please contact Admin or Vendor soon.</span>
                </div>
                
            {/if}
        {/if}
            
        {else}
            {if isset($show_wallet)}
    
                <div class="litecheckout__item new_style_for_wallet" id="checkout_wallet_system" style="padding: inherit;
                border-style: inherit;
                border-radius: 1%;
                background-color: #f8f9f9;
                border-block-color: #e3e3e3;">
                    <img style="max-width: 25px;margin: 8px 8px 8px 8px;" src="data:image/png;base64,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"     alt="Girl in a jacket">
                    <h3 style="font-size: medium;margin-left: 10px;">{__("available_wallet_cash_new")}</h3>
                    <span style="font-size: 19px;
                    position: absolute;
                    margin-left: 31px;
                margin-top: 20px;"></i>&nbsp;&nbsp;&nbsp;&nbsp;{__("available_wallet_cash_new_balance")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.current_cash}</b></span>
                
                    {if isset($cart.wallet.used_cash)}
                    
                    <span style="color:green;margin-left: 158px;
                    margin-top: 24px;">&nbsp;&nbsp;&nbsp;&nbsp;<i class="ty-icon-ok" ></i>{__("applied_wallet_cash")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.used_cash}</b>&nbsp;<a href="{$config.customer_index}?dispatch=wallet_system.remove_wallet_cash" class="cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*"><i title="Remove" class="ty-icon-cancel-circle" style="color:red; font-size:16px"></i></a></span>
                    {else}
                        {if $cart.wallet.current_cash > 0.00}
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a style ="height: fit-content;
                        height: auto;
                margin-top: 20px;
                width:104px;
                margin-left: 158px;
                font-size: inherit;
                padding: 0.3%;
                border-radius: 5%;" href="{$config.customer_index}?dispatch=wallet_system.apply_wallet_cash" class="ty-btn ty-btn__secondary cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*">{__("use_wallet")}</a>
                        {/if}
                    {/if} 
                </div>
                
            {/if}
        {/if}     
    {else}
        {if isset($show_wallet)}
    
            <div class="litecheckout__item new_style_for_wallet" id="checkout_wallet_system" style="padding: inherit;
            border-style: inherit;
            border-radius: 1%;
            background-color: #f8f9f9;
            border-block-color: #e3e3e3;">
                <img style="max-width: 25px;margin: 8px 8px 8px 8px;" src="data:image/png;base64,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"     alt="Girl in a jacket">
                <h3 style="font-size: medium;margin-left: 10px;">{__("available_wallet_cash_new")}</h3>
                <span style="font-size: 19px;
                position: absolute;
                margin-left: 31px;
            margin-top: 20px;"></i>&nbsp;&nbsp;&nbsp;&nbsp;{__("available_wallet_cash_new_balance")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.current_cash}</b></span>
            
                {if isset($cart.wallet.used_cash)}
                
                <span style="color:green;margin-left: 158px;
                margin-top: 24px;">&nbsp;&nbsp;&nbsp;&nbsp;<i class="ty-icon-ok" ></i>{__("applied_wallet_cash")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.used_cash}</b>&nbsp;<a href="{$config.customer_index}?dispatch=wallet_system.remove_wallet_cash" class="cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*"><i title="Remove" class="ty-icon-cancel-circle" style="color:red; font-size:16px"></i></a></span>
                {else}
                    {if $cart.wallet.current_cash > 0.00}
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a style ="height: fit-content;
                    height: auto;
                    margin-left: 158px !important;
            margin-top: 20px;
            width:104px;
            margin-left: 158px;
            font-size: inherit;
            padding: 0.3%;
            border-radius: 5%;" href="{$config.customer_index}?dispatch=wallet_system.apply_wallet_cash" class="ty-btn ty-btn__secondary cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*">{__("use_wallet")}</a>
                    {/if}
                {/if} 
            </div>
            
        {/if}
    {/if}
{/if}
{* {if isset($show_wallet)}
<div class="litecheckout__item" id="checkout_wallet_system">
    <span style="font-size:18px"></i>&nbsp;&nbsp;&nbsp;&nbsp;{__("available_wallet_cash")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.current_cash}</b></span>

    {if isset($cart.wallet.used_cash)}
    
    <span style="color:green">&nbsp;&nbsp;&nbsp;&nbsp;<i class="ty-icon-ok" ></i>{__("applied_wallet_cash")}:&nbsp;<b>{include file="common/price.tpl" value=$cart.wallet.used_cash}</b>&nbsp;<a href="{$config.customer_index}?dispatch=wallet_system.remove_wallet_cash" class="cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*"><i title="Remove" class="ty-icon-cancel-circle" style="color:red; font-size:16px"></i></a></span>
    {else}
        {if $cart.wallet.current_cash > 0.00}
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="{$config.customer_index}?dispatch=wallet_system.apply_wallet_cash" class="ty-btn ty-btn__secondary cm-ajax cm-ajax-force cm-ajax-full-render" data-ca-target-id="checkout_*,litecheckout_*">{__("use_wallet")}</a>
        {/if}
    {/if} 
<!--checkout_wallet_system--></div>

{/if} *}
