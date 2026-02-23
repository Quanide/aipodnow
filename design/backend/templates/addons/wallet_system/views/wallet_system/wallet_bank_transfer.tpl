
<style type="text/css">
    .of_atatus {
        list-style: none;
        font-weight: bold;
        width:80px; 
        color: white;
        text-align: center;
    }

    #main-div {
        position: fixed;
        z-index: 99999;
        left: 0;
        right: 0;
        top: 0;
        bottom: 0;    
    }

    #fixed-div {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: #00000066;
        z-index: 99999;
        
    }

    #text-div {
        background: #ffffff;
        width: 450px;
        height: 480px;
        padding: 25px 30px;
        margin: 100px auto;
        position: relative;
        z-index: 9999999;
    }

    .ty-control-group__title {        
        padding: 6px 0;
        font-weight: bold;
        display: inline-block;
    }

.close-btn{
    position: absolute;
    top: 10px;
    right: 10px;    
    padding: 5px 6px;
    line-height: 1;
}

#transaction_id{
    width: 98%;
    }

</style>

{capture name="wallet_system_manage"}
     {capture name="sidebar"}
        
	{/capture}
<form action="{""|fn_url}" method="post" target="_self" name="orders_list_form">

{include file="common/pagination.tpl" save_current_page=true save_current_url=true div_id=$smarty.request.content_id}
{assign var="c_url" value=$config.current_url|fn_query_remove:"sort_by":"sort_order"}
{assign var="c_icon" value="<i class=\"exicon-`$search.sort_order_rev`\"></i>"}
{assign var="c_dummy" value="<i class=\"exicon-dummy\"></i>"}
{assign var="rev" value=$smarty.request.content_id|default:"pagination_contents"}
{if $bank_transfers}
<div class="table-responsive-wrapper">
    <table width="100%" class="table table-middle table-responsive">
        <thead>
            <tr>
                <th width="1%" class="left mobile-hide"> {include file="common/check_items.tpl"}</th>
                <th>{__('request_id')}</th>
                <th>{__('user_id')}</th>
                <th>{__('amount')}</th>
                <th>{__('ifsc_code')}</th>
                <th>{__('account_number')}</th>
                <th>{__('holder_name')}</th>
                <th>{__('bank_name')}</th>
                <th>{__('transaction_id')}</th>
                <th>{__('image')}</th>
                <th>{__('status')}</th>
                <th></th>
            </tr>
        </thead>
        {foreach from=$bank_transfers item="bank_transfer"}
        <tr>
            <td class="left mobile-hide">
                <input type="checkbox" name="bank_transfer_ids[]" value="{$bank_transfer.id}" class="cm-item" />
            </td>
            <td class="left" data-th="{__("id")}">        
                #{$bank_transfer.id}
            </td>
            <td data-th="{__("user_id")}">
                {$bank_transfer.user_id}
            </td>
            <td data-th="{__("transfer_amount")}">
                {$bank_transfer.transfer_amount}
            </td>
            <td data-th="{__("ifsc_code")}">
                {$bank_transfer.bank.ifsc_code}
            </td>
            <td data-th="{__("ifsc_code")}">
                {$bank_transfer.bank.account_number}
            </td>
            <td data-th="{__("ifsc_code")}">
                {$bank_transfer.bank.holder_name}
            </td>
            <td data-th="{__("ifsc_code")}">
                {$bank_transfer.bank.bank_name}
            </td>
        
            <td>
                {$bank_transfer.transaction_id}
            </td>

            <td>
            {if $bank_transfer.pair_data}
                <a href="{$bank_transfer.pair_data.icon.image_path}" target="_blank"><img src="{$bank_transfer.pair_data.icon.image_path}" width="100" height="100" style="height:100px"></a>
            {/if}
            </td>
            
            <td data-th="{__("offer_status")}">
                <div class="cm-popup-box dropdown dropleft">
                    <a href="#" id="sw_select_50_wrap" class="btn-text status-dropdown-d btn dropdown-toggle cm-combination " data-toggle="dropdown">
                        {__($bank_transfer.status)}
                        <span class="caret"></span>
                    </a>
                    <ul class="dropdown-menu">
                        <li class="disabled">
                            <a class="status-link-a" href=""  title="Pending">{__('pending')}</a>
                        </li>
                        <li class="{if $bank_transfer.status == 'complete'} disabled{/if}">
                            <a class="status-link-d" href="#" {if $bank_transfer.status != 'complete'} onclick="transfer({$bank_transfer.id})" {/if}  title="Complete">{__('complete')}</a>
                        </li>
                        <li class="{if $bank_transfer.status == 'cancel'} disabled{/if}">
                            <a class="status-link-d" href="{"wallet_system.status_change?id=`$bank_transfer.id`&status=cancel"|fn_url}" title="Cancel">{__('cancel')}</a>
                        </li>
                                                        
                    </ul>
                    
                </div>
            </td>


            <td width="5%" class="center" data-th="{__("tools")}">
                {capture name="tools_items"}
                        <li> <a href="{"wallet_system.bank_transfer_delete?bank_transfer_id=`$bank_transfer.id`"|fn_url}" class=""> {__("delete")} </a> </li>
                        
                        {assign var="current_redirect_url" value=$config.current_url|escape:url}
                {/capture}
                <div class="hidden-tools">
                    {dropdown content=$smarty.capture.tools_items}
                </div>
            </td>
        </tr>
        {/foreach}
    </table>
    
    </form> 

