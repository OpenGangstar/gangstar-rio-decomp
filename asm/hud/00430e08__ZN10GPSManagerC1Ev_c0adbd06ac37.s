/* _ZN10GPSManagerC1Ev
 * GPSManager::GPSManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25239
 * Address: 0x00430e08  Size: 0x34c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25239
 * Status: analysis listing
 */

00430e08 <_ZN10GPSManagerC1Ev>:
  430e08:	eeb77a00 	fconsts	s14, #112
  430e0c:	eddf7ac5 	flds	s15, [pc, #788]
  430e10:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  430e14:	edc07a07 	fsts	s15, [r0, #28]
  430e18:	e59f630c 	ldr	r6, [pc, #780]	; 43112c <_ZN10GPSManagerC1Ev+0x324>
  430e1c:	edc07a04 	fsts	s15, [r0, #16]
  430e20:	e1a04000 	mov	r4, r0
  430e24:	e24dd034 	sub	sp, sp, #52	; 0x34
  430e28:	e08f6006 	add	r6, pc, r6
  430e2c:	e3a05000 	mov	r5, #0	; 0x0
  430e30:	edc07a05 	fsts	s15, [r0, #20]
  430e34:	edc07a06 	fsts	s15, [r0, #24]
  430e38:	e5805000 	str	r5, [r0]
  430e3c:	e1a01006 	mov	r1, r6
  430e40:	e5805004 	str	r5, [r0, #4]
  430e44:	e30024d4 	movw	r2, #1236	; 0x4d4
  430e48:	e580500c 	str	r5, [r0, #12]
  430e4c:	e3a03001 	mov	r3, #1	; 0x1
  430e50:	e5c0502c 	strb	r5, [r0, #44]
  430e54:	e28d7008 	add	r7, sp, #8	; 0x8
  430e58:	ed807a09 	fsts	s14, [r0, #36]
  430e5c:	ed807a08 	fsts	s14, [r0, #32]
  430e60:	e5805030 	str	r5, [r0, #48]
  430e64:	e28d8020 	add	r8, sp, #32	; 0x20
  430e68:	e5805034 	str	r5, [r0, #52]
  430e6c:	e5805038 	str	r5, [r0, #56]
  430e70:	e580503c 	str	r5, [r0, #60]
  430e74:	e3a000e0 	mov	r0, #224	; 0xe0
  430e78:	e5845040 	str	r5, [r4, #64]
  430e7c:	e5845044 	str	r5, [r4, #68]
  430e80:	e5845048 	str	r5, [r4, #72]
  430e84:	e584504c 	str	r5, [r4, #76]
  430e88:	ebfd6d07 	bl	38c2ac <_Z11CustomAllocjPKcii>
  430e8c:	e1a0a000 	mov	sl, r0
  430e90:	ebffe85e 	bl	42b010 <_ZN3GPSC1Ev>
  430e94:	e1a01006 	mov	r1, r6
  430e98:	e3a03001 	mov	r3, #1	; 0x1
  430e9c:	e30024d5 	movw	r2, #1237	; 0x4d5
  430ea0:	e584a000 	str	sl, [r4]
  430ea4:	e3a000e0 	mov	r0, #224	; 0xe0
  430ea8:	ebfd6cff 	bl	38c2ac <_Z11CustomAllocjPKcii>
  430eac:	e1a06000 	mov	r6, r0
  430eb0:	ebffe856 	bl	42b010 <_ZN3GPSC1Ev>
  430eb4:	e5846004 	str	r6, [r4, #4]
  430eb8:	e28d1028 	add	r1, sp, #40	; 0x28
  430ebc:	e5940000 	ldr	r0, [r4]
  430ec0:	e3e03000 	mvn	r3, #0	; 0x0
  430ec4:	e5cd502c 	strb	r5, [sp, #44]
  430ec8:	e3a02037 	mov	r2, #55	; 0x37
  430ecc:	e5cd302b 	strb	r3, [sp, #43]
  430ed0:	e5cd302d 	strb	r3, [sp, #45]
  430ed4:	e5cd302f 	strb	r3, [sp, #47]
  430ed8:	e5cd302a 	strb	r3, [sp, #42]
  430edc:	e5cd202e 	strb	r2, [sp, #46]
  430ee0:	e3a0201e 	mov	r2, #30	; 0x1e
  430ee4:	e5cd2028 	strb	r2, [sp, #40]
  430ee8:	e3e0204b 	mvn	r2, #75	; 0x4b
  430eec:	e5cd2029 	strb	r2, [sp, #41]
  430ef0:	ebfffdd4 	bl	430648 <_ZN3GPS8setColorERKN6glitch5video6SColorE>
  430ef4:	e28d102c 	add	r1, sp, #44	; 0x2c
  430ef8:	e5940004 	ldr	r0, [r4, #4]
  430efc:	ebfffdd1 	bl	430648 <_ZN3GPS8setColorERKN6glitch5video6SColorE>
  430f00:	ebfd81b0 	bl	3915c8 <_Z14GetVideoDriverv>
  430f04:	e59f1224 	ldr	r1, [pc, #548]	; 431130 <_ZN10GPSManagerC1Ev+0x328>
  430f08:	e1a02005 	mov	r2, r5
  430f0c:	e08f1001 	add	r1, pc, r1
  430f10:	e1a06000 	mov	r6, r0
  430f14:	e1a00007 	mov	r0, r7
  430f18:	eb0e0049 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  430f1c:	e59f3210 	ldr	r3, [pc, #528]	; 431134 <_ZN10GPSManagerC1Ev+0x32c>
  430f20:	e1a02006 	mov	r2, r6
  430f24:	e1a00008 	mov	r0, r8
  430f28:	e08f3003 	add	r3, pc, r3
  430f2c:	e1a01007 	mov	r1, r7
  430f30:	e58d5024 	str	r5, [sp, #36]
  430f34:	e28dc024 	add	ip, sp, #36	; 0x24
  430f38:	e58dc000 	str	ip, [sp]
  430f3c:	eb0e0927 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  430f40:	e59d5024 	ldr	r5, [sp, #36]
  430f44:	e3550000 	cmp	r5, #0	; 0x0
  430f48:	0a000007 	beq	430f6c <_ZN10GPSManagerC1Ev+0x164>
  430f4c:	e5953000 	ldr	r3, [r5]
  430f50:	e3a01001 	mov	r1, #1	; 0x1
  430f54:	e513a00c 	ldr	sl, [r3, #-12]
  430f58:	e085600a 	add	r6, r5, sl
  430f5c:	e2860004 	add	r0, r6, #4	; 0x4
  430f60:	ebfd5744 	bl	386c78 <__aeabi_uwrite8+0x648>
  430f64:	e3500000 	cmp	r0, #0	; 0x0
  430f68:	0a000042 	beq	431078 <_ZN10GPSManagerC1Ev+0x270>
  430f6c:	e3a02000 	mov	r2, #0	; 0x0
  430f70:	e1a01008 	mov	r1, r8
  430f74:	e28d001c 	add	r0, sp, #28	; 0x1c
  430f78:	e1a03002 	mov	r3, r2
  430f7c:	eb0c69e5 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  430f80:	e59d601c 	ldr	r6, [sp, #28]
  430f84:	e3560000 	cmp	r6, #0	; 0x0
  430f88:	0a000002 	beq	430f98 <_ZN10GPSManagerC1Ev+0x190>
  430f8c:	e1a00006 	mov	r0, r6
  430f90:	e3a01001 	mov	r1, #1	; 0x1
  430f94:	ebfd5729 	bl	386c40 <__aeabi_uwrite8+0x610>
  430f98:	e5945040 	ldr	r5, [r4, #64]
  430f9c:	e5846040 	str	r6, [r4, #64]
  430fa0:	e3550000 	cmp	r5, #0	; 0x0
  430fa4:	0a000007 	beq	430fc8 <_ZN10GPSManagerC1Ev+0x1c0>
  430fa8:	e5953000 	ldr	r3, [r5]
  430fac:	e3530002 	cmp	r3, #2	; 0x2
  430fb0:	0a000056 	beq	431110 <_ZN10GPSManagerC1Ev+0x308>
  430fb4:	e1a00005 	mov	r0, r5
  430fb8:	e3a01001 	mov	r1, #1	; 0x1
  430fbc:	ebfd572d 	bl	386c78 <__aeabi_uwrite8+0x648>
  430fc0:	e3500000 	cmp	r0, #0	; 0x0
  430fc4:	0a000026 	beq	431064 <_ZN10GPSManagerC1Ev+0x25c>
  430fc8:	e59d501c 	ldr	r5, [sp, #28]
  430fcc:	e3550000 	cmp	r5, #0	; 0x0
  430fd0:	0a000007 	beq	430ff4 <_ZN10GPSManagerC1Ev+0x1ec>
  430fd4:	e5953000 	ldr	r3, [r5]
  430fd8:	e3530002 	cmp	r3, #2	; 0x2
  430fdc:	0a00004e 	beq	43111c <_ZN10GPSManagerC1Ev+0x314>
  430fe0:	e1a00005 	mov	r0, r5
  430fe4:	e3a01001 	mov	r1, #1	; 0x1
  430fe8:	ebfd5722 	bl	386c78 <__aeabi_uwrite8+0x648>
  430fec:	e3500000 	cmp	r0, #0	; 0x0
  430ff0:	0a000029 	beq	43109c <_ZN10GPSManagerC1Ev+0x294>
  430ff4:	e5945040 	ldr	r5, [r4, #64]
  430ff8:	e3550000 	cmp	r5, #0	; 0x0
  430ffc:	0a00002d 	beq	4310b8 <_ZN10GPSManagerC1Ev+0x2b0>
  431000:	e59d0020 	ldr	r0, [sp, #32]
  431004:	e3500000 	cmp	r0, #0	; 0x0
  431008:	0a000036 	beq	4310e8 <_ZN10GPSManagerC1Ev+0x2e0>
  43100c:	e59f1124 	ldr	r1, [pc, #292]	; 431138 <_ZN10GPSManagerC1Ev+0x330>
  431010:	e08f1001 	add	r1, pc, r1
  431014:	eb0c742c 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  431018:	e5c50008 	strb	r0, [r5, #8]
  43101c:	e59d5020 	ldr	r5, [sp, #32]
  431020:	e3550000 	cmp	r5, #0	; 0x0
  431024:	0a000004 	beq	43103c <_ZN10GPSManagerC1Ev+0x234>
  431028:	e1a00005 	mov	r0, r5
  43102c:	e3a01001 	mov	r1, #1	; 0x1
  431030:	ebfd5710 	bl	386c78 <__aeabi_uwrite8+0x648>
  431034:	e3500000 	cmp	r0, #0	; 0x0
  431038:	0a000004 	beq	431050 <_ZN10GPSManagerC1Ev+0x248>
  43103c:	e1a00007 	mov	r0, r7
  431040:	eb0e0145 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  431044:	e1a00004 	mov	r0, r4
  431048:	e28dd034 	add	sp, sp, #52	; 0x34
  43104c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  431050:	e1a00005 	mov	r0, r5
  431054:	eb0c7333 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  431058:	e1a00005 	mov	r0, r5
  43105c:	ebfd6d80 	bl	38c664 <_ZdlPv>
  431060:	eafffff5 	b	43103c <_ZN10GPSManagerC1Ev+0x234>
  431064:	e1a00005 	mov	r0, r5
  431068:	eb0c68d5 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  43106c:	e1a00005 	mov	r0, r5
  431070:	ebfd6d7b 	bl	38c664 <_ZdlPv>
  431074:	eaffffd3 	b	430fc8 <_ZN10GPSManagerC1Ev+0x1c0>
  431078:	e1a00006 	mov	r0, r6
  43107c:	e795300a 	ldr	r3, [r5, sl]
  431080:	e1a0e00f 	mov	lr, pc
  431084:	e593f008 	ldr	pc, [r3, #8]
  431088:	e795300a 	ldr	r3, [r5, sl]
  43108c:	e1a00006 	mov	r0, r6
  431090:	e1a0e00f 	mov	lr, pc
  431094:	e593f004 	ldr	pc, [r3, #4]
  431098:	eaffffb3 	b	430f6c <_ZN10GPSManagerC1Ev+0x164>
  43109c:	e1a00005 	mov	r0, r5
  4310a0:	eb0c68c7 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4310a4:	e1a00005 	mov	r0, r5
  4310a8:	ebfd6d6d 	bl	38c664 <_ZdlPv>
  4310ac:	e5945040 	ldr	r5, [r4, #64]
  4310b0:	e3550000 	cmp	r5, #0	; 0x0
  4310b4:	1affffd1 	bne	431000 <_ZN10GPSManagerC1Ev+0x1f8>
  4310b8:	e59f007c 	ldr	r0, [pc, #124]	; 43113c <_ZN10GPSManagerC1Ev+0x334>
  4310bc:	e3a010a6 	mov	r1, #166	; 0xa6
  4310c0:	e59f2078 	ldr	r2, [pc, #120]	; 431140 <_ZN10GPSManagerC1Ev+0x338>
  4310c4:	e59f3078 	ldr	r3, [pc, #120]	; 431144 <_ZN10GPSManagerC1Ev+0x33c>
  4310c8:	e08f0000 	add	r0, pc, r0
  4310cc:	e08f2002 	add	r2, pc, r2
  4310d0:	e08f3003 	add	r3, pc, r3
  4310d4:	ebfd00a9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4310d8:	e59d0020 	ldr	r0, [sp, #32]
  4310dc:	e5945040 	ldr	r5, [r4, #64]
  4310e0:	e3500000 	cmp	r0, #0	; 0x0
  4310e4:	1affffc8 	bne	43100c <_ZN10GPSManagerC1Ev+0x204>
  4310e8:	e59f0058 	ldr	r0, [pc, #88]	; 431148 <_ZN10GPSManagerC1Ev+0x340>
  4310ec:	e3a010a6 	mov	r1, #166	; 0xa6
  4310f0:	e59f2054 	ldr	r2, [pc, #84]	; 43114c <_ZN10GPSManagerC1Ev+0x344>
  4310f4:	e59f3054 	ldr	r3, [pc, #84]	; 431150 <_ZN10GPSManagerC1Ev+0x348>
  4310f8:	e08f0000 	add	r0, pc, r0
  4310fc:	e08f2002 	add	r2, pc, r2
  431100:	e08f3003 	add	r3, pc, r3
  431104:	ebfd009d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  431108:	e59d0020 	ldr	r0, [sp, #32]
  43110c:	eaffffbe 	b	43100c <_ZN10GPSManagerC1Ev+0x204>
  431110:	e1a00005 	mov	r0, r5
  431114:	eb0c6f35 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  431118:	eaffffa5 	b	430fb4 <_ZN10GPSManagerC1Ev+0x1ac>
  43111c:	e1a00005 	mov	r0, r5
  431120:	eb0c6f32 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  431124:	eaffffad 	b	430fe0 <_ZN10GPSManagerC1Ev+0x1d8>
  431128:	00000000 	.word	0x00000000
  43112c:	009057e8 	.word	0x009057e8
  431130:	008fbac8 	.word	0x008fbac8
  431134:	009056ac 	.word	0x009056ac
  431138:	00993ec8 	.word	0x00993ec8
  43113c:	008f8ccc 	.word	0x008f8ccc
  431140:	00906084 	.word	0x00906084
  431144:	008f8d00 	.word	0x008f8d00
  431148:	008f8c9c 	.word	0x008f8c9c
  43114c:	00905f40 	.word	0x00905f40
  431150:	008f8cd0 	.word	0x008f8cd0
