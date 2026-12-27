/* _ZN14GSFailSkipMenuC2Ev
 * GSFailSkipMenu::GSFailSkipMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 153
 * Address: 0x003bfa94  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 153
 * Status: analysis listing
 */

003bfa94 <_ZN14GSFailSkipMenuC2Ev>:
  3bfa94:	e59f301c 	ldr	r3, [pc, #28]	; 3bfab8 <_ZN14GSFailSkipMenuC2Ev+0x24>
  3bfa98:	e3e0c000 	mvn	ip, #0	; 0x0
  3bfa9c:	e59f2018 	ldr	r2, [pc, #24]	; 3bfabc <_ZN14GSFailSkipMenuC2Ev+0x28>
  3bfaa0:	e08f3003 	add	r3, pc, r3
  3bfaa4:	e580c004 	str	ip, [r0, #4]
  3bfaa8:	e7932002 	ldr	r2, [r3, r2]
  3bfaac:	e2822008 	add	r2, r2, #8	; 0x8
  3bfab0:	e5802000 	str	r2, [r0]
  3bfab4:	e12fff1e 	bx	lr
  3bfab8:	00ac5a04 	.word	0x00ac5a04
  3bfabc:	00000aa8 	.word	0x00000aa8
