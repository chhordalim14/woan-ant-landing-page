import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../constants/theme.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    var activePath = context.url;

    return header([
      // Brand / logo
      div(classes: 'brand', [
        div(classes: 'brand-badge', [
          span([.text('W')]),
        ]),
        span(classes: 'brand-name', [.text('Woan Ant')]),
      ]),

      // Navigation
      nav([
        for (var route in [
          (label: 'Home', path: '/'),
          (label: 'About', path: '/about'),
        ])
          div(classes: activePath == route.path ? 'nav-item active' : 'nav-item', [
            Link(to: route.path, child: .text(route.label)),
          ]),
      ]),

      // CTA buttons
      div(classes: 'actions', [
        button(classes: 'btn btn-secondary', [Component.text('Sign In')]),
        button(classes: 'btn btn-primary', [Component.text('Get Started')]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('header', [
      css('&').styles(
        display: .flex,
        position: .sticky(),
        padding: .symmetric(vertical: 0.75.em, horizontal: 1.5.em),
        border: Border.all(color: borderColor, width: 1.px, style: BorderStyle.solid),
        radius: .all(.circular(999.px)),
        justifyContent: .spaceBetween,
        alignItems: .center,
        backgroundColor: surfaceColor,
        raw: {
          'backdrop-filter': 'blur(24px)',
          '-webkit-backdrop-filter': 'blur(24px)',
          'z-index': '100',
          'top': '1.5rem',
          'margin': '1.5rem auto 0',
          'max-width': '1100px',
          'width': '95%',
          'box-shadow': '0 20px 40px rgba(0,0,0,0.25)',
        },
      ),
      css('.brand').styles(
        display: .flex,
        alignItems: .center,
        raw: {'gap': '0.5rem'},
      ),
      css('.brand-badge').styles(
        display: .flex,
        width: 30.px,
        height: 30.px,
        radius: .all(.circular(8.px)),
        justifyContent: .center,
        alignItems: .center,
        raw: {
          'background': 'linear-gradient(135deg, #FD0F28, #ff6b7a)',
          'flex-shrink': '0',
        },
      ),
      css('.brand-badge span').styles(
        color: const Color('#ffffff'),
        fontSize: 0.85.rem,
        fontWeight: .w900,
      ),
      css('.brand-name').styles(
        color: textColor,
        fontSize: 1.1.rem,
        fontWeight: .w800,
        letterSpacing: (-0.01).em,
      ),
      css('nav').styles(
        display: .flex,
        alignItems: .center,
        raw: {'gap': '0.25rem'},
      ),
      css('nav a').styles(
        padding: .symmetric(vertical: 0.45.em, horizontal: 1.em),
        radius: .all(.circular(8.px)),
        transition: const Transition('all', duration: Duration(milliseconds: 200)),
        color: mutedColor,
        fontSize: 0.9.rem,
        fontWeight: .w600,
      ),
      css('nav a:hover').styles(
        color: textColor,
        backgroundColor: Color('#334155').withValues(alpha: 0.4),
      ),
      css('nav div.active a').styles(
        color: primaryColor,
        backgroundColor: Color('#FD0F28').withValues(alpha: 0.08),
      ),
      css('.actions').styles(
        display: .flex,
        alignItems: .center,
        raw: {'gap': '0.75rem'},
      ),
    ]),
  ];
}
