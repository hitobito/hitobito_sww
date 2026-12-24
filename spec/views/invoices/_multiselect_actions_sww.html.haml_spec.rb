# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe "invoices/_multiselect_actions_sww.html.haml" do
  let(:group) { groups(:berner_wanderwege) }
  let(:dom) { Capybara::Node::Simple.new(render) }

  before do
    allow(view).to receive(:group).and_return(group)
    allow(view).to receive(:invoice_run).and_return(nil)
    allow(view).to receive(:can?).with(:update, kind_of(Invoice)).and_return(true)
  end

  it "renders update payment reminders button" do
    expect(dom).to have_link("Mahnungstexte aktualisieren")
  end

  it "does not render without update permission" do
    allow(view).to receive(:can?).with(:update, kind_of(Invoice)).and_return(false)

    expect(dom).not_to have_link("Mahnungstexte aktualisieren")
  end
end
