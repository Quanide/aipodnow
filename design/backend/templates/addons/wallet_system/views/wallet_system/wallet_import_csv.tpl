{assign var="c_url" value=fn_url($config.current_url)}
<form  action="{""|fn_url}" method="post" name="wallet_upload_csv_form" class="form-horizontal form-edit  cm-disable-empty-files" enctype="multipart/form-data" id="wallet_upload_csv_form">
                    <fieldset>
                        <div class="control-group">
                            {* <div class="controls"> *}
                                <label class="cm-required col-md-4 control-label" for="filebutton"><b>Select CSV File</b> : </label>
                                <div class="col-md-4">
                                    <input type="file" name="file" id="file" class="cm-required input-large" required = 'required'>
                                </div>
                            {* </div> *}
                        </div>
                    </fieldset>
                    <div class="control-group">
                        <div class="controls right" id="credit_but">
                            {include file="buttons/button.tpl" but_meta="dropdown-toggle" but_text="Import" but_role="submit-link" but_target_form="wallet_upload_csv_form" but_name="dispatch[wallet_system.import_transaction]" save=true}       
                        </div>
                    </div>
                </form>
                <div>
<p style="color: red;"><b>** Please use this Format(c = credit and d = debit)</b></p>
<style>

.test_data_table{
    border: 1px solid;
    tr{
        text-align: center;
        border: 1px solid;
    }
}

</style>
<table class="test_data_table">
  <tr>
    <th style="border: 1px solid;">amount</th>
    <th style="border: 1px solid;">reason</th>
    <th style="border: 1px solid;">customer</th>
    <th style="border: 1px solid;">type</th>
  </tr>
  <tr>
    <td style="border: 1px solid;">500</td>
    <td style="border: 1px solid;">test</td>
    <td style="border: 1px solid;">customer@example.com</td>
    <td style="border: 1px solid;">c</td>
  </tr>
  <tr>
    <td style="border: 1px solid;">500</td>
    <td style="border: 1px solid;">test</td>
    <td style="border: 1px solid;">customer@example.com</td>
    <td style="border: 1px solid;">d</td>
  </tr>
</table>




                </div>