/* _ZN4Data16ActorRaiseWeapon4readEP11IStreamBase
 * Data::ActorRaiseWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19407
 * Address: 0x005ef42c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorRaiseWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19407
 * Status: analysis listing
 */

005ef42c <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase>:
  5ef42c:	e92d4070 	push	{r4, r5, r6, lr}
  5ef430:	e1a04001 	mov	r4, r1
  5ef434:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef438:	e2801004 	add	r1, r0, #4	; 0x4
  5ef43c:	e3a03000 	mov	r3, #0	; 0x0
  5ef440:	e1a05000 	mov	r5, r0
  5ef444:	e594c000 	ldr	ip, [r4]
  5ef448:	e1a00004 	mov	r0, r4
  5ef44c:	e3a02004 	mov	r2, #4	; 0x4
  5ef450:	e1a0e00f 	mov	lr, pc
  5ef454:	e59cf014 	ldr	pc, [ip, #20]
  5ef458:	e3a03001 	mov	r3, #1	; 0x1
  5ef45c:	e3530000 	cmp	r3, #0	; 0x0
  5ef460:	e58d3000 	str	r3, [sp]
  5ef464:	1a00000f 	bne	5ef4a8 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x7c>
  5ef468:	e2853005 	add	r3, r5, #5	; 0x5
  5ef46c:	e2852006 	add	r2, r5, #6	; 0x6
  5ef470:	e5d20001 	ldrb	r0, [r2, #1]
  5ef474:	e1530002 	cmp	r3, r2
  5ef478:	e5531001 	ldrb	r1, [r3, #-1]
  5ef47c:	e0201001 	eor	r1, r0, r1
  5ef480:	e5431001 	strb	r1, [r3, #-1]
  5ef484:	e5d20001 	ldrb	r0, [r2, #1]
  5ef488:	e0211000 	eor	r1, r1, r0
  5ef48c:	e5c21001 	strb	r1, [r2, #1]
  5ef490:	e5530001 	ldrb	r0, [r3, #-1]
  5ef494:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef498:	e0211000 	eor	r1, r1, r0
  5ef49c:	e5431001 	strb	r1, [r3, #-1]
  5ef4a0:	e2833001 	add	r3, r3, #1	; 0x1
  5ef4a4:	3afffff1 	bcc	5ef470 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x44>
  5ef4a8:	e28d6004 	add	r6, sp, #4	; 0x4
  5ef4ac:	e3a02004 	mov	r2, #4	; 0x4
  5ef4b0:	e3a03000 	mov	r3, #0	; 0x0
  5ef4b4:	e594c000 	ldr	ip, [r4]
  5ef4b8:	e1a00004 	mov	r0, r4
  5ef4bc:	e1a01006 	mov	r1, r6
  5ef4c0:	e1a0e00f 	mov	lr, pc
  5ef4c4:	e59cf014 	ldr	pc, [ip, #20]
  5ef4c8:	e2855008 	add	r5, r5, #8	; 0x8
  5ef4cc:	e1a00006 	mov	r0, r6
  5ef4d0:	eb009b32 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef4d4:	e59d1004 	ldr	r1, [sp, #4]
  5ef4d8:	e1a00005 	mov	r0, r5
  5ef4dc:	ebfd6511 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef4e0:	e1a00005 	mov	r0, r5
  5ef4e4:	eb00a27e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef4e8:	e59d2004 	ldr	r2, [sp, #4]
  5ef4ec:	e3a03000 	mov	r3, #0	; 0x0
  5ef4f0:	e1a01000 	mov	r1, r0
  5ef4f4:	e1a00004 	mov	r0, r4
  5ef4f8:	ebf67fc8 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef4fc:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef500:	e8bd8070 	pop	{r4, r5, r6, pc}
