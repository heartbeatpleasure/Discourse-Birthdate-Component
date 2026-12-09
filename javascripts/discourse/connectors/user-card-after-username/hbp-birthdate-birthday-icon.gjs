import Component from "@glimmer/component";
export default class HbpBirthdateBirthdayIconConnector extends Component {
  get user() {
    return this.args.outletArgs?.user || null;
  }

  get age() {
    const value = this.user?.hbp_birthdate_age;
    return value === null || value === undefined || value === ""
      ? ""
      : String(value);
  }

  get userFieldsJson() {
    try {
      const value = this.user?.user_fields;
      if (value && typeof value === "object") {
        return JSON.stringify(value);
      }
    } catch (_) {}

    return "{}";
  }

  <template>
    {{#if this.user}}
      <span
        class="hbp-birthday-meta"
        hidden
        data-hbp-age={{this.age}}
        data-hbp-user-fields={{this.userFieldsJson}}
      ></span>
    {{/if}}
  </template>
}
