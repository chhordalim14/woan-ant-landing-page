import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

// NO @client here — Footer is rendered by the server App component directly.
// @client is only for components mounted independently in the browser.
class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer([
      div(classes: 'footer-curve', []),
      div(classes: 'footer-content', [
        div(classes: 'footer-top', [
          // Brand
          div(classes: 'footer-brand', [
            div(classes: 'sabay-logo', [
              span([Component.text('1')]),
            ]),
            span(classes: 'sabay-name', [
              span(classes: 'text-red', [Component.text('sabay')]),
              span([Component.text('one')]),
            ]),
          ]),

          // Links
          div(classes: 'footer-links', [
            div(classes: 'link-col', [
              Link(to: '#', child: Component.text('About Us')),
              Link(to: '#', child: Component.text('Become our Partner')),
              Link(to: '#', child: Component.text('FAQ')),
            ]),
            div(classes: 'link-col', [
              Link(to: '#', child: Component.text('Advertising with Us')),
              Link(to: '#', child: Component.text('Privacy Policy')),
              Link(to: '#', child: Component.text('Terms of Service')),
            ]),
          ]),

          // Apps
          div(classes: 'footer-apps', [
            a(href: '#', classes: 'app-btn', [
              i(classes: 'icon-apple', []),
              div(classes: 'app-btn-text', [
                span(classes: 'app-btn-sub', [Component.text('Download on the')]),
                span(classes: 'app-btn-title', [Component.text('App Store')]),
              ]),
            ]),
            a(href: '#', classes: 'app-btn', [
              i(classes: 'icon-play', []),
              div(classes: 'app-btn-text', [
                span(classes: 'app-btn-sub', [Component.text('GET IT ON')]),
                span(classes: 'app-btn-title', [Component.text('Google Play')]),
              ]),
            ]),
          ]),
        ]),

        div(classes: 'footer-divider', []),

        div(classes: 'footer-bottom', [
          div(classes: 'footer-copy', [Component.text('© 2025 Sabay Digital Plus. All Rights Reserved')]),
          div(classes: 'footer-socials', [
            a(href: '#', [Component.text('Facebook')]),
            span(classes: 'social-sep', [Component.text(' | ')]),
            a(href: '#', [Component.text('Instagram')]),
            span(classes: 'social-sep', [Component.text(' | ')]),
            a(href: '#', [Component.text('TikTok')]),
          ]),
          button(classes: 'scroll-top', [Component.text('↑')]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    // ── Use flat selectors, NOT nested under css('footer', [...])
    // Jaspr nested CSS under an element tag does NOT scope correctly.
    // Write every rule at the top level.
    css('footer').styles(
      position: .relative(),
      width: 100.percent,
      color: const Color('#8F8F8F'),
      fontFamily: const .list([FontFamily('Outfit'), FontFamilies.sansSerif]),
      backgroundColor: const Color('#0d0d14'),
      raw: {
        'margin-top': 'auto',
        'border-top': '1px solid rgba(255,255,255,0.06)',
      },
    ),
    css('footer .footer-curve').styles(
      position: .absolute(),
      width: 100.percent,
      height: 80.px,
      backgroundColor: const Color('#0d0d14'),
      raw: {
        'top': '-40px',
        'left': '0',
        'border-radius': '50% 50% 0 0 / 100% 100% 0 0',
        'z-index': '0',
        'clip-path': 'polygon(0 40px, 100% 40px, 100% 100%, 0 100%)',
      },
    ),
    css('footer .footer-content').styles(
      position: .relative(),
      maxWidth: 1100.px,
      padding: .symmetric(vertical: 3.rem, horizontal: 1.5.rem),
      margin: .symmetric(horizontal: Unit.auto),
      raw: {'z-index': '1'},
    ),
    css('footer .footer-top').styles(
      display: .flex,
      flexWrap: FlexWrap.wrap,
      justifyContent: .spaceBetween,
      alignItems: .start,
      raw: {'gap': '2.5rem'},
    ),
    css('footer .footer-brand').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '0.75rem', 'max-width': '220px'},
    ),
    css('footer .sabay-logo').styles(
      display: .flex,
      width: 48.px,
      height: 48.px,
      border: Border.all(color: const Color('#FD0F28'), width: 2.px, style: BorderStyle.solid),
      radius: .all(.circular(50.px)),
      justifyContent: .center,
      alignItems: .center,
      color: const Color('#FD0F28'),
      fontSize: 1.6.rem,
      fontWeight: .w800,
    ),
    css('footer .sabay-name').styles(
      color: const Color('#666666'),
      fontSize: 1.rem,
      fontWeight: .w700,
    ),
    css('footer .sabay-name .text-red').styles(
      color: const Color('#FD0F28'),
    ),
    css('footer .footer-links').styles(
      display: .flex,
      raw: {'gap': '3.5rem'},
    ),
    css('footer .link-col').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '0.65rem'},
    ),
    css('footer .link-col a').styles(
      transition: const Transition('color', duration: Duration(milliseconds: 200)),
      color: const Color('#666666'),
      fontSize: 0.875.rem,
    ),
    css('footer .link-col a:hover').styles(
      color: const Color('#FFFFFF'),
    ),
    css('footer .footer-apps').styles(
      display: .flex,
      flexDirection: .column,
      raw: {'gap': '0.75rem'},
    ),
    css('footer .app-btn').styles(
      display: .flex,
      minWidth: 145.px,
      padding: .symmetric(vertical: 0.5.em, horizontal: 0.9.em),
      border: Border.all(color: const Color('#2a2a38'), width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(10.px)),
      transition: const Transition('all', duration: Duration(milliseconds: 200)),
      alignItems: .center,
      color: const Color('#FFFFFF'),
      textDecoration: TextDecoration(line: TextDecorationLine.none),
      backgroundColor: const Color('#1a1a24'),
      raw: {'gap': '0.6rem'},
    ),
    css('footer .app-btn:hover').styles(
      border: Border.all(color: const Color('#FD0F28'), width: 1.px, style: BorderStyle.solid),
      backgroundColor: const Color('#222232'),
    ),
    css('footer .icon-apple').styles(
      display: .block,
      width: 22.px,
      height: 22.px,
      raw: {
        'background':
            'url("data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 384 512\'%3E%3Cpath fill=\'%23ffffff\' d=\'M318.7 268.7c-.2-36.7 16.4-64.4 50-84.8-18.8-26.9-47.2-41.7-84.7-44.6-35.5-2.8-74.3 20.7-88.5 20.7-15 0-49.4-19.7-76.4-19.7C63.3 141.2 4 184.8 4 273.5q0 39.3 14.4 81.2c12.8 36.7 59 126.7 107.2 125.2 25.2-.6 43-17.9 75.8-17.9 31.8 0 48.3 17.9 76.4 17.9 48.6-.7 90.4-82.5 102.6-119.3-65.2-30.7-61.7-90-61.7-91.9zm-56.6-164.2c27.3-32.4 24.8-61.9 24-72.5-24.1 1.4-52 16.4-67.9 34.9-17.5 19.8-27.8 44.3-25.6 71.9 26.1 2 49.9-11.4 69.5-34.3z\'/%3E%3C/svg%3E") no-repeat center / contain',
      },
    ),
    css('footer .icon-play').styles(
      display: .block,
      width: 22.px,
      height: 22.px,
      raw: {
        'background':
            'url("data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 512 512\'%3E%3Cpath fill=\'%234CAF50\' d=\'M325.3 234.3L104.6 13l280.8 161.2-60.1 60.1z\'/%3E%3Cpath fill=\'%23FFC107\' d=\'M104.6 13L16 112.9v286.2L104.6 499 325.3 277.7z\'/%3E%3Cpath fill=\'%23FF3D00\' d=\'M325.3 277.7L104.6 499l280.8-161.2 60.1-60.1z\'/%3E%3Cpath fill=\'%232196F3\' d=\'M469.1 213.9L385.4 165.7l-60.1 60.1v60.5l60.1-60.1 83.7-48.2c12.2-7 12.2-24.6 0-31.6z\'/%3E%3C/svg%3E") no-repeat center / contain',
      },
    ),
    css('footer .app-btn-text').styles(
      display: .flex,
      flexDirection: .column,
      alignItems: .start,
    ),
    css('footer .app-btn-sub').styles(
      color: const Color('#888888'),
      fontSize: 0.58.rem,
      lineHeight: 1.em,
    ),
    css('footer .app-btn-title').styles(
      fontSize: 0.95.rem,
      fontWeight: .w600,
      lineHeight: 1.2.em,
    ),
    css('footer .footer-divider').styles(
      width: 100.percent,
      height: 1.px,
      margin: .symmetric(vertical: 2.rem),
      backgroundColor: const Color('#1e1e2a'),
    ),
    css('footer .footer-bottom').styles(
      display: .flex,
      flexWrap: FlexWrap.wrap,
      justifyContent: .spaceBetween,
      alignItems: .center,
      fontSize: 0.82.rem,
      raw: {'gap': '1rem'},
    ),
    css('footer .footer-copy').styles(
      color: const Color('#444444'),
    ),
    css('footer .footer-socials').styles(
      display: .flex,
      alignItems: .center,
      raw: {'gap': '0.5rem'},
    ),
    css('footer .footer-socials a').styles(
      transition: const Transition('color', duration: Duration(milliseconds: 200)),
      color: const Color('#666666'),
    ),
    css('footer .footer-socials a:hover').styles(
      color: const Color('#FFFFFF'),
    ),
    css('footer .social-sep').styles(
      color: const Color('#333333'),
    ),
    css('footer .scroll-top').styles(
      display: .flex,
      width: 34.px,
      height: 34.px,
      border: Border.all(color: const Color('#2a2a38'), width: 1.px, style: BorderStyle.solid),
      radius: .all(.circular(50.px)),
      cursor: .pointer,
      transition: const Transition('all', duration: Duration(milliseconds: 200)),
      justifyContent: .center,
      alignItems: .center,
      color: const Color('#FFFFFF'),
      fontSize: 1.rem,
      backgroundColor: const Color('#1a1a24'),
    ),
    css('footer .scroll-top:hover').styles(
      border: Border.all(color: const Color('#FD0F28'), width: 1.px, style: BorderStyle.solid),
      transform: Transform.translate(y: (-2).px),
      backgroundColor: const Color('#FD0F28'),
    ),
  ];
}
