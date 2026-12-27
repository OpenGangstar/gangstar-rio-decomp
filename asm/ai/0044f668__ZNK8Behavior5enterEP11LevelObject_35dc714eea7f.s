/* _ZNK8Behavior5enterEP11LevelObject
 * Behavior::enter(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10571
 * Address: 0x0044f668  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 10571
 * Status: analysis listing
 */

0044f668 <_ZNK8Behavior5enterEP11LevelObject>:
  44f668:	e92d4070 	push	{r4, r5, r6, lr}
  44f66c:	e1a04000 	mov	r4, r0
  44f670:	e1a05001 	mov	r5, r1
  44f674:	e5943018 	ldr	r3, [r4, #24]
  44f678:	e3530000 	cmp	r3, #0	; 0x0
  44f67c:	0a000002 	beq	44f68c <_ZNK8Behavior5enterEP11LevelObject+0x24>
  44f680:	e5835018 	str	r5, [r3, #24]
  44f684:	e5940018 	ldr	r0, [r4, #24]
  44f688:	eb00ced7 	bl	4831ec <_ZN6Script8updateAIEv>
  44f68c:	e5944028 	ldr	r4, [r4, #40]
  44f690:	e3540000 	cmp	r4, #0	; 0x0
  44f694:	1afffff6 	bne	44f674 <_ZNK8Behavior5enterEP11LevelObject+0xc>
  44f698:	e8bd8070 	pop	{r4, r5, r6, pc}
