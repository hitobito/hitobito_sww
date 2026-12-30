# frozen_string_literal: true

#  Copyright (c) 2012-2025, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

Rails.application.routes.draw do
  extend LanguageRouteScope

  language_scope do
    # Define wagon routes here

    resources :groups, only: [] do
      resources :people, only: [] do
        resource :split, only: [:new, :create], module: :people do
          collection do
            get :role_types
          end
        end
      end
      resource :payment_reminder_update, only: [:create], module: :invoices
    end
  end
end
