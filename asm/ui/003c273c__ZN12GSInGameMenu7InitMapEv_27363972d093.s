/* _ZN12GSInGameMenu7InitMapEv
 * GSInGameMenu::InitMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32605
 * Address: 0x003c273c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32605
 * Status: analysis listing
 */

003c273c <_ZN12GSInGameMenu7InitMapEv>:
  3c273c:	e59f3034 	ldr	r3, [pc, #52]	; 3c2778 <_ZN12GSInGameMenu7InitMapEv+0x3c>
  3c2740:	e92d4010 	push	{r4, lr}
  3c2744:	e79f3003 	ldr	r3, [pc, r3]
  3c2748:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c274c:	e1a04000 	mov	r4, r0
  3c2750:	e28d2004 	add	r2, sp, #4	; 0x4
  3c2754:	e5930000 	ldr	r0, [r3]
  3c2758:	e1a0100d 	mov	r1, sp
  3c275c:	ebff59c1 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  3c2760:	e59d3000 	ldr	r3, [sp]
  3c2764:	e59d2004 	ldr	r2, [sp, #4]
  3c2768:	e5843050 	str	r3, [r4, #80]
  3c276c:	e5842054 	str	r2, [r4, #84]
  3c2770:	e28dd008 	add	sp, sp, #8	; 0x8
  3c2774:	e8bd8010 	pop	{r4, pc}
  3c2778:	00ac7540 	.word	0x00ac7540
