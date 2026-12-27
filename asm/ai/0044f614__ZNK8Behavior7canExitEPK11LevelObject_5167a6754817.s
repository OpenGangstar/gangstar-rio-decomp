/* _ZNK8Behavior7canExitEPK11LevelObject
 * Behavior::canExit(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13606
 * Address: 0x0044f614  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 13606
 * Status: analysis listing
 */

0044f614 <_ZNK8Behavior7canExitEPK11LevelObject>:
  44f614:	e92d4030 	push	{r4, r5, lr}
  44f618:	e5903004 	ldr	r3, [r0, #4]
  44f61c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44f620:	e1a04000 	mov	r4, r0
  44f624:	e3530000 	cmp	r3, #0	; 0x0
  44f628:	e1a05001 	mov	r5, r1
  44f62c:	e58d3004 	str	r3, [sp, #4]
  44f630:	0a000004 	beq	44f648 <_ZNK8Behavior7canExitEPK11LevelObject+0x34>
  44f634:	e28d0004 	add	r0, sp, #4	; 0x4
  44f638:	e3a02000 	mov	r2, #0	; 0x0
  44f63c:	eb000406 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  44f640:	e3500000 	cmp	r0, #0	; 0x0
  44f644:	0a000005 	beq	44f660 <_ZNK8Behavior7canExitEPK11LevelObject+0x4c>
  44f648:	e5940028 	ldr	r0, [r4, #40]
  44f64c:	e3500000 	cmp	r0, #0	; 0x0
  44f650:	03a00001 	moveq	r0, #1	; 0x1
  44f654:	0a000001 	beq	44f660 <_ZNK8Behavior7canExitEPK11LevelObject+0x4c>
  44f658:	e1a01005 	mov	r1, r5
  44f65c:	ebffffec 	bl	44f614 <_ZNK8Behavior7canExitEPK11LevelObject>
  44f660:	e28dd00c 	add	sp, sp, #12	; 0xc
  44f664:	e8bd8030 	pop	{r4, r5, pc}
