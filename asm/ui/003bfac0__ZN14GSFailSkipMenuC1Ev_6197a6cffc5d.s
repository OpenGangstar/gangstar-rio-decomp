/* _ZN14GSFailSkipMenuC1Ev
 * GSFailSkipMenu::GSFailSkipMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30424
 * Address: 0x003bfac0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30424
 * Status: analysis listing
 */

003bfac0 <_ZN14GSFailSkipMenuC1Ev>:
  3bfac0:	e59f301c 	ldr	r3, [pc, #28]	; 3bfae4 <_ZN14GSFailSkipMenuC1Ev+0x24>
  3bfac4:	e3e0c000 	mvn	ip, #0	; 0x0
  3bfac8:	e59f2018 	ldr	r2, [pc, #24]	; 3bfae8 <_ZN14GSFailSkipMenuC1Ev+0x28>
  3bfacc:	e08f3003 	add	r3, pc, r3
  3bfad0:	e580c004 	str	ip, [r0, #4]
  3bfad4:	e7932002 	ldr	r2, [r3, r2]
  3bfad8:	e2822008 	add	r2, r2, #8	; 0x8
  3bfadc:	e5802000 	str	r2, [r0]
  3bfae0:	e12fff1e 	bx	lr
  3bfae4:	00ac59d8 	.word	0x00ac59d8
  3bfae8:	00000aa8 	.word	0x00000aa8
