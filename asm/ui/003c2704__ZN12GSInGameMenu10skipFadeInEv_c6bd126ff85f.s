/* _ZN12GSInGameMenu10skipFadeInEv
 * GSInGameMenu::skipFadeIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20275
 * Address: 0x003c2704  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20275
 * Status: analysis listing
 */

003c2704 <_ZN12GSInGameMenu10skipFadeInEv>:
  3c2704:	e59f300c 	ldr	r3, [pc, #12]	; 3c2718 <_ZN12GSInGameMenu10skipFadeInEv+0x14>
  3c2708:	e3a02001 	mov	r2, #1	; 0x1
  3c270c:	e79f3003 	ldr	r3, [pc, r3]
  3c2710:	e5c32000 	strb	r2, [r3]
  3c2714:	e12fff1e 	bx	lr
  3c2718:	00ac48c4 	.word	0x00ac48c4
