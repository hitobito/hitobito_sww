# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe Export::Tabular::People::TableDisplays do
  let(:person) { people(:berner_wanderer) }
  let(:user) { person }
  let(:table_display) { TableDisplay.new(person: user, table_model_class: "Person") }
  let(:people_list) do
    described_class.new(
      Person.where(id: person.id),
      Ability.new(user),
      table_display,
      groups(:berner_mitglieder)
    )
  end
  let(:row) { people_list.data_rows.first }

  before { person.update!(gender: "w") }

  def value_of(attr)
    row[people_list.attributes.index(attr)]
  end

  it "exports salutation and gender" do
    expect(value_of(:sww_salutation)).to eq "Frau"
    expect(value_of(:gender)).to eq "weiblich"
  end

  context "without show details permission" do
    let(:user) { people(:no_permissions) }

    it "does not export salutation and gender" do
      expect(value_of(:sww_salutation)).to eq "fehlende Berechtigung"
      expect(value_of(:gender)).to eq "fehlende Berechtigung"
    end
  end
end
