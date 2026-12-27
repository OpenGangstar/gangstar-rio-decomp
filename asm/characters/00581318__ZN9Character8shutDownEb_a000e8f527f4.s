/* _ZN9Character8shutDownEb
 * Character::shutDown(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24055
 * Address: 0x00581318  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24055
 * Status: analysis listing
 */

00581318 <_ZN9Character8shutDownEb>:
  581318:	e92d4070 	push	{r4, r5, r6, lr}
  58131c:	e2515000 	subs	r5, r1, #0	; 0x0
  581320:	e1a04000 	mov	r4, r0
  581324:	1a000004 	bne	58133c <_ZN9Character8shutDownEb+0x24>
  581328:	e5900848 	ldr	r0, [r0, #2120]
  58132c:	e594184c 	ldr	r1, [r4, #2124]
  581330:	ebfb34d9 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  581334:	e5c456dc 	strb	r5, [r4, #1756]
  581338:	e8bd8070 	pop	{r4, r5, r6, pc}
  58133c:	e59f3014 	ldr	r3, [pc, #20]	; 581358 <_ZN9Character8shutDownEb+0x40>
  581340:	e5900848 	ldr	r0, [r0, #2120]
  581344:	e79f3003 	ldr	r3, [pc, r3]
  581348:	e5931000 	ldr	r1, [r3]
  58134c:	ebfb34d2 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  581350:	e5c456dc 	strb	r5, [r4, #1756]
  581354:	e8bd8070 	pop	{r4, r5, r6, pc}
  581358:	00904758 	.word	0x00904758
