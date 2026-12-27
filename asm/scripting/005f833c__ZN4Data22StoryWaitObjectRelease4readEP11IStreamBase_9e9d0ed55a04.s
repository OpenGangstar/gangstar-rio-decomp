/* _ZN4Data22StoryWaitObjectRelease4readEP11IStreamBase
 * Data::StoryWaitObjectRelease::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7890
 * Address: 0x005f833c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitObjectRelease
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7890
 * Status: analysis listing
 */

005f833c <_ZN4Data22StoryWaitObjectRelease4readEP11IStreamBase>:
  5f833c:	e92d4070 	push	{r4, r5, r6, lr}
  5f8340:	e1a04001 	mov	r4, r1
  5f8344:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8348:	e2801004 	add	r1, r0, #4	; 0x4
  5f834c:	e3a03000 	mov	r3, #0	; 0x0
  5f8350:	e1a05000 	mov	r5, r0
  5f8354:	e594c000 	ldr	ip, [r4]
  5f8358:	e1a00004 	mov	r0, r4
  5f835c:	e3a02004 	mov	r2, #4	; 0x4
  5f8360:	e1a0e00f 	mov	lr, pc
  5f8364:	e59cf014 	ldr	pc, [ip, #20]
  5f8368:	e3a03001 	mov	r3, #1	; 0x1
  5f836c:	e3530000 	cmp	r3, #0	; 0x0
  5f8370:	e58d3000 	str	r3, [sp]
  5f8374:	1a00000f 	bne	5f83b8 <_ZN4Data22StoryWaitObjectRelease4readEP11IStreamBase+0x7c>
  5f8378:	e2853005 	add	r3, r5, #5	; 0x5
  5f837c:	e2852006 	add	r2, r5, #6	; 0x6
  5f8380:	e5d20001 	ldrb	r0, [r2, #1]
  5f8384:	e1530002 	cmp	r3, r2
  5f8388:	e5531001 	ldrb	r1, [r3, #-1]
  5f838c:	e0201001 	eor	r1, r0, r1
  5f8390:	e5431001 	strb	r1, [r3, #-1]
  5f8394:	e5d20001 	ldrb	r0, [r2, #1]
  5f8398:	e0211000 	eor	r1, r1, r0
  5f839c:	e5c21001 	strb	r1, [r2, #1]
  5f83a0:	e5530001 	ldrb	r0, [r3, #-1]
  5f83a4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f83a8:	e0211000 	eor	r1, r1, r0
  5f83ac:	e5431001 	strb	r1, [r3, #-1]
  5f83b0:	e2833001 	add	r3, r3, #1	; 0x1
  5f83b4:	3afffff1 	bcc	5f8380 <_ZN4Data22StoryWaitObjectRelease4readEP11IStreamBase+0x44>
  5f83b8:	e28d6004 	add	r6, sp, #4	; 0x4
  5f83bc:	e3a02004 	mov	r2, #4	; 0x4
  5f83c0:	e3a03000 	mov	r3, #0	; 0x0
  5f83c4:	e594c000 	ldr	ip, [r4]
  5f83c8:	e1a00004 	mov	r0, r4
  5f83cc:	e1a01006 	mov	r1, r6
  5f83d0:	e1a0e00f 	mov	lr, pc
  5f83d4:	e59cf014 	ldr	pc, [ip, #20]
  5f83d8:	e2855008 	add	r5, r5, #8	; 0x8
  5f83dc:	e1a00006 	mov	r0, r6
  5f83e0:	eb00776e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f83e4:	e59d1004 	ldr	r1, [sp, #4]
  5f83e8:	e1a00005 	mov	r0, r5
  5f83ec:	ebfd414d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f83f0:	e1a00005 	mov	r0, r5
  5f83f4:	eb007eba 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f83f8:	e59d2004 	ldr	r2, [sp, #4]
  5f83fc:	e3a03000 	mov	r3, #0	; 0x0
  5f8400:	e1a01000 	mov	r1, r0
  5f8404:	e1a00004 	mov	r0, r4
  5f8408:	ebf65c04 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f840c:	e28dd008 	add	sp, sp, #8	; 0x8
  5f8410:	e8bd8070 	pop	{r4, r5, r6, pc}
