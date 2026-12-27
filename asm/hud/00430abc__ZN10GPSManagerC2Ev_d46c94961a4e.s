/* _ZN10GPSManagerC2Ev
 * GPSManager::GPSManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13542
 * Address: 0x00430abc  Size: 0x34c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13542
 * Status: analysis listing
 */

00430abc <_ZN10GPSManagerC2Ev>:
  430abc:	eeb77a00 	fconsts	s14, #112
  430ac0:	eddf7ac5 	flds	s15, [pc, #788]
  430ac4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  430ac8:	edc07a07 	fsts	s15, [r0, #28]
  430acc:	e59f630c 	ldr	r6, [pc, #780]	; 430de0 <_ZN10GPSManagerC2Ev+0x324>
  430ad0:	edc07a04 	fsts	s15, [r0, #16]
  430ad4:	e1a04000 	mov	r4, r0
  430ad8:	e24dd034 	sub	sp, sp, #52	; 0x34
  430adc:	e08f6006 	add	r6, pc, r6
  430ae0:	e3a05000 	mov	r5, #0	; 0x0
  430ae4:	edc07a05 	fsts	s15, [r0, #20]
  430ae8:	edc07a06 	fsts	s15, [r0, #24]
  430aec:	e5805000 	str	r5, [r0]
  430af0:	e1a01006 	mov	r1, r6
  430af4:	e5805004 	str	r5, [r0, #4]
  430af8:	e30024d4 	movw	r2, #1236	; 0x4d4
  430afc:	e580500c 	str	r5, [r0, #12]
  430b00:	e3a03001 	mov	r3, #1	; 0x1
  430b04:	e5c0502c 	strb	r5, [r0, #44]
  430b08:	e28d7008 	add	r7, sp, #8	; 0x8
  430b0c:	ed807a09 	fsts	s14, [r0, #36]
  430b10:	ed807a08 	fsts	s14, [r0, #32]
  430b14:	e5805030 	str	r5, [r0, #48]
  430b18:	e28d8020 	add	r8, sp, #32	; 0x20
  430b1c:	e5805034 	str	r5, [r0, #52]
  430b20:	e5805038 	str	r5, [r0, #56]
  430b24:	e580503c 	str	r5, [r0, #60]
  430b28:	e3a000e0 	mov	r0, #224	; 0xe0
  430b2c:	e5845040 	str	r5, [r4, #64]
  430b30:	e5845044 	str	r5, [r4, #68]
  430b34:	e5845048 	str	r5, [r4, #72]
  430b38:	e584504c 	str	r5, [r4, #76]
  430b3c:	ebfd6dda 	bl	38c2ac <_Z11CustomAllocjPKcii>
  430b40:	e1a0a000 	mov	sl, r0
  430b44:	ebffe931 	bl	42b010 <_ZN3GPSC1Ev>
  430b48:	e1a01006 	mov	r1, r6
  430b4c:	e3a03001 	mov	r3, #1	; 0x1
  430b50:	e30024d5 	movw	r2, #1237	; 0x4d5
  430b54:	e584a000 	str	sl, [r4]
  430b58:	e3a000e0 	mov	r0, #224	; 0xe0
  430b5c:	ebfd6dd2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  430b60:	e1a06000 	mov	r6, r0
  430b64:	ebffe929 	bl	42b010 <_ZN3GPSC1Ev>
  430b68:	e5846004 	str	r6, [r4, #4]
  430b6c:	e28d1028 	add	r1, sp, #40	; 0x28
  430b70:	e5940000 	ldr	r0, [r4]
  430b74:	e3e03000 	mvn	r3, #0	; 0x0
  430b78:	e5cd502c 	strb	r5, [sp, #44]
  430b7c:	e3a02037 	mov	r2, #55	; 0x37
  430b80:	e5cd302b 	strb	r3, [sp, #43]
  430b84:	e5cd302d 	strb	r3, [sp, #45]
  430b88:	e5cd302f 	strb	r3, [sp, #47]
  430b8c:	e5cd302a 	strb	r3, [sp, #42]
  430b90:	e5cd202e 	strb	r2, [sp, #46]
  430b94:	e3a0201e 	mov	r2, #30	; 0x1e
  430b98:	e5cd2028 	strb	r2, [sp, #40]
  430b9c:	e3e0204b 	mvn	r2, #75	; 0x4b
  430ba0:	e5cd2029 	strb	r2, [sp, #41]
  430ba4:	ebfffea7 	bl	430648 <_ZN3GPS8setColorERKN6glitch5video6SColorE>
  430ba8:	e28d102c 	add	r1, sp, #44	; 0x2c
  430bac:	e5940004 	ldr	r0, [r4, #4]
  430bb0:	ebfffea4 	bl	430648 <_ZN3GPS8setColorERKN6glitch5video6SColorE>
  430bb4:	ebfd8283 	bl	3915c8 <_Z14GetVideoDriverv>
  430bb8:	e59f1224 	ldr	r1, [pc, #548]	; 430de4 <_ZN10GPSManagerC2Ev+0x328>
  430bbc:	e1a02005 	mov	r2, r5
  430bc0:	e08f1001 	add	r1, pc, r1
  430bc4:	e1a06000 	mov	r6, r0
  430bc8:	e1a00007 	mov	r0, r7
  430bcc:	eb0e011c 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  430bd0:	e59f3210 	ldr	r3, [pc, #528]	; 430de8 <_ZN10GPSManagerC2Ev+0x32c>
  430bd4:	e1a02006 	mov	r2, r6
  430bd8:	e1a00008 	mov	r0, r8
  430bdc:	e08f3003 	add	r3, pc, r3
  430be0:	e1a01007 	mov	r1, r7
  430be4:	e58d5024 	str	r5, [sp, #36]
  430be8:	e28dc024 	add	ip, sp, #36	; 0x24
  430bec:	e58dc000 	str	ip, [sp]
  430bf0:	eb0e09fa 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  430bf4:	e59d5024 	ldr	r5, [sp, #36]
  430bf8:	e3550000 	cmp	r5, #0	; 0x0
  430bfc:	0a000007 	beq	430c20 <_ZN10GPSManagerC2Ev+0x164>
  430c00:	e5953000 	ldr	r3, [r5]
  430c04:	e3a01001 	mov	r1, #1	; 0x1
  430c08:	e513a00c 	ldr	sl, [r3, #-12]
  430c0c:	e085600a 	add	r6, r5, sl
  430c10:	e2860004 	add	r0, r6, #4	; 0x4
  430c14:	ebfd5817 	bl	386c78 <__aeabi_uwrite8+0x648>
  430c18:	e3500000 	cmp	r0, #0	; 0x0
  430c1c:	0a000042 	beq	430d2c <_ZN10GPSManagerC2Ev+0x270>
  430c20:	e3a02000 	mov	r2, #0	; 0x0
  430c24:	e1a01008 	mov	r1, r8
  430c28:	e28d001c 	add	r0, sp, #28	; 0x1c
  430c2c:	e1a03002 	mov	r3, r2
  430c30:	eb0c6ab8 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  430c34:	e59d601c 	ldr	r6, [sp, #28]
  430c38:	e3560000 	cmp	r6, #0	; 0x0
  430c3c:	0a000002 	beq	430c4c <_ZN10GPSManagerC2Ev+0x190>
  430c40:	e1a00006 	mov	r0, r6
  430c44:	e3a01001 	mov	r1, #1	; 0x1
  430c48:	ebfd57fc 	bl	386c40 <__aeabi_uwrite8+0x610>
  430c4c:	e5945040 	ldr	r5, [r4, #64]
  430c50:	e5846040 	str	r6, [r4, #64]
  430c54:	e3550000 	cmp	r5, #0	; 0x0
  430c58:	0a000007 	beq	430c7c <_ZN10GPSManagerC2Ev+0x1c0>
  430c5c:	e5953000 	ldr	r3, [r5]
  430c60:	e3530002 	cmp	r3, #2	; 0x2
  430c64:	0a000056 	beq	430dc4 <_ZN10GPSManagerC2Ev+0x308>
  430c68:	e1a00005 	mov	r0, r5
  430c6c:	e3a01001 	mov	r1, #1	; 0x1
  430c70:	ebfd5800 	bl	386c78 <__aeabi_uwrite8+0x648>
  430c74:	e3500000 	cmp	r0, #0	; 0x0
  430c78:	0a000026 	beq	430d18 <_ZN10GPSManagerC2Ev+0x25c>
  430c7c:	e59d501c 	ldr	r5, [sp, #28]
  430c80:	e3550000 	cmp	r5, #0	; 0x0
  430c84:	0a000007 	beq	430ca8 <_ZN10GPSManagerC2Ev+0x1ec>
  430c88:	e5953000 	ldr	r3, [r5]
  430c8c:	e3530002 	cmp	r3, #2	; 0x2
  430c90:	0a00004e 	beq	430dd0 <_ZN10GPSManagerC2Ev+0x314>
  430c94:	e1a00005 	mov	r0, r5
  430c98:	e3a01001 	mov	r1, #1	; 0x1
  430c9c:	ebfd57f5 	bl	386c78 <__aeabi_uwrite8+0x648>
  430ca0:	e3500000 	cmp	r0, #0	; 0x0
  430ca4:	0a000029 	beq	430d50 <_ZN10GPSManagerC2Ev+0x294>
  430ca8:	e5945040 	ldr	r5, [r4, #64]
  430cac:	e3550000 	cmp	r5, #0	; 0x0
  430cb0:	0a00002d 	beq	430d6c <_ZN10GPSManagerC2Ev+0x2b0>
  430cb4:	e59d0020 	ldr	r0, [sp, #32]
  430cb8:	e3500000 	cmp	r0, #0	; 0x0
  430cbc:	0a000036 	beq	430d9c <_ZN10GPSManagerC2Ev+0x2e0>
  430cc0:	e59f1124 	ldr	r1, [pc, #292]	; 430dec <_ZN10GPSManagerC2Ev+0x330>
  430cc4:	e08f1001 	add	r1, pc, r1
  430cc8:	eb0c74ff 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  430ccc:	e5c50008 	strb	r0, [r5, #8]
  430cd0:	e59d5020 	ldr	r5, [sp, #32]
  430cd4:	e3550000 	cmp	r5, #0	; 0x0
  430cd8:	0a000004 	beq	430cf0 <_ZN10GPSManagerC2Ev+0x234>
  430cdc:	e1a00005 	mov	r0, r5
  430ce0:	e3a01001 	mov	r1, #1	; 0x1
  430ce4:	ebfd57e3 	bl	386c78 <__aeabi_uwrite8+0x648>
  430ce8:	e3500000 	cmp	r0, #0	; 0x0
  430cec:	0a000004 	beq	430d04 <_ZN10GPSManagerC2Ev+0x248>
  430cf0:	e1a00007 	mov	r0, r7
  430cf4:	eb0e0218 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  430cf8:	e1a00004 	mov	r0, r4
  430cfc:	e28dd034 	add	sp, sp, #52	; 0x34
  430d00:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  430d04:	e1a00005 	mov	r0, r5
  430d08:	eb0c7406 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  430d0c:	e1a00005 	mov	r0, r5
  430d10:	ebfd6e53 	bl	38c664 <_ZdlPv>
  430d14:	eafffff5 	b	430cf0 <_ZN10GPSManagerC2Ev+0x234>
  430d18:	e1a00005 	mov	r0, r5
  430d1c:	eb0c69a8 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  430d20:	e1a00005 	mov	r0, r5
  430d24:	ebfd6e4e 	bl	38c664 <_ZdlPv>
  430d28:	eaffffd3 	b	430c7c <_ZN10GPSManagerC2Ev+0x1c0>
  430d2c:	e1a00006 	mov	r0, r6
  430d30:	e795300a 	ldr	r3, [r5, sl]
  430d34:	e1a0e00f 	mov	lr, pc
  430d38:	e593f008 	ldr	pc, [r3, #8]
  430d3c:	e795300a 	ldr	r3, [r5, sl]
  430d40:	e1a00006 	mov	r0, r6
  430d44:	e1a0e00f 	mov	lr, pc
  430d48:	e593f004 	ldr	pc, [r3, #4]
  430d4c:	eaffffb3 	b	430c20 <_ZN10GPSManagerC2Ev+0x164>
  430d50:	e1a00005 	mov	r0, r5
  430d54:	eb0c699a 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  430d58:	e1a00005 	mov	r0, r5
  430d5c:	ebfd6e40 	bl	38c664 <_ZdlPv>
  430d60:	e5945040 	ldr	r5, [r4, #64]
  430d64:	e3550000 	cmp	r5, #0	; 0x0
  430d68:	1affffd1 	bne	430cb4 <_ZN10GPSManagerC2Ev+0x1f8>
  430d6c:	e59f007c 	ldr	r0, [pc, #124]	; 430df0 <_ZN10GPSManagerC2Ev+0x334>
  430d70:	e3a010a6 	mov	r1, #166	; 0xa6
  430d74:	e59f2078 	ldr	r2, [pc, #120]	; 430df4 <_ZN10GPSManagerC2Ev+0x338>
  430d78:	e59f3078 	ldr	r3, [pc, #120]	; 430df8 <_ZN10GPSManagerC2Ev+0x33c>
  430d7c:	e08f0000 	add	r0, pc, r0
  430d80:	e08f2002 	add	r2, pc, r2
  430d84:	e08f3003 	add	r3, pc, r3
  430d88:	ebfd017c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  430d8c:	e59d0020 	ldr	r0, [sp, #32]
  430d90:	e5945040 	ldr	r5, [r4, #64]
  430d94:	e3500000 	cmp	r0, #0	; 0x0
  430d98:	1affffc8 	bne	430cc0 <_ZN10GPSManagerC2Ev+0x204>
  430d9c:	e59f0058 	ldr	r0, [pc, #88]	; 430dfc <_ZN10GPSManagerC2Ev+0x340>
  430da0:	e3a010a6 	mov	r1, #166	; 0xa6
  430da4:	e59f2054 	ldr	r2, [pc, #84]	; 430e00 <_ZN10GPSManagerC2Ev+0x344>
  430da8:	e59f3054 	ldr	r3, [pc, #84]	; 430e04 <_ZN10GPSManagerC2Ev+0x348>
  430dac:	e08f0000 	add	r0, pc, r0
  430db0:	e08f2002 	add	r2, pc, r2
  430db4:	e08f3003 	add	r3, pc, r3
  430db8:	ebfd0170 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  430dbc:	e59d0020 	ldr	r0, [sp, #32]
  430dc0:	eaffffbe 	b	430cc0 <_ZN10GPSManagerC2Ev+0x204>
  430dc4:	e1a00005 	mov	r0, r5
  430dc8:	eb0c7008 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  430dcc:	eaffffa5 	b	430c68 <_ZN10GPSManagerC2Ev+0x1ac>
  430dd0:	e1a00005 	mov	r0, r5
  430dd4:	eb0c7005 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  430dd8:	eaffffad 	b	430c94 <_ZN10GPSManagerC2Ev+0x1d8>
  430ddc:	00000000 	.word	0x00000000
  430de0:	00905b34 	.word	0x00905b34
  430de4:	008fbe14 	.word	0x008fbe14
  430de8:	009059f8 	.word	0x009059f8
  430dec:	00994214 	.word	0x00994214
  430df0:	008f9018 	.word	0x008f9018
  430df4:	009063d0 	.word	0x009063d0
  430df8:	008f904c 	.word	0x008f904c
  430dfc:	008f8fe8 	.word	0x008f8fe8
  430e00:	0090628c 	.word	0x0090628c
  430e04:	008f901c 	.word	0x008f901c
