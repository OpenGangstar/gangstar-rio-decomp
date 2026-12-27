/* _ZN10GameObject11SetRotationERKN6glitch4core10quaternionE
 * GameObject::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10343
 * Address: 0x004f75a4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 10343
 * Status: analysis listing
 */

004f75a4 <_ZN10GameObject11SetRotationERKN6glitch4core10quaternionE>:
  4f75a4:	e92d4030 	push	{r4, r5, lr}
  4f75a8:	e1a05000 	mov	r5, r0
  4f75ac:	e24dd014 	sub	sp, sp, #20	; 0x14
  4f75b0:	e1a04001 	mov	r4, r1
  4f75b4:	ebfb586a 	bl	3cd764 <_ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE>
  4f75b8:	e1a00004 	mov	r0, r4
  4f75bc:	e28d1004 	add	r1, sp, #4	; 0x4
  4f75c0:	eddf7a0e 	flds	s15, [pc, #56]
  4f75c4:	edcd7a03 	fsts	s15, [sp, #12]
  4f75c8:	edcd7a01 	fsts	s15, [sp, #4]
  4f75cc:	edcd7a02 	fsts	s15, [sp, #8]
  4f75d0:	ebfeafc0 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4f75d4:	e59500b0 	ldr	r0, [r5, #176]
  4f75d8:	e3500000 	cmp	r0, #0	; 0x0
  4f75dc:	0a000005 	beq	4f75f8 <_ZN10GameObject11SetRotationERKN6glitch4core10quaternionE+0x54>
  4f75e0:	ed947a02 	flds	s14, [r4, #8]
  4f75e4:	eddf7a06 	flds	s15, [pc, #24]
  4f75e8:	ee676a27 	fmuls	s13, s14, s15
  4f75ec:	e280100c 	add	r1, r0, #12	; 0xc
  4f75f0:	ee162a90 	fmrs	r2, s13
  4f75f4:	eb11ca99 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4f75f8:	e28dd014 	add	sp, sp, #20	; 0x14
  4f75fc:	e8bd8030 	pop	{r4, r5, pc}
  4f7600:	00000000 	.word	0x00000000
  4f7604:	3c8efa35 	.word	0x3c8efa35
