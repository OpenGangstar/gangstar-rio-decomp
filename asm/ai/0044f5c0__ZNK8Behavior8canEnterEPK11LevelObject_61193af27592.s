/* _ZNK8Behavior8canEnterEPK11LevelObject
 * Behavior::canEnter(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8928
 * Address: 0x0044f5c0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 8928
 * Status: analysis listing
 */

0044f5c0 <_ZNK8Behavior8canEnterEPK11LevelObject>:
  44f5c0:	e92d4030 	push	{r4, r5, lr}
  44f5c4:	e5903000 	ldr	r3, [r0]
  44f5c8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44f5cc:	e1a04000 	mov	r4, r0
  44f5d0:	e3530000 	cmp	r3, #0	; 0x0
  44f5d4:	e1a05001 	mov	r5, r1
  44f5d8:	e58d3004 	str	r3, [sp, #4]
  44f5dc:	0a000004 	beq	44f5f4 <_ZNK8Behavior8canEnterEPK11LevelObject+0x34>
  44f5e0:	e28d0004 	add	r0, sp, #4	; 0x4
  44f5e4:	e3a02000 	mov	r2, #0	; 0x0
  44f5e8:	eb00041b 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  44f5ec:	e3500000 	cmp	r0, #0	; 0x0
  44f5f0:	0a000005 	beq	44f60c <_ZNK8Behavior8canEnterEPK11LevelObject+0x4c>
  44f5f4:	e5940028 	ldr	r0, [r4, #40]
  44f5f8:	e3500000 	cmp	r0, #0	; 0x0
  44f5fc:	03a00001 	moveq	r0, #1	; 0x1
  44f600:	0a000001 	beq	44f60c <_ZNK8Behavior8canEnterEPK11LevelObject+0x4c>
  44f604:	e1a01005 	mov	r1, r5
  44f608:	ebffffec 	bl	44f5c0 <_ZNK8Behavior8canEnterEPK11LevelObject>
  44f60c:	e28dd00c 	add	sp, sp, #12	; 0xc
  44f610:	e8bd8030 	pop	{r4, r5, pc}
