
      <form action="{"wallet_system.t_reward_transfer"|fn_url}" method="post" name="wallet_system_trafer_rewards">
            <b style="text-align: center;">{__("avaible_reward_points")}{$points}</b><br/><br/>
            {* <b style="text-align: center;">{__("enter_reward_points")}</b><br/><br/> *}
            <fieldset>
                <div class="control-group ">
                    <label class="control-label" for="elm_reward_points_commission">
                        {__("reward_points_commission_enter")}:{include file="common/tooltip.tpl" tooltip={__("reward_points_commission_enter_help")}}
                    </label>
                    <div class="controls" style="float: right;">
                        <input type="number"
                        min="0" oninput="this.value = Math.abs(this.value)"
                            id="elm_reward_points_commission"
                            name="wallet_system_data[reward_points_commission]"
                            value="{$wallet_system_data.reward_points_commission}"
                        >
                    </div>
                </div>
            </fieldset>
            <br/>
            <br/>
            <button style = "text-align: center;" class="mt-10 button button-primary font-bold text-lg px-6 pt-3 pb-3 rounded bg-black text-white" id="otpSubmit" style="background: #26a126;;">{__("transfer_reward")}</button>
            <br/>
            <br/>
      </form>
