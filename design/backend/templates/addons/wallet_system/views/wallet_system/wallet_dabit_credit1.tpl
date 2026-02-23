<style type="text/css">
    
    .display_none{
        display: none;
    }
</style>
{assign var="c_url" value=fn_url($config.current_url)}

<form  action="{""|fn_url}" method="post" name="wallet_credit_debit_manually_form" class="cm-ajax form-horizontal form-edit  cm-disable-empty-files" enctype="multipart/form-data" id="wallet_credit_debit_manually_form">

<div style="margin:0 auto;display:table;padding:10px 80px 0px 0px;margin-top:5%; background:#EFEFEF;">
    <input type="hidden" name="return_url" value="{$c_url}">
    <div class="control-group">
        <label class="control-label cm-required cm-numeric" for="elm_amount">{__("amount")}&nbsp;({$currencies.$primary_currency.symbol nofilter}):</label>
        <div class="controls">
            <input type="text" name="wallet_credit_debit[amount]" id="elm_amount" value="{if $amount}{fn_format_price($amount)}{/if}" class="cm-value-decimal"/>
        </div>
    </div>

    <div class="control-group">
        <label class="control-label cm-required" for="elm_reason">{__("reason")}:</label>
        <div class="controls">
            <input type="text" name="wallet_credit_debit[reason]" id="elm_reason" value="{if $reason}{$reason}{/if}" class="cm-trim"/>
        </div>
    </div>
    <div class="control-group">
        <label class="control-label cm-required" for="demo">{__("choose_user")}:</label>
        <div class="controls">
        <fieldset>
          {include file="pickers/users/picker.tpl"  display="checkbox" but_text=__("choose_user") no_container=true but_meta="btn" shared_force=$users_shared_force input_name='wallet_credit_debit[user]'}
        </fieldset>
        </div>
    </div>
    <div class="control-group">  
      <div class="controls">
        <label class="radio inline" for="elm_id_credit"><input type="radio" id="elm_id_credit" value="" checked="checked" name="wallet_credit_debit[but_type]">{__("credit")}</label>
          <label class="radio inline" for="elm_id_debit"><input type="radio" id="elm_id_debit" value=""  style="margin-left:30px;" name="wallet_credit_debit[but_type]"> {__("debit")}</label>
      </div>
  </div>
    <div class="control-group">
        <div class="right display_none" id="credit_but1">
            {include file="buttons/button.tpl" but_meta="dropdown-toggle" but_text=__("credit") but_role="submit-link" but_target_form="wallet_credit_debit_manually_form" but_name="dispatch[wallet_system.group_credit_wallet]" save=true}       
        </div>
         <div class="display_none right" id="debit_but">
            {include file="buttons/button.tpl" but_meta="cm-tab-tools" but_text=__("debit") but_role="submit-link" but_target_form="wallet_credit_debit_manually_form" but_name="dispatch[wallet_system.group_debit_wallet]" save=true}
        </div>  
    </div> 
</div>   
</form>
<script>
    $(document).ready(function(){

        if(Tygh.$('#elm_id_credit').prop("checked"))
        {
            Tygh.$('#credit_but1').removeClass('display_none');
        }
        if(Tygh.$('#elm_id_debit').prop("checked"))
        {
            Tygh.$('#debit_but').removeClass('display_none');
        }

        Tygh.$('#elm_id_debit').click(function(){
            console.log('asdasd');
            $('#credit_but1').addClass('display_none');
            $('#debit_but').removeClass('display_none');
            console.log($('#credit_but1').length);
        });
        Tygh.$('#elm_id_credit').click(function(){
            $('#credit_but1').removeClass('display_none');
            $('#debit_but').addClass('display_none');
        });
    });
</script>
