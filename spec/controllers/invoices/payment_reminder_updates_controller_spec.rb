# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

require "spec_helper"

describe Invoices::PaymentReminderUpdatesController do
  let(:group) { groups(:berner_wanderwege) }
  let(:params) { {group_id: group.id} }
  let(:updater) { instance_double(Invoice::PaymentReminderUpdater) }

  before do
    sign_in(person)
    allow(Invoice::PaymentReminderUpdater).to receive(:new).and_return(updater)
  end

  context "with finance permission" do
    let(:person) do
      Fabricate(
        Group::Geschaeftsstelle::Rechnungswesen.sti_name.to_sym,
        group: groups(:berner_geschaeftsstelle)
      ).person
    end

    it "returns flash message with updated count" do
      allow(updater).to receive(:run).and_return(2)

      post :create, params: params

      expect(response).to redirect_to(group_invoices_path(group))
      expect(flash[:notice]).to eq("Mahnungstexte von 2 Rechnungen aktualisiert.")
    end

    it "returns flash message with info when no reminder was updated" do
      allow(updater).to receive(:run).and_return(0)

      post :create, params: params

      expect(flash[:notice]).to eq("Alle Mahnungstexte sind bereits aktuell.")
    end

    it "returns failure flash message if transaction failed" do
      allow(updater).to receive(:run).and_raise(ActiveRecord::RecordInvalid)

      post :create, params: params

      expect(flash[:alert]).to eq("Mahnungstexte konnten nicht aktualisiert werden.")
    end

    it "expects group_id" do
      expect do
        post :create, params: params.merge(group_id: "")
      end.to raise_error(ActionController::ParameterMissing)
    end
  end

  context "without finance permission" do
    let(:person) { people(:berner_wanderer) }

    it "is denied" do
      expect { post :create, params: }.to raise_error(CanCan::AccessDenied)
    end
  end
end
