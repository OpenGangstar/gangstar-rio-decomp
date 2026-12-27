/* _ZN8ArmorBar6updateEd
 * ArmorBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10631
 * Address: 0x004282f4  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10631
 * Status: analysis listing
 */

004282f4 <_ZN8ArmorBar6updateEd>:
  4282f4:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  4282f8:	e1a09003 	mov	r9, r3
  4282fc:	e59f3098 	ldr	r3, [pc, #152]	; 42839c <_ZN8ArmorBar6updateEd+0xa8>
  428300:	e1a04000 	mov	r4, r0
  428304:	e1a08002 	mov	r8, r2
  428308:	e79f3003 	ldr	r3, [pc, r3]
  42830c:	e5933000 	ldr	r3, [r3]
  428310:	e3530000 	cmp	r3, #0	; 0x0
  428314:	0a000018 	beq	42837c <_ZN8ArmorBar6updateEd+0x88>
  428318:	e59318a4 	ldr	r1, [r3, #2212]
  42831c:	e3510000 	cmp	r1, #0	; 0x0
  428320:	da000015 	ble	42837c <_ZN8ArmorBar6updateEd+0x88>
  428324:	e59368a0 	ldr	r6, [r3, #2208]
  428328:	e5905068 	ldr	r5, [r0, #104]
  42832c:	e0000695 	mul	r0, r5, r6
  428330:	ebfd647e 	bl	381530 <__aeabi_idiv>
  428334:	e3560000 	cmp	r6, #0	; 0x0
  428338:	e0600005 	rsb	r0, r0, r5
  42833c:	e5840080 	str	r0, [r4, #128]
  428340:	e0605005 	rsb	r5, r0, r5
  428344:	e5845088 	str	r5, [r4, #136]
  428348:	da000003 	ble	42835c <_ZN8ArmorBar6updateEd+0x68>
  42834c:	ebfd89e9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428350:	ebffefbf 	bl	424254 <_ZNK11CHudManager12isInDriveHudEv>
  428354:	e3500000 	cmp	r0, #0	; 0x0
  428358:	0a00000b 	beq	42838c <_ZN8ArmorBar6updateEd+0x98>
  42835c:	e5943024 	ldr	r3, [r4, #36]
  428360:	e3c33001 	bic	r3, r3, #1	; 0x1
  428364:	e5843024 	str	r3, [r4, #36]
  428368:	e1a00004 	mov	r0, r4
  42836c:	e1a02008 	mov	r2, r8
  428370:	e1a03009 	mov	r3, r9
  428374:	e8bd4370 	pop	{r4, r5, r6, r8, r9, lr}
  428378:	ea0007f5 	b	42a354 <_ZN5Gauge6updateEd>
  42837c:	e5943024 	ldr	r3, [r4, #36]
  428380:	e3c33001 	bic	r3, r3, #1	; 0x1
  428384:	e5843024 	str	r3, [r4, #36]
  428388:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  42838c:	e5943024 	ldr	r3, [r4, #36]
  428390:	e3833001 	orr	r3, r3, #1	; 0x1
  428394:	e5843024 	str	r3, [r4, #36]
  428398:	eafffff2 	b	428368 <_ZN8ArmorBar6updateEd+0x74>
  42839c:	00a608e4 	.word	0x00a608e4
