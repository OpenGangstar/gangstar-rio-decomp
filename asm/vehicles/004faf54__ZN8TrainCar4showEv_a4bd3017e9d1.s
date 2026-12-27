/* _ZN8TrainCar4showEv
 * TrainCar::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6805
 * Address: 0x004faf54  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6805
 * Status: analysis listing
 */

004faf54 <_ZN8TrainCar4showEv>:
  4faf54:	e92d4010 	push	{r4, lr}
  4faf58:	e5903024 	ldr	r3, [r0, #36]
  4faf5c:	e1a04000 	mov	r4, r0
  4faf60:	e3530000 	cmp	r3, #0	; 0x0
  4faf64:	0a000037 	beq	4fb048 <_ZN8TrainCar4showEv+0xf4>
  4faf68:	e1a00003 	mov	r0, r3
  4faf6c:	e3a01001 	mov	r1, #1	; 0x1
  4faf70:	e5933000 	ldr	r3, [r3]
  4faf74:	e1a0e00f 	mov	lr, pc
  4faf78:	e593f054 	ldr	pc, [r3, #84]
  4faf7c:	e5943030 	ldr	r3, [r4, #48]
  4faf80:	e513100c 	ldr	r1, [r3, #-12]
  4faf84:	e3510000 	cmp	r1, #0	; 0x0
  4faf88:	0a000029 	beq	4fb034 <_ZN8TrainCar4showEv+0xe0>
  4faf8c:	e3a01000 	mov	r1, #0	; 0x0
  4faf90:	e3a03001 	mov	r3, #1	; 0x1
  4faf94:	e594c000 	ldr	ip, [r4]
  4faf98:	e1a00004 	mov	r0, r4
  4faf9c:	e1a02001 	mov	r2, r1
  4fafa0:	e1a0e00f 	mov	lr, pc
  4fafa4:	e59cf004 	ldr	pc, [ip, #4]
  4fafa8:	e5943024 	ldr	r3, [r4, #36]
  4fafac:	e3530000 	cmp	r3, #0	; 0x0
  4fafb0:	0a000006 	beq	4fafd0 <_ZN8TrainCar4showEv+0x7c>
  4fafb4:	e59f30b4 	ldr	r3, [pc, #180]	; 4fb070 <_ZN8TrainCar4showEv+0x11c>
  4fafb8:	e79f0003 	ldr	r0, [pc, r3]
  4fafbc:	ebfbcc8d 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4fafc0:	e2841024 	add	r1, r4, #36	; 0x24
  4fafc4:	e5903000 	ldr	r3, [r0]
  4fafc8:	e1a0e00f 	mov	lr, pc
  4fafcc:	e593f070 	ldr	pc, [r3, #112]
  4fafd0:	e5943034 	ldr	r3, [r4, #52]
  4fafd4:	e1a01004 	mov	r1, r4
  4fafd8:	e5942008 	ldr	r2, [r4, #8]
  4fafdc:	e1a00003 	mov	r0, r3
  4fafe0:	e3822002 	orr	r2, r2, #2	; 0x2
  4fafe4:	e5842008 	str	r2, [r4, #8]
  4fafe8:	e5933000 	ldr	r3, [r3]
  4fafec:	e1a0e00f 	mov	lr, pc
  4faff0:	e593f00c 	ldr	pc, [r3, #12]
  4faff4:	e594000c 	ldr	r0, [r4, #12]
  4faff8:	e1a01004 	mov	r1, r4
  4faffc:	e3a02000 	mov	r2, #0	; 0x0
  4fb000:	eb038b14 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4fb004:	e5d430ee 	ldrb	r3, [r4, #238]
  4fb008:	e3530000 	cmp	r3, #0	; 0x0
  4fb00c:	08bd8010 	popeq	{r4, pc}
  4fb010:	e59400b0 	ldr	r0, [r4, #176]
  4fb014:	e3500000 	cmp	r0, #0	; 0x0
  4fb018:	08bd8010 	popeq	{r4, pc}
  4fb01c:	e1d030b4 	ldrh	r3, [r0, #4]
  4fb020:	e3130901 	tst	r3, #16384	; 0x4000
  4fb024:	18bd8010 	popne	{r4, pc}
  4fb028:	e3a01001 	mov	r1, #1	; 0x1
  4fb02c:	e8bd4010 	pop	{r4, lr}
  4fb030:	ea11bd07 	b	96a454 <_ZN6b2Body9SetActiveEb>
  4fb034:	e5943000 	ldr	r3, [r4]
  4fb038:	e1a00004 	mov	r0, r4
  4fb03c:	e1a0e00f 	mov	lr, pc
  4fb040:	e593f13c 	ldr	pc, [r3, #316]
  4fb044:	eaffffd0 	b	4faf8c <_ZN8TrainCar4showEv+0x38>
  4fb048:	e59f0024 	ldr	r0, [pc, #36]	; 4fb074 <_ZN8TrainCar4showEv+0x120>
  4fb04c:	e3a010a6 	mov	r1, #166	; 0xa6
  4fb050:	e59f2020 	ldr	r2, [pc, #32]	; 4fb078 <_ZN8TrainCar4showEv+0x124>
  4fb054:	e59f3020 	ldr	r3, [pc, #32]	; 4fb07c <_ZN8TrainCar4showEv+0x128>
  4fb058:	e08f0000 	add	r0, pc, r0
  4fb05c:	e08f2002 	add	r2, pc, r2
  4fb060:	e08f3003 	add	r3, pc, r3
  4fb064:	ebf9d8c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fb068:	e5943024 	ldr	r3, [r4, #36]
  4fb06c:	eaffffbd 	b	4faf68 <_ZN8TrainCar4showEv+0x14>
  4fb070:	0098caa0 	.word	0x0098caa0
  4fb074:	0082ed3c 	.word	0x0082ed3c
  4fb078:	00849a24 	.word	0x00849a24
  4fb07c:	0082ed70 	.word	0x0082ed70
