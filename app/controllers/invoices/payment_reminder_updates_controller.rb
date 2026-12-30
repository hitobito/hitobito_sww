# frozen_string_literal: true

#  Copyright (c) 2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

class Invoices::PaymentReminderUpdatesController < ApplicationController
  def create
    authorize!(:update, group.issued_invoices.build)

    updated_invoices_count = Invoice::PaymentReminderUpdater.new(invoices).run
    redirect_back_or_to group_invoices_path(group),
      notice: t(".success", count: updated_invoices_count)
  rescue ActiveRecord::RecordInvalid
    redirect_back_or_to group_invoices_path(group), alert: t(".failure")
  end

  private

  def invoices
    @invoices ||= Invoice::Filter.new(params).apply_or_none(group.issued_invoices)
  end

  def group = @group ||= Group.find(params.expect(:group_id))
end
