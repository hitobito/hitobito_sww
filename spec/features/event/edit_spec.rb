# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe "event edit page", js: true do
  let(:group) { groups(:schweizer_wanderwege) }
  let(:person) { people(:zuercher_leiter) }
  let(:event) { events(:top_course) }

  before do
    event.update_columns(contact_id: person.id)
    sign_in(person)
    visit edit_group_event_path(group, event)
  end

  it "shows additional notification emails on contact notification check" do
    expect(page).to have_no_text "Zusätzliche E-Mail-Adressen für Benachrichtigungen"

    check "event_notify_contact_on_participations"
    expect(page).to have_text "Zusätzliche E-Mail-Adressen für Benachrichtigungen"

    uncheck "event_notify_contact_on_participations"
    expect(page).to have_no_text "Zusätzliche E-Mail-Adressen für Benachrichtigungen"
  end
end
