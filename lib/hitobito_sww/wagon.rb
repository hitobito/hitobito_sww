# frozen_string_literal: true

#  Copyright (c) 2012-2026, Schweizer Wanderwege. This file is part of
#  hitobito_sww and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sww.

module HitobitoSww
  class Wagon < Rails::Engine
    include Wagons::Wagon

    # Set the required application version.
    app_requirement ">= 0"

    # Add a load path for this specific wagon
    config.autoload_paths += %W[
      #{config.root}/app/abilities
      #{config.root}/app/domain
      #{config.root}/app/jobs
    ]

    config.to_prepare do # rubocop:disable Metrics/BlockLength
      JobManager.wagon_jobs += [
        Export::DroptoursExportScheduleJob
      ]

      HitobitoLogEntry.categories |= %w[droptours]

      Contactable::Address.prepend Sww::Contactable::Address

      InvoiceConfig.prepend Sww::InvoiceConfig

      Event.include Sww::Event
      EventAbility.include Sww::EventAbility
      Event::ParticipationAbility.include Sww::Event::ParticipationAbility
      Event::InvitationAbility.include Sww::Event::InvitationAbility
      Group.include Sww::Group
      Person.include Sww::Person

      Wizards::Steps::NewUserForm.prepend Sww::Wizards::Steps::NewUserForm

      PersonResource.include Sww::PersonResource

      SearchStrategies::PersonSearch.prepend Sww::SearchStrategies::PersonSearch

      Export::Pdf::AddressRenderers.include Sww::Export::Pdf::AddressRenderers
      Export::Pdf::Invoice.prepend Sww::Export::Pdf::Invoice
      Export::Pdf::Invoice::Header::HEADER_MARGIN = 0
      Export::Pdf::Invoice::ReceiverAddress.prepend Sww::Export::Pdf::Invoice::ReceiverAddress
      Export::Pdf::Invoice::Header.prepend Sww::Export::Pdf::Invoice::Header
      Export::Pdf::Invoice::InvoiceInformation.prepend Sww::Export::Pdf::Invoice::InvoiceInformation
      Export::Pdf::Invoice::Articles.prepend Sww::Export::Pdf::Invoice::Articles
      Export::Pdf::Invoice::PaymentSlipQr.include Sww::Export::Pdf::Invoice::PaymentSlipQr
      Export::Tabular::Invoices::EvaluationList.include(
        Sww::Export::Tabular::Invoices::EvaluationList
      )

      Export::Tabular::People::PeopleAddress.prepend Sww::Export::Tabular::People::PeopleAddress
      Export::Tabular::People::PeopleFull.prepend Sww::Export::Tabular::People::PeopleFull
      Export::Tabular::People::PersonRow.prepend Sww::Export::Tabular::People::PersonRow
      Export::Tabular::People::PersonRow.required_permissions
        .merge!(gender: :show_details, sww_salutation: :show_details)
      Export::Pdf::Messages::Letter.prepend Sww::Export::Pdf::Messages::Letter
      Export::Pdf::Messages::Letter::Header.prepend Sww::Export::Pdf::Messages::Letter::Header

      Export::Pdf::Participation::Runner.prepend Sww::Export::Pdf::Participation::Runner

      Dropdown::PeopleExport.prepend Sww::Dropdown::PeopleExport
      Export::EventParticipationsExportJob.prepend Sww::Export::EventParticipationsExportJob

      PaperTrail::VersionAuthorPresenter.prepend Sww::PaperTrail::VersionAuthorPresenter
      GroupDecorator.prepend Sww::GroupDecorator
      PersonDecorator.prepend Sww::PersonDecorator

      LayoutHelper.include Sww::LayoutHelper
      TagListsHelper.include Sww::TagListsHelper
      StandardFormBuilder.include Sww::StandardFormBuilder

      Invoices::EvaluationsController.prepend Sww::Invoices::EvaluationsController

      JsonApiController.include Sww::JsonApiController

      Event::ParticipationsController.prepend Sww::Event::ParticipationsController

      PersonResource.include Sww::PersonResource
      Oauth::ProfilesController.prepend Sww::Oauth::ProfilesController
      GroupsController.permitted_attrs += [:event_sender]
      PeopleController.prepend Sww::PeopleController
      InvoicesController.permitted_attrs += [:membership_card, :membership_expires_on]
      InvoicesController.sort_mappings.merge!(household_key: "people.household_key")
      InvoiceConfigsController.permitted_attrs +=
        [:separators, :use_header, :header, :logo_on_every_page]

      Event::ParticipationMailer.prepend Sww::Event::ParticipationMailer
      Event::RegisterMailer.prepend Sww::Event::RegisterMailer

      # Since permitted_attrs are an array, it's really hard to expand nested attrs
      attrs_hash = InvoiceRunsController.permitted_attrs.find do |attr|
        attr.is_a?(Hash) && attr.keys.include?(:invoice)
      end
      attrs_hash.merge!(invoice: attrs_hash[:invoice] + [:membership_card, :membership_expires_on])

      MailingListAbility.include Sww::MailingListAbility
      VariousAbility.prepend Sww::VariousAbility

      MailingLists::MessagesController::PERMITTED_LETTER_ATTRS
        .push(:membership_card, :membership_expires_on)
      MailingLists::MessagesController::PERMITTED_INVOICE_LETTER_ATTRS
        .push(:membership_card, :membership_expires_on)
      Role::Permissions << :support

      TableDisplay.register_column(Person, TableDisplays::PublicColumn, [:household_key])

      Sheet::Person.prepend Sww::Sheet::Person

      ::Group::Statistics::Registry.statistics.delete(::Group::Statistics::Demographic)
      ::Group::Statistics::Registry.register(
        Sww::Group::Statistics::People,
        Sww::Group::Statistics::EventParticipation,
        Sww::Group::Statistics::Memberships
      )
    end

    initializer "sww.add_settings" do |_app|
      Settings.add_source!(File.join(paths["config"].existent, "settings.yml"))
      Settings.reload!
    end

    private

    def seed_fixtures
      fixtures = root.join("db", "seeds")
      ENV["NO_ENV"] ? [fixtures] : [fixtures, File.join(fixtures, Rails.env)]
    end
  end
end
