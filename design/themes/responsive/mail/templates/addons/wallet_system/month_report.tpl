{include file="common/letter_header.tpl"}
</br>


{__("dear")} {$name},<br /><br />
</br>
</br>

<div style="overflow-x: auto;">
<table border="1px solid #0a192f" style="border-collapse: collapse;width: 100%; color:#313131;" class="table table-striped table-dark">
  <thead>
    <tr style="background-color:#1c6ea6;color:#e3fdff;font-family: inherit;">
      <th style="text-align: left;padding: 8px;" scope="col">Debit/Credit Id</th>
      <th style="text-align: left;padding: 8px;" scope="col">Wallet Id</th>
      <th style="text-align: left;padding: 8px;" scope="col">Debit/Credit Amount</th>
      <th style="text-align: left;padding: 8px;" scope="col">Remaining Amount</th>
      <th style="text-align: left;padding: 8px;" scope="col">Order Id</th>
      <th style="text-align: left;padding: 8px;" scope="col">Reason</th>
      <th style="text-align: left;padding: 8px;" scope="col">Source</th>
      <th style="text-align: left;padding: 8px;" scope="col">Time</th>
    </tr>
  </thead>
  <tbody>
  {foreach $data as $item=>$key}
    {$rnd = $item%2}
    {if $rnd}
      <tr>
    {else}
      <tr style="background-color: #e1e1e1;">
    {/if}
    {if $key.credit_id}
      <td style="text-align: left;padding: 8px;">{$key.credit_id}</td>
    {else}
      <td style="text-align: left;padding: 8px;">{$key.debit_id}</td>
    {/if}
    <td style="text-align: left;padding: 8px;">{$key.wallet_id}</td>
    {if $key.credit_id}
    <td style="text-align: left;padding: 8px;">{include file="common/price.tpl" value=$key.credit_amount}</td>
    {else}
    <td style="text-align: left;padding: 8px;">-{include file="common/price.tpl" value=$key.debit_amount}</td>
    {/if}
    {if $key.credit_id}
    <td style="text-align: left;padding: 8px;">{$key.total_amount}</td>
    {else}
    <td style="text-align: left;padding: 8px;">{$key.remain_amount}</td>
    {/if}
    {if $key.credit_id}
    <td style="text-align: left;padding: 8px;">--</td>
    {else}
    <td style="text-align: left;padding: 8px;">{$key.order_id}</td>
    {/if}
    {if $key.credit_id}
    <td style="text-align: left;padding: 8px;">{$key.refund_reason}</td>
    {else}
    <td style="text-align: left;padding: 8px;">{$key.debit_reason}</td>
    {/if}
    <td style="text-align: left;padding: 8px;">{if $key.source}{$key.source}{else}--{/if}</td>
    <td style="text-align: left;padding: 8px;">{date('m/d/y', $key.timestamp)}</td>
    </tr>
  {/foreach}



<tr style="background-color: #e1e1e1;">
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;">{"Total Credit"}</td>
  <td style="text-align: left;padding: 8px;">{"="}</td>
  <td style="text-align: left;padding: 8px;">{$credit}</td>
</tr>
<tr>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;">{"Total Debit"}</td>
  <td style="text-align: left;padding: 8px;">{"="}</td>
  <td style="text-align: left;padding: 8px;">{$debit}</td>
</tr>
  <tr style="background-color: #e1e1e1;">
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;"></td>
  <td style="text-align: left;padding: 8px;">{"Total"}</td>
  <td style="text-align: left;padding: 8px;">{"="}</td>
  <td style="text-align: left;padding: 8px;">{$total}</td>
</tr>


  </tbody>
</table>
</div>
</br>
</br>
</br>
</br>



{include file="common/letter_footer.tpl"}