/* _ZN8TrainCar11SetRotationERKN6glitch4core8vector3dIfEE
 * TrainCar::SetRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6912
 * Address: 0x004fa06c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6912
 * Status: analysis listing
 */

004fa06c <_ZN8TrainCar11SetRotationERKN6glitch4core8vector3dIfEE>:
  4fa06c:	e92d4010 	push	{r4, lr}
  4fa070:	ed917a01 	flds	s14, [r1, #4]
  4fa074:	eeb17a47 	fnegs	s14, s14
  4fa078:	edd17a00 	flds	s15, [r1]
  4fa07c:	e1a04000 	mov	r4, r0
  4fa080:	eeb76ac7 	fcvtds	d6, s14
  4fa084:	ec532b16 	vmov	r2, r3, d6
  4fa088:	eeb76ae7 	fcvtds	d6, s15
  4fa08c:	ec510b16 	vmov	r0, r1, d6
  4fa090:	ebf9d963 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4fa094:	e5d43144 	ldrb	r3, [r4, #324]
  4fa098:	e3530000 	cmp	r3, #0	; 0x0
  4fa09c:	1d9f7a07 	fldsne	s14, [pc, #28]
  4fa0a0:	ec410b16 	vmov	d6, r0, r1
  4fa0a4:	eef77bc6 	fcvtsd	s15, d6
  4fa0a8:	e59400b0 	ldr	r0, [r4, #176]
  4fa0ac:	e280100c 	add	r1, r0, #12	; 0xc
  4fa0b0:	1e777a87 	faddsne	s15, s15, s14
  4fa0b4:	ee172a90 	fmrs	r2, s15
  4fa0b8:	e8bd4010 	pop	{r4, lr}
  4fa0bc:	ea11bfe7 	b	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4fa0c0:	40490fdb 	.word	0x40490fdb
