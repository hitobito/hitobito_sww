# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe Sww::Export::Tabular::People::PeopleAddress do
  let(:person) { people(:berner_wanderer) }
  let(:user) { person }
  let(:people_list) do
    Export::Tabular::People::PeopleAddress.new([person], Ability.new(user))
  end
  let(:attribute_labels) { people_list.attribute_labels }
  let(:row) { people_list.data_rows.first }

  before { person.update!(gender: "w") }

  def value_of(attr)
    row[people_list.attributes.index(attr)]
  end

  it "exports salutation and gender" do
    expect(attribute_labels[:sww_salutation]).to eq "Anrede"
    expect(value_of(:sww_salutation)).to eq "Frau"

    expect(attribute_labels[:gender]).to eq "Geschlecht"
    expect(value_of(:gender)).to eq "weiblich"
  end

  context "with french person" do
    before { person.update!(language: "fr") }

    it "exports salutation in the language of the person" do
      expect(value_of(:sww_salutation)).to eq "Madame"
    end
  end

  context "without show details permission" do
    let(:user) { people(:no_permissions) }

    it "does not export salutation and gender" do
      expect(value_of(:sww_salutation)).to eq "fehlende Berechtigung"
      expect(value_of(:gender)).to eq "fehlende Berechtigung"
    end
  end
end
