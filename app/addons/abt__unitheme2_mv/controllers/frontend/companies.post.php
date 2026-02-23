<?php
/*******************************************************************************************
*   ___  _          ______                     _ _                _                        *
*  / _ \| |         | ___ \                   | (_)              | |              © 2026   *
* / /_\ | | _____  _| |_/ /_ __ __ _ _ __   __| |_ _ __   __ _   | |_ ___  __ _ _ __ ___   *
* |  _  | |/ _ \ \/ / ___ \ '__/ _` | '_ \ / _` | | '_ \ / _` |  | __/ _ \/ _` | '_ ` _ \  *
* | | | | |  __/>  <| |_/ / | | (_| | | | | (_| | | | | | (_| |  | ||  __/ (_| | | | | | | *
* \_| |_/_|\___/_/\_\____/|_|  \__,_|_| |_|\__,_|_|_| |_|\__, |  \___\___|\__,_|_| |_| |_| *
*                                                         __/ |                            *
*                                                        |___/                             *
* ---------------------------------------------------------------------------------------- *
* This is commercial software, only users who have purchased a valid license and accept    *
* to the terms of the License Agreement can install and use this program.                  *
* ---------------------------------------------------------------------------------------- *
* website: https://cs-cart.alexbranding.com                                                *
*   email: info@alexbranding.com                                                           *
*******************************************************************************************/
use Tygh\Enum\ObjectStatuses;
use Tygh\Registry;
if ($mode === 'home') {
if (fn_abt__ut2_mv_is_vendor_store_available()) {
$blocks = fn__abt__ut2_mv_get_company_microstore_homepage_blocks(null, ['status' => ObjectStatuses::ACTIVE]);
Tygh::$app['view']->assign('abt_blocks', $blocks);
}
} elseif ($mode == 'reviews') {
if (Registry::get('addons.discussion.status') !== 'A' || !isset($_REQUEST['company_id'])) {
return [CONTROLLER_STATUS_NO_PAGE];
}
$company_id = (int) $_REQUEST['company_id'];
$company_data = fn_get_company_data($company_id);
fn_add_breadcrumb(__('all_vendors'), 'companies.catalog');
fn_add_breadcrumb($company_data['company'], 'companies.view?company_id=' . $company_id);
fn_add_breadcrumb(__('discussion_title_company'));
Tygh::$app['view']->assign('company_data', $company_data);
}
