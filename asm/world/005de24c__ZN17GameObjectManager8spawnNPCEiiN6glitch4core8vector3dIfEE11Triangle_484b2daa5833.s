/* _ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEE11TriangleUID
 * GameObjectManager::spawnNPC(int, int, glitch::core::vector3d<float>, TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20971
 * Address: 0x005de24c  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 20971
 * Status: analysis listing
 */

005de24c <_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEE11TriangleUID>:
  5de24c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5de250:	e1a04003 	mov	r4, r3
  5de254:	e24dd014 	sub	sp, sp, #20	; 0x14
  5de258:	e3e03000 	mvn	r3, #0	; 0x0
  5de25c:	ebfffeb3 	bl	5ddd30 <_ZN17GameObjectManager8spawnNPCEiii>
  5de260:	e28d6004 	add	r6, sp, #4	; 0x4
  5de264:	e1a05000 	mov	r5, r0
  5de268:	e5903000 	ldr	r3, [r0]
  5de26c:	e1a0e00f 	mov	lr, pc
  5de270:	e593f040 	ldr	pc, [r3, #64]
  5de274:	e1a00005 	mov	r0, r5
  5de278:	e1a01004 	mov	r1, r4
  5de27c:	e5953000 	ldr	r3, [r5]
  5de280:	e1a0e00f 	mov	lr, pc
  5de284:	e593f07c 	ldr	pc, [r3, #124]
  5de288:	e1a01005 	mov	r1, r5
  5de28c:	e1a00006 	mov	r0, r6
  5de290:	e5953000 	ldr	r3, [r5]
  5de294:	e595702c 	ldr	r7, [r5, #44]
  5de298:	e1a0e00f 	mov	lr, pc
  5de29c:	e593f06c 	ldr	pc, [r3, #108]
  5de2a0:	e5953000 	ldr	r3, [r5]
  5de2a4:	e1a00005 	mov	r0, r5
  5de2a8:	e1a0e00f 	mov	lr, pc
  5de2ac:	e593f0bc 	ldr	pc, [r3, #188]
  5de2b0:	e1a01006 	mov	r1, r6
  5de2b4:	e1a03000 	mov	r3, r0
  5de2b8:	edd07a02 	flds	s15, [r0, #8]
  5de2bc:	ed937a05 	flds	s14, [r3, #20]
  5de2c0:	ee777a67 	fsubs	s15, s14, s15
  5de2c4:	e1a00007 	mov	r0, r7
  5de2c8:	ee172a90 	fmrs	r2, s15
  5de2cc:	ebf7e32f 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  5de2d0:	e1a00005 	mov	r0, r5
  5de2d4:	e1a01004 	mov	r1, r4
  5de2d8:	e5953000 	ldr	r3, [r5]
  5de2dc:	e1a0e00f 	mov	lr, pc
  5de2e0:	e593f07c 	ldr	pc, [r3, #124]
  5de2e4:	e1a00005 	mov	r0, r5
  5de2e8:	e28dd014 	add	sp, sp, #20	; 0x14
  5de2ec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
