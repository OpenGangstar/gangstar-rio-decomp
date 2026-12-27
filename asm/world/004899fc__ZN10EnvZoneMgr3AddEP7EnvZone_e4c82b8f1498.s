/* _ZN10EnvZoneMgr3AddEP7EnvZone
 * EnvZoneMgr::Add(EnvZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7731
 * Address: 0x004899fc  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7731
 * Status: analysis listing
 */

004899fc <_ZN10EnvZoneMgr3AddEP7EnvZone>:
  4899fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  489a00:	e5905024 	ldr	r5, [r0, #36]
  489a04:	e5906028 	ldr	r6, [r0, #40]
  489a08:	e1a04000 	mov	r4, r0
  489a0c:	e1a07001 	mov	r7, r1
  489a10:	e1550006 	cmp	r5, r6
  489a14:	0a000005 	beq	489a30 <_ZN10EnvZoneMgr3AddEP7EnvZone+0x34>
  489a18:	e3550000 	cmp	r5, #0	; 0x0
  489a1c:	15851000 	strne	r1, [r5]
  489a20:	15905024 	ldrne	r5, [r0, #36]
  489a24:	e2855004 	add	r5, r5, #4	; 0x4
  489a28:	e5805024 	str	r5, [r0, #36]
  489a2c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  489a30:	e59f20fc 	ldr	r2, [pc, #252]	; 489b34 <_ZN10EnvZoneMgr3AddEP7EnvZone+0x138>
  489a34:	e2800020 	add	r0, r0, #32	; 0x20
  489a38:	e3a01001 	mov	r1, #1	; 0x1
  489a3c:	e08f2002 	add	r2, pc, r2
  489a40:	eb002aad 	bl	4944fc <_ZNKSt6vectorIP7EnvZone13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  489a44:	e5943020 	ldr	r3, [r4, #32]
  489a48:	e0633005 	rsb	r3, r3, r5
  489a4c:	e1a09143 	asr	r9, r3, #2
  489a50:	e3500000 	cmp	r0, #0	; 0x0
  489a54:	01a0a000 	moveq	sl, r0
  489a58:	01a0800a 	moveq	r8, sl
  489a5c:	1a00002f 	bne	489b20 <_ZN10EnvZoneMgr3AddEP7EnvZone+0x124>
  489a60:	e0883109 	add	r3, r8, r9, lsl #2
  489a64:	e3530000 	cmp	r3, #0	; 0x0
  489a68:	17887109 	strne	r7, [r8, r9, lsl #2]
  489a6c:	e5941020 	ldr	r1, [r4, #32]
  489a70:	e1550001 	cmp	r5, r1
  489a74:	01a03008 	moveq	r3, r8
  489a78:	0a00000c 	beq	489ab0 <_ZN10EnvZoneMgr3AddEP7EnvZone+0xb4>
  489a7c:	e2810004 	add	r0, r1, #4	; 0x4
  489a80:	e3a03000 	mov	r3, #0	; 0x0
  489a84:	e0600006 	rsb	r0, r0, r6
  489a88:	e3c00003 	bic	r0, r0, #3	; 0x3
  489a8c:	e2800004 	add	r0, r0, #4	; 0x4
  489a90:	e0882003 	add	r2, r8, r3
  489a94:	e3520000 	cmp	r2, #0	; 0x0
  489a98:	17912003 	ldrne	r2, [r1, r3]
  489a9c:	17882003 	strne	r2, [r8, r3]
  489aa0:	e2833004 	add	r3, r3, #4	; 0x4
  489aa4:	e1530000 	cmp	r3, r0
  489aa8:	1afffff8 	bne	489a90 <_ZN10EnvZoneMgr3AddEP7EnvZone+0x94>
  489aac:	e0883003 	add	r3, r8, r3
  489ab0:	e5940024 	ldr	r0, [r4, #36]
  489ab4:	e2836004 	add	r6, r3, #4	; 0x4
  489ab8:	e1550000 	cmp	r5, r0
  489abc:	0a00000d 	beq	489af8 <_ZN10EnvZoneMgr3AddEP7EnvZone+0xfc>
  489ac0:	e1a02005 	mov	r2, r5
  489ac4:	e1a03006 	mov	r3, r6
  489ac8:	e3530000 	cmp	r3, #0	; 0x0
  489acc:	15921000 	ldrne	r1, [r2]
  489ad0:	e2822004 	add	r2, r2, #4	; 0x4
  489ad4:	15831000 	strne	r1, [r3]
  489ad8:	e1500002 	cmp	r0, r2
  489adc:	e2833004 	add	r3, r3, #4	; 0x4
  489ae0:	1afffff8 	bne	489ac8 <_ZN10EnvZoneMgr3AddEP7EnvZone+0xcc>
  489ae4:	e2853004 	add	r3, r5, #4	; 0x4
  489ae8:	e0633000 	rsb	r3, r3, r0
  489aec:	e3c33003 	bic	r3, r3, #3	; 0x3
  489af0:	e2833004 	add	r3, r3, #4	; 0x4
  489af4:	e0866003 	add	r6, r6, r3
  489af8:	e5940020 	ldr	r0, [r4, #32]
  489afc:	e3500000 	cmp	r0, #0	; 0x0
  489b00:	0a000001 	beq	489b0c <_ZN10EnvZoneMgr3AddEP7EnvZone+0x110>
  489b04:	e3a01000 	mov	r1, #0	; 0x0
  489b08:	ebfc0a1c 	bl	38c380 <_Z10CustomFreePvi>
  489b0c:	e088a00a 	add	sl, r8, sl
  489b10:	e5846024 	str	r6, [r4, #36]
  489b14:	e584a028 	str	sl, [r4, #40]
  489b18:	e5848020 	str	r8, [r4, #32]
  489b1c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  489b20:	e1a0a100 	lsl	sl, r0, #2
  489b24:	e1a0000a 	mov	r0, sl
  489b28:	ebfc0a0e 	bl	38c368 <_Z11CustomAllocj>
  489b2c:	e1a08000 	mov	r8, r0
  489b30:	eaffffca 	b	489a60 <_ZN10EnvZoneMgr3AddEP7EnvZone+0x64>
  489b34:	008a0460 	.word	0x008a0460
