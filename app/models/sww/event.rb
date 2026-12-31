# frozen_string_literal: true

#  Copyright (c) 2012-2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

module Sww::Event
  extend ActiveSupport::Concern

  MAX_ADDITIONAL_NOTIFICATION_EMAILS = 5

  included do
    self.used_attributes += [:automatic_assignment, :waiting_list]
    self.supports_applications = true
    self.profile_only_contact_attrs -= [:birthday]

    serialize :additional_notification_emails, type: Array, coder: NilArrayCoder
    normalizes :additional_notification_emails, with: ->(emails) {
      emails.map { |email| email.to_s.strip }.compact_blank.uniq
    }

    before_validation :clear_additional_notification_emails,
      unless: :notify_contact_on_participations?

    validates :additional_notification_emails, length: {
      maximum: MAX_ADDITIONAL_NOTIFICATION_EMAILS,
      too_long: :too_many_emails
    }
    validate :assert_valid_additional_notification_emails

    def group_names
      groups.map(&:layer_group).join(", ")
    end
  end

  private

  def clear_additional_notification_emails
    self.additional_notification_emails = []
  end

  def assert_valid_additional_notification_emails
    unless additional_notification_emails.all? { Truemail.valid?(_1) }
      errors.add(:additional_notification_emails, :invalid)
    end
  end
end
