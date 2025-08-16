# frozen_string_literal: true
# name: discourse-tencent-sms-login
# about: Phone number login via Tencent Cloud SMS, with WooCommerce SSO and WeChat openid binding
# version: 0.2.1
# authors: GleeBuild + ChatGPT

enabled_site_setting :tencent_sms_enabled

after_initialize do
  module ::TencentSmsLogin
    PLUGIN_NAME = "discourse-tencent-sms-login"
  end

  Discourse::Application.routes.append do
    # frontend routes already exist in pro build; keep minimal here
    get  "/admin/plugins/tencent-sms" => "admin/plugins#index", :constraints => StaffConstraint.new

    # simple redirect to the site settings page filtered by our keys
    get "/admin/plugins/tencent-sms/settings" => "tencent_sms_admin#settings_redirect", :constraints => StaffConstraint.new
  end

  class ::TencentSmsAdminController < ::Admin::AdminController
    def settings_redirect
      # jump to Site Settings filtered by 'tencent_sms'
      redirect_to "/admin/site_settings/category/plugins?filter=tencent_sms"
    end
  end
end
