require "test_helper"

# MailsController のテスト。元の spec/controllers/mails_controller_spec.rb を minitest に移したもの。
class MailsControllerTest < ActionDispatch::IntegrationTest
  # 一覧画面が表示されることを確かめる。
  #
  # 戻り値:: なし
  test "GET /mails/index は成功する" do
    get mails_index_url

    assert_response :success
    assert_select "h1", "Mails#index"
  end

  # 送信画面が表示されることを確かめる (元のアプリではアクション名が send で動かなかった)。
  #
  # 戻り値:: なし
  test "GET /mails/send は成功する" do
    get mails_send_url

    assert_response :success
    assert_equal "/mails/send", mails_send_path
    assert_select "h1", "Mails#send"
  end
end
