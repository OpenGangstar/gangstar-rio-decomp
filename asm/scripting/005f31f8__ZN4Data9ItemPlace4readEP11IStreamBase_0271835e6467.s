/* _ZN4Data9ItemPlace4readEP11IStreamBase
 * Data::ItemPlace::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28139
 * Address: 0x005f31f8  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ItemPlace
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28139
 * Status: analysis listing
 */

005f31f8 <_ZN4Data9ItemPlace4readEP11IStreamBase>:
  5f31f8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f31fc:	e1a04001 	mov	r4, r1
  5f3200:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f3204:	e2801004 	add	r1, r0, #4	; 0x4
  5f3208:	e3a03000 	mov	r3, #0	; 0x0
  5f320c:	e1a05000 	mov	r5, r0
  5f3210:	e594c000 	ldr	ip, [r4]
  5f3214:	e1a00004 	mov	r0, r4
  5f3218:	e3a02004 	mov	r2, #4	; 0x4
  5f321c:	e1a0e00f 	mov	lr, pc
  5f3220:	e59cf014 	ldr	pc, [ip, #20]
  5f3224:	e3a03001 	mov	r3, #1	; 0x1
  5f3228:	e3530000 	cmp	r3, #0	; 0x0
  5f322c:	e58d3000 	str	r3, [sp]
  5f3230:	1a00000f 	bne	5f3274 <_ZN4Data9ItemPlace4readEP11IStreamBase+0x7c>
  5f3234:	e2853005 	add	r3, r5, #5	; 0x5
  5f3238:	e2852006 	add	r2, r5, #6	; 0x6
  5f323c:	e5d20001 	ldrb	r0, [r2, #1]
  5f3240:	e1530002 	cmp	r3, r2
  5f3244:	e5531001 	ldrb	r1, [r3, #-1]
  5f3248:	e0201001 	eor	r1, r0, r1
  5f324c:	e5431001 	strb	r1, [r3, #-1]
  5f3250:	e5d20001 	ldrb	r0, [r2, #1]
  5f3254:	e0211000 	eor	r1, r1, r0
  5f3258:	e5c21001 	strb	r1, [r2, #1]
  5f325c:	e5530001 	ldrb	r0, [r3, #-1]
  5f3260:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3264:	e0211000 	eor	r1, r1, r0
  5f3268:	e5431001 	strb	r1, [r3, #-1]
  5f326c:	e2833001 	add	r3, r3, #1	; 0x1
  5f3270:	3afffff1 	bcc	5f323c <_ZN4Data9ItemPlace4readEP11IStreamBase+0x44>
  5f3274:	e28d7004 	add	r7, sp, #4	; 0x4
  5f3278:	e594c000 	ldr	ip, [r4]
  5f327c:	e3a02004 	mov	r2, #4	; 0x4
  5f3280:	e3a03000 	mov	r3, #0	; 0x0
  5f3284:	e1a00004 	mov	r0, r4
  5f3288:	e1a01007 	mov	r1, r7
  5f328c:	e1a0e00f 	mov	lr, pc
  5f3290:	e59cf014 	ldr	pc, [ip, #20]
  5f3294:	e2856008 	add	r6, r5, #8	; 0x8
  5f3298:	e1a00007 	mov	r0, r7
  5f329c:	e285500c 	add	r5, r5, #12	; 0xc
  5f32a0:	eb008bbe 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f32a4:	e59d1004 	ldr	r1, [sp, #4]
  5f32a8:	e1a00006 	mov	r0, r6
  5f32ac:	ebfd559d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f32b0:	e1a00006 	mov	r0, r6
  5f32b4:	eb00930a 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f32b8:	e59d2004 	ldr	r2, [sp, #4]
  5f32bc:	e3a03000 	mov	r3, #0	; 0x0
  5f32c0:	e1a01000 	mov	r1, r0
  5f32c4:	e1a00004 	mov	r0, r4
  5f32c8:	ebf67054 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f32cc:	e1a00004 	mov	r0, r4
  5f32d0:	e594c000 	ldr	ip, [r4]
  5f32d4:	e1a01005 	mov	r1, r5
  5f32d8:	e3a02004 	mov	r2, #4	; 0x4
  5f32dc:	e3a03000 	mov	r3, #0	; 0x0
  5f32e0:	e1a0e00f 	mov	lr, pc
  5f32e4:	e59cf014 	ldr	pc, [ip, #20]
  5f32e8:	e1a00005 	mov	r0, r5
  5f32ec:	ebfd5335 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f32f0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f32f4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
