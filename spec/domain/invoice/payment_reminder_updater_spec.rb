# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe Invoice::PaymentReminderUpdater do
  let(:group) { groups(:berner_wanderwege) }
  let(:recipient) { people(:berner_wanderer) }
  let(:invoice_1) do
    Fabricate(
      :invoice,
      group:,
      recipient:,
      state: "sent",
      sent_at: 2.months.ago,
      due_at: 1.month.ago,
      invoice_items_attributes: [{name: "Beitrag", unit_cost: 10, count: 1}]
    )
  end

  let(:invoice_2) do
    Fabricate(
      :invoice,
      group:,
      recipient:,
      state: "sent",
      sent_at: 2.months.ago,
      due_at: 1.month.ago,
      invoice_items_attributes: [{name: "Beitrag", unit_cost: 10, count: 1}]
    )
  end

  before do
    invoice_configs(:berner_wanderwege).payment_reminder_configs.create!([
      {
        level: 1,
        due_days: 30,
        title: "Zahlungserinnerung",
        text: "Bitte bezahlen",
        title_fr: "Rappel de paiement",
        text_fr: "Veuillez payer"
      },
      {
        level: 2,
        due_days: 14,
        title: "Zweite Mahnung",
        text: "Jetzt bezahlen"
      }
    ])
  end

  def create_reminder(invoice, level:, title: "This title is super old", text: "Fully out of date")
    invoice.payment_reminders.create!(level:, title:, text:, due_at: invoice.due_at + 1.day)
  end

  describe "#run" do
    it "updates title and text of all outdated payment reminders" do
      create_reminder(invoice_1, level: 1)
      create_reminder(invoice_1, level: 2)

      expect do
        described_class.new([invoice_1]).run
      end.to make(7).db_queries

      expect(invoice_1.payment_reminders.first.title).to eq "Zahlungserinnerung"
      expect(invoice_1.payment_reminders.first.text).to eq "Bitte bezahlen"
      expect(invoice_1.payment_reminders.second.title).to eq "Zweite Mahnung"
      expect(invoice_1.payment_reminders.second.text).to eq "Jetzt bezahlen"
    end

    it "uses the language of the recipient" do
      recipient.update_columns(language: "fr")
      reminder = create_reminder(invoice_1, level: 1)

      described_class.new([invoice_1]).run

      expect(reminder.reload.title).to eq "Rappel de paiement"
      expect(reminder.reload.text).to eq "Veuillez payer"
    end

    it "returns the number of updated invoices" do
      create_reminder(invoice_1, level: 1)
      create_reminder(invoice_2, level: 1, title: "Zahlungserinnerung", text: "Bitte bezahlen")

      expect(described_class.new([invoice_1, invoice_2]).run).to eq 1
    end

    it "does not update any payment reminder if one is invalid" do
      reminder_1 = create_reminder(invoice_1, level: 1)
      reminder_2 = create_reminder(invoice_1, level: 2)
      validations = 0
      allow_any_instance_of(PaymentReminder).to receive(:valid?) { (validations += 1) == 1 }

      expect do
        described_class.new([invoice_1]).run
      end.to raise_error(ActiveRecord::RecordInvalid)

      expect(validations).to eq 2
      expect(reminder_1.reload.title).to eq "This title is super old"
      expect(reminder_2.reload.title).to eq "This title is super old"
    end
  end
end
