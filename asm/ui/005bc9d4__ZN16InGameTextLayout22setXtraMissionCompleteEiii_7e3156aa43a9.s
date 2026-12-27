/* _ZN16InGameTextLayout22setXtraMissionCompleteEiii
 * InGameTextLayout::setXtraMissionComplete(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21415
 * Address: 0x005bc9d4  Size: 0x1d8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21415
 * Status: analysis listing
 */

005bc9d4 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii>:
  5bc9d4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5bc9d8:	e59f41b0 	ldr	r4, [pc, #432]	; 5bcb90 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1bc>
  5bc9dc:	e59fa1b0 	ldr	sl, [pc, #432]	; 5bcb94 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1c0>
  5bc9e0:	e24dd050 	sub	sp, sp, #80	; 0x50
  5bc9e4:	e08f4004 	add	r4, pc, r4
  5bc9e8:	e3710001 	cmn	r1, #1	; 0x1
  5bc9ec:	e1a09000 	mov	r9, r0
  5bc9f0:	e1a05002 	mov	r5, r2
  5bc9f4:	e794300a 	ldr	r3, [r4, sl]
  5bc9f8:	e5933000 	ldr	r3, [r3]
  5bc9fc:	e58d304c 	str	r3, [sp, #76]
  5bca00:	0a000045 	beq	5bcb1c <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x148>
  5bca04:	e59f218c 	ldr	r2, [pc, #396]	; 5bcb98 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1c4>
  5bca08:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bca0c:	e3403001 	movt	r3, #1	; 0x1
  5bca10:	e7942002 	ldr	r2, [r4, r2]
  5bca14:	e5922000 	ldr	r2, [r2]
  5bca18:	e7920003 	ldr	r0, [r2, r3]
  5bca1c:	ebfd9ec9 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bca20:	e28d2024 	add	r2, sp, #36	; 0x24
  5bca24:	e1a01000 	mov	r1, r0
  5bca28:	e28d001c 	add	r0, sp, #28	; 0x1c
  5bca2c:	ebf8e185 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bca30:	e3750001 	cmn	r5, #1	; 0x1
  5bca34:	0a00003f 	beq	5bcb38 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x164>
  5bca38:	e59f2158 	ldr	r2, [pc, #344]	; 5bcb98 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1c4>
  5bca3c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bca40:	e3403001 	movt	r3, #1	; 0x1
  5bca44:	e1a01005 	mov	r1, r5
  5bca48:	e7942002 	ldr	r2, [r4, r2]
  5bca4c:	e5922000 	ldr	r2, [r2]
  5bca50:	e7920003 	ldr	r0, [r2, r3]
  5bca54:	ebfd9ebb 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bca58:	e1a01000 	mov	r1, r0
  5bca5c:	e28d2020 	add	r2, sp, #32	; 0x20
  5bca60:	e28d0018 	add	r0, sp, #24	; 0x18
  5bca64:	ebf8e177 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bca68:	e28d800c 	add	r8, sp, #12	; 0xc
  5bca6c:	e1a0000d 	mov	r0, sp
  5bca70:	e59d101c 	ldr	r1, [sp, #28]
  5bca74:	e3a05000 	mov	r5, #0	; 0x0
  5bca78:	e28d7028 	add	r7, sp, #40	; 0x28
  5bca7c:	e5cd5000 	strb	r5, [sp]
  5bca80:	e5cd5001 	strb	r5, [sp, #1]
  5bca84:	eb117208 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bca88:	e1a00008 	mov	r0, r8
  5bca8c:	e59d1018 	ldr	r1, [sp, #24]
  5bca90:	e5cd500c 	strb	r5, [sp, #12]
  5bca94:	e5cd500d 	strb	r5, [sp, #13]
  5bca98:	eb117203 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bca9c:	e1a00007 	mov	r0, r7
  5bcaa0:	e5991004 	ldr	r1, [r9, #4]
  5bcaa4:	eb118657 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bcaa8:	e59f10ec 	ldr	r1, [pc, #236]	; 5bcb9c <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1c8>
  5bcaac:	e3a03002 	mov	r3, #2	; 0x2
  5bcab0:	e1a0200d 	mov	r2, sp
  5bcab4:	e08f1001 	add	r1, pc, r1
  5bcab8:	e1a00007 	mov	r0, r7
  5bcabc:	eb0f781a 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bcac0:	e1a00007 	mov	r0, r7
  5bcac4:	eb0f73c7 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bcac8:	e1a00008 	mov	r0, r8
  5bcacc:	eb116f7d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcad0:	e1a0000d 	mov	r0, sp
  5bcad4:	eb116f7b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcad8:	e59f30c0 	ldr	r3, [pc, #192]	; 5bcba0 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1cc>
  5bcadc:	e59d7018 	ldr	r7, [sp, #24]
  5bcae0:	e7946003 	ldr	r6, [r4, r3]
  5bcae4:	e247700c 	sub	r7, r7, #12	; 0xc
  5bcae8:	e1570006 	cmp	r7, r6
  5bcaec:	1a000014 	bne	5bcb44 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x170>
  5bcaf0:	e59d501c 	ldr	r5, [sp, #28]
  5bcaf4:	e245500c 	sub	r5, r5, #12	; 0xc
  5bcaf8:	e1550006 	cmp	r5, r6
  5bcafc:	1a00001a 	bne	5bcb6c <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x198>
  5bcb00:	e794300a 	ldr	r3, [r4, sl]
  5bcb04:	e59d204c 	ldr	r2, [sp, #76]
  5bcb08:	e5933000 	ldr	r3, [r3]
  5bcb0c:	e1520003 	cmp	r2, r3
  5bcb10:	1a000014 	bne	5bcb68 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x194>
  5bcb14:	e28dd050 	add	sp, sp, #80	; 0x50
  5bcb18:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5bcb1c:	e59f1080 	ldr	r1, [pc, #128]	; 5bcba4 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1d0>
  5bcb20:	e28d001c 	add	r0, sp, #28	; 0x1c
  5bcb24:	e28d2024 	add	r2, sp, #36	; 0x24
  5bcb28:	e08f1001 	add	r1, pc, r1
  5bcb2c:	ebf8e145 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bcb30:	e3750001 	cmn	r5, #1	; 0x1
  5bcb34:	1affffbf 	bne	5bca38 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x64>
  5bcb38:	e59f1068 	ldr	r1, [pc, #104]	; 5bcba8 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x1d4>
  5bcb3c:	e08f1001 	add	r1, pc, r1
  5bcb40:	eaffffc5 	b	5bca5c <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x88>
  5bcb44:	e2870008 	add	r0, r7, #8	; 0x8
  5bcb48:	e3e01000 	mvn	r1, #0	; 0x0
  5bcb4c:	eb1b1ce3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bcb50:	e1500005 	cmp	r0, r5
  5bcb54:	caffffe5 	bgt	5bcaf0 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x11c>
  5bcb58:	e1a00007 	mov	r0, r7
  5bcb5c:	e1a01005 	mov	r1, r5
  5bcb60:	ebf73e06 	bl	38c380 <_Z10CustomFreePvi>
  5bcb64:	eaffffe1 	b	5bcaf0 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x11c>
  5bcb68:	ebf6cfaf 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bcb6c:	e2850008 	add	r0, r5, #8	; 0x8
  5bcb70:	e3e01000 	mvn	r1, #0	; 0x0
  5bcb74:	eb1b1cd9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bcb78:	e3500000 	cmp	r0, #0	; 0x0
  5bcb7c:	caffffdf 	bgt	5bcb00 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x12c>
  5bcb80:	e1a00005 	mov	r0, r5
  5bcb84:	e3a01000 	mov	r1, #0	; 0x0
  5bcb88:	ebf73dfc 	bl	38c380 <_Z10CustomFreePvi>
  5bcb8c:	eaffffdb 	b	5bcb00 <_ZN16InGameTextLayout22setXtraMissionCompleteEiii+0x12c>
  5bcb90:	008c8ac0 	.word	0x008c8ac0
  5bcb94:	00004038 	.word	0x00004038
  5bcb98:	000047e0 	.word	0x000047e0
  5bcb9c:	00794ea8 	.word	0x00794ea8
  5bcba0:	000041b8 	.word	0x000041b8
  5bcba4:	007b79bc 	.word	0x007b79bc
  5bcba8:	007b79a8 	.word	0x007b79a8
