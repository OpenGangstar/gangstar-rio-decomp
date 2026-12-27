/* _Z10SetNotNullRP9MenuFlashS0_
 * SetNotNull(MenuFlash*&, MenuFlash*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20728
 * Address: 0x005b0290  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SetNotNull
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20728
 * Status: analysis listing
 */

005b0290 <_Z10SetNotNullRP9MenuFlashS0_>:
  5b0290:	e3510000 	cmp	r1, #0	; 0x0
  5b0294:	15801000 	strne	r1, [r0]
  5b0298:	e12fff1e 	bx	lr
