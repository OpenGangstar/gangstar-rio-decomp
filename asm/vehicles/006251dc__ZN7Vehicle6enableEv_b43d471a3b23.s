/* _ZN7Vehicle6enableEv
 * Vehicle::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16094
 * Address: 0x006251dc  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 16094
 * Status: analysis listing
 */

006251dc <_ZN7Vehicle6enableEv>:
  6251dc:	e59f30dc 	ldr	r3, [pc, #220]	; 6252c0 <_ZN7Vehicle6enableEv+0xe4>
  6251e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  6251e4:	e79f3003 	ldr	r3, [pc, r3]
  6251e8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  6251ec:	e1a04000 	mov	r4, r0
  6251f0:	e5d33000 	ldrb	r3, [r3]
  6251f4:	e3530000 	cmp	r3, #0	; 0x0
  6251f8:	1a000001 	bne	625204 <_ZN7Vehicle6enableEv+0x28>
  6251fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  625200:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  625204:	ebf69bfa 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  625208:	e1a05000 	mov	r5, r0
  62520c:	e1a00004 	mov	r0, r4
  625210:	ebf69b8b 	bl	3cc044 <_ZN11LevelObject6enableEv>
  625214:	e5943518 	ldr	r3, [r4, #1304]
  625218:	e3550000 	cmp	r5, #0	; 0x0
  62521c:	e3c33201 	bic	r3, r3, #268435456	; 0x10000000
  625220:	e5843518 	str	r3, [r4, #1304]
  625224:	0a000005 	beq	625240 <_ZN7Vehicle6enableEv+0x64>
  625228:	e1a00004 	mov	r0, r4
  62522c:	e3a01000 	mov	r1, #0	; 0x0
  625230:	eb001168 	bl	6297d8 <_ZN7Vehicle6repairEb>
  625234:	e3a03000 	mov	r3, #0	; 0x0
  625238:	e5c435c8 	strb	r3, [r4, #1480]
  62523c:	eaffffee 	b	6251fc <_ZN7Vehicle6enableEv+0x20>
  625240:	e5943000 	ldr	r3, [r4]
  625244:	e1a00004 	mov	r0, r4
  625248:	e1a0e00f 	mov	lr, pc
  62524c:	e593f0c8 	ldr	pc, [r3, #200]
  625250:	e59430e0 	ldr	r3, [r4, #224]
  625254:	e3530000 	cmp	r3, #0	; 0x0
  625258:	0a000014 	beq	6252b0 <_ZN7Vehicle6enableEv+0xd4>
  62525c:	e59f3060 	ldr	r3, [pc, #96]	; 6252c4 <_ZN7Vehicle6enableEv+0xe8>
  625260:	e28d5004 	add	r5, sp, #4	; 0x4
  625264:	e79f0003 	ldr	r0, [pc, r3]
  625268:	ebf723e2 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  62526c:	e59410e0 	ldr	r1, [r4, #224]
  625270:	e1a06000 	mov	r6, r0
  625274:	e1a00005 	mov	r0, r5
  625278:	e5963000 	ldr	r3, [r6]
  62527c:	e5937070 	ldr	r7, [r3, #112]
  625280:	eb0028a4 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  625284:	e1a01005 	mov	r1, r5
  625288:	e1a00006 	mov	r0, r6
  62528c:	e12fff37 	blx	r7
  625290:	e1a00005 	mov	r0, r5
  625294:	ebf73e89 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  625298:	e59430e0 	ldr	r3, [r4, #224]
  62529c:	e3a01001 	mov	r1, #1	; 0x1
  6252a0:	e1a00003 	mov	r0, r3
  6252a4:	e5933000 	ldr	r3, [r3]
  6252a8:	e1a0e00f 	mov	lr, pc
  6252ac:	e593f054 	ldr	pc, [r3, #84]
  6252b0:	e5943008 	ldr	r3, [r4, #8]
  6252b4:	e3833004 	orr	r3, r3, #4	; 0x4
  6252b8:	e5843008 	str	r3, [r4, #8]
  6252bc:	eaffffd9 	b	625228 <_ZN7Vehicle6enableEv+0x4c>
  6252c0:	00864cd4 	.word	0x00864cd4
  6252c4:	008627f4 	.word	0x008627f4
