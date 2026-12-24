# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe "invoices/_actions_show_sww.html.haml" do
  let(:group) { groups(:berner_wanderwege) }
  let(:invoice) { invoices(:invoice) }
  let(:dom) { Capybara::Node::Simple.new(render) }

  before do
    invoice.update_columns(state: "sent", due_at: 1.month.ago)
    invoice.payment_reminders.create!(level: 1, due_at: Time.zone.today)

    allow(view).to receive(:entry).and_return(invoice)
    allow(view).to receive(:can?).with(:update, invoice).and_return(true)
  end

  it "renders update payment reminders button" do
    expect(dom).to have_link("Mahnungstexte aktualisieren")
  end

  it "does not render without update permission" do
    allow(view).to receive(:can?).with(:update, invoice).and_return(false)

    expect(dom).not_to have_link("Mahnungstexte aktualisieren")
  end

  it "does not render if no payment reminders exist" do
    invoice.payment_reminders.delete_all

    expect(dom).not_to have_link("Mahnungstexte aktualisieren")
  end
end
