/* _ZN12GSInGameMenu14setMapPositionEN6glitch4core8vector2dIiEE
 * GSInGameMenu::setMapPosition(glitch::core::vector2d<int>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23537
 * Address: 0x003c277c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23537
 * Status: analysis listing
 */

003c277c <_ZN12GSInGameMenu14setMapPositionEN6glitch4core8vector2dIiEE>:
  3c277c:	e5913000 	ldr	r3, [r1]
  3c2780:	e5803048 	str	r3, [r0, #72]
  3c2784:	e5913004 	ldr	r3, [r1, #4]
  3c2788:	e580304c 	str	r3, [r0, #76]
  3c278c:	e12fff1e 	bx	lr
