/* _ZN4Data13ActorCanFight4readEP11IStreamBase
 * Data::ActorCanFight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30798
 * Address: 0x005ed0cc  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCanFight
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30798
 * Status: analysis listing
 */

005ed0cc <_ZN4Data13ActorCanFight4readEP11IStreamBase>:
  5ed0cc:	e92d4070 	push	{r4, r5, r6, lr}
  5ed0d0:	e1a04001 	mov	r4, r1
  5ed0d4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed0d8:	e2801004 	add	r1, r0, #4	; 0x4
  5ed0dc:	e3a03000 	mov	r3, #0	; 0x0
  5ed0e0:	e1a05000 	mov	r5, r0
  5ed0e4:	e594c000 	ldr	ip, [r4]
  5ed0e8:	e1a00004 	mov	r0, r4
  5ed0ec:	e3a02004 	mov	r2, #4	; 0x4
  5ed0f0:	e1a0e00f 	mov	lr, pc
  5ed0f4:	e59cf014 	ldr	pc, [ip, #20]
  5ed0f8:	e3a03001 	mov	r3, #1	; 0x1
  5ed0fc:	e3530000 	cmp	r3, #0	; 0x0
  5ed100:	e58d3000 	str	r3, [sp]
  5ed104:	1a00000f 	bne	5ed148 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0x7c>
  5ed108:	e2853005 	add	r3, r5, #5	; 0x5
  5ed10c:	e2852006 	add	r2, r5, #6	; 0x6
  5ed110:	e5d20001 	ldrb	r0, [r2, #1]
  5ed114:	e1530002 	cmp	r3, r2
  5ed118:	e5531001 	ldrb	r1, [r3, #-1]
  5ed11c:	e0201001 	eor	r1, r0, r1
  5ed120:	e5431001 	strb	r1, [r3, #-1]
  5ed124:	e5d20001 	ldrb	r0, [r2, #1]
  5ed128:	e0211000 	eor	r1, r1, r0
  5ed12c:	e5c21001 	strb	r1, [r2, #1]
  5ed130:	e5530001 	ldrb	r0, [r3, #-1]
  5ed134:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed138:	e0211000 	eor	r1, r1, r0
  5ed13c:	e5431001 	strb	r1, [r3, #-1]
  5ed140:	e2833001 	add	r3, r3, #1	; 0x1
  5ed144:	3afffff1 	bcc	5ed110 <_ZN4Data13ActorCanFight4readEP11IStreamBase+0x44>
  5ed148:	e594c000 	ldr	ip, [r4]
  5ed14c:	e3a02001 	mov	r2, #1	; 0x1
  5ed150:	e3a03000 	mov	r3, #0	; 0x0
  5ed154:	e1a00004 	mov	r0, r4
  5ed158:	e2851008 	add	r1, r5, #8	; 0x8
  5ed15c:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed160:	e1a0e00f 	mov	lr, pc
  5ed164:	e59cf014 	ldr	pc, [ip, #20]
  5ed168:	e594c000 	ldr	ip, [r4]
  5ed16c:	e3a02001 	mov	r2, #1	; 0x1
  5ed170:	e3a03000 	mov	r3, #0	; 0x0
  5ed174:	e1a00004 	mov	r0, r4
  5ed178:	e2851009 	add	r1, r5, #9	; 0x9
  5ed17c:	e1a0e00f 	mov	lr, pc
  5ed180:	e59cf014 	ldr	pc, [ip, #20]
  5ed184:	e3a02004 	mov	r2, #4	; 0x4
  5ed188:	e3a03000 	mov	r3, #0	; 0x0
  5ed18c:	e594c000 	ldr	ip, [r4]
  5ed190:	e1a00004 	mov	r0, r4
  5ed194:	e1a01006 	mov	r1, r6
  5ed198:	e1a0e00f 	mov	lr, pc
  5ed19c:	e59cf014 	ldr	pc, [ip, #20]
  5ed1a0:	e285500c 	add	r5, r5, #12	; 0xc
  5ed1a4:	e1a00006 	mov	r0, r6
  5ed1a8:	eb00a3fc 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed1ac:	e59d1004 	ldr	r1, [sp, #4]
  5ed1b0:	e1a00005 	mov	r0, r5
  5ed1b4:	ebfd6ddb 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed1b8:	e1a00005 	mov	r0, r5
  5ed1bc:	eb00ab48 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed1c0:	e59d2004 	ldr	r2, [sp, #4]
  5ed1c4:	e3a03000 	mov	r3, #0	; 0x0
  5ed1c8:	e1a01000 	mov	r1, r0
  5ed1cc:	e1a00004 	mov	r0, r4
  5ed1d0:	ebf68892 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed1d4:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed1d8:	e8bd8070 	pop	{r4, r5, r6, pc}
