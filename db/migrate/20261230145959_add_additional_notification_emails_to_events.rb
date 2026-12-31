# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww

class AddAdditionalNotificationEmailsToEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :additional_notification_emails, :text
  end
end
