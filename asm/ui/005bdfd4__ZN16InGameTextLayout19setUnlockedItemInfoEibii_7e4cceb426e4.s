/* _ZN16InGameTextLayout19setUnlockedItemInfoEibii
 * InGameTextLayout::setUnlockedItemInfo(int, bool, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32497
 * Address: 0x005bdfd4  Size: 0x2cc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32497
 * Status: analysis listing
 */

005bdfd4 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii>:
  5bdfd4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bdfd8:	e59f42a4 	ldr	r4, [pc, #676]	; 5be284 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2b0>
  5bdfdc:	e59fb2a4 	ldr	fp, [pc, #676]	; 5be288 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2b4>
  5bdfe0:	e1a06003 	mov	r6, r3
  5bdfe4:	e08f4004 	add	r4, pc, r4
  5bdfe8:	e24ddf4f 	sub	sp, sp, #316	; 0x13c
  5bdfec:	e1a08002 	mov	r8, r2
  5bdff0:	e1a0a001 	mov	sl, r1
  5bdff4:	e794300b 	ldr	r3, [r4, fp]
  5bdff8:	e28d70ec 	add	r7, sp, #236	; 0xec
  5bdffc:	e58d0004 	str	r0, [sp, #4]
  5be000:	e59d5160 	ldr	r5, [sp, #352]
  5be004:	e5933000 	ldr	r3, [r3]
  5be008:	e58d3134 	str	r3, [sp, #308]
  5be00c:	ebfa8ba2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5be010:	e1a03008 	mov	r3, r8
  5be014:	e1a0200a 	mov	r2, sl
  5be018:	e1a01000 	mov	r1, r0
  5be01c:	e1a00007 	mov	r0, r7
  5be020:	ebfa9478 	bl	463208 <_ZN12StoryManager28GetShopItemUnlockedWithLevelEib>
  5be024:	e59f2260 	ldr	r2, [pc, #608]	; 5be28c <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2b8>
  5be028:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5be02c:	e3760001 	cmn	r6, #1	; 0x1
  5be030:	e3403001 	movt	r3, #1	; 0x1
  5be034:	e7942002 	ldr	r2, [r4, r2]
  5be038:	e5922000 	ldr	r2, [r2]
  5be03c:	e7928003 	ldr	r8, [r2, r3]
  5be040:	0a000075 	beq	5be21c <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x248>
  5be044:	e3750001 	cmn	r5, #1	; 0x1
  5be048:	e3033248 	movw	r3, #12872	; 0x3248
  5be04c:	e1a01006 	mov	r1, r6
  5be050:	e1a00008 	mov	r0, r8
  5be054:	01a05003 	moveq	r5, r3
  5be058:	ebfd993a 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be05c:	e28d2f43 	add	r2, sp, #268	; 0x10c
  5be060:	e28d600c 	add	r6, sp, #12	; 0xc
  5be064:	e2867008 	add	r7, r6, #8	; 0x8
  5be068:	e1a01000 	mov	r1, r0
  5be06c:	e28d0c01 	add	r0, sp, #256	; 0x100
  5be070:	ebf8dbf4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5be074:	e1a01005 	mov	r1, r5
  5be078:	e1a00008 	mov	r0, r8
  5be07c:	ebfd9931 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be080:	e28d2f42 	add	r2, sp, #264	; 0x108
  5be084:	e1a01000 	mov	r1, r0
  5be088:	e28d00fc 	add	r0, sp, #252	; 0xfc
  5be08c:	ebf8dbed 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5be090:	e1a00006 	mov	r0, r6
  5be094:	e59d50ec 	ldr	r5, [sp, #236]
  5be098:	eb0027c2 	bl	5c7fa8 <_ZN15MyHostInterfaceD0Ev+0x5b8>
  5be09c:	e59f11ec 	ldr	r1, [pc, #492]	; 5be290 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2bc>
  5be0a0:	e1a00007 	mov	r0, r7
  5be0a4:	e3a02000 	mov	r2, #0	; 0x0
  5be0a8:	e08f1001 	add	r1, pc, r1
  5be0ac:	eb1aa149 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5be0b0:	e59d30f0 	ldr	r3, [sp, #240]
  5be0b4:	e1550003 	cmp	r5, r3
  5be0b8:	0a00003f 	beq	5be1bc <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x1e8>
  5be0bc:	e59f81d0 	ldr	r8, [pc, #464]	; 5be294 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2c0>
  5be0c0:	e1a00007 	mov	r0, r7
  5be0c4:	e4951004 	ldr	r1, [r5], #4
  5be0c8:	eb1a9e85 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5be0cc:	e08f8008 	add	r8, pc, r8
  5be0d0:	ea000006 	b	5be0f0 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x11c>
  5be0d4:	e1a01008 	mov	r1, r8
  5be0d8:	e1a00007 	mov	r0, r7
  5be0dc:	e3a02001 	mov	r2, #1	; 0x1
  5be0e0:	eb1aa13c 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5be0e4:	e1a00007 	mov	r0, r7
  5be0e8:	e4951004 	ldr	r1, [r5], #4
  5be0ec:	eb1a9e7c 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5be0f0:	e59d30f0 	ldr	r3, [sp, #240]
  5be0f4:	e1550003 	cmp	r5, r3
  5be0f8:	1afffff5 	bne	5be0d4 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x100>
  5be0fc:	e28d70c8 	add	r7, sp, #200	; 0xc8
  5be100:	e28d00f8 	add	r0, sp, #248	; 0xf8
  5be104:	e286100c 	add	r1, r6, #12	; 0xc
  5be108:	e287900c 	add	r9, r7, #12	; 0xc
  5be10c:	eb1ab401 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5be110:	e59d10f8 	ldr	r1, [sp, #248]
  5be114:	e1a00007 	mov	r0, r7
  5be118:	e3a05000 	mov	r5, #0	; 0x0
  5be11c:	e287a018 	add	sl, r7, #24	; 0x18
  5be120:	e5cd50c8 	strb	r5, [sp, #200]
  5be124:	e5cd50c9 	strb	r5, [sp, #201]
  5be128:	eb116c5f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be12c:	e1a00009 	mov	r0, r9
  5be130:	e59d1100 	ldr	r1, [sp, #256]
  5be134:	e5cd50d4 	strb	r5, [sp, #212]
  5be138:	e28d8e11 	add	r8, sp, #272	; 0x110
  5be13c:	e5cd50d5 	strb	r5, [sp, #213]
  5be140:	eb116c59 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be144:	e1a0000a 	mov	r0, sl
  5be148:	e59d10fc 	ldr	r1, [sp, #252]
  5be14c:	e5cd50e0 	strb	r5, [sp, #224]
  5be150:	e5cd50e1 	strb	r5, [sp, #225]
  5be154:	eb116c54 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be158:	e59d3004 	ldr	r3, [sp, #4]
  5be15c:	e1a00008 	mov	r0, r8
  5be160:	e5931004 	ldr	r1, [r3, #4]
  5be164:	eb1180a7 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5be168:	e59f1128 	ldr	r1, [pc, #296]	; 5be298 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2c4>
  5be16c:	e1a02007 	mov	r2, r7
  5be170:	e3a03003 	mov	r3, #3	; 0x3
  5be174:	e08f1001 	add	r1, pc, r1
  5be178:	e1a00008 	mov	r0, r8
  5be17c:	eb0f726a 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5be180:	e1a00008 	mov	r0, r8
  5be184:	eb0f6e17 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5be188:	ebf74a1f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5be18c:	e1a03000 	mov	r3, r0
  5be190:	e1a0000a 	mov	r0, sl
  5be194:	e5c350e0 	strb	r5, [r3, #224]
  5be198:	eb1169ca 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be19c:	e1a00009 	mov	r0, r9
  5be1a0:	eb1169c8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be1a4:	e1a00007 	mov	r0, r7
  5be1a8:	eb1169c6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be1ac:	e59d00f8 	ldr	r0, [sp, #248]
  5be1b0:	e28d1f41 	add	r1, sp, #260	; 0x104
  5be1b4:	e240000c 	sub	r0, r0, #12	; 0xc
  5be1b8:	eb1abf6e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5be1bc:	e1a00006 	mov	r0, r6
  5be1c0:	eb1aada6 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5be1c4:	e59f30d0 	ldr	r3, [pc, #208]	; 5be29c <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x2c8>
  5be1c8:	e59d60fc 	ldr	r6, [sp, #252]
  5be1cc:	e7945003 	ldr	r5, [r4, r3]
  5be1d0:	e246600c 	sub	r6, r6, #12	; 0xc
  5be1d4:	e1560005 	cmp	r6, r5
  5be1d8:	1a000016 	bne	5be238 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x264>
  5be1dc:	e59d6100 	ldr	r6, [sp, #256]
  5be1e0:	e246600c 	sub	r6, r6, #12	; 0xc
  5be1e4:	e1560005 	cmp	r6, r5
  5be1e8:	1a00001c 	bne	5be260 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x28c>
  5be1ec:	e59d00ec 	ldr	r0, [sp, #236]
  5be1f0:	e3500000 	cmp	r0, #0	; 0x0
  5be1f4:	0a000001 	beq	5be200 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x22c>
  5be1f8:	e3a01000 	mov	r1, #0	; 0x0
  5be1fc:	ebf7385f 	bl	38c380 <_Z10CustomFreePvi>
  5be200:	e794300b 	ldr	r3, [r4, fp]
  5be204:	e59d2134 	ldr	r2, [sp, #308]
  5be208:	e5933000 	ldr	r3, [r3]
  5be20c:	e1520003 	cmp	r2, r3
  5be210:	1a000011 	bne	5be25c <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x288>
  5be214:	e28ddf4f 	add	sp, sp, #316	; 0x13c
  5be218:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5be21c:	e1a00007 	mov	r0, r7
  5be220:	e3036246 	movw	r6, #12870	; 0x3246
  5be224:	ebf8de66 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5be228:	e3033247 	movw	r3, #12871	; 0x3247
  5be22c:	e3500001 	cmp	r0, #1	; 0x1
  5be230:	11a06003 	movne	r6, r3
  5be234:	eaffff82 	b	5be044 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x70>
  5be238:	e2860008 	add	r0, r6, #8	; 0x8
  5be23c:	e3e01000 	mvn	r1, #0	; 0x0
  5be240:	eb1b1726 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5be244:	e3500000 	cmp	r0, #0	; 0x0
  5be248:	caffffe3 	bgt	5be1dc <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x208>
  5be24c:	e1a00006 	mov	r0, r6
  5be250:	e3a01000 	mov	r1, #0	; 0x0
  5be254:	ebf73849 	bl	38c380 <_Z10CustomFreePvi>
  5be258:	eaffffdf 	b	5be1dc <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x208>
  5be25c:	ebf6c9f2 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5be260:	e2860008 	add	r0, r6, #8	; 0x8
  5be264:	e3e01000 	mvn	r1, #0	; 0x0
  5be268:	eb1b171c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5be26c:	e3500000 	cmp	r0, #0	; 0x0
  5be270:	caffffdd 	bgt	5be1ec <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x218>
  5be274:	e1a00006 	mov	r0, r6
  5be278:	e3a01000 	mov	r1, #0	; 0x0
  5be27c:	ebf7383f 	bl	38c380 <_Z10CustomFreePvi>
  5be280:	eaffffd9 	b	5be1ec <_ZN16InGameTextLayout19setUnlockedItemInfoEibii+0x218>
  5be284:	008c74c0 	.word	0x008c74c0
  5be288:	00004038 	.word	0x00004038
  5be28c:	000047e0 	.word	0x000047e0
  5be290:	007b643c 	.word	0x007b643c
  5be294:	007f4454 	.word	0x007f4454
  5be298:	00793814 	.word	0x00793814
  5be29c:	000041b8 	.word	0x000041b8
