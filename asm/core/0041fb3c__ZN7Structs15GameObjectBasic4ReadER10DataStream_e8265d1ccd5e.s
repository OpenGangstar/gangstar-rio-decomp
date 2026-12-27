/* _ZN7Structs15GameObjectBasic4ReadER10DataStream
 * Structs::GameObjectBasic::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32144
 * Address: 0x0041fb3c  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32144
 * Status: analysis listing
 */

0041fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>:
  41fb3c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  41fb40:	e1a04000 	mov	r4, r0
  41fb44:	e24dd008 	sub	sp, sp, #8	; 0x8
  41fb48:	e1a00001 	mov	r0, r1
  41fb4c:	e1a05001 	mov	r5, r1
  41fb50:	eb045624 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fb54:	e1a01004 	mov	r1, r4
  41fb58:	e4810004 	str	r0, [r1], #4
  41fb5c:	e1a00005 	mov	r0, r5
  41fb60:	eb0456bb 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  41fb64:	e1a00005 	mov	r0, r5
  41fb68:	eb04561e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fb6c:	e5840008 	str	r0, [r4, #8]
  41fb70:	e1a00005 	mov	r0, r5
  41fb74:	eb04561b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fb78:	e5941010 	ldr	r1, [r4, #16]
  41fb7c:	e594700c 	ldr	r7, [r4, #12]
  41fb80:	e3a03000 	mov	r3, #0	; 0x0
  41fb84:	e58d3004 	str	r3, [sp, #4]
  41fb88:	e0672001 	rsb	r2, r7, r1
  41fb8c:	e1a02142 	asr	r2, r2, #2
  41fb90:	e1500002 	cmp	r0, r2
  41fb94:	2a00004b 	bcs	41fcc8 <_ZN7Structs15GameObjectBasic4ReadER10DataStream+0x18c>
  41fb98:	e0870100 	add	r0, r7, r0, lsl #2
  41fb9c:	e5840010 	str	r0, [r4, #16]
  41fba0:	e0670000 	rsb	r0, r7, r0
  41fba4:	e1b00120 	lsrs	r0, r0, #2
  41fba8:	13a08000 	movne	r8, #0	; 0x0
  41fbac:	11a06008 	movne	r6, r8
  41fbb0:	0a000009 	beq	41fbdc <_ZN7Structs15GameObjectBasic4ReadER10DataStream+0xa0>
  41fbb4:	e1a00005 	mov	r0, r5
  41fbb8:	e2866001 	add	r6, r6, #1	; 0x1
  41fbbc:	eb045609 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fbc0:	e7870108 	str	r0, [r7, r8, lsl #2]
  41fbc4:	e1a08006 	mov	r8, r6
  41fbc8:	e594700c 	ldr	r7, [r4, #12]
  41fbcc:	e5943010 	ldr	r3, [r4, #16]
  41fbd0:	e0673003 	rsb	r3, r7, r3
  41fbd4:	e1560143 	cmp	r6, r3, asr #2
  41fbd8:	3afffff5 	bcc	41fbb4 <_ZN7Structs15GameObjectBasic4ReadER10DataStream+0x78>
  41fbdc:	e1a00005 	mov	r0, r5
  41fbe0:	eb045600 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fbe4:	e5840018 	str	r0, [r4, #24]
  41fbe8:	e1a00005 	mov	r0, r5
  41fbec:	eb0455fd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fbf0:	e584001c 	str	r0, [r4, #28]
  41fbf4:	e1a00005 	mov	r0, r5
  41fbf8:	eb0455fa 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fbfc:	e5840020 	str	r0, [r4, #32]
  41fc00:	e1a00005 	mov	r0, r5
  41fc04:	eb0455d2 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  41fc08:	e2841028 	add	r1, r4, #40	; 0x28
  41fc0c:	e5c40024 	strb	r0, [r4, #36]
  41fc10:	e1a00005 	mov	r0, r5
  41fc14:	eb04568e 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  41fc18:	e1a00005 	mov	r0, r5
  41fc1c:	eb0455f1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc20:	e2841030 	add	r1, r4, #48	; 0x30
  41fc24:	e584002c 	str	r0, [r4, #44]
  41fc28:	e1a00005 	mov	r0, r5
  41fc2c:	eb045688 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  41fc30:	e2841034 	add	r1, r4, #52	; 0x34
  41fc34:	e1a00005 	mov	r0, r5
  41fc38:	eb045685 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  41fc3c:	e1a00005 	mov	r0, r5
  41fc40:	eb0455e8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc44:	e5840038 	str	r0, [r4, #56]
  41fc48:	e1a00005 	mov	r0, r5
  41fc4c:	eb0455e5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc50:	e584003c 	str	r0, [r4, #60]
  41fc54:	e1a00005 	mov	r0, r5
  41fc58:	eb0455e2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc5c:	e5840040 	str	r0, [r4, #64]
  41fc60:	e1a00005 	mov	r0, r5
  41fc64:	eb0455df 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc68:	e5840044 	str	r0, [r4, #68]
  41fc6c:	e1a00005 	mov	r0, r5
  41fc70:	eb0455dc 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc74:	e5840048 	str	r0, [r4, #72]
  41fc78:	e1a00005 	mov	r0, r5
  41fc7c:	eb0455d9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc80:	e584004c 	str	r0, [r4, #76]
  41fc84:	e1a00005 	mov	r0, r5
  41fc88:	eb0455d6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc8c:	e5840050 	str	r0, [r4, #80]
  41fc90:	e1a00005 	mov	r0, r5
  41fc94:	eb0455d3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fc98:	e5840054 	str	r0, [r4, #84]
  41fc9c:	e1a00005 	mov	r0, r5
  41fca0:	eb0455d0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fca4:	e5840058 	str	r0, [r4, #88]
  41fca8:	e1a00005 	mov	r0, r5
  41fcac:	eb0455cd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fcb0:	e584005c 	str	r0, [r4, #92]
  41fcb4:	e1a00005 	mov	r0, r5
  41fcb8:	eb0455ca 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  41fcbc:	e5840060 	str	r0, [r4, #96]
  41fcc0:	e28dd008 	add	sp, sp, #8	; 0x8
  41fcc4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  41fcc8:	e0622000 	rsb	r2, r2, r0
  41fccc:	e28d3004 	add	r3, sp, #4	; 0x4
  41fcd0:	e284000c 	add	r0, r4, #12	; 0xc
  41fcd4:	eb00cfd3 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  41fcd8:	e5940010 	ldr	r0, [r4, #16]
  41fcdc:	e594700c 	ldr	r7, [r4, #12]
  41fce0:	eaffffae 	b	41fba0 <_ZN7Structs15GameObjectBasic4ReadER10DataStream+0x64>
