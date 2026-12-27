/* _ZN4Cash6updateEd
 * Cash::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35796
 * Address: 0x00428bb4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35796
 * Status: analysis listing
 */

00428bb4 <_ZN4Cash6updateEd>:
  428bb4:	e59f1010 	ldr	r1, [pc, #16]	; 428bcc <_ZN4Cash6updateEd+0x18>
  428bb8:	e79f1001 	ldr	r1, [pc, r1]
  428bbc:	e5911000 	ldr	r1, [r1]
  428bc0:	e3510000 	cmp	r1, #0	; 0x0
  428bc4:	012fff1e 	bxeq	lr
  428bc8:	ea000000 	b	428bd0 <_ZN4Cash13updateCounterEd>
  428bcc:	00a60034 	.word	0x00a60034
