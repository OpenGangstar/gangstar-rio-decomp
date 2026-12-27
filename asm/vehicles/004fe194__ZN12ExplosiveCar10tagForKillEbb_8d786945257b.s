/* _ZN12ExplosiveCar10tagForKillEbb
 * ExplosiveCar::tagForKill(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25244
 * Address: 0x004fe194  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25244
 * Status: analysis listing
 */

004fe194 <_ZN12ExplosiveCar10tagForKillEbb>:
  4fe194:	e92d4070 	push	{r4, r5, r6, lr}
  4fe198:	e1a05002 	mov	r5, r2
  4fe19c:	e24dd048 	sub	sp, sp, #72	; 0x48
  4fe1a0:	e1a04000 	mov	r4, r0
  4fe1a4:	ebffe5cf 	bl	4f78e8 <_ZN10GameObject10tagForKillEbb>
  4fe1a8:	e3550000 	cmp	r5, #0	; 0x0
  4fe1ac:	0a000012 	beq	4fe1fc <_ZN12ExplosiveCar10tagForKillEbb+0x68>
  4fe1b0:	e5943028 	ldr	r3, [r4, #40]
  4fe1b4:	e3530000 	cmp	r3, #0	; 0x0
  4fe1b8:	0a00000f 	beq	4fe1fc <_ZN12ExplosiveCar10tagForKillEbb+0x68>
  4fe1bc:	e28d5004 	add	r5, sp, #4	; 0x4
  4fe1c0:	e3a06000 	mov	r6, #0	; 0x0
  4fe1c4:	e1a00005 	mov	r0, r5
  4fe1c8:	e5cd6044 	strb	r6, [sp, #68]
  4fe1cc:	ebfbdaef 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  4fe1d0:	e5940028 	ldr	r0, [r4, #40]
  4fe1d4:	eddf7a14 	flds	s15, [pc, #80]
  4fe1d8:	e5cd6044 	strb	r6, [sp, #68]
  4fe1dc:	e1500006 	cmp	r0, r6
  4fe1e0:	edcd7a0e 	fsts	s15, [sp, #56]
  4fe1e4:	edcd7a0d 	fsts	s15, [sp, #52]
  4fe1e8:	eddf7a10 	flds	s15, [pc, #64]
  4fe1ec:	edcd7a0f 	fsts	s15, [sp, #60]
  4fe1f0:	0a000003 	beq	4fe204 <_ZN12ExplosiveCar10tagForKillEbb+0x70>
  4fe1f4:	e1a01005 	mov	r1, r5
  4fe1f8:	eb066711 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  4fe1fc:	e28dd048 	add	sp, sp, #72	; 0x48
  4fe200:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fe204:	e59f0028 	ldr	r0, [pc, #40]	; 4fe234 <_ZN12ExplosiveCar10tagForKillEbb+0xa0>
  4fe208:	e3a010a6 	mov	r1, #166	; 0xa6
  4fe20c:	e59f2024 	ldr	r2, [pc, #36]	; 4fe238 <_ZN12ExplosiveCar10tagForKillEbb+0xa4>
  4fe210:	e59f3024 	ldr	r3, [pc, #36]	; 4fe23c <_ZN12ExplosiveCar10tagForKillEbb+0xa8>
  4fe214:	e08f0000 	add	r0, pc, r0
  4fe218:	e08f2002 	add	r2, pc, r2
  4fe21c:	e08f3003 	add	r3, pc, r3
  4fe220:	ebf9cc56 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fe224:	e5940028 	ldr	r0, [r4, #40]
  4fe228:	eafffff1 	b	4fe1f4 <_ZN12ExplosiveCar10tagForKillEbb+0x60>
  4fe22c:	00000000 	.word	0x00000000
  4fe230:	43480000 	.word	0x43480000
  4fe234:	0082bb80 	.word	0x0082bb80
  4fe238:	00846868 	.word	0x00846868
  4fe23c:	0082bbb4 	.word	0x0082bbb4
