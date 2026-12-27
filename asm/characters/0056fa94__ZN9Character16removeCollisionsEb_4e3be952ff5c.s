/* _ZN9Character16removeCollisionsEb
 * Character::removeCollisions(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28712
 * Address: 0x0056fa94  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28712
 * Status: analysis listing
 */

0056fa94 <_ZN9Character16removeCollisionsEb>:
  56fa94:	e92d4030 	push	{r4, r5, lr}
  56fa98:	e5900880 	ldr	r0, [r0, #2176]
  56fa9c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  56faa0:	e3500000 	cmp	r0, #0	; 0x0
  56faa4:	0a000016 	beq	56fb04 <_ZN9Character16removeCollisionsEb+0x70>
  56faa8:	e3510000 	cmp	r1, #0	; 0x0
  56faac:	0a000016 	beq	56fb0c <_ZN9Character16removeCollisionsEb+0x78>
  56fab0:	e5904078 	ldr	r4, [r0, #120]
  56fab4:	e3540000 	cmp	r4, #0	; 0x0
  56fab8:	0a000011 	beq	56fb04 <_ZN9Character16removeCollisionsEb+0x70>
  56fabc:	e1a0500d 	mov	r5, sp
  56fac0:	ea000002 	b	56fad0 <_ZN9Character16removeCollisionsEb+0x3c>
  56fac4:	e594401c 	ldr	r4, [r4, #28]
  56fac8:	e3540000 	cmp	r4, #0	; 0x0
  56facc:	0a00000c 	beq	56fb04 <_ZN9Character16removeCollisionsEb+0x70>
  56fad0:	e1d433b6 	ldrh	r3, [r4, #54]
  56fad4:	e3530000 	cmp	r3, #0	; 0x0
  56fad8:	0afffff9 	beq	56fac4 <_ZN9Character16removeCollisionsEb+0x30>
  56fadc:	e1a00004 	mov	r0, r4
  56fae0:	e1a0100d 	mov	r1, sp
  56fae4:	e3a03000 	mov	r3, #0	; 0x0
  56fae8:	e1cd30b2 	strh	r3, [sp, #2]
  56faec:	e1cd30b0 	strh	r3, [sp]
  56faf0:	e1cd30b4 	strh	r3, [sp, #4]
  56faf4:	eb0fef7d 	bl	96b8f0 <_ZN9b2Fixture13SetFilterDataERK8b2Filter>
  56faf8:	e594401c 	ldr	r4, [r4, #28]
  56fafc:	e3540000 	cmp	r4, #0	; 0x0
  56fb00:	1afffff2 	bne	56fad0 <_ZN9Character16removeCollisionsEb+0x3c>
  56fb04:	e28dd00c 	add	sp, sp, #12	; 0xc
  56fb08:	e8bd8030 	pop	{r4, r5, pc}
  56fb0c:	eb0fea50 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  56fb10:	eafffffb 	b	56fb04 <_ZN9Character16removeCollisionsEb+0x70>
