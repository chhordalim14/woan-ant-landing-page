import 'package:jaspr/dom.dart';

// Deep, almost black base color
final bgColor = Color('#060814');
// Translucent surfaces
final surfaceColor = Color('#ffffff').withOpacity(0.02);
final cardColor = Color('#ffffff').withOpacity(0.04);
final primaryColor = Color('#FD0F28');
final secondaryColor = Color('#818CF8');
final accentColor = Color('#C084FC');
final textColor = Color('#F8FAFC');
final mutedColor = Color('#94A3B8');
// Glass borders
final borderColor = Color('#ffffff').withOpacity(0.08);
final borderMutedColor = Color('#ffffff').withOpacity(0.04);

@css
List<StyleRule> get styles => [
  css.import('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700;800&display=swap'),
  css('html, body').styles(
    width: 100.percent,
    minHeight: 100.vh,
    padding: .zero,
    margin: .zero,
    boxSizing: BoxSizing.borderBox,
    color: textColor,
    fontFamily: const FontFamily.list([FontFamily('Outfit'), FontFamilies.sansSerif]),
    backgroundColor: bgColor,
    raw: {
      'background-image':
          'radial-gradient(circle at 15% 50%, rgba(253, 15, 40, 0.06), transparent 35%), radial-gradient(circle at 85% 30%, rgba(129, 140, 248, 0.06), transparent 35%)',
      'background-attachment': 'fixed',
    },
  ),
  css('*, *::before, *::after').styles(
    boxSizing: BoxSizing.borderBox,
  ),
  css('a').styles(
    color: .inherit,
    textDecoration: TextDecoration(line: TextDecorationLine.none),
  ),
  css('h1, h2, h3, h4').styles(
    margin: .zero,
    fontWeight: FontWeight.w800,
  ),
  css('p').styles(
    margin: .zero,
  ),
  // Glossy Buttons
  css('.btn').styles(
    display: .inlineBlock,
    padding: .symmetric(vertical: 0.7.em, horizontal: 1.5.em),
    border: Border.unset,
    radius: .all(.circular(999.px)),
    cursor: .pointer,
    transition: const Transition('all', duration: Duration(milliseconds: 250)),
    textAlign: .center,
    fontFamily: const .list([FontFamily('Outfit'), FontFamilies.sansSerif]),
    fontSize: 0.9.rem,
    fontWeight: .w600,
    lineHeight: 1.em,
    raw: {'backdrop-filter': 'blur(10px)'},
  ),
  css('.btn-primary').styles(
    border: Border.all(color: Color('#ffffff').withOpacity(0.3), width: 1.px, style: BorderStyle.solid),
    shadow: BoxShadow(offsetX: 0.px, offsetY: 8.px, blur: 24.px, color: Color('#FD0F28').withOpacity(0.35)),
    color: Color('#ffffff'),
    backgroundColor: primaryColor,
  ),
  css('.btn-primary:hover').styles(
    shadow: BoxShadow(offsetX: 0.px, offsetY: 12.px, blur: 32.px, color: Color('#FD0F28').withOpacity(0.55)),
    transform: Transform.translate(y: (-2).px),
    backgroundColor: Color('#ff2d43'),
  ),
  css('.btn-secondary').styles(
    border: Border.all(color: Color('#ffffff').withOpacity(0.1), width: 1.px, style: BorderStyle.solid),
    color: textColor,
    backgroundColor: Color('#ffffff').withOpacity(0.05),
  ),
  css('.btn-secondary:hover').styles(
    border: Border.all(color: Color('#ffffff').withOpacity(0.2), width: 1.px, style: BorderStyle.solid),
    color: primaryColor,
    backgroundColor: Color('#ffffff').withOpacity(0.1),
  ),
  // Section shared
  css('.section-label').styles(
    color: primaryColor,
    textAlign: .center,
    fontSize: 0.7.rem,
    fontWeight: .w700,
    textTransform: TextTransform.upperCase,
    letterSpacing: 0.12.em,
    raw: {'margin-bottom': '0.5rem'},
  ),
  css('.section-title').styles(
    color: textColor,
    textAlign: .center,
    fontSize: 2.5.rem,
    fontWeight: .w800,
    raw: {'margin-bottom': '0.5rem'},
  ),
  css('.section-sub').styles(
    color: mutedColor,
    textAlign: .center,
    fontSize: 1.1.rem,
    lineHeight: 1.6.em,
    raw: {'margin-bottom': '3.5rem'},
  ),
];