</div>

<div id="main-div" style="display:none">
        <div id="fixed-div"  onclick="hide_form()"></div>
        <div id="text-div">
            <form action="{"wallet_system.status_change"|fn_url}" method="post" name="tranfer_wallet_to_bank" class="" enctype="multipart/form-data">
            
                <h4>{__('wallet_to_bank_transfer')}</h4>   

                <input type="hidden" name="id"  value="" id="hidden-id">
                <input type="hidden" name="status"  value="complete">

                <label class="cm-required ty-control-group__title" for="transaction_id">{__('enter_transition_id')}</label><br>
                <input type="text" name="transaction_id" id="transaction_id" class="ty-input-text" value=""><br><br>


                <div class="control-group" id="transaction_image">	
                <label class="ty-control-group__title">{__("image")}</label>
                        <div class="controls">
                            {include file="common/attach_images.tpl" image_name="transaction_image_main" image_object_type="transaction_image_banner" image_pair=$value image_object_id=9 no_detailed=true hide_titles=true}
                        </div> 
            </div>


                <button type="submit"><strong>{__('submit')}</strong></button>
                
            </form>
            <button type="button" class="close-btn" onclick="hide_form()" >X</button>
        </div>
    </div>

<script>
        function transfer(id){
            var fixed_div = document.getElementById('main-div');
            fixed_div.style.display = "block";

            var hidden_id = document.getElementById('hidden-id');
            hidden_id.value = id;
        }


        function hide_form(){
            var fixed_div = document.getElementById('main-div');
            fixed_div.style.display = "none";
        }

</script>




{else}
    <p class="no-items">{__("nodata")}</p>
{/if}
{include file="common/pagination.tpl" div_id=$smarty.request.content_id}

{/capture}

{capture name="buttons"}
    {capture name="tools_items"}
        {hook name="companies:manage_tools_list"}
            
            <li>{btn type="delete_selected" dispatch="dispatch[wallet_system.m_bank_transfer_delete]" form="orders_list_form"}</li>
           
        {/hook}
    {/capture}
    {if !empty($bank_transfers)}
        {dropdown content=$smarty.capture.tools_items}
    {/if}
{/capture}
{include file="common/mainbox.tpl" title={__('page_title_bank_transfer')} content=$smarty.capture.wallet_system_manage  buttons=$smarty.capture.buttons sidebar=$smarty.capture.sidebar adv_buttons=$smarty.capture.adv_buttons select_languages=false}