/* _ZN14CStreamTextureD1Ev
 * CStreamTexture::~CStreamTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17261
 * Address: 0x00476f2c  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 17261
 * Status: analysis listing
 */

00476f2c <_ZN14CStreamTextureD1Ev>:
  476f2c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  476f30:	e59040b0 	ldr	r4, [r0, #176]
  476f34:	e28080b0 	add	r8, r0, #176	; 0xb0
  476f38:	e24dd010 	sub	sp, sp, #16	; 0x10
  476f3c:	e1540008 	cmp	r4, r8
  476f40:	e1a07000 	mov	r7, r0
  476f44:	1a00000e 	bne	476f84 <_ZN14CStreamTextureD1Ev+0x58>
  476f48:	ea000017 	b	476fac <_ZN14CStreamTextureD1Ev+0x80>
  476f4c:	e3a01001 	mov	r1, #1	; 0x1
  476f50:	e1a00005 	mov	r0, r5
  476f54:	ebfc3f47 	bl	386c78 <__aeabi_uwrite8+0x648>
  476f58:	e3500000 	cmp	r0, #0	; 0x0
  476f5c:	1a000003 	bne	476f70 <_ZN14CStreamTextureD1Ev+0x44>
  476f60:	e1a00005 	mov	r0, r5
  476f64:	eb0b5116 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  476f68:	e1a00005 	mov	r0, r5
  476f6c:	ebfc55bc 	bl	38c664 <_ZdlPv>
  476f70:	e1a00004 	mov	r0, r4
  476f74:	e1a04006 	mov	r4, r6
  476f78:	ebfc55b9 	bl	38c664 <_ZdlPv>
  476f7c:	e1560008 	cmp	r6, r8
  476f80:	0a000009 	beq	476fac <_ZN14CStreamTextureD1Ev+0x80>
  476f84:	e5945008 	ldr	r5, [r4, #8]
  476f88:	e5946000 	ldr	r6, [r4]
  476f8c:	e3550000 	cmp	r5, #0	; 0x0
  476f90:	0afffff6 	beq	476f70 <_ZN14CStreamTextureD1Ev+0x44>
  476f94:	e5953000 	ldr	r3, [r5]
  476f98:	e3530002 	cmp	r3, #2	; 0x2
  476f9c:	1affffea 	bne	476f4c <_ZN14CStreamTextureD1Ev+0x20>
  476fa0:	e1a00005 	mov	r0, r5
  476fa4:	eb0b5791 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  476fa8:	eaffffe7 	b	476f4c <_ZN14CStreamTextureD1Ev+0x20>
  476fac:	e59750a4 	ldr	r5, [r7, #164]
  476fb0:	e59760a8 	ldr	r6, [r7, #168]
  476fb4:	e1550006 	cmp	r5, r6
  476fb8:	0a00001e 	beq	477038 <_ZN14CStreamTextureD1Ev+0x10c>
  476fbc:	e28d8004 	add	r8, sp, #4	; 0x4
  476fc0:	ea000004 	b	476fd8 <_ZN14CStreamTextureD1Ev+0xac>
  476fc4:	e5943000 	ldr	r3, [r4]
  476fc8:	e1a0e00f 	mov	lr, pc
  476fcc:	e593f004 	ldr	pc, [r3, #4]
  476fd0:	e1560005 	cmp	r6, r5
  476fd4:	0a000017 	beq	477038 <_ZN14CStreamTextureD1Ev+0x10c>
  476fd8:	e4954004 	ldr	r4, [r5], #4
  476fdc:	e3a01001 	mov	r1, #1	; 0x1
  476fe0:	e3540000 	cmp	r4, #0	; 0x0
  476fe4:	e2840004 	add	r0, r4, #4	; 0x4
  476fe8:	0afffff8 	beq	476fd0 <_ZN14CStreamTextureD1Ev+0xa4>
  476fec:	ebfc3f21 	bl	386c78 <__aeabi_uwrite8+0x648>
  476ff0:	e3500000 	cmp	r0, #0	; 0x0
  476ff4:	e1a00004 	mov	r0, r4
  476ff8:	0afffff1 	beq	476fc4 <_ZN14CStreamTextureD1Ev+0x98>
  476ffc:	e5941004 	ldr	r1, [r4, #4]
  477000:	e3510001 	cmp	r1, #1	; 0x1
  477004:	1afffff1 	bne	476fd0 <_ZN14CStreamTextureD1Ev+0xa4>
  477008:	e5943050 	ldr	r3, [r4, #80]
  47700c:	e3530000 	cmp	r3, #0	; 0x0
  477010:	e2830004 	add	r0, r3, #4	; 0x4
  477014:	e58d3004 	str	r3, [sp, #4]
  477018:	0a000000 	beq	477020 <_ZN14CStreamTextureD1Ev+0xf4>
  47701c:	ebfc3f07 	bl	386c40 <__aeabi_uwrite8+0x610>
  477020:	e1a00004 	mov	r0, r4
  477024:	eb0ba245 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  477028:	e1a00008 	mov	r0, r8
  47702c:	ebfdf65e 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477030:	e1560005 	cmp	r6, r5
  477034:	1affffe7 	bne	476fd8 <_ZN14CStreamTextureD1Ev+0xac>
  477038:	e59700a4 	ldr	r0, [r7, #164]
  47703c:	e3500000 	cmp	r0, #0	; 0x0
  477040:	0a000000 	beq	477048 <_ZN14CStreamTextureD1Ev+0x11c>
  477044:	ebfc5586 	bl	38c664 <_ZdlPv>
  477048:	e28700a0 	add	r0, r7, #160	; 0xa0
  47704c:	ebfdf656 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477050:	e287009c 	add	r0, r7, #156	; 0x9c
  477054:	ebfdf654 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477058:	e2870098 	add	r0, r7, #152	; 0x98
  47705c:	ebfdf652 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477060:	e597007c 	ldr	r0, [r7, #124]
  477064:	e28d100c 	add	r1, sp, #12	; 0xc
  477068:	e240000c 	sub	r0, r0, #12	; 0xc
  47706c:	ebfe37fb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  477070:	e5970078 	ldr	r0, [r7, #120]
  477074:	e28d1008 	add	r1, sp, #8	; 0x8
  477078:	e240000c 	sub	r0, r0, #12	; 0xc
  47707c:	ebfe37f7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  477080:	e2870048 	add	r0, r7, #72	; 0x48
  477084:	eb121068 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  477088:	e287003c 	add	r0, r7, #60	; 0x3c
  47708c:	ebfc5692 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  477090:	e2870030 	add	r0, r7, #48	; 0x30
  477094:	ebfc5690 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  477098:	e2870024 	add	r0, r7, #36	; 0x24
  47709c:	ebfc568e 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  4770a0:	e2870018 	add	r0, r7, #24	; 0x18
  4770a4:	ebfc568c 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  4770a8:	e287000c 	add	r0, r7, #12	; 0xc
  4770ac:	ebfc568a 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  4770b0:	e1a00007 	mov	r0, r7
  4770b4:	ebfc5688 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  4770b8:	e1a00007 	mov	r0, r7
  4770bc:	e28dd010 	add	sp, sp, #16	; 0x10
  4770c0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
