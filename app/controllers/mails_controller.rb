# メールの画面を表示するコントローラ。
class MailsController < ApplicationController
  # GET /mails/index
  # メールの一覧画面を表示する。
  #
  # 戻り値:: なし
  def index
  end

  # GET /mails/send
  # メールの送信画面を表示する。
  # アクション名を send にすると Object#send を上書きして Rails が動かなくなるので、send_mail にしている。
  #
  # 戻り値:: なし
  def send_mail
  end
end
