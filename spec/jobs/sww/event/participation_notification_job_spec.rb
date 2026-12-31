# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe Event::ParticipationNotificationJob do
  let(:contact) { people(:zuercher_leiter) }
  let(:participation) { event_participations(:top_course_applicant) }
  let(:event) { participation.event }

  subject(:job) { described_class.new(participation) }

  before do
    event.update!(
      name: "Wanderleiterkurs",
      contact: contact,
      notify_contact_on_participations: true,
      additional_notification_emails: ["first@example.com", "second@example.com"]
    )
  end

  it "sends separate notification to contact and additional emails" do
    job.perform

    expect(ActionMailer::Base.deliveries.size).to eq 3
    expect(ActionMailer::Base.deliveries.map(&:to)).to eq [
      [contact.email],
      ["first@example.com"],
      ["second@example.com"]
    ]
  end

  it "send no notification if notify contact is false" do
    event.update!(notify_contact_on_participations: false)

    job.perform

    expect(ActionMailer::Base.deliveries).to be_empty
  end
end
