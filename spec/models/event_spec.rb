# frozen_string_literal: true

#  Copyright (c) 2012-2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe Event do
  subject(:event) { described_class.new }

  subject(:event_without_waiting_list) { described_class.new(waiting_list: false) }

  before do
    event.groups = [groups(:berner_gremium), groups(:zuercher_mitglieder)]
  end

  it "has automatic_assignment support" do
    expect(described_class).to be_attr_used(:automatic_assignment)
  end

  it "can have a waiting-list, generally" do
    expect(described_class.supports_applications).to be true
    expect(described_class).to be_attr_used(:waiting_list)
  end

  it "does have an activated waiting-list by default" do
    expect(event).to be_waiting_list_available
  end

  it "can deactivate the waiting-list" do
    expect(event_without_waiting_list).to_not be_waiting_list_available
  end

  it "returns layer group as event group names" do
    expect(event.group_names).to eq "Berner Wanderwege BWW, Zürcher Wanderwege"
  end

  describe "additional_notification_emails" do
    before do
      event.notify_contact_on_participations = true
    end

    it "strips emails and removes blank ones" do
      event.additional_notification_emails = [" a@example.com ", "", nil]

      expect(event.additional_notification_emails).to eq ["a@example.com"]
    end

    it "removes duplicated emails" do
      event.additional_notification_emails = ["a@example.com", " a@example.com", "b@example.com"]

      expect(event.additional_notification_emails).to eq ["a@example.com", "b@example.com"]
    end

    it "clears emails when contact notification is disabled" do
      event.notify_contact_on_participations = false
      event.additional_notification_emails = ["a@example.com"]

      event.validate

      expect(event.additional_notification_emails).to eq []
    end

    it "is invalid with more than five emails" do
      event.additional_notification_emails = [
        "1@example.com",
        "2@example.com",
        "4@example.com",
        "3@example.com",
        "5@example.com",
        "6@example.com"
      ]

      expect(event).to be_invalid
      expect(event.errors.full_messages).to include(
        "Zusätzliche E-Mail-Adressen für Benachrichtigungen " \
        "darf höchstens 5 E-Mail-Adressen enthalten"
      )
    end

    it "is invalid with invalid email", :with_truemail_validation do
      event.additional_notification_emails = ["a@example.com", "invalid"]

      expect(event).to be_invalid
      expect(event.errors.full_messages).to include(
        "Zusätzliche E-Mail-Adressen für Benachrichtigungen ist nicht gültig"
      )
    end
  end
end
