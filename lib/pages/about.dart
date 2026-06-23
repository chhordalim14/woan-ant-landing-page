import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/theme.dart';

@client
class About extends StatelessComponent {
  const About({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'about-page', [
      div(classes: 'about-header', [
        span(classes: 'section-label', [.text('Resources')]),
        h1(classes: 'section-title', [.text('About & Community')]),
        p(classes: 'section-sub', [
          .text('Everything you need to get started, get unstuck, and contribute back.'),
        ]),
      ]),
      div(classes: 'about-grid', [
        _card(
          emoji: '📖',
          title: 'Documentation',
          desc: "Jaspr's official documentation provides all the information you need to get started.",
          href: 'https://docs.jaspr.site',
          linkLabel: 'Read the docs →',
        ),
        _card(
          emoji: '💬',
          title: 'Community',
          desc: 'Got stuck? Ask your question on the official Discord server — friendly and very active.',
          href: 'https://discord.gg/XGXrGEk4c6',
          linkLabel: 'Join Discord →',
        ),
        _card(
          emoji: '📦',
          title: 'Ecosystem',
          desc: 'Find official packages like jaspr_router, jaspr_tailwind, and jaspr_riverpod on pub.dev.',
          href: 'https://pub.dev/packages?q=topic%3Ajaspr',
          linkLabel: 'Browse packages →',
        ),
        _card(
          emoji: '💙',
          title: 'Support Jaspr',
          desc: 'If you like Jaspr, star the project on GitHub and share it with your friends.',
          href: 'https://github.com/schultek/jaspr',
          linkLabel: 'Star on GitHub →',
        ),
      ]),
    ]);
  }

  static Component _card({
    required String emoji,
    required String title,
    required String desc,
    required String href,
    required String linkLabel,
  }) {
    return div(classes: 'about-card', [
      div(classes: 'about-card-icon', [.text(emoji)]),
      div(classes: 'about-card-body', [
        h3(classes: 'about-card-title', [.text(title)]),
        p(classes: 'about-card-desc', [.text(desc)]),
        a(href: href, classes: 'about-card-link', [.text(linkLabel)]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.about-page').styles(
      maxWidth: 900.px,
      margin: .symmetric(horizontal: Unit.auto),
      padding: .symmetric(vertical: 4.rem, horizontal: 1.5.rem),
    ),
    css('.about-header').styles(
      textAlign: .center,
      raw: {'margin-bottom': '3rem'},
    ),
    css('.about-grid').styles(
      display: .grid,
      raw: {'grid-template-columns': 'repeat(auto-fit, minmax(380px, 1fr))', 'gap': '1.25rem'},
    ),
    css('.about-card').styles(
      display: .flex,
      alignItems: .start,
      padding: .all(1.75.rem),
      border: Border.all(color: borderMutedColor, width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(16.px)),
      backgroundColor: cardColor,
      transition: const Transition('all', duration: Duration(milliseconds: 250)),
      raw: {'gap': '1.25rem', 'backdrop-filter': 'blur(8px)'},
    ),
    css('.about-card:hover').styles(
      border: Border.all(color: const Color('rgba(253, 15, 40, 0.25)'), width: 1.px, style: BorderStyle.solid),
      backgroundColor: const Color('rgba(253, 15, 40, 0.04)'),
      transform: Transform.translate(y: (-3).px),
    ),
    css('.about-card-icon').styles(
      fontSize: 2.rem,
      lineHeight: 1.em,
      raw: {'flex-shrink': '0', 'margin-top': '2px'},
    ),
    css('.about-card-body').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '0.5rem'},
    ),
    css('.about-card-title').styles(color: textColor, fontSize: 1.05.rem, fontWeight: .w700),
    css('.about-card-desc').styles(color: mutedColor, fontSize: 0.875.rem, lineHeight: 1.65.em),
    css('.about-card-link').styles(
      transition: const Transition('opacity', duration: Duration(milliseconds: 200)),
      color: primaryColor,
      fontSize: 0.85.rem,
      fontWeight: .w600,
      raw: {'margin-top': '0.25rem'},
    ),
    css('.about-card-link:hover').styles(raw: {'opacity': '0.75'}),
  ];
}
