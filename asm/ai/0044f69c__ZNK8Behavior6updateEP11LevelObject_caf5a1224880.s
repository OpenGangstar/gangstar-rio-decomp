/* _ZNK8Behavior6updateEP11LevelObject
 * Behavior::update(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17500
 * Address: 0x0044f69c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 17500
 * Status: analysis listing
 */

0044f69c <_ZNK8Behavior6updateEP11LevelObject>:
  44f69c:	e92d4070 	push	{r4, r5, r6, lr}
  44f6a0:	e1a04000 	mov	r4, r0
  44f6a4:	e1a05001 	mov	r5, r1
  44f6a8:	e594301c 	ldr	r3, [r4, #28]
  44f6ac:	e3530000 	cmp	r3, #0	; 0x0
  44f6b0:	0a000002 	beq	44f6c0 <_ZNK8Behavior6updateEP11LevelObject+0x24>
  44f6b4:	e5835018 	str	r5, [r3, #24]
  44f6b8:	e594001c 	ldr	r0, [r4, #28]
  44f6bc:	eb00ceca 	bl	4831ec <_ZN6Script8updateAIEv>
  44f6c0:	e5944028 	ldr	r4, [r4, #40]
  44f6c4:	e3540000 	cmp	r4, #0	; 0x0
  44f6c8:	1afffff6 	bne	44f6a8 <_ZNK8Behavior6updateEP11LevelObject+0xc>
  44f6cc:	e8bd8070 	pop	{r4, r5, r6, pc}
