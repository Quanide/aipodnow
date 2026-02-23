{capture name="mainbox"}
    {* {fn_print_r($wallet_data,$wallet_transactions_details)} *}

    <div class="ty-wallet-credit cm-pagination cm-history cm-pagination-button">
    <style>
    .animate-charcter
    {
    text-transform: uppercase;
    background-image: linear-gradient(
        -225deg,
        #231557 0%,
        #44107a 29%,
        #ff1361 67%,
        #fff800 100%
    );
    background-size: auto auto;
    background-clip: border-box;
    background-size: 200% auto;
    color: #fff;
    background-clip: text;
    text-fill-color: transparent;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: textclip 2s linear infinite;
    display: inline-block;
    font-size: 22px;
    }

    @keyframes textclip {
    to {
        background-position: 200% center;
    }
    }
    .outerlinefordetails{
    }
    </style>
    <div class="outerlinefordetails">
        <div class="container-fluid">

            <div class="span16" style="float: none;">
                <center>
                    <strong>
                        <div class="container-fluid animate-charcter">{__("total_cash_balance")}</div>
                        <div class="container-fluid"><b>{include file="common/price.tpl" value=$wallet_data.total_cash}</b></div>
                    </strong>
                </center>
            </div>
        </div>
        <br>
        <br>
        <hr>
        <div class="container-fluid">

            <div class="span16" style="float: none;">
            <br>

            <div style="float: right;">
                <img src="data:image/png;base64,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" alt="Italian Trulli">
            </div>
            <div>
                <b>{__("debit_ammount_price")} :</b> {include file="common/price.tpl" value=$wallet_transactions_details.debit_amount}
            </div>
            <br>
            <br>
            <div>
                <b>{__("last_wallet_price")} :</b> {include file="common/price.tpl" value=$wallet_transactions_details.remain_amount}
            </div>
            <br>
            <br>
            {if $wallet_transactions_details.debit_reason}
                <div>
                    <b>{__("refund_reason_details")} :</b> {$wallet_transactions_details.debit_reason}
                </div>
                <br>
                <br>
            {/if}
            {* {fn_print_r($wallet_transactions_details)}
            {if $wallet_transactions_details.extra_info}
                <div>
                    <b>{__("refund_reason_extra_info")} :</b>{$wallet_transactions_details.extra_info}
                </div>
                <br>
                <br>
            {/if} *}
            {if $wallet_transactions_details.source}
                <div>
                    <b>{__("refund_reason_source")} :</b> {__({$wallet_transactions_details.source})}
                </div>
                <br>
                <br>
            {/if}
            {if $wallet_transactions_details.order_id}
                <div>
                    <b>{__("refund_reason_order_id")} :</b> <a href="?dispatch=orders.details&order_id={$wallet_transactions_details.order_id}">&nbsp;#{$wallet_transactions_details.order_id}</a>
                </div>
                <br>
                <br>
            {/if}

            {if $wallet_extra_info}
                {if $wallet_extra_info.sender_email}
                <div>
                    <b>{__("sender")} :</b> {$wallet_extra_info.sender_email}
                </div>
                <br>
                <br>
                {/if}
                {if $wallet_extra_info.reciever_email}
                    <div>
                        <b>{__("reciever")} :</b> {$wallet_extra_info.reciever_email}
                    </div>
                    <br>
                    <br>
                    {/if}
            {/if}

            <div ><b>{__("transaction_at")} : 
                </b> {$wallet_transactions_details.timestamp|date_format:"`$settings.Appearance.date_format`, `$settings.Appearance.time_format`"}
            </div>
            <br>
            <br>
        </div>

        </div>
    </div>
</div>
{/capture}
{include file="common/mainbox.tpl" title=__("wallet_transaction") content=$smarty.capture.mainbox title_extra=$smarty.capture.title_extra tools=$smarty.capture.tools sidebar=$smarty.capture.sidebar adv_buttons=$smarty.capture.adv_buttons buttons=$smarty.capture.buttons}
