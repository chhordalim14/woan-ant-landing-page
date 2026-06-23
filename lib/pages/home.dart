import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/theme.dart';

@client
class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'home-page', [
      // ── Hero ──────────────────────────────────────────────
      section(classes: 'hero', [
        div(classes: 'hero-inner', [
          span(classes: 'section-label', [.text('Cambodia\'s Premier Digital Platform')]),
          h1(classes: 'hero-title', [
            .text('From dawn till dusk, '),
            span(classes: 'hero-highlight', [.text('entertainment covered.')]),
          ]),
          p(classes: 'hero-sub', [
            .text(
              'News, movies, books, podcasts — everything you love, '
              'all in one beautifully crafted app.',
            ),
          ]),
          div(classes: 'hero-actions', [
            a(
              href: 'https://apps.apple.com/kh/app/sabayone/id6470272088',
              classes: 'app-btn',
              [
                i(classes: 'icon-apple', []),
                div(classes: 'app-btn-text', [
                  span(classes: 'app-btn-sub', [.text('Download on the')]),
                  span(classes: 'app-btn-title', [.text('App Store')]),
                ]),
              ],
            ),
            a(
              href: 'https://play.google.com/store/apps/details?id=kh.com.sabay.sabayone',
              classes: 'app-btn',
              [
                i(classes: 'icon-play', []),
                div(classes: 'app-btn-text', [
                  span(classes: 'app-btn-sub', [.text('GET IT ON')]),
                  span(classes: 'app-btn-title', [.text('Google Play')]),
                ]),
              ],
            ),
          ]),
        ]),

        // Stat cards
        div(classes: 'hero-cards', [
          div(classes: 'stat-card', [
            span(classes: 'stat-number', [.text('iOS & Android')]),
            span(classes: 'stat-label', [.text('Available On')]),
          ]),
          div(classes: 'stat-card featured', [
            span(classes: 'stat-number', [.text('7.3K+')]),
            span(classes: 'stat-label', [.text('User Reviews')]),
          ]),
          div(classes: 'stat-card', [
            span(classes: 'stat-number', [.text('Free')]),
            span(classes: 'stat-label', [.text('To Get Started')]),
          ]),
        ]),
      ]),

      // ── What is SabayOne ──────────────────────────────────
      section(classes: 'what-section', [
        div(classes: 'what-inner', [
          div(classes: 'what-text', [
            span(classes: 'section-label', [.text('What is SabayOne?')]),
            h2(classes: 'what-title', [.text('One App, Limitless Possibilities')]),
            p(classes: 'what-desc', [
              .text(
                'SabayOne is a digital content platform developed wholly by Sabay Digital Plus, '
                'Cambodia\'s premier digital content publisher. With a host of lifestyle-related '
                'content, SabayOne will keep you updated on the latest sports scores, entertainment '
                'news, tech reviews, and more.',
              ),
            ]),
            p(classes: 'what-desc', [
              .text(
                'With the SabayOne app, you can also binge-watch movies and TV shows, dive into '
                'a wide range of regional podcasts and audiobooks, and access top-tier Khmer '
                'literature right at your fingertips.',
              ),
            ]),
          ]),
          div(classes: 'what-badges', [
            _whatBadge('🏆', 'Sabay Digital Plus', 'Cambodia\'s #1 digital publisher'),
            _whatBadge('🌏', 'Khmer & Regional', 'Content made for you'),
            _whatBadge('📱', 'One App', 'All your entertainment'),
          ]),
        ]),
      ]),

      // ── Features ──────────────────────────────────────────
      section(classes: 'features', [
        span(classes: 'section-label', [.text('Unleash your world')]),
        h2(classes: 'section-title', [.text('Everything in one place')]),
        p(classes: 'section-sub', [
          .text('Your daily dose of news, entertainment, and culture — all in a single app.'),
        ]),
        div(classes: 'features-grid', [
          _featureCard(
            icon: '📰',
            title: 'News & Entertainment',
            desc:
                'All Sabay\'s content from daily news, to entertainment news, to tech & auto reviews and much, much more.',
          ),
          _featureCard(
            icon: '🎬',
            title: 'Movies & TV',
            desc:
                'Watch local and regional movies on the go. Binge your favourite shows right from your phone, anytime.',
          ),
          _featureCard(
            icon: '📚',
            title: 'Books & Literature',
            desc:
                'A large collection of Khmer literature for bibliophiles. Explore audiobooks and eBooks in one place.',
          ),
          _featureCard(
            icon: '🎙️',
            title: 'Podcasts',
            desc: 'Dive into a wide range of regional podcasts covering topics you care about, on demand.',
          ),
          _featureCard(
            icon: '📥',
            title: 'Offline Access',
            desc:
                'Download select video content for offline viewing. Entertainment wherever you are, with or without Wi-Fi.',
          ),
          _featureCard(
            icon: '🔒',
            title: 'Secure & Private',
            desc: 'Your data and payments are protected. Multiple payment methods supported for users within Cambodia.',
          ),
        ]),
      ]),

      // ── Be a Part ─────────────────────────────────────────
      section(classes: 'partner-section', [
        div(classes: 'partner-inner', [
          div(classes: 'partner-badge', [.text('🤝')]),
          h2(classes: 'partner-title', [.text('Be a Part of SabayOne!')]),
          p(classes: 'partner-desc', [
            .text(
              'Are you a creator? Do you make films, write books, or produce podcasts? '
              'We\'re giving you a chance to feature your content on our app and monetize it.',
            ),
          ]),
          div(classes: 'partner-contact', [
            a(
              href: 'mailto:clientsupport@sabay.com',
              classes: 'partner-link',
              [.text('clientsupport@sabay.com')],
            ),
            span(classes: 'partner-sep', [.text('·')]),
            a(href: 'tel:+85581777207', classes: 'partner-link', [.text('081 777 207')]),
          ]),
        ]),
      ]),

      // ── FAQ ───────────────────────────────────────────────
      section(classes: 'faq-section', [
        span(classes: 'section-label', [.text('Got questions?')]),
        h2(classes: 'section-title', [.text('Frequently Asked Questions')]),
        div(classes: 'faq-grid', [
          _faqItem(
            'What is SabayOne?',
            'SabayOne is a digital content platform by Sabay Digital Plus featuring news, movies, podcasts, eBooks, audiobooks, and more — all in one app.',
          ),
          _faqItem(
            'Where can I download SabayOne?',
            'SabayOne is available for free download on both iOS (App Store) and Android (Google Play).',
          ),
          _faqItem(
            'Is SabayOne free to use?',
            'Most content on SabayOne is free. Some premium content is available for purchase within the app.',
          ),
          _faqItem(
            'Can I use SabayOne offline?',
            'Yes! SabayOne supports downloading select video content for offline viewing. Some content does require an internet connection.',
          ),
          _faqItem(
            'Can I use SabayOne outside Cambodia?',
            'Yes, you can download and use SabayOne globally. Some content (like movies) may be geo-restricted due to licensing.',
          ),
          _faqItem(
            'Can I monetize my content on SabayOne?',
            'Absolutely. If you\'re a creator, reach out to us at clientsupport@sabay.com or call 081 777 207 to get started.',
          ),
        ]),
      ]),

      // ── Download CTA ──────────────────────────────────────
      section(classes: 'cta-section', [
        div(classes: 'cta-inner', [
          h2(classes: 'cta-title', [.text('Still want to explore more?')]),
          p(classes: 'cta-sub', [.text('Download SabayOne now and unlock your world of content.')]),
          div(classes: 'cta-actions', [
            a(
              href: 'https://apps.apple.com/kh/app/sabayone/id6470272088',
              classes: 'app-btn app-btn-large',
              [
                i(classes: 'icon-apple', []),
                div(classes: 'app-btn-text', [
                  span(classes: 'app-btn-sub', [.text('Download on the')]),
                  span(classes: 'app-btn-title', [.text('App Store')]),
                ]),
              ],
            ),
            a(
              href: 'https://play.google.com/store/apps/details?id=kh.com.sabay.sabayone',
              classes: 'app-btn app-btn-large',
              [
                i(classes: 'icon-play', []),
                div(classes: 'app-btn-text', [
                  span(classes: 'app-btn-sub', [.text('GET IT ON')]),
                  span(classes: 'app-btn-title', [.text('Google Play')]),
                ]),
              ],
            ),
          ]),
        ]),
      ]),
    ]);
  }

  // ── Helpers ────────────────────────────────────────────────

  static Component _whatBadge(String icon, String title, String sub) {
    return div(classes: 'what-badge', [
      span(classes: 'what-badge-icon', [.text(icon)]),
      div(classes: 'what-badge-text', [
        span(classes: 'what-badge-title', [.text(title)]),
        span(classes: 'what-badge-sub', [.text(sub)]),
      ]),
    ]);
  }

  static Component _featureCard({
    required String icon,
    required String title,
    required String desc,
  }) {
    return div(classes: 'feature-card', [
      div(classes: 'feature-icon', [.text(icon)]),
      h3(classes: 'feature-title', [.text(title)]),
      p(classes: 'feature-desc', [.text(desc)]),
    ]);
  }

  static Component _faqItem(String question, String answer) {
    return div(classes: 'faq-item', [
      h3(classes: 'faq-q', [.text(question)]),
      p(classes: 'faq-a', [.text(answer)]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.home-page').styles(display: .flex, flexDirection: .column),

    // ── Hero ──────────────────────────────────────────────────
    css('.hero').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .center,
      padding: .symmetric(vertical: 5.rem, horizontal: 1.5.rem),
      textAlign: .center,
      raw: {'gap': '3rem'},
    ),
    css('.hero-inner').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .center,
      raw: {'gap': '1.25rem', 'max-width': '640px'},
    ),
    css('.hero-title').styles(
      color: textColor,
      fontSize: 3.2.rem,
      fontWeight: .w800,
      lineHeight: 1.12.em,
      letterSpacing: (-0.02).em,
    ),
    css('.hero-highlight').styles(color: primaryColor),
    css('.hero-sub').styles(
      color: mutedColor,
      fontSize: 1.1.rem,
      lineHeight: 1.65.em,
      raw: {'max-width': '500px'},
    ),
    css('.hero-actions').styles(
      display: .flex,
      justifyContent: .center,
      flexWrap: FlexWrap.wrap,
      raw: {'gap': '0.75rem', 'margin-top': '0.5rem'},
    ),

    // Reuse app-btn from Footer — define here too so hero has them
    css('.hero-actions .app-btn').styles(
      display: .flex,
      alignItems: .center,
      backgroundColor: const Color('#1a1a24'),
      border: Border.all(color: const Color('#2a2a38'), width: 1.px, style: BorderStyle.solid),
      padding: .symmetric(vertical: 0.6.em, horizontal: 1.1.em),
      radius: .all(.circular(10.px)),
      color: const Color('#FFFFFF'),
      textDecoration: TextDecoration(line: TextDecorationLine.none),
      minWidth: 145.px,
      transition: const Transition('all', duration: Duration(milliseconds: 200)),
      raw: {'gap': '0.6rem'},
    ),
    css('.hero-actions .app-btn:hover').styles(
      backgroundColor: const Color('#222232'),
      border: Border.all(color: const Color('#FD0F28'), width: 1.px, style: BorderStyle.solid),
    ),
    css('.hero-actions .icon-apple').styles(
      display: .block,
      width: 22.px,
      height: 22.px,
      raw: {
        'background':
            'url("data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 384 512\'%3E%3Cpath fill=\'%23ffffff\' d=\'M318.7 268.7c-.2-36.7 16.4-64.4 50-84.8-18.8-26.9-47.2-41.7-84.7-44.6-35.5-2.8-74.3 20.7-88.5 20.7-15 0-49.4-19.7-76.4-19.7C63.3 141.2 4 184.8 4 273.5q0 39.3 14.4 81.2c12.8 36.7 59 126.7 107.2 125.2 25.2-.6 43-17.9 75.8-17.9 31.8 0 48.3 17.9 76.4 17.9 48.6-.7 90.4-82.5 102.6-119.3-65.2-30.7-61.7-90-61.7-91.9zm-56.6-164.2c27.3-32.4 24.8-61.9 24-72.5-24.1 1.4-52 16.4-67.9 34.9-17.5 19.8-27.8 44.3-25.6 71.9 26.1 2 49.9-11.4 69.5-34.3z\'/%3E%3C/svg%3E") no-repeat center / contain',
      },
    ),
    css('.hero-actions .icon-play').styles(
      display: .block,
      width: 22.px,
      height: 22.px,
      raw: {
        'background':
            'url("data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 512 512\'%3E%3Cpath fill=\'%234CAF50\' d=\'M325.3 234.3L104.6 13l280.8 161.2-60.1 60.1z\'/%3E%3Cpath fill=\'%23FFC107\' d=\'M104.6 13L16 112.9v286.2L104.6 499 325.3 277.7z\'/%3E%3Cpath fill=\'%23FF3D00\' d=\'M325.3 277.7L104.6 499l280.8-161.2 60.1-60.1z\'/%3E%3Cpath fill=\'%232196F3\' d=\'M469.1 213.9L385.4 165.7l-60.1 60.1v60.5l60.1-60.1 83.7-48.2c12.2-7 12.2-24.6 0-31.6z\'/%3E%3C/svg%3E") no-repeat center / contain',
      },
    ),
    css('.hero-actions .app-btn-text').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .start,
    ),
    css('.hero-actions .app-btn-sub').styles(
      fontSize: 0.58.rem,
      lineHeight: 1.em,
      color: const Color('#888888'),
    ),
    css('.hero-actions .app-btn-title').styles(
      fontSize: 0.95.rem,
      fontWeight: .w600,
      lineHeight: 1.2.em,
    ),

    // ── Stat Cards
    css('.hero-cards').styles(
      display: .flex,
      justifyContent: .center,
      flexWrap: FlexWrap.wrap,
      raw: {'gap': '1rem'},
    ),
    css('.stat-card').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .center,
      padding: .symmetric(vertical: 1.5.rem, horizontal: 2.rem),
      border: Border.all(color: borderColor, width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(16.px)),
      backgroundColor: cardColor,
      raw: {'gap': '0.25rem', 'backdrop-filter': 'blur(12px)', 'min-width': '140px'},
    ),
    css('.stat-card.featured').styles(
      border: Border.all(color: Color('#FD0F28').withOpacity(0.4), width: 1.px, style: BorderStyle.solid),
      backgroundColor: Color('#FD0F28').withOpacity(0.06),
    ),
    css('.stat-number').styles(
      color: textColor,
      fontSize: 1.6.rem,
      fontWeight: .w800,
      letterSpacing: (-0.02).em,
    ),
    css('.stat-card.featured .stat-number').styles(color: primaryColor),
    css('.stat-label').styles(
      color: mutedColor,
      fontSize: 0.75.rem,
      fontWeight: .w600,
      textTransform: TextTransform.upperCase,
      letterSpacing: 0.06.em,
    ),

    // ── What is SabayOne ──────────────────────────────────────
    css('.what-section').styles(
      padding: .symmetric(vertical: 5.rem, horizontal: 1.5.rem),
      maxWidth: 1100.px,
      margin: .symmetric(horizontal: Unit.auto),
      width: 100.percent,
    ),
    css('.what-inner').styles(
      display: .flex,
      alignItems: .center,
      flexWrap: FlexWrap.wrap,
      raw: {'gap': '4rem'},
    ),
    css('.what-text').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '1rem', 'flex': '1 1 340px'},
    ),
    css('.what-title').styles(
      color: textColor,
      fontSize: 2.rem,
      fontWeight: .w800,
      lineHeight: 1.2.em,
    ),
    css('.what-desc').styles(
      color: mutedColor,
      fontSize: 0.95.rem,
      lineHeight: 1.7.em,
    ),
    css('.what-badges').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '1rem', 'flex': '1 1 240px'},
    ),
    css('.what-badge').styles(
      display: .flex,
      alignItems: .center,
      padding: .all(1.25.rem),
      border: Border.all(color: borderMutedColor, width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(14.px)),
      backgroundColor: cardColor,
      raw: {'gap': '1rem', 'backdrop-filter': 'blur(8px)'},
    ),
    css('.what-badge-icon').styles(fontSize: 1.6.rem, lineHeight: 1.em),
    css('.what-badge-text').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '0.15rem'},
    ),
    css('.what-badge-title').styles(color: textColor, fontWeight: .w700, fontSize: 0.95.rem),
    css('.what-badge-sub').styles(color: mutedColor, fontSize: 0.8.rem),

    // ── Features ──────────────────────────────────────────────
    css('.features').styles(
      padding: .symmetric(vertical: 5.rem, horizontal: 1.5.rem),
      maxWidth: 1100.px,
      margin: .symmetric(horizontal: Unit.auto),
      width: 100.percent,
    ),
    css('.features-grid').styles(
      display: .grid,
      raw: {'grid-template-columns': 'repeat(auto-fit, minmax(300px, 1fr))', 'gap': '1.25rem'},
    ),
    css('.feature-card').styles(
      display: .flex,
      flexDirection: .column,
      padding: .all(1.75.rem),
      border: Border.all(color: borderMutedColor, width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(16.px)),
      backgroundColor: cardColor,
      transition: const Transition('all', duration: Duration(milliseconds: 250)),
      raw: {'gap': '0.75rem', 'backdrop-filter': 'blur(8px)'},
    ),
    css('.feature-card:hover').styles(
      border: Border.all(color: Color('#FD0F28').withOpacity(0.25), width: 1.px, style: BorderStyle.solid),
      backgroundColor: Color('#FD0F28').withOpacity(0.04),
      transform: Transform.translate(y: (-3).px),
    ),
    css('.feature-icon').styles(fontSize: 1.8.rem, lineHeight: 1.em),
    css('.feature-title').styles(color: textColor, fontSize: 1.05.rem, fontWeight: .w700),
    css('.feature-desc').styles(color: mutedColor, fontSize: 0.9.rem, lineHeight: 1.65.em),

    // ── Be a Part / Partner ───────────────────────────────────
    css('.partner-section').styles(
      padding: .symmetric(vertical: 5.rem, horizontal: 1.5.rem),
      width: 100.percent,
    ),
    css('.partner-inner').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .center,
      textAlign: .center,
      padding: .all(3.5.rem),
      border: Border.all(color: Color('#818CF8').withOpacity(0.2), width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(24.px)),
      maxWidth: 640.px,
      margin: .symmetric(horizontal: Unit.auto),
      raw: {
        'gap': '1rem',
        'background': 'radial-gradient(circle at 50% 0%, rgba(129,140,248,0.07), transparent 60%)',
      },
    ),
    css('.partner-badge').styles(fontSize: 2.5.rem, lineHeight: 1.em),
    css('.partner-title').styles(color: textColor, fontSize: 1.9.rem, fontWeight: .w800),
    css('.partner-desc').styles(
      color: mutedColor,
      fontSize: 1.rem,
      lineHeight: 1.65.em,
      raw: {'max-width': '480px'},
    ),
    css('.partner-contact').styles(
      display: .flex,
      alignItems: .center,
      flexWrap: FlexWrap.wrap,
      justifyContent: .center,
      raw: {'gap': '0.75rem', 'margin-top': '0.5rem'},
    ),
    css('.partner-link').styles(
      color: primaryColor,
      fontWeight: .w600,
      fontSize: 0.95.rem,
      transition: const Transition('opacity', duration: Duration(milliseconds: 200)),
    ),
    css('.partner-link:hover').styles(raw: {'opacity': '0.7'}),
    css('.partner-sep').styles(color: mutedColor),

    // ── FAQ ───────────────────────────────────────────────────
    css('.faq-section').styles(
      padding: .symmetric(vertical: 5.rem, horizontal: 1.5.rem),
      maxWidth: 1100.px,
      margin: .symmetric(horizontal: Unit.auto),
      width: 100.percent,
    ),
    css('.faq-grid').styles(
      display: .grid,
      raw: {'grid-template-columns': 'repeat(auto-fit, minmax(320px, 1fr))', 'gap': '1.25rem'},
    ),
    css('.faq-item').styles(
      padding: .all(1.5.rem),
      border: Border.all(color: borderMutedColor, width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(14.px)),
      backgroundColor: cardColor,
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '0.5rem', 'backdrop-filter': 'blur(8px)'},
    ),
    css('.faq-q').styles(color: textColor, fontSize: 0.95.rem, fontWeight: .w700),
    css('.faq-a').styles(color: mutedColor, fontSize: 0.875.rem, lineHeight: 1.65.em),

    // ── Download CTA ──────────────────────────────────────────
    css('.cta-section').styles(
      padding: .symmetric(vertical: 5.rem, horizontal: 1.5.rem),
      width: 100.percent,
    ),
    css('.cta-inner').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .center,
      textAlign: .center,
      padding: .all(3.5.rem),
      border: Border.all(color: Color('#FD0F28').withOpacity(0.2), width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(24.px)),
      maxWidth: 700.px,
      margin: .symmetric(horizontal: Unit.auto),
      raw: {
        'gap': '1rem',
        'background': 'radial-gradient(circle at 50% 0%, rgba(253,15,40,0.07), transparent 60%)',
      },
    ),
    css('.cta-title').styles(color: textColor, fontSize: 2.rem, fontWeight: .w800),
    css('.cta-sub').styles(color: mutedColor, fontSize: 1.rem, lineHeight: 1.6.em),
    css('.cta-actions').styles(
      display: .flex,
      justifyContent: .center,
      flexWrap: FlexWrap.wrap,
      raw: {'gap': '0.75rem', 'margin-top': '0.5rem'},
    ),

    // Large app buttons for CTA
    css('.app-btn-large').styles(
      display: .flex,
      alignItems: .center,
      backgroundColor: const Color('#1a1a24'),
      border: Border.all(color: const Color('#2a2a38'), width: 1.px, style: BorderStyle.solid),
      padding: .symmetric(vertical: 0.75.em, horizontal: 1.3.em),
      radius: .all(.circular(12.px)),
      color: const Color('#FFFFFF'),
      textDecoration: TextDecoration(line: TextDecorationLine.none),
      minWidth: 165.px,
      transition: const Transition('all', duration: Duration(milliseconds: 200)),
      raw: {'gap': '0.75rem'},
    ),
    css('.app-btn-large:hover').styles(
      backgroundColor: const Color('#222232'),
      border: Border.all(color: const Color('#FD0F28'), width: 1.px, style: BorderStyle.solid),
      transform: Transform.translate(y: (-2).px),
    ),
    css('.app-btn-large .icon-apple').styles(
      display: .block,
      width: 26.px,
      height: 26.px,
      raw: {
        'background':
            'url("data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 384 512\'%3E%3Cpath fill=\'%23ffffff\' d=\'M318.7 268.7c-.2-36.7 16.4-64.4 50-84.8-18.8-26.9-47.2-41.7-84.7-44.6-35.5-2.8-74.3 20.7-88.5 20.7-15 0-49.4-19.7-76.4-19.7C63.3 141.2 4 184.8 4 273.5q0 39.3 14.4 81.2c12.8 36.7 59 126.7 107.2 125.2 25.2-.6 43-17.9 75.8-17.9 31.8 0 48.3 17.9 76.4 17.9 48.6-.7 90.4-82.5 102.6-119.3-65.2-30.7-61.7-90-61.7-91.9zm-56.6-164.2c27.3-32.4 24.8-61.9 24-72.5-24.1 1.4-52 16.4-67.9 34.9-17.5 19.8-27.8 44.3-25.6 71.9 26.1 2 49.9-11.4 69.5-34.3z\'/%3E%3C/svg%3E") no-repeat center / contain',
      },
    ),
    css('.app-btn-large .icon-play').styles(
      display: .block,
      width: 26.px,
      height: 26.px,
      raw: {
        'background':
            'url("data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 512 512\'%3E%3Cpath fill=\'%234CAF50\' d=\'M325.3 234.3L104.6 13l280.8 161.2-60.1 60.1z\'/%3E%3Cpath fill=\'%23FFC107\' d=\'M104.6 13L16 112.9v286.2L104.6 499 325.3 277.7z\'/%3E%3Cpath fill=\'%23FF3D00\' d=\'M325.3 277.7L104.6 499l280.8-161.2 60.1-60.1z\'/%3E%3Cpath fill=\'%232196F3\' d=\'M469.1 213.9L385.4 165.7l-60.1 60.1v60.5l60.1-60.1 83.7-48.2c12.2-7 12.2-24.6 0-31.6z\'/%3E%3C/svg%3E") no-repeat center / contain',
      },
    ),
    css('.app-btn-large .app-btn-text').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .start,
    ),
    css('.app-btn-large .app-btn-sub').styles(
      color: const Color('#888888'),
      fontSize: 0.6.rem,
      lineHeight: 1.em,
    ),
    css('.app-btn-large .app-btn-title').styles(
      fontSize: 1.05.rem,
      fontWeight: .w600,
      lineHeight: 1.2.em,
    ),
  ];
}
