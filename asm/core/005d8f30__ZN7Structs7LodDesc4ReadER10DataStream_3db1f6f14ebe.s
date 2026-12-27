/* _ZN7Structs7LodDesc4ReadER10DataStream
 * Structs::LodDesc::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13800
 * Address: 0x005d8f30  Size: 0x348
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13800
 * Status: analysis listing
 */

005d8f30 <_ZN7Structs7LodDesc4ReadER10DataStream>:
  5d8f30:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5d8f34:	e1a04000 	mov	r4, r0
  5d8f38:	e24dd010 	sub	sp, sp, #16	; 0x10
  5d8f3c:	e1a00001 	mov	r0, r1
  5d8f40:	e1a05001 	mov	r5, r1
  5d8f44:	ebfd7102 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d8f48:	e1a06004 	mov	r6, r4
  5d8f4c:	e4c60004 	strb	r0, [r6], #4
  5d8f50:	e1a00005 	mov	r0, r5
  5d8f54:	ebfd7123 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8f58:	e1a01000 	mov	r1, r0
  5d8f5c:	e1a00006 	mov	r0, r6
  5d8f60:	eb0026b3 	bl	5e2a34 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0x10c>
  5d8f64:	e5947004 	ldr	r7, [r4, #4]
  5d8f68:	e5943008 	ldr	r3, [r4, #8]
  5d8f6c:	e0673003 	rsb	r3, r7, r3
  5d8f70:	e1b03123 	lsrs	r3, r3, #2
  5d8f74:	0a00000b 	beq	5d8fa8 <_ZN7Structs7LodDesc4ReadER10DataStream+0x78>
  5d8f78:	e3a08000 	mov	r8, #0	; 0x0
  5d8f7c:	e1a06008 	mov	r6, r8
  5d8f80:	e1a00005 	mov	r0, r5
  5d8f84:	e2866001 	add	r6, r6, #1	; 0x1
  5d8f88:	ebfd713a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5d8f8c:	e7870108 	str	r0, [r7, r8, lsl #2]
  5d8f90:	e1a08006 	mov	r8, r6
  5d8f94:	e5947004 	ldr	r7, [r4, #4]
  5d8f98:	e5943008 	ldr	r3, [r4, #8]
  5d8f9c:	e0673003 	rsb	r3, r7, r3
  5d8fa0:	e1560143 	cmp	r6, r3, asr #2
  5d8fa4:	3afffff5 	bcc	5d8f80 <_ZN7Structs7LodDesc4ReadER10DataStream+0x50>
  5d8fa8:	e2841010 	add	r1, r4, #16	; 0x10
  5d8fac:	e1a00005 	mov	r0, r5
  5d8fb0:	ebfd71a7 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5d8fb4:	e1a00005 	mov	r0, r5
  5d8fb8:	ebfd710a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d8fbc:	e1a01000 	mov	r1, r0
  5d8fc0:	e2840014 	add	r0, r4, #20	; 0x14
  5d8fc4:	eb00269a 	bl	5e2a34 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0x10c>
  5d8fc8:	e5947014 	ldr	r7, [r4, #20]
  5d8fcc:	e5943018 	ldr	r3, [r4, #24]
  5d8fd0:	e0673003 	rsb	r3, r7, r3
  5d8fd4:	e1b03123 	lsrs	r3, r3, #2
  5d8fd8:	0a00000b 	beq	5d900c <_ZN7Structs7LodDesc4ReadER10DataStream+0xdc>
  5d8fdc:	e3a08000 	mov	r8, #0	; 0x0
  5d8fe0:	e1a06008 	mov	r6, r8
  5d8fe4:	e1a00005 	mov	r0, r5
  5d8fe8:	e2866001 	add	r6, r6, #1	; 0x1
  5d8fec:	ebfd7121 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5d8ff0:	e7870108 	str	r0, [r7, r8, lsl #2]
  5d8ff4:	e1a08006 	mov	r8, r6
  5d8ff8:	e5947014 	ldr	r7, [r4, #20]
  5d8ffc:	e5943018 	ldr	r3, [r4, #24]
  5d9000:	e0673003 	rsb	r3, r7, r3
  5d9004:	e1560143 	cmp	r6, r3, asr #2
  5d9008:	3afffff5 	bcc	5d8fe4 <_ZN7Structs7LodDesc4ReadER10DataStream+0xb4>
  5d900c:	e1a00005 	mov	r0, r5
  5d9010:	ebfd70f4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d9014:	e1a01000 	mov	r1, r0
  5d9018:	e2840020 	add	r0, r4, #32	; 0x20
  5d901c:	eb002684 	bl	5e2a34 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0x10c>
  5d9020:	e5947020 	ldr	r7, [r4, #32]
  5d9024:	e5943024 	ldr	r3, [r4, #36]
  5d9028:	e0673003 	rsb	r3, r7, r3
  5d902c:	e1b03123 	lsrs	r3, r3, #2
  5d9030:	0a00000b 	beq	5d9064 <_ZN7Structs7LodDesc4ReadER10DataStream+0x134>
  5d9034:	e3a08000 	mov	r8, #0	; 0x0
  5d9038:	e1a06008 	mov	r6, r8
  5d903c:	e1a00005 	mov	r0, r5
  5d9040:	e2866001 	add	r6, r6, #1	; 0x1
  5d9044:	ebfd710b 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5d9048:	e7870108 	str	r0, [r7, r8, lsl #2]
  5d904c:	e1a08006 	mov	r8, r6
  5d9050:	e5947020 	ldr	r7, [r4, #32]
  5d9054:	e5943024 	ldr	r3, [r4, #36]
  5d9058:	e0673003 	rsb	r3, r7, r3
  5d905c:	e1560143 	cmp	r6, r3, asr #2
  5d9060:	3afffff5 	bcc	5d903c <_ZN7Structs7LodDesc4ReadER10DataStream+0x10c>
  5d9064:	e1a00005 	mov	r0, r5
  5d9068:	e3a06000 	mov	r6, #0	; 0x0
  5d906c:	ebfd70dd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d9070:	e3a09001 	mov	r9, #1	; 0x1
  5d9074:	e1a01000 	mov	r1, r0
  5d9078:	e284002c 	add	r0, r4, #44	; 0x2c
  5d907c:	eb002725 	bl	5e2d18 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0x3f0>
  5d9080:	ea000006 	b	5d90a0 <_ZN7Structs7LodDesc4ReadER10DataStream+0x170>
  5d9084:	ebfd70b2 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d9088:	e2866001 	add	r6, r6, #1	; 0x1
  5d908c:	e7973108 	ldr	r3, [r7, r8, lsl #2]
  5d9090:	e3500000 	cmp	r0, #0	; 0x0
  5d9094:	1183a00a 	orrne	sl, r3, sl
  5d9098:	01c3a00a 	biceq	sl, r3, sl
  5d909c:	e787a108 	str	sl, [r7, r8, lsl #2]
  5d90a0:	e594702c 	ldr	r7, [r4, #44]
  5d90a4:	e206a01f 	and	sl, r6, #31	; 0x1f
  5d90a8:	e5942034 	ldr	r2, [r4, #52]
  5d90ac:	e1a00005 	mov	r0, r5
  5d90b0:	e5943038 	ldr	r3, [r4, #56]
  5d90b4:	e1a0aa19 	lsl	sl, r9, sl
  5d90b8:	e5941030 	ldr	r1, [r4, #48]
  5d90bc:	e0672002 	rsb	r2, r7, r2
  5d90c0:	e1a082a6 	lsr	r8, r6, #5
  5d90c4:	e0613003 	rsb	r3, r1, r3
  5d90c8:	e0833182 	add	r3, r3, r2, lsl #3
  5d90cc:	e1530006 	cmp	r3, r6
  5d90d0:	8affffeb 	bhi	5d9084 <_ZN7Structs7LodDesc4ReadER10DataStream+0x154>
  5d90d4:	ebfd70c3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d90d8:	e3a06000 	mov	r6, #0	; 0x0
  5d90dc:	e3a09001 	mov	r9, #1	; 0x1
  5d90e0:	e1a01000 	mov	r1, r0
  5d90e4:	e2840040 	add	r0, r4, #64	; 0x40
  5d90e8:	eb00270a 	bl	5e2d18 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0x3f0>
  5d90ec:	ea000006 	b	5d910c <_ZN7Structs7LodDesc4ReadER10DataStream+0x1dc>
  5d90f0:	ebfd7097 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d90f4:	e2866001 	add	r6, r6, #1	; 0x1
  5d90f8:	e7973108 	ldr	r3, [r7, r8, lsl #2]
  5d90fc:	e3500000 	cmp	r0, #0	; 0x0
  5d9100:	1183a00a 	orrne	sl, r3, sl
  5d9104:	01c3a00a 	biceq	sl, r3, sl
  5d9108:	e787a108 	str	sl, [r7, r8, lsl #2]
  5d910c:	e5947040 	ldr	r7, [r4, #64]
  5d9110:	e206a01f 	and	sl, r6, #31	; 0x1f
  5d9114:	e5942048 	ldr	r2, [r4, #72]
  5d9118:	e1a00005 	mov	r0, r5
  5d911c:	e594304c 	ldr	r3, [r4, #76]
  5d9120:	e1a0aa19 	lsl	sl, r9, sl
  5d9124:	e5941044 	ldr	r1, [r4, #68]
  5d9128:	e0672002 	rsb	r2, r7, r2
  5d912c:	e1a082a6 	lsr	r8, r6, #5
  5d9130:	e0613003 	rsb	r3, r1, r3
  5d9134:	e0833182 	add	r3, r3, r2, lsl #3
  5d9138:	e1560003 	cmp	r6, r3
  5d913c:	3affffeb 	bcc	5d90f0 <_ZN7Structs7LodDesc4ReadER10DataStream+0x1c0>
  5d9140:	ebfd70a8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5d9144:	e5948058 	ldr	r8, [r4, #88]
  5d9148:	e5947054 	ldr	r7, [r4, #84]
  5d914c:	e3a02000 	mov	r2, #0	; 0x0
  5d9150:	e5cd200c 	strb	r2, [sp, #12]
  5d9154:	eddf7a46 	flds	s15, [pc, #280]
  5d9158:	e0673008 	rsb	r3, r7, r8
  5d915c:	e5cd200e 	strb	r2, [sp, #14]
  5d9160:	e5cd200d 	strb	r2, [sp, #13]
  5d9164:	edcd7a01 	fsts	s15, [sp, #4]
  5d9168:	e1a03143 	asr	r3, r3, #2
  5d916c:	edcd7a02 	fsts	s15, [sp, #8]
  5d9170:	e0832103 	add	r2, r3, r3, lsl #2
  5d9174:	e0822202 	add	r2, r2, r2, lsl #4
  5d9178:	e0822402 	add	r2, r2, r2, lsl #8
  5d917c:	e0822802 	add	r2, r2, r2, lsl #16
  5d9180:	e0833082 	add	r3, r3, r2, lsl #1
  5d9184:	e1500003 	cmp	r0, r3
  5d9188:	e1a06000 	mov	r6, r0
  5d918c:	2a00002d 	bcs	5d9248 <_ZN7Structs7LodDesc4ReadER10DataStream+0x318>
  5d9190:	e0806080 	add	r6, r0, r0, lsl #1
  5d9194:	e0873106 	add	r3, r7, r6, lsl #2
  5d9198:	e5843058 	str	r3, [r4, #88]
  5d919c:	e0673003 	rsb	r3, r7, r3
  5d91a0:	e1a03143 	asr	r3, r3, #2
  5d91a4:	e0832103 	add	r2, r3, r3, lsl #2
  5d91a8:	e0822202 	add	r2, r2, r2, lsl #4
  5d91ac:	e0822402 	add	r2, r2, r2, lsl #8
  5d91b0:	e0822802 	add	r2, r2, r2, lsl #16
  5d91b4:	e0833082 	add	r3, r3, r2, lsl #1
  5d91b8:	e3530000 	cmp	r3, #0	; 0x0
  5d91bc:	13a03000 	movne	r3, #0	; 0x0
  5d91c0:	11a08003 	movne	r8, r3
  5d91c4:	0a00001d 	beq	5d9240 <_ZN7Structs7LodDesc4ReadER10DataStream+0x310>
  5d91c8:	e1a00005 	mov	r0, r5
  5d91cc:	e083a083 	add	sl, r3, r3, lsl #1
  5d91d0:	ebfd70a8 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5d91d4:	e2888001 	add	r8, r8, #1	; 0x1
  5d91d8:	e087610a 	add	r6, r7, sl, lsl #2
  5d91dc:	e787010a 	str	r0, [r7, sl, lsl #2]
  5d91e0:	e1a00005 	mov	r0, r5
  5d91e4:	ebfd70a3 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  5d91e8:	e5860004 	str	r0, [r6, #4]
  5d91ec:	e1a00005 	mov	r0, r5
  5d91f0:	ebfd7057 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d91f4:	e5c60008 	strb	r0, [r6, #8]
  5d91f8:	e1a00005 	mov	r0, r5
  5d91fc:	ebfd7054 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d9200:	e5c60009 	strb	r0, [r6, #9]
  5d9204:	e1a00005 	mov	r0, r5
  5d9208:	ebfd7051 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  5d920c:	e1a03008 	mov	r3, r8
  5d9210:	e5c6000a 	strb	r0, [r6, #10]
  5d9214:	e5947054 	ldr	r7, [r4, #84]
  5d9218:	e5942058 	ldr	r2, [r4, #88]
  5d921c:	e0672002 	rsb	r2, r7, r2
  5d9220:	e1a02142 	asr	r2, r2, #2
  5d9224:	e0821102 	add	r1, r2, r2, lsl #2
  5d9228:	e0811201 	add	r1, r1, r1, lsl #4
  5d922c:	e0811401 	add	r1, r1, r1, lsl #8
  5d9230:	e0811801 	add	r1, r1, r1, lsl #16
  5d9234:	e0822081 	add	r2, r2, r1, lsl #1
  5d9238:	e1580002 	cmp	r8, r2
  5d923c:	3affffe1 	bcc	5d91c8 <_ZN7Structs7LodDesc4ReadER10DataStream+0x298>
  5d9240:	e28dd010 	add	sp, sp, #16	; 0x10
  5d9244:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5d9248:	e2847054 	add	r7, r4, #84	; 0x54
  5d924c:	e1a00007 	mov	r0, r7
  5d9250:	eb0019d1 	bl	5df99c <_ZNKSt6vectorIN7Structs7InfoLodE13GameAllocatorIS1_EE4sizeEv>
  5d9254:	e28d3004 	add	r3, sp, #4	; 0x4
  5d9258:	e1a01008 	mov	r1, r8
  5d925c:	e0602006 	rsb	r2, r0, r6
  5d9260:	e1a00007 	mov	r0, r7
  5d9264:	eb001e1a 	bl	5e0ad4 <_ZNSt6vectorIN7Structs7InfoLodE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  5d9268:	e5943058 	ldr	r3, [r4, #88]
  5d926c:	e5947054 	ldr	r7, [r4, #84]
  5d9270:	eaffffc9 	b	5d919c <_ZN7Structs7LodDesc4ReadER10DataStream+0x26c>
  5d9274:	00000000 	.word	0x00000000
