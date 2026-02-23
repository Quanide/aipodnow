<style>
    .radio-label{
        display: inline-block;
    }
    .customer-radio-btn{
        padding-top: 5px;
    }

    .label-selected-customer{
        margin-left: 15px;
    }

    a[id^=opener_picker_customers]{
        position: relative;
        top: -30px;
    }

    #elm_transfer_for_all_customer{
        margin: 6px 5px 0px 5px;
    }

    #elm_transfer_for_selected_customer{
        margin: 6px 5px 0px 5px;
    }

</style>

<section>
    <div class="cm-j-tabs cm-track tabs" data-ca-tabs-input-name>
        <ul class="nav nav-tabs">
            <li id="wallet_system_tab_general" class="cm-js {if $active_tab === "wallet_system_tab_general"}active{/if}">
                <a>{__("general")}</a>
            </li>
            <li id="wallet_system_tab_recharge_limit" class="cm-js {if $active_tab === "wallet_system_tab_recharge_limit"}active{/if}">
                <a>{__("wallet_recharge_limit")}</a>
            </li>
            <li id="wallet_system_tab_wallet_transfer" class="cm-js {if $active_tab === "wallet_system_tab_wallet_transfer"}active{/if}">
                <a>{__("wallet_transfer")}</a>
            </li>
            <li id="wallet_system_tab_refund_limit" class="cm-js {if $active_tab === "wallet_system_tab_refund_limit"}active{/if}">
                <a>{__("wallet_refund_limit")}</a>
            </li>
            <li id="wallet_system_tab_payment_stop_data" class="cm-js {if $active_tab === "wallet_system_tab_payment_stop_data"}active{/if}">
                <a>{__("wallet_payment_stop_data")}</a>
            </li>
            <li id="wallet_system_tab_reward_feature_rule" class="cm-js {if $active_tab === "wallet_system_tab_reward_feature_rule"}active{/if}">
                <a>{__("wallet_payment_reward_feature")}</a>
            </li>
           
            <li id="wallet_system_tab_usergroup_data" class="cm-js {if $active_tab === "wallet_system_tab_usergroup_data"}active{/if}">
                <a>{__("wallet_payment_usergroup_data")}</a>
            </li>
            <li id="wallet_system_report_send_on_mail" class="cm-js {if $active_tab === "wallet_system_report_send_on_mail"}active{/if}">
                <a>{__("wallet_system_report_send_on_mail")}</a>
            </li>

            <li id="wallet_system_transfer_wallet_to_bank" class="cm-js {if $active_tab === "wallet_system_transfer_wallet_to_bank"}active{/if}">
                <a>{__("transfer_wallet_to_bank")}</a>
            </li>
        </ul>
    </div>
    <div class="cm-tabs-content">
        <div id="content_wallet_system_tab_general" class="hidden">
            <fieldset>

                <div class="control-group ">
                    <label class="control-label" for="elm_new_registration_cash_back">
                        {__("new_registration_cash_back")}:
                    </label>
                    <div class="controls">
                        <input type="hidden" name="wallet_system_data[new_registration_cash_back]" value="N" />
                        <input type="checkbox" id="elm_new_registration_cash_back" name="wallet_system_data[new_registration_cash_back]" value="Y" {if $wallet_system_data.new_registration_cash_back == "YesNo::YES"|enum}checked="checked"{/if} />
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label" for="elm_new_registration_amount">
                        {__("new_registration_amount")}:
                    </label>
                    <div class="controls">
                        <input type="number"                         
                            id="elm_new_registration_amount"
                            name="wallet_system_data[new_registration_amount]"
                            value="{$wallet_system_data.new_registration_amount}"
                            min="0" oninput="this.value = Math.abs(this.value)">
                    </div>
                </div>

            </fieldset>
        </div>
        <div id="content_wallet_system_tab_refund_limit" class="hidden">
            <fieldset>

                <div class="control-group ">
                    <label class="control-label cm-required" for="elm_min_refund_amount">
                        {__("min_refund_amount")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_min_limit_msg")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                            min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_min_refund_amount"
                            name="wallet_system_data[min_refund_amount]"
                            value="{$wallet_system_data.min_refund_amount}"
                        >
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label cm-required" for="elm_max_refund_amount">
                        {__("max_refund_amount")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_max_refund_limit")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                            min="0" oninput="this.value = Math.abs(this.value)"                           
                            id="elm_max_refund_amount"
                            name="wallet_system_data[max_refund_amount]"
                            value="{$wallet_system_data.max_refund_amount}"
                        >
                    </div>
                </div>
                

            </fieldset>
        </div>
        <div id="content_wallet_system_tab_recharge_limit" class="hidden">
            <fieldset>

                <div class="control-group ">
                    <label class="control-label cm-required" for="elm_min_recharge_amount">
                        {__("min_recharge_amount")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_min_limit_msg")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"                           
                            id="elm_min_recharge_amount"
                            name="wallet_system_data[min_recharge_amount]"
                            value="{$wallet_system_data.min_recharge_amount}"
                        >
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label cm-required" for="elm_max_recharge_amount">
                        {__("max_recharge_amount")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_max_recharge_limit")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"                           
                            id="elm_max_recharge_amount"
                            name="wallet_system_data[max_recharge_amount]"
                            value="{$wallet_system_data.max_recharge_amount}"
                        >
                    </div>
                </div>

            </fieldset>
        </div>
        <div id="content_wallet_system_tab_wallet_transfer" class="hidden">
        <p style="color: red;">&nbsp;&nbsp;&nbsp; {__("send_report_otp_data_show_in_five_min")}</p>
            <fieldset>

                <div class="control-group ">
                    <label class="control-label" for="elm_status_wallet_transfer">
                        {__("status_wallet_transfer")}:
                    </label>
                    <div class="controls">
                        <input type="hidden" name="wallet_system_data[status_wallet_transfer]" value="N" />
                        <input type="checkbox" id="elm_status_wallet_transfer" name="wallet_system_data[status_wallet_transfer]" value="Y" {if $wallet_system_data.status_wallet_transfer == "YesNo::YES"|enum}checked="checked"{/if} />
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label cm-required" for="elm_min_transfer_amount">
                        {__("min_transfer_amount")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_min_limit_msg")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_min_transfer_amount"
                            name="wallet_system_data[min_transfer_amount]"
                            value="{$wallet_system_data.min_transfer_amount}"
                        >
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label cm-required" for="elm_max_transfer_amount">
                        {__("max_transfer_amount")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_max_transfer_limit")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_max_transfer_amount"
                            name="wallet_system_data[max_transfer_amount]"
                            value="{$wallet_system_data.max_transfer_amount}"
                        >
                    </div>
                </div>

            </fieldset>
        </div>
        <div id="content_wallet_system_tab_payment_stop_data" class="hidden">   
            {assign var="payment_arr" value=true|fn_get_payments}
           
            <div class="control-group">

            
                <label for="elm_payment_processor_stop" class="control-label">{__("elm_payment_processor")}{include file="common/tooltip.tpl" tooltip={__("elm_payment_processor_help")}}:</label>
                <div class="controls">
                <select name="wallet_system_data[wk_stop_data][]" id="elm_payment_processor_stop" multiple>
                    {if $payment_arr}
                        {foreach from=$payment_arr item="s" key="k"}
                            {if $s.status eq 'A'}
                                <option value="{$s.payment_id}" {if $wallet_system_data.wk_stop_data}{if in_array($s.payment_id,$wallet_system_data.wk_stop_data)} selected="selected"{/if}{/if}>{$s.payment}</option>
                            {/if}
                        {/foreach}
                    {/if}
                </select>
                   
                </div>
            </div>

        </div>





        <div id="content_wallet_system_tab_reward_feature_rule" class="hidden">   
            <fieldset>

                <div class="control-group ">
                    <label class="control-label" for="elm_status_reward_points">
                        {__("status_reward_points")}:
                    </label>
                    <div class="controls">
                        <input type="hidden" name="wallet_system_data[status_reward_points]" value="N" />
                        <input type="checkbox" id="elm_status_reward_points" name="wallet_system_data[status_reward_points]" value="Y" {if $wallet_system_data.status_reward_points == "YesNo::YES"|enum}checked="checked"{/if} />
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label" for="elm_min_reward_points">
                        {__("min_reward_points")}:{include file="common/tooltip.tpl" tooltip={__("min_reward_points_help")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_min_reward_points"
                            name="wallet_system_data[min_reward_points]"
                            value="{$wallet_system_data.min_reward_points}"
                        >
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label" for="elm_max_reward_points">
                        {__("max_reward_points")}:{include file="common/tooltip.tpl" tooltip={__("max_reward_points_help")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_max_reward_points"
                            name="wallet_system_data[max_reward_points]"
                            value="{$wallet_system_data.max_reward_points}"
                        >
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label" for="elm_reward_points_commission">
                        {__("reward_points_commission")}:{include file="common/tooltip.tpl" tooltip={__("reward_points_commission_help")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" max="100" oninput="this.value = Math.abs(this.value)"
                            id="elm_reward_points_commission"
                            name="wallet_system_data[reward_points_commission]"
                            value="{$wallet_system_data.reward_points_commission}"
                        >
                    </div>
                </div>

            </fieldset>
        </div>


        <div id="content_wallet_system_tab_usergroup_data" class="hidden">   
                {if $wallet_system_data.usergroup_ids && count($wallet_system_data.usergroup_ids) gte 1}
                    {assign var="last_usergroupid" value=implode(',',$wallet_system_data.usergroup_ids)}
                {else}
                    {assign var="last_usergroupid" value=$wallet_system_data.usergroup_ids}
                {/if}
                <p style="color: red;">{__("user_group_access_work_not")}</p>
                <div class="control-group">
                    <label class="control-label">{__("test_usergroups_data")}{include file="common/tooltip.tpl" tooltip={__("test_user_group_help")}}:</label>
                    <div class="controls">
                        {include file="addons/wallet_system/views/wallet_system/components/common/usergrop_select_box.tpl"
                            id="ug_id"
                            name="wallet_system_data[usergroup_ids]"
                            usergroups=["type"=>"C", "status"=>["A", "H"]]|fn_get_usergroups:$smarty.const.DESCR_SL
                            usergroup_ids=$last_usergroupid
                            input_extra=""
                            list_mode=true
                            show_default=true
                        }
                    </div>
                </div>

        </div>
        <div id="content_wallet_system_report_send_on_mail" class="hidden"> 

        <p style="color: red;">&nbsp;&nbsp;&nbsp; {__("send_report_dafault_note_show")}</p>
            <div class="control-group">
                <label for="elm_report_data_on_mail_send" class="control-label cm-required">{__("elm_report_data_on_mail")}{include file="common/tooltip.tpl" tooltip={__("elm_report_data_mail_help")}}:</label>
                <div class="controls">
                <select name="wallet_system_data[report][time]" id="elm_report_data_on_mail_send">
                        <option value="m" {if $wallet_system_data.report.time eq 'm'}selected="selected"{/if}>{__("send_report_montly")}</option>
                        <option value="q" {if $wallet_system_data.report.time eq 'q'}selected="selected"{/if}>{__("send_report_quarterly")}</option>
                        <option value="h" {if $wallet_system_data.report.time eq 'h'}selected="selected"{/if}>{__("send_report_half_yearly")}</option>
                        <option value="y" {if $wallet_system_data.report.time eq 'y'}selected="selected"{/if}>{__("send_report_yearly")}</option>
                </select>
                   
                </div>
            </div>
            <div class="control-group">
                <label for="elm_report_data_on_mail_type" class="control-label cm-required">{__("elm_report_data_on_mail_type")}{include file="common/tooltip.tpl" tooltip={__("elm_report_data_mail_type_help")}}:</label>
                <div class="controls">
                <select name="wallet_system_data[report][type]" id="elm_report_data_on_mail_type">
                        <option value="b" {if $wallet_system_data.report.type eq 'b'}selected="selected"{/if}>{__("send_report_type_both")}</option>
                        <option value="crdit" {if $wallet_system_data.report.type eq 'crdit'}selected="selected"{/if}>{__("send_report_type_credit")}</option>
                        <option value="debit" {if $wallet_system_data.report.type eq 'debit'}selected="selected"{/if}>{__("send_report_type_debit")}</option>
                </select>
                   
                </div>
            </div>


        </div>


        {* ----------------Transfer wallet to bank ------------------------------ *}

        <div id="content_wallet_system_transfer_wallet_to_bank" class="hidden">
            
            <fieldset>

                <div class="control-group ">
                    <label class="control-label" for="elm_status_transfer_wallet_to_bank">
                        {__("transfer_wallet_to_bank")}:
                    </label>
                    <div class="controls">
                        <input type="hidden" name="wallet_system_data[status_transfer_wallet_to_bank]" value="N" />
                        <input type="checkbox" id="elm_status_transfer_wallet_to_bank" name="wallet_system_data[status_transfer_wallet_to_bank]" value="Y" {if $wallet_system_data.status_transfer_wallet_to_bank == "YesNo::YES"|enum}checked="checked"{/if} />
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label" for="elm_min_transfer_wallet_to_bank">
                        {__("min_amount_transfer_wallet_to_bank")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_tool_tip_min_transfer_wallet_to_bank")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_min_transfer_wallet_to_bank"
                            name="wallet_system_data[min_amount_transfer_wallet_to_bank]"
                            value="{$wallet_system_data.min_amount_transfer_wallet_to_bank}"
                        >
                    </div>
                </div>

                <div class="control-group ">
                    <label class="control-label" for="elm_max_transfer_wallet_to_bank">
                        {__("max_amount_transfer_wallet_to_bank")}:{include file="common/tooltip.tpl" tooltip={__("wk_wallet_system_tool_tip_max_transfer_wallet_to_bank")}}
                    </label>
                    <div class="controls">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_max_transfer_wallet_to_bank"
                            name="wallet_system_data[max_amount_transfer_wallet_to_bank]"
                            value="{$wallet_system_data.max_amount_transfer_wallet_to_bank}"
                        >
                    </div>
                </div>

                <div class="control-group">
                    <label class="control-label" for="elm_transfer_for_all_customer">
                        {__("customers")}:
                    </label>
                    <div class="controls customer-radio-btn">
                        <label class="radio-label label-all-customer">{__('transfer_for_all_customers')}</label>                 
                        <input type="radio" id="elm_transfer_for_all_customer" name="wallet_system_data[transfer_for_all_customer]" value="Y" {if $wallet_system_data.transfer_for_all_customer == "Y"}checked="checked"{/if} onclick="customer_selection(this)"/>

                        <label class="radio-label label-selected-customer">{__('transfer_for_selected_customers')}</label> 
                        <input type="radio" id="elm_transfer_for_selected_customer" name="wallet_system_data[transfer_for_all_customer]" value="N" {if $wallet_system_data.transfer_for_all_customer == "N"}checked="checked"{/if} onclick="customer_selection(this)"/>
                    
                    </div>

                    <div id="customer-chooser" style="{if $wallet_system_data.transfer_for_all_customer == "Y"}display:none;{/if} ">
                    {include file="pickers/users/picker.tpl" but_text=__("add_customers") data_id="customers" but_meta="btn customer-selection" input_name="wallet_system_data[customers]" item_ids=$wallet_system_data.customers placement="right"}
                    </div>
                </div>

                

            </fieldset>
        </div>


    </div>
</section>

<script>
function customer_selection(elm){
    var customer_chooser = document.getElementById('customer-chooser');
    if(elm.value =='Y'){
        customer_chooser.style.display = "none";
    }else{
        customer_chooser.style.display = "block";
    }
    
}
</script>