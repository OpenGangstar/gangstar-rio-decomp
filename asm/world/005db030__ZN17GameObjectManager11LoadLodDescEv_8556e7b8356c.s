/* _ZN17GameObjectManager11LoadLodDescEv
 * GameObjectManager::LoadLodDesc()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12616
 * Address: 0x005db030  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 12616
 * Status: analysis listing
 */

005db030 <_ZN17GameObjectManager11LoadLodDescEv>:
  5db030:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5db034:	e59f71d4 	ldr	r7, [pc, #468]	; 5db210 <_ZN17GameObjectManager11LoadLodDescEv+0x1e0>
  5db038:	e59f91d4 	ldr	r9, [pc, #468]	; 5db214 <_ZN17GameObjectManager11LoadLodDescEv+0x1e4>
  5db03c:	e24dde49 	sub	sp, sp, #1168	; 0x490
  5db040:	e08f7007 	add	r7, pc, r7
  5db044:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5db048:	e28d8078 	add	r8, sp, #120	; 0x78
  5db04c:	e59f11c4 	ldr	r1, [pc, #452]	; 5db218 <_ZN17GameObjectManager11LoadLodDescEv+0x1e8>
  5db050:	e7973009 	ldr	r3, [r7, r9]
  5db054:	e2488004 	sub	r8, r8, #4	; 0x4
  5db058:	e28d6068 	add	r6, sp, #104	; 0x68
  5db05c:	e3a05000 	mov	r5, #0	; 0x0
  5db060:	e1a04000 	mov	r4, r0
  5db064:	e3a02001 	mov	r2, #1	; 0x1
  5db068:	e5933000 	ldr	r3, [r3]
  5db06c:	e08f1001 	add	r1, pc, r1
  5db070:	e2466004 	sub	r6, r6, #4	; 0x4
  5db074:	e1a00008 	mov	r0, r8
  5db078:	e28da008 	add	sl, sp, #8	; 0x8
  5db07c:	e284b0b4 	add	fp, r4, #180	; 0xb4
  5db080:	e58d3494 	str	r3, [sp, #1172]
  5db084:	ebfd6c6b 	bl	536238 <_ZN9ResStreamC1EPKci>
  5db088:	e1a01008 	mov	r1, r8
  5db08c:	e1a02005 	mov	r2, r5
  5db090:	e1a00006 	mov	r0, r6
  5db094:	e24aa004 	sub	sl, sl, #4	; 0x4
  5db098:	ebfd6873 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5db09c:	e1a00006 	mov	r0, r6
  5db0a0:	ebfd68d0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5db0a4:	e59f3170 	ldr	r3, [pc, #368]	; 5db21c <_ZN17GameObjectManager11LoadLodDescEv+0x1ec>
  5db0a8:	e1a0200a 	mov	r2, sl
  5db0ac:	e58d5008 	str	r5, [sp, #8]
  5db0b0:	e58d500c 	str	r5, [sp, #12]
  5db0b4:	e7973003 	ldr	r3, [r7, r3]
  5db0b8:	e58d5010 	str	r5, [sp, #16]
  5db0bc:	e283300c 	add	r3, r3, #12	; 0xc
  5db0c0:	e58d5018 	str	r5, [sp, #24]
  5db0c4:	e58d3014 	str	r3, [sp, #20]
  5db0c8:	e58d501c 	str	r5, [sp, #28]
  5db0cc:	e58d5020 	str	r5, [sp, #32]
  5db0d0:	e58d5024 	str	r5, [sp, #36]
  5db0d4:	e58d5028 	str	r5, [sp, #40]
  5db0d8:	e58d502c 	str	r5, [sp, #44]
  5db0dc:	e58d5030 	str	r5, [sp, #48]
  5db0e0:	e58d5034 	str	r5, [sp, #52]
  5db0e4:	e58d5038 	str	r5, [sp, #56]
  5db0e8:	e58d503c 	str	r5, [sp, #60]
  5db0ec:	e58d5040 	str	r5, [sp, #64]
  5db0f0:	e58d5044 	str	r5, [sp, #68]
  5db0f4:	e58d5048 	str	r5, [sp, #72]
  5db0f8:	e58d504c 	str	r5, [sp, #76]
  5db0fc:	e58d5050 	str	r5, [sp, #80]
  5db100:	e58d5054 	str	r5, [sp, #84]
  5db104:	e58d5058 	str	r5, [sp, #88]
  5db108:	e58d505c 	str	r5, [sp, #92]
  5db10c:	e58d5060 	str	r5, [sp, #96]
  5db110:	e1a01000 	mov	r1, r0
  5db114:	e1a0000b 	mov	r0, fp
  5db118:	eb001271 	bl	5dfae4 <_ZNSt6vectorIN7Structs7LodDescE13GameAllocatorIS1_EE6resizeEjS1_>
  5db11c:	e1a0000a 	mov	r0, sl
  5db120:	ebffff0d 	bl	5dad5c <_ZN7Structs7LodDescD1Ev>
  5db124:	e59420b8 	ldr	r2, [r4, #184]
  5db128:	e59430b4 	ldr	r3, [r4, #180]
  5db12c:	e0633002 	rsb	r3, r3, r2
  5db130:	e1a032c3 	asr	r3, r3, #5
  5db134:	e0831103 	add	r1, r3, r3, lsl #2
  5db138:	e0811201 	add	r1, r1, r1, lsl #4
  5db13c:	e0811401 	add	r1, r1, r1, lsl #8
  5db140:	e0811801 	add	r1, r1, r1, lsl #16
  5db144:	e0931081 	adds	r1, r3, r1, lsl #1
  5db148:	0a000014 	beq	5db1a0 <_ZN17GameObjectManager11LoadLodDescEv+0x170>
  5db14c:	e1a0a005 	mov	sl, r5
  5db150:	e1a00006 	mov	r0, r6
  5db154:	e28aa001 	add	sl, sl, #1	; 0x1
  5db158:	ebfd68a2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5db15c:	e59430b4 	ldr	r3, [r4, #180]
  5db160:	e0850085 	add	r0, r5, r5, lsl #1
  5db164:	e1a01006 	mov	r1, r6
  5db168:	e1a0500a 	mov	r5, sl
  5db16c:	e0830280 	add	r0, r3, r0, lsl #5
  5db170:	ebfff76e 	bl	5d8f30 <_ZN7Structs7LodDesc4ReadER10DataStream>
  5db174:	e59420b8 	ldr	r2, [r4, #184]
  5db178:	e59430b4 	ldr	r3, [r4, #180]
  5db17c:	e0633002 	rsb	r3, r3, r2
  5db180:	e1a032c3 	asr	r3, r3, #5
  5db184:	e0831103 	add	r1, r3, r3, lsl #2
  5db188:	e0811201 	add	r1, r1, r1, lsl #4
  5db18c:	e0811401 	add	r1, r1, r1, lsl #8
  5db190:	e0811801 	add	r1, r1, r1, lsl #16
  5db194:	e0831081 	add	r1, r3, r1, lsl #1
  5db198:	e151000a 	cmp	r1, sl
  5db19c:	8affffeb 	bhi	5db150 <_ZN17GameObjectManager11LoadLodDescEv+0x120>
  5db1a0:	e28450c0 	add	r5, r4, #192	; 0xc0
  5db1a4:	e1a00005 	mov	r0, r5
  5db1a8:	eb001357 	bl	5dff0c <_ZNSt6vectorIN7Structs7LodDescE13GameAllocatorIS1_EE7reserveEj>
  5db1ac:	e1a02005 	mov	r2, r5
  5db1b0:	e59410b8 	ldr	r1, [r4, #184]
  5db1b4:	e59400b4 	ldr	r0, [r4, #180]
  5db1b8:	eb00139c 	bl	5e0030 <_ZSt4copyIN9__gnu_cxx17__normal_iteratorIPN7Structs7LodDescESt6vectorIS3_13GameAllocatorIS3_EEEESt20back_insert_iteratorIS8_EET0_T_SD_SC_>
  5db1bc:	e59f305c 	ldr	r3, [pc, #92]	; 5db220 <_ZN17GameObjectManager11LoadLodDescEv+0x1f0>
  5db1c0:	e1a00004 	mov	r0, r4
  5db1c4:	e7973003 	ldr	r3, [r7, r3]
  5db1c8:	e5931000 	ldr	r1, [r3]
  5db1cc:	e2811078 	add	r1, r1, #120	; 0x78
  5db1d0:	eb000014 	bl	5db228 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE>
  5db1d4:	e59f3048 	ldr	r3, [pc, #72]	; 5db224 <_ZN17GameObjectManager11LoadLodDescEv+0x1f4>
  5db1d8:	e1a00008 	mov	r0, r8
  5db1dc:	e7973003 	ldr	r3, [r7, r3]
  5db1e0:	e2833008 	add	r3, r3, #8	; 0x8
  5db1e4:	e58d3064 	str	r3, [sp, #100]
  5db1e8:	ebfd6c45 	bl	536304 <_ZN9ResStreamD1Ev>
  5db1ec:	e7973009 	ldr	r3, [r7, r9]
  5db1f0:	e59d2494 	ldr	r2, [sp, #1172]
  5db1f4:	e5933000 	ldr	r3, [r3]
  5db1f8:	e1520003 	cmp	r2, r3
  5db1fc:	1a000002 	bne	5db20c <_ZN17GameObjectManager11LoadLodDescEv+0x1dc>
  5db200:	e28dd09c 	add	sp, sp, #156	; 0x9c
  5db204:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5db208:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5db20c:	ebf65606 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5db210:	008aa464 	.word	0x008aa464
  5db214:	00004038 	.word	0x00004038
  5db218:	00777b48 	.word	0x00777b48
  5db21c:	000041b8 	.word	0x000041b8
  5db220:	000019f8 	.word	0x000019f8
  5db224:	00003058 	.word	0x00003058
