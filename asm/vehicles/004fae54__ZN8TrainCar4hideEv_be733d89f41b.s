/* _ZN8TrainCar4hideEv
 * TrainCar::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2988
 * Address: 0x004fae54  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2988
 * Status: analysis listing
 */

004fae54 <_ZN8TrainCar4hideEv>:
  4fae54:	e92d4010 	push	{r4, lr}
  4fae58:	e5903024 	ldr	r3, [r0, #36]
  4fae5c:	e1a04000 	mov	r4, r0
  4fae60:	e3530000 	cmp	r3, #0	; 0x0
  4fae64:	0a000028 	beq	4faf0c <_ZN8TrainCar4hideEv+0xb8>
  4fae68:	e1a00003 	mov	r0, r3
  4fae6c:	e3a01000 	mov	r1, #0	; 0x0
  4fae70:	e5933000 	ldr	r3, [r3]
  4fae74:	e1a0e00f 	mov	lr, pc
  4fae78:	e593f054 	ldr	pc, [r3, #84]
  4fae7c:	e5943000 	ldr	r3, [r4]
  4fae80:	e1a00004 	mov	r0, r4
  4fae84:	e1a0e00f 	mov	lr, pc
  4fae88:	e593f008 	ldr	pc, [r3, #8]
  4fae8c:	e5943024 	ldr	r3, [r4, #36]
  4fae90:	e3530000 	cmp	r3, #0	; 0x0
  4fae94:	0a000003 	beq	4faea8 <_ZN8TrainCar4hideEv+0x54>
  4fae98:	e1a00003 	mov	r0, r3
  4fae9c:	e5933000 	ldr	r3, [r3]
  4faea0:	e1a0e00f 	mov	lr, pc
  4faea4:	e593f07c 	ldr	pc, [r3, #124]
  4faea8:	e5943034 	ldr	r3, [r4, #52]
  4faeac:	e1a01004 	mov	r1, r4
  4faeb0:	e5942008 	ldr	r2, [r4, #8]
  4faeb4:	e1a00003 	mov	r0, r3
  4faeb8:	e3c22002 	bic	r2, r2, #2	; 0x2
  4faebc:	e5842008 	str	r2, [r4, #8]
  4faec0:	e5933000 	ldr	r3, [r3]
  4faec4:	e1a0e00f 	mov	lr, pc
  4faec8:	e593f00c 	ldr	pc, [r3, #12]
  4faecc:	e594000c 	ldr	r0, [r4, #12]
  4faed0:	e1a01004 	mov	r1, r4
  4faed4:	e3a02001 	mov	r2, #1	; 0x1
  4faed8:	eb038b5e 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4faedc:	e5d430ee 	ldrb	r3, [r4, #238]
  4faee0:	e3530000 	cmp	r3, #0	; 0x0
  4faee4:	08bd8010 	popeq	{r4, pc}
  4faee8:	e59400b0 	ldr	r0, [r4, #176]
  4faeec:	e3500000 	cmp	r0, #0	; 0x0
  4faef0:	08bd8010 	popeq	{r4, pc}
  4faef4:	e1d030b4 	ldrh	r3, [r0, #4]
  4faef8:	e3130901 	tst	r3, #16384	; 0x4000
  4faefc:	08bd8010 	popeq	{r4, pc}
  4faf00:	e3a01000 	mov	r1, #0	; 0x0
  4faf04:	e8bd4010 	pop	{r4, lr}
  4faf08:	ea11bd51 	b	96a454 <_ZN6b2Body9SetActiveEb>
  4faf0c:	e59f0020 	ldr	r0, [pc, #32]	; 4faf34 <_ZN8TrainCar4hideEv+0xe0>
  4faf10:	e3a010a6 	mov	r1, #166	; 0xa6
  4faf14:	e59f201c 	ldr	r2, [pc, #28]	; 4faf38 <_ZN8TrainCar4hideEv+0xe4>
  4faf18:	e59f301c 	ldr	r3, [pc, #28]	; 4faf3c <_ZN8TrainCar4hideEv+0xe8>
  4faf1c:	e08f0000 	add	r0, pc, r0
  4faf20:	e08f2002 	add	r2, pc, r2
  4faf24:	e08f3003 	add	r3, pc, r3
  4faf28:	ebf9d914 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4faf2c:	e5943024 	ldr	r3, [r4, #36]
  4faf30:	eaffffcc 	b	4fae68 <_ZN8TrainCar4hideEv+0x14>
  4faf34:	0082ee78 	.word	0x0082ee78
  4faf38:	00849b60 	.word	0x00849b60
  4faf3c:	0082eeac 	.word	0x0082eeac
