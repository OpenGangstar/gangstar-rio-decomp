/* _ZNK8Behavior4exitEP11LevelObject
 * Behavior::exit(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31493
 * Address: 0x0044f6d0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 31493
 * Status: analysis listing
 */

0044f6d0 <_ZNK8Behavior4exitEP11LevelObject>:
  44f6d0:	e92d4070 	push	{r4, r5, r6, lr}
  44f6d4:	e1a04000 	mov	r4, r0
  44f6d8:	e1a05001 	mov	r5, r1
  44f6dc:	e5943020 	ldr	r3, [r4, #32]
  44f6e0:	e3530000 	cmp	r3, #0	; 0x0
  44f6e4:	0a000002 	beq	44f6f4 <_ZNK8Behavior4exitEP11LevelObject+0x24>
  44f6e8:	e5835018 	str	r5, [r3, #24]
  44f6ec:	e5940020 	ldr	r0, [r4, #32]
  44f6f0:	eb00cebd 	bl	4831ec <_ZN6Script8updateAIEv>
  44f6f4:	e5944028 	ldr	r4, [r4, #40]
  44f6f8:	e3540000 	cmp	r4, #0	; 0x0
  44f6fc:	1afffff6 	bne	44f6dc <_ZNK8Behavior4exitEP11LevelObject+0xc>
  44f700:	e8bd8070 	pop	{r4, r5, r6, pc}
