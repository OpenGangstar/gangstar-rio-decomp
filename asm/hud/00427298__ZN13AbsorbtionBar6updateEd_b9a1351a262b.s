/* _ZN13AbsorbtionBar6updateEd
 * AbsorbtionBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4051
 * Address: 0x00427298  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4051
 * Status: analysis listing
 */

00427298 <_ZN13AbsorbtionBar6updateEd>:
  427298:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  42729c:	e1a09003 	mov	r9, r3
  4272a0:	e59f3098 	ldr	r3, [pc, #152]	; 427340 <_ZN13AbsorbtionBar6updateEd+0xa8>
  4272a4:	e1a04000 	mov	r4, r0
  4272a8:	e1a08002 	mov	r8, r2
  4272ac:	e79f3003 	ldr	r3, [pc, r3]
  4272b0:	e5933000 	ldr	r3, [r3]
  4272b4:	e3530000 	cmp	r3, #0	; 0x0
  4272b8:	0a000018 	beq	427320 <_ZN13AbsorbtionBar6updateEd+0x88>
  4272bc:	e59318ac 	ldr	r1, [r3, #2220]
  4272c0:	e3510000 	cmp	r1, #0	; 0x0
  4272c4:	da000015 	ble	427320 <_ZN13AbsorbtionBar6updateEd+0x88>
  4272c8:	e59368a8 	ldr	r6, [r3, #2216]
  4272cc:	e5905068 	ldr	r5, [r0, #104]
  4272d0:	e0000695 	mul	r0, r5, r6
  4272d4:	ebfd6895 	bl	381530 <__aeabi_idiv>
  4272d8:	e3560000 	cmp	r6, #0	; 0x0
  4272dc:	e0600005 	rsb	r0, r0, r5
  4272e0:	e5840080 	str	r0, [r4, #128]
  4272e4:	e0605005 	rsb	r5, r0, r5
  4272e8:	e5845088 	str	r5, [r4, #136]
  4272ec:	da000003 	ble	427300 <_ZN13AbsorbtionBar6updateEd+0x68>
  4272f0:	ebfd8e00 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4272f4:	ebfff3d6 	bl	424254 <_ZNK11CHudManager12isInDriveHudEv>
  4272f8:	e3500000 	cmp	r0, #0	; 0x0
  4272fc:	0a00000b 	beq	427330 <_ZN13AbsorbtionBar6updateEd+0x98>
  427300:	e5943024 	ldr	r3, [r4, #36]
  427304:	e3c33001 	bic	r3, r3, #1	; 0x1
  427308:	e5843024 	str	r3, [r4, #36]
  42730c:	e1a00004 	mov	r0, r4
  427310:	e1a02008 	mov	r2, r8
  427314:	e1a03009 	mov	r3, r9
  427318:	e8bd4370 	pop	{r4, r5, r6, r8, r9, lr}
  42731c:	ea000c0c 	b	42a354 <_ZN5Gauge6updateEd>
  427320:	e5943024 	ldr	r3, [r4, #36]
  427324:	e3c33001 	bic	r3, r3, #1	; 0x1
  427328:	e5843024 	str	r3, [r4, #36]
  42732c:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  427330:	e5943024 	ldr	r3, [r4, #36]
  427334:	e3833001 	orr	r3, r3, #1	; 0x1
  427338:	e5843024 	str	r3, [r4, #36]
  42733c:	eafffff2 	b	42730c <_ZN13AbsorbtionBar6updateEd+0x74>
  427340:	00a61940 	.word	0x00a61940
