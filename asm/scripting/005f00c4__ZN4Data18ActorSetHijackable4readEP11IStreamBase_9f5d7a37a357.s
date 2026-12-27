/* _ZN4Data18ActorSetHijackable4readEP11IStreamBase
 * Data::ActorSetHijackable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23566
 * Address: 0x005f00c4  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetHijackable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23566
 * Status: analysis listing
 */

005f00c4 <_ZN4Data18ActorSetHijackable4readEP11IStreamBase>:
  5f00c4:	e92d4070 	push	{r4, r5, r6, lr}
  5f00c8:	e1a04001 	mov	r4, r1
  5f00cc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f00d0:	e2801004 	add	r1, r0, #4	; 0x4
  5f00d4:	e3a03000 	mov	r3, #0	; 0x0
  5f00d8:	e1a05000 	mov	r5, r0
  5f00dc:	e594c000 	ldr	ip, [r4]
  5f00e0:	e1a00004 	mov	r0, r4
  5f00e4:	e3a02004 	mov	r2, #4	; 0x4
  5f00e8:	e1a0e00f 	mov	lr, pc
  5f00ec:	e59cf014 	ldr	pc, [ip, #20]
  5f00f0:	e3a03001 	mov	r3, #1	; 0x1
  5f00f4:	e3530000 	cmp	r3, #0	; 0x0
  5f00f8:	e58d3000 	str	r3, [sp]
  5f00fc:	1a00000f 	bne	5f0140 <_ZN4Data18ActorSetHijackable4readEP11IStreamBase+0x7c>
  5f0100:	e2853005 	add	r3, r5, #5	; 0x5
  5f0104:	e2852006 	add	r2, r5, #6	; 0x6
  5f0108:	e5d20001 	ldrb	r0, [r2, #1]
  5f010c:	e1520003 	cmp	r2, r3
  5f0110:	e5531001 	ldrb	r1, [r3, #-1]
  5f0114:	e0201001 	eor	r1, r0, r1
  5f0118:	e5431001 	strb	r1, [r3, #-1]
  5f011c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0120:	e0211000 	eor	r1, r1, r0
  5f0124:	e5c21001 	strb	r1, [r2, #1]
  5f0128:	e5530001 	ldrb	r0, [r3, #-1]
  5f012c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0130:	e0211000 	eor	r1, r1, r0
  5f0134:	e5431001 	strb	r1, [r3, #-1]
  5f0138:	e2833001 	add	r3, r3, #1	; 0x1
  5f013c:	8afffff1 	bhi	5f0108 <_ZN4Data18ActorSetHijackable4readEP11IStreamBase+0x44>
  5f0140:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0144:	e594c000 	ldr	ip, [r4]
  5f0148:	e3a02001 	mov	r2, #1	; 0x1
  5f014c:	e3a03000 	mov	r3, #0	; 0x0
  5f0150:	e1a00004 	mov	r0, r4
  5f0154:	e2851008 	add	r1, r5, #8	; 0x8
  5f0158:	e1a0e00f 	mov	lr, pc
  5f015c:	e59cf014 	ldr	pc, [ip, #20]
  5f0160:	e3a02004 	mov	r2, #4	; 0x4
  5f0164:	e3a03000 	mov	r3, #0	; 0x0
  5f0168:	e594c000 	ldr	ip, [r4]
  5f016c:	e1a00004 	mov	r0, r4
  5f0170:	e1a01006 	mov	r1, r6
  5f0174:	e1a0e00f 	mov	lr, pc
  5f0178:	e59cf014 	ldr	pc, [ip, #20]
  5f017c:	e285500c 	add	r5, r5, #12	; 0xc
  5f0180:	e1a00006 	mov	r0, r6
  5f0184:	eb009805 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0188:	e59d1004 	ldr	r1, [sp, #4]
  5f018c:	e1a00005 	mov	r0, r5
  5f0190:	ebfd61e4 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0194:	e1a00005 	mov	r0, r5
  5f0198:	eb009f51 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f019c:	e59d2004 	ldr	r2, [sp, #4]
  5f01a0:	e3a03000 	mov	r3, #0	; 0x0
  5f01a4:	e1a01000 	mov	r1, r0
  5f01a8:	e1a00004 	mov	r0, r4
  5f01ac:	ebf67c9b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f01b0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f01b4:	e8bd8070 	pop	{r4, r5, r6, pc}
