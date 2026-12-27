/* _ZN7Mission4drawEv
 * Mission::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19372
 * Address: 0x005ccd00  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 19372
 * Status: analysis listing
 */

005ccd00 <_ZN7Mission4drawEv>:
  5ccd00:	e59f317c 	ldr	r3, [pc, #380]	; 5cce84 <_ZN7Mission4drawEv+0x184>
  5ccd04:	e92d4070 	push	{r4, r5, r6, lr}
  5ccd08:	e79f3003 	ldr	r3, [pc, r3]
  5ccd0c:	e24dd028 	sub	sp, sp, #40	; 0x28
  5ccd10:	e1a04000 	mov	r4, r0
  5ccd14:	e5935000 	ldr	r5, [r3]
  5ccd18:	e28d1024 	add	r1, sp, #36	; 0x24
  5ccd1c:	e28d2020 	add	r2, sp, #32	; 0x20
  5ccd20:	e1a00005 	mov	r0, r5
  5ccd24:	ebf7304f 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  5ccd28:	e3073abc 	movw	r3, #31420	; 0x7abc
  5ccd2c:	e3403001 	movt	r3, #1	; 0x1
  5ccd30:	e594103c 	ldr	r1, [r4, #60]
  5ccd34:	e7952003 	ldr	r2, [r5, r3]
  5ccd38:	e2413001 	sub	r3, r1, #1	; 0x1
  5ccd3c:	e592500c 	ldr	r5, [r2, #12]
  5ccd40:	e3530005 	cmp	r3, #5	; 0x5
  5ccd44:	908ff103 	addls	pc, pc, r3, lsl #2
  5ccd48:	ea00003e 	b	5cce48 <_ZN7Mission4drawEv+0x148>
  5ccd4c:	ea000004 	b	5ccd64 <_ZN7Mission4drawEv+0x64>
  5ccd50:	ea00001e 	b	5ccdd0 <_ZN7Mission4drawEv+0xd0>
  5ccd54:	ea00001f 	b	5ccdd8 <_ZN7Mission4drawEv+0xd8>
  5ccd58:	ea00003a 	b	5cce48 <_ZN7Mission4drawEv+0x148>
  5ccd5c:	ea000039 	b	5cce48 <_ZN7Mission4drawEv+0x148>
  5ccd60:	ea00001a 	b	5ccdd0 <_ZN7Mission4drawEv+0xd0>
  5ccd64:	e594101c 	ldr	r1, [r4, #28]
  5ccd68:	e3510000 	cmp	r1, #0	; 0x0
  5ccd6c:	d3a030ff 	movle	r3, #255	; 0xff
  5ccd70:	da000003 	ble	5ccd84 <_ZN7Mission4drawEv+0x84>
  5ccd74:	e5940018 	ldr	r0, [r4, #24]
  5ccd78:	e0600400 	rsb	r0, r0, r0, lsl #8
  5ccd7c:	ebf6d1eb 	bl	381530 <__aeabi_idiv>
  5ccd80:	e1a03000 	mov	r3, r0
  5ccd84:	e59de024 	ldr	lr, [sp, #36]
  5ccd88:	e3a01000 	mov	r1, #0	; 0x0
  5ccd8c:	e5942020 	ldr	r2, [r4, #32]
  5ccd90:	e7c7101f 	bfc	r1, #0, #8
  5ccd94:	e7cf141f 	bfc	r1, #8, #8
  5ccd98:	e3a0c000 	mov	ip, #0	; 0x0
  5ccd9c:	e3520001 	cmp	r2, #1	; 0x1
  5ccda0:	e58de018 	str	lr, [sp, #24]
  5ccda4:	e59de020 	ldr	lr, [sp, #32]
  5ccda8:	026330ff 	rsbeq	r3, r3, #255	; 0xff
  5ccdac:	e7d7181f 	bfc	r1, #16, #8
  5ccdb0:	e1a00005 	mov	r0, r5
  5ccdb4:	e7df1c13 	bfi	r1, r3, #24, #8
  5ccdb8:	e28d2010 	add	r2, sp, #16	; 0x10
  5ccdbc:	e1a0300c 	mov	r3, ip
  5ccdc0:	e58de01c 	str	lr, [sp, #28]
  5ccdc4:	e58dc010 	str	ip, [sp, #16]
  5ccdc8:	e58dc014 	str	ip, [sp, #20]
  5ccdcc:	eb0745a5 	bl	79e468 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  5ccdd0:	e28dd028 	add	sp, sp, #40	; 0x28
  5ccdd4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ccdd8:	e594101c 	ldr	r1, [r4, #28]
  5ccddc:	e3510000 	cmp	r1, #0	; 0x0
  5ccde0:	d3a03000 	movle	r3, #0	; 0x0
  5ccde4:	da000003 	ble	5ccdf8 <_ZN7Mission4drawEv+0xf8>
  5ccde8:	e5940018 	ldr	r0, [r4, #24]
  5ccdec:	e0600400 	rsb	r0, r0, r0, lsl #8
  5ccdf0:	ebf6d1ce 	bl	381530 <__aeabi_idiv>
  5ccdf4:	e1a03000 	mov	r3, r0
  5ccdf8:	e59de024 	ldr	lr, [sp, #36]
  5ccdfc:	e3a01000 	mov	r1, #0	; 0x0
  5cce00:	e5942020 	ldr	r2, [r4, #32]
  5cce04:	e7c7101f 	bfc	r1, #0, #8
  5cce08:	e7cf141f 	bfc	r1, #8, #8
  5cce0c:	e3a0c000 	mov	ip, #0	; 0x0
  5cce10:	e3520001 	cmp	r2, #1	; 0x1
  5cce14:	e58de008 	str	lr, [sp, #8]
  5cce18:	e59de020 	ldr	lr, [sp, #32]
  5cce1c:	026330ff 	rsbeq	r3, r3, #255	; 0xff
  5cce20:	e7d7181f 	bfc	r1, #16, #8
  5cce24:	e1a00005 	mov	r0, r5
  5cce28:	e7df1c13 	bfi	r1, r3, #24, #8
  5cce2c:	e1a0200d 	mov	r2, sp
  5cce30:	e1a0300c 	mov	r3, ip
  5cce34:	e58de00c 	str	lr, [sp, #12]
  5cce38:	e58dc000 	str	ip, [sp]
  5cce3c:	e58dc004 	str	ip, [sp, #4]
  5cce40:	eb074588 	bl	79e468 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  5cce44:	eaffffe1 	b	5ccdd0 <_ZN7Mission4drawEv+0xd0>
  5cce48:	e59430a4 	ldr	r3, [r4, #164]
  5cce4c:	e3530000 	cmp	r3, #0	; 0x0
  5cce50:	c2846080 	addgt	r6, r4, #128	; 0x80
  5cce54:	c3a05000 	movgt	r5, #0	; 0x0
  5cce58:	daffffdc 	ble	5ccdd0 <_ZN7Mission4drawEv+0xd0>
  5cce5c:	e5b63004 	ldr	r3, [r6, #4]!
  5cce60:	e2855001 	add	r5, r5, #1	; 0x1
  5cce64:	e1a00003 	mov	r0, r3
  5cce68:	e5933000 	ldr	r3, [r3]
  5cce6c:	e1a0e00f 	mov	lr, pc
  5cce70:	e593f00c 	ldr	pc, [r3, #12]
  5cce74:	e59430a4 	ldr	r3, [r4, #164]
  5cce78:	e1530005 	cmp	r3, r5
  5cce7c:	cafffff6 	bgt	5cce5c <_ZN7Mission4drawEv+0x15c>
  5cce80:	eaffffd2 	b	5ccdd0 <_ZN7Mission4drawEv+0xd0>
  5cce84:	008bcf7c 	.word	0x008bcf7c
