/* _ZN4Shop7triggerEb
 * Shop::trigger(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21967
 * Address: 0x0062fce4  Size: 0x32c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21967
 * Status: analysis listing
 */

0062fce4 <_ZN4Shop7triggerEb>:
  62fce4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  62fce8:	e5903008 	ldr	r3, [r0, #8]
  62fcec:	e59f42e8 	ldr	r4, [pc, #744]	; 62ffdc <_ZN4Shop7triggerEb+0x2f8>
  62fcf0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  62fcf4:	e3130002 	tst	r3, #2	; 0x2
  62fcf8:	e1a05000 	mov	r5, r0
  62fcfc:	e08f4004 	add	r4, pc, r4
  62fd00:	0a00001e 	beq	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62fd04:	e3510000 	cmp	r1, #0	; 0x0
  62fd08:	e5c010a0 	strb	r1, [r0, #160]
  62fd0c:	0a00001b 	beq	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62fd10:	e590109c 	ldr	r1, [r0, #156]
  62fd14:	e3710001 	cmn	r1, #1	; 0x1
  62fd18:	0a00000d 	beq	62fd54 <_ZN4Shop7triggerEb+0x70>
  62fd1c:	e59f32bc 	ldr	r3, [pc, #700]	; 62ffe0 <_ZN4Shop7triggerEb+0x2fc>
  62fd20:	e7947003 	ldr	r7, [r4, r3]
  62fd24:	e5973000 	ldr	r3, [r7]
  62fd28:	e3130001 	tst	r3, #1	; 0x1
  62fd2c:	0a00001a 	beq	62fd9c <_ZN4Shop7triggerEb+0xb8>
  62fd30:	e59f62ac 	ldr	r6, [pc, #684]	; 62ffe4 <_ZN4Shop7triggerEb+0x300>
  62fd34:	e7940006 	ldr	r0, [r4, r6]
  62fd38:	e3a02000 	mov	r2, #0	; 0x0
  62fd3c:	ebfc9a6f 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  62fd40:	e1a06000 	mov	r6, r0
  62fd44:	ebf94e50 	bl	48368c <_ZN6Script3runEv>
  62fd48:	e1a00006 	mov	r0, r6
  62fd4c:	e3a01000 	mov	r1, #0	; 0x0
  62fd50:	ebf94d37 	bl	483234 <_ZN6Script6updateEi>
  62fd54:	e5953050 	ldr	r3, [r5, #80]
  62fd58:	e3530096 	cmp	r3, #150	; 0x96
  62fd5c:	0a000014 	beq	62fdb4 <_ZN4Shop7triggerEb+0xd0>
  62fd60:	e3530097 	cmp	r3, #151	; 0x97
  62fd64:	0a000007 	beq	62fd88 <_ZN4Shop7triggerEb+0xa4>
  62fd68:	e3530094 	cmp	r3, #148	; 0x94
  62fd6c:	1a000003 	bne	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62fd70:	e59f3270 	ldr	r3, [pc, #624]	; 62ffe8 <_ZN4Shop7triggerEb+0x304>
  62fd74:	e5951098 	ldr	r1, [r5, #152]
  62fd78:	e7940003 	ldr	r0, [r4, r3]
  62fd7c:	ebf8c263 	bl	460710 <_ZN18AchievementManager19recordShopCarRentalEi>
  62fd80:	e28dd00c 	add	sp, sp, #12	; 0xc
  62fd84:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  62fd88:	e59f3258 	ldr	r3, [pc, #600]	; 62ffe8 <_ZN4Shop7triggerEb+0x304>
  62fd8c:	e5951098 	ldr	r1, [r5, #152]
  62fd90:	e7940003 	ldr	r0, [r4, r3]
  62fd94:	ebf8c25a 	bl	460704 <_ZN18AchievementManager16recordShopWeaponEi>
  62fd98:	eafffff8 	b	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62fd9c:	e1a00007 	mov	r0, r7
  62fda0:	ebf50444 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62fda4:	e3500000 	cmp	r0, #0	; 0x0
  62fda8:	1a000060 	bne	62ff30 <_ZN4Shop7triggerEb+0x24c>
  62fdac:	e595109c 	ldr	r1, [r5, #156]
  62fdb0:	eaffffde 	b	62fd30 <_ZN4Shop7triggerEb+0x4c>
  62fdb4:	e59f3230 	ldr	r3, [pc, #560]	; 62ffec <_ZN4Shop7triggerEb+0x308>
  62fdb8:	e7943003 	ldr	r3, [r4, r3]
  62fdbc:	e5937000 	ldr	r7, [r3]
  62fdc0:	e1a00007 	mov	r0, r7
  62fdc4:	e5973000 	ldr	r3, [r7]
  62fdc8:	e1a0e00f 	mov	lr, pc
  62fdcc:	e593f140 	ldr	pc, [r3, #320]
  62fdd0:	e2505000 	subs	r5, r0, #0	; 0x0
  62fdd4:	0affffe9 	beq	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62fdd8:	e5953000 	ldr	r3, [r5]
  62fddc:	e1a0e00f 	mov	lr, pc
  62fde0:	e593f094 	ldr	pc, [r3, #148]
  62fde4:	e5953000 	ldr	r3, [r5]
  62fde8:	e1a06000 	mov	r6, r0
  62fdec:	e1a00005 	mov	r0, r5
  62fdf0:	e1a0e00f 	mov	lr, pc
  62fdf4:	e593f090 	ldr	pc, [r3, #144]
  62fdf8:	e1560000 	cmp	r6, r0
  62fdfc:	0a00006a 	beq	62ffac <_ZN4Shop7triggerEb+0x2c8>
  62fe00:	e5953000 	ldr	r3, [r5]
  62fe04:	e1a00005 	mov	r0, r5
  62fe08:	e1a0e00f 	mov	lr, pc
  62fe0c:	e593f090 	ldr	pc, [r3, #144]
  62fe10:	e3500000 	cmp	r0, #0	; 0x0
  62fe14:	daffffd9 	ble	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62fe18:	e5953000 	ldr	r3, [r5]
  62fe1c:	e1a00005 	mov	r0, r5
  62fe20:	e5956318 	ldr	r6, [r5, #792]
  62fe24:	e1a0e00f 	mov	lr, pc
  62fe28:	e593f090 	ldr	pc, [r3, #144]
  62fe2c:	e5953000 	ldr	r3, [r5]
  62fe30:	e1a0a000 	mov	sl, r0
  62fe34:	e1a00005 	mov	r0, r5
  62fe38:	e1a0e00f 	mov	lr, pc
  62fe3c:	e593f094 	ldr	pc, [r3, #148]
  62fe40:	e5953000 	ldr	r3, [r5]
  62fe44:	e1a08000 	mov	r8, r0
  62fe48:	e1a00005 	mov	r0, r5
  62fe4c:	e1a0e00f 	mov	lr, pc
  62fe50:	e593f090 	ldr	pc, [r3, #144]
  62fe54:	e068800a 	rsb	r8, r8, sl
  62fe58:	e1a01000 	mov	r1, r0
  62fe5c:	e0000896 	mul	r0, r6, r8
  62fe60:	ebf545b2 	bl	381530 <__aeabi_idiv>
  62fe64:	e5d73c0c 	ldrb	r3, [r7, #3084]
  62fe68:	e3530000 	cmp	r3, #0	; 0x0
  62fe6c:	e1a06000 	mov	r6, r0
  62fe70:	0a000051 	beq	62ffbc <_ZN4Shop7triggerEb+0x2d8>
  62fe74:	e5953000 	ldr	r3, [r5]
  62fe78:	e1a00005 	mov	r0, r5
  62fe7c:	e1a0e00f 	mov	lr, pc
  62fe80:	e593f108 	ldr	pc, [r3, #264]
  62fe84:	e59f3164 	ldr	r3, [pc, #356]	; 62fff0 <_ZN4Shop7triggerEb+0x30c>
  62fe88:	e7945003 	ldr	r5, [r4, r3]
  62fe8c:	e5953000 	ldr	r3, [r5]
  62fe90:	e3130001 	tst	r3, #1	; 0x1
  62fe94:	0a000033 	beq	62ff68 <_ZN4Shop7triggerEb+0x284>
  62fe98:	e59f7154 	ldr	r7, [pc, #340]	; 62fff4 <_ZN4Shop7triggerEb+0x310>
  62fe9c:	e59f1154 	ldr	r1, [pc, #340]	; 62fff8 <_ZN4Shop7triggerEb+0x314>
  62fea0:	e3a0205f 	mov	r2, #95	; 0x5f
  62fea4:	e3a03001 	mov	r3, #1	; 0x1
  62fea8:	e3a00028 	mov	r0, #40	; 0x28
  62feac:	e08f1001 	add	r1, pc, r1
  62feb0:	e59f5144 	ldr	r5, [pc, #324]	; 62fffc <_ZN4Shop7triggerEb+0x318>
  62feb4:	ebf570fc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62feb8:	e1a08000 	mov	r8, r0
  62febc:	ebf6282e 	bl	3b9f7c <_ZN15GSCarRentalMenuC1Ev>
  62fec0:	e7940007 	ldr	r0, [r4, r7]
  62fec4:	e1a01008 	mov	r1, r8
  62fec8:	ebf5d8cd 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  62fecc:	e59f312c 	ldr	r3, [pc, #300]	; 630000 <_ZN4Shop7triggerEb+0x31c>
  62fed0:	e7945005 	ldr	r5, [r4, r5]
  62fed4:	e28d2008 	add	r2, sp, #8	; 0x8
  62fed8:	e588600c 	str	r6, [r8, #12]
  62fedc:	e3a0c001 	mov	ip, #1	; 0x1
  62fee0:	e7943003 	ldr	r3, [r4, r3]
  62fee4:	e285100c 	add	r1, r5, #12	; 0xc
  62fee8:	e1a00008 	mov	r0, r8
  62feec:	e5221004 	str	r1, [r2, #-4]!
  62fef0:	e3a01000 	mov	r1, #0	; 0x0
  62fef4:	e5c3c000 	strb	ip, [r3]
  62fef8:	ebf62871 	bl	3ba0c4 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  62fefc:	e59d4004 	ldr	r4, [sp, #4]
  62ff00:	e244400c 	sub	r4, r4, #12	; 0xc
  62ff04:	e1540005 	cmp	r4, r5
  62ff08:	0affff9c 	beq	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62ff0c:	e2840008 	add	r0, r4, #8	; 0x8
  62ff10:	e3e01000 	mvn	r1, #0	; 0x0
  62ff14:	eb194ff1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62ff18:	e3500000 	cmp	r0, #0	; 0x0
  62ff1c:	caffff97 	bgt	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62ff20:	e1a00004 	mov	r0, r4
  62ff24:	e3a01000 	mov	r1, #0	; 0x0
  62ff28:	ebf57114 	bl	38c380 <_Z10CustomFreePvi>
  62ff2c:	eaffff93 	b	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62ff30:	e59f60ac 	ldr	r6, [pc, #172]	; 62ffe4 <_ZN4Shop7triggerEb+0x300>
  62ff34:	e7948006 	ldr	r8, [r4, r6]
  62ff38:	e1a00008 	mov	r0, r8
  62ff3c:	ebfc84a7 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  62ff40:	e1a00007 	mov	r0, r7
  62ff44:	ebf50489 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62ff48:	e59f30b4 	ldr	r3, [pc, #180]	; 630004 <_ZN4Shop7triggerEb+0x320>
  62ff4c:	e1a00008 	mov	r0, r8
  62ff50:	e7941003 	ldr	r1, [r4, r3]
  62ff54:	e59f30ac 	ldr	r3, [pc, #172]	; 630008 <_ZN4Shop7triggerEb+0x324>
  62ff58:	e7942003 	ldr	r2, [r4, r3]
  62ff5c:	ebf502af 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62ff60:	e595109c 	ldr	r1, [r5, #156]
  62ff64:	eaffff72 	b	62fd34 <_ZN4Shop7triggerEb+0x50>
  62ff68:	e1a00005 	mov	r0, r5
  62ff6c:	ebf503d1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62ff70:	e3500000 	cmp	r0, #0	; 0x0
  62ff74:	0affffc7 	beq	62fe98 <_ZN4Shop7triggerEb+0x1b4>
  62ff78:	e59f7074 	ldr	r7, [pc, #116]	; 62fff4 <_ZN4Shop7triggerEb+0x310>
  62ff7c:	e7948007 	ldr	r8, [r4, r7]
  62ff80:	e1a00008 	mov	r0, r8
  62ff84:	ebf5d82b 	bl	3a6038 <_ZN12StateMachineC1Ev>
  62ff88:	e1a00005 	mov	r0, r5
  62ff8c:	ebf50477 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62ff90:	e59f3074 	ldr	r3, [pc, #116]	; 63000c <_ZN4Shop7triggerEb+0x328>
  62ff94:	e1a00008 	mov	r0, r8
  62ff98:	e7941003 	ldr	r1, [r4, r3]
  62ff9c:	e59f3064 	ldr	r3, [pc, #100]	; 630008 <_ZN4Shop7triggerEb+0x324>
  62ffa0:	e7942003 	ldr	r2, [r4, r3]
  62ffa4:	ebf5029d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62ffa8:	eaffffbb 	b	62fe9c <_ZN4Shop7triggerEb+0x1b8>
  62ffac:	ebf5831b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  62ffb0:	e3031028 	movw	r1, #12328	; 0x3028
  62ffb4:	ebfc940e 	bl	554ff4 <_ZN13ScriptManager7messageEi>
  62ffb8:	eaffff70 	b	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62ffbc:	e1a00007 	mov	r0, r7
  62ffc0:	ebfa14db 	bl	4b5334 <_ZN6Player7getCashEv>
  62ffc4:	e1560000 	cmp	r6, r0
  62ffc8:	daffffa9 	ble	62fe74 <_ZN4Shop7triggerEb+0x190>
  62ffcc:	ebf58313 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  62ffd0:	e3031027 	movw	r1, #12327	; 0x3027
  62ffd4:	ebfc9406 	bl	554ff4 <_ZN13ScriptManager7messageEi>
  62ffd8:	eaffff68 	b	62fd80 <_ZN4Shop7triggerEb+0x9c>
  62ffdc:	008557a8 	.word	0x008557a8
  62ffe0:	00001684 	.word	0x00001684
  62ffe4:	00000e9c 	.word	0x00000e9c
  62ffe8:	00001670 	.word	0x00001670
  62ffec:	00003748 	.word	0x00003748
  62fff0:	00003298 	.word	0x00003298
  62fff4:	00000d38 	.word	0x00000d38
  62fff8:	006fa5a4 	.word	0x006fa5a4
  62fffc:	000041b8 	.word	0x000041b8
  630000:	00000838 	.word	0x00000838
  630004:	00004830 	.word	0x00004830
  630008:	00001838 	.word	0x00001838
  63000c:	000044b4 	.word	0x000044b4
