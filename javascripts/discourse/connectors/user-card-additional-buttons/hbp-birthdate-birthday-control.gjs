import Component from "@glimmer/component";
import I18n from "I18n";

function t(key, fallback = "") {
  const candidates = [];

  try {
    if (typeof themePrefix === "function") {
      candidates.push(themePrefix(key));
    }
  } catch (_) {}

  candidates.push(`js.${key}`);
  candidates.push(key);

  for (const k of candidates) {
    try {
      const v = I18n.t(k);
      if (v && !String(v).startsWith("[")) {
        return v;
      }
    } catch (_) {}
  }

  return fallback;
}

export default class HbpBirthdateBirthdayControl extends Component {
  get birthdayTitle() {
    return t("hbp_birthdate.birthday_today_title", "Happy birthday!");
  }

  get isBirthdayToday() {
    return Boolean(this.args.outletArgs?.user?.hbp_birthdate_birthday_today);
  }

  <template>
    {{#if this.isBirthdayToday}}
      <li class="hbp-birthday-control">
        <span
          class="hbp-birthday-icon"
          role="img"
          aria-label={{this.birthdayTitle}}
          title={{this.birthdayTitle}}
        >
          🎂
        </span>
      </li>
    {{/if}}
  </template>
}
