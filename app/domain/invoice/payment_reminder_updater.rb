# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

class Invoice::PaymentReminderUpdater
  attr_reader :invoices

  def initialize(invoices)
    @invoices = invoices
  end

  def run
    Invoice.transaction do
      reminders.each { |reminder| update(reminder) }
    end
    reminders.select(&:saved_changes?).map(&:invoice_id).uniq.size
  end

  private

  def update(reminder)
    config = configs[reminder.config_id]
    LocaleSetter.with_locale(person: reminder.invoice.recipient) do
      reminder.update!(title: config.title, text: config.text)
    end
  end

  def reminders
    @reminders ||= PaymentReminder
      .joins(invoice: {group: {layer_group: {invoice_config: :payment_reminder_configs}}})
      .where(invoice: invoices)
      .where("payment_reminder_configs.level = payment_reminders.level")
      .select("payment_reminders.*, payment_reminder_configs.id AS config_id")
      .preload(invoice: :recipient)
      .to_a
  end

  def configs
    @configs ||= PaymentReminderConfig
      .includes(:translations)
      .where(id: reminders.map(&:config_id))
      .index_by(&:id)
  end
end
