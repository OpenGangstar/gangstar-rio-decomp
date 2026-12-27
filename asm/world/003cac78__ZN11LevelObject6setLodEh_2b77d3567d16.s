/* _ZN11LevelObject6setLodEh
 * LevelObject::setLod(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5584
 * Address: 0x003cac78  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 5584
 * Status: analysis listing
 */

003cac78 <_ZN11LevelObject6setLodEh>:
  3cac78:	e92d4010 	push	{r4, lr}
  3cac7c:	e5d03054 	ldrb	r3, [r0, #84]
  3cac80:	e1a04000 	mov	r4, r0
  3cac84:	e1530001 	cmp	r3, r1
  3cac88:	08bd8010 	popeq	{r4, pc}
  3cac8c:	e5903000 	ldr	r3, [r0]
  3cac90:	e1a0e00f 	mov	lr, pc
  3cac94:	e593f0f0 	ldr	pc, [r3, #240]
  3cac98:	e5c40054 	strb	r0, [r4, #84]
  3cac9c:	e8bd8010 	pop	{r4, pc}
