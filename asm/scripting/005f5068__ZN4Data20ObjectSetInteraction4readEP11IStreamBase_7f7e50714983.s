/* _ZN4Data20ObjectSetInteraction4readEP11IStreamBase
 * Data::ObjectSetInteraction::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 971
 * Address: 0x005f5068  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetInteraction
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 971
 * Status: analysis listing
 */

005f5068 <_ZN4Data20ObjectSetInteraction4readEP11IStreamBase>:
  5f5068:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f506c:	e1a04001 	mov	r4, r1
  5f5070:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5074:	e2801004 	add	r1, r0, #4	; 0x4
  5f5078:	e3a03000 	mov	r3, #0	; 0x0
  5f507c:	e1a05000 	mov	r5, r0
  5f5080:	e594c000 	ldr	ip, [r4]
  5f5084:	e1a00004 	mov	r0, r4
  5f5088:	e3a02004 	mov	r2, #4	; 0x4
  5f508c:	e1a0e00f 	mov	lr, pc
  5f5090:	e59cf014 	ldr	pc, [ip, #20]
  5f5094:	e3a03001 	mov	r3, #1	; 0x1
  5f5098:	e3530000 	cmp	r3, #0	; 0x0
  5f509c:	e58d3000 	str	r3, [sp]
  5f50a0:	1a00000f 	bne	5f50e4 <_ZN4Data20ObjectSetInteraction4readEP11IStreamBase+0x7c>
  5f50a4:	e2853005 	add	r3, r5, #5	; 0x5
  5f50a8:	e2852006 	add	r2, r5, #6	; 0x6
  5f50ac:	e5d20001 	ldrb	r0, [r2, #1]
  5f50b0:	e1530002 	cmp	r3, r2
  5f50b4:	e5531001 	ldrb	r1, [r3, #-1]
  5f50b8:	e0201001 	eor	r1, r0, r1
  5f50bc:	e5431001 	strb	r1, [r3, #-1]
  5f50c0:	e5d20001 	ldrb	r0, [r2, #1]
  5f50c4:	e0211000 	eor	r1, r1, r0
  5f50c8:	e5c21001 	strb	r1, [r2, #1]
  5f50cc:	e5530001 	ldrb	r0, [r3, #-1]
  5f50d0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f50d4:	e0211000 	eor	r1, r1, r0
  5f50d8:	e5431001 	strb	r1, [r3, #-1]
  5f50dc:	e2833001 	add	r3, r3, #1	; 0x1
  5f50e0:	3afffff1 	bcc	5f50ac <_ZN4Data20ObjectSetInteraction4readEP11IStreamBase+0x44>
  5f50e4:	e2857008 	add	r7, r5, #8	; 0x8
  5f50e8:	e594c000 	ldr	ip, [r4]
  5f50ec:	e3a02004 	mov	r2, #4	; 0x4
  5f50f0:	e3a03000 	mov	r3, #0	; 0x0
  5f50f4:	e1a00004 	mov	r0, r4
  5f50f8:	e1a01007 	mov	r1, r7
  5f50fc:	e1a0e00f 	mov	lr, pc
  5f5100:	e59cf014 	ldr	pc, [ip, #20]
  5f5104:	e285600c 	add	r6, r5, #12	; 0xc
  5f5108:	e1a00007 	mov	r0, r7
  5f510c:	e2857010 	add	r7, r5, #16	; 0x10
  5f5110:	ebfd4bac 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5114:	e594c000 	ldr	ip, [r4]
  5f5118:	e3a02004 	mov	r2, #4	; 0x4
  5f511c:	e3a03000 	mov	r3, #0	; 0x0
  5f5120:	e1a00004 	mov	r0, r4
  5f5124:	e1a01006 	mov	r1, r6
  5f5128:	e1a0e00f 	mov	lr, pc
  5f512c:	e59cf014 	ldr	pc, [ip, #20]
  5f5130:	e1a00006 	mov	r0, r6
  5f5134:	ebfd4ba3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5138:	e594c000 	ldr	ip, [r4]
  5f513c:	e3a02004 	mov	r2, #4	; 0x4
  5f5140:	e3a03000 	mov	r3, #0	; 0x0
  5f5144:	e1a00004 	mov	r0, r4
  5f5148:	e1a01007 	mov	r1, r7
  5f514c:	e1a0e00f 	mov	lr, pc
  5f5150:	e59cf014 	ldr	pc, [ip, #20]
  5f5154:	e2856014 	add	r6, r5, #20	; 0x14
  5f5158:	e1a00007 	mov	r0, r7
  5f515c:	e28d7004 	add	r7, sp, #4	; 0x4
  5f5160:	ebfd4b98 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5164:	e594c000 	ldr	ip, [r4]
  5f5168:	e3a02004 	mov	r2, #4	; 0x4
  5f516c:	e3a03000 	mov	r3, #0	; 0x0
  5f5170:	e1a00004 	mov	r0, r4
  5f5174:	e1a01006 	mov	r1, r6
  5f5178:	e1a0e00f 	mov	lr, pc
  5f517c:	e59cf014 	ldr	pc, [ip, #20]
  5f5180:	e1a00006 	mov	r0, r6
  5f5184:	ebfd4b8f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5188:	e594c000 	ldr	ip, [r4]
  5f518c:	e3a02004 	mov	r2, #4	; 0x4
  5f5190:	e3a03000 	mov	r3, #0	; 0x0
  5f5194:	e1a00004 	mov	r0, r4
  5f5198:	e1a01007 	mov	r1, r7
  5f519c:	e1a0e00f 	mov	lr, pc
  5f51a0:	e59cf014 	ldr	pc, [ip, #20]
  5f51a4:	e2856018 	add	r6, r5, #24	; 0x18
  5f51a8:	e1a00007 	mov	r0, r7
  5f51ac:	e285501c 	add	r5, r5, #28	; 0x1c
  5f51b0:	eb0083fa 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f51b4:	e59d1004 	ldr	r1, [sp, #4]
  5f51b8:	e1a00006 	mov	r0, r6
  5f51bc:	ebfd4dd9 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f51c0:	e1a00006 	mov	r0, r6
  5f51c4:	eb008b46 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f51c8:	e59d2004 	ldr	r2, [sp, #4]
  5f51cc:	e3a03000 	mov	r3, #0	; 0x0
  5f51d0:	e1a01000 	mov	r1, r0
  5f51d4:	e1a00004 	mov	r0, r4
  5f51d8:	ebf66890 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f51dc:	e1a00004 	mov	r0, r4
  5f51e0:	e594c000 	ldr	ip, [r4]
  5f51e4:	e1a01005 	mov	r1, r5
  5f51e8:	e3a02004 	mov	r2, #4	; 0x4
  5f51ec:	e3a03000 	mov	r3, #0	; 0x0
  5f51f0:	e1a0e00f 	mov	lr, pc
  5f51f4:	e59cf014 	ldr	pc, [ip, #20]
  5f51f8:	e1a00005 	mov	r0, r5
  5f51fc:	ebfd4b71 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5200:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5204:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
