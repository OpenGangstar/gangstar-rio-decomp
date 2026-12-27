/* _ZN14GSFailSkipMenu23resetMissionFailedCountEb
 * GSFailSkipMenu::resetMissionFailedCount(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27505
 * Address: 0x003c0280  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27505
 * Status: analysis listing
 */

003c0280 <_ZN14GSFailSkipMenu23resetMissionFailedCountEb>:
  3c0280:	e59f201c 	ldr	r2, [pc, #28]	; 3c02a4 <_ZN14GSFailSkipMenu23resetMissionFailedCountEb+0x24>
  3c0284:	e3500000 	cmp	r0, #0	; 0x0
  3c0288:	e3a03000 	mov	r3, #0	; 0x0
  3c028c:	e79f2002 	ldr	r2, [pc, r2]
  3c0290:	e5823000 	str	r3, [r2]
  3c0294:	159f200c 	ldrne	r2, [pc, #12]	; 3c02a8 <_ZN14GSFailSkipMenu23resetMissionFailedCountEb+0x28>
  3c0298:	179f2002 	ldrne	r2, [pc, r2]
  3c029c:	15823000 	strne	r3, [r2]
  3c02a0:	e12fff1e 	bx	lr
  3c02a4:	00ac7a34 	.word	0x00ac7a34
  3c02a8:	00ac67dc 	.word	0x00ac67dc
