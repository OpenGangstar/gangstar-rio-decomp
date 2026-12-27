/* _ZN4Data18ActorUnequipWeapon4readEP11IStreamBase
 * Data::ActorUnequipWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11444
 * Address: 0x005f170c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorUnequipWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11444
 * Status: analysis listing
 */

005f170c <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase>:
  5f170c:	e92d4070 	push	{r4, r5, r6, lr}
  5f1710:	e1a04001 	mov	r4, r1
  5f1714:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f1718:	e2801004 	add	r1, r0, #4	; 0x4
  5f171c:	e3a03000 	mov	r3, #0	; 0x0
  5f1720:	e1a05000 	mov	r5, r0
  5f1724:	e594c000 	ldr	ip, [r4]
  5f1728:	e1a00004 	mov	r0, r4
  5f172c:	e3a02004 	mov	r2, #4	; 0x4
  5f1730:	e1a0e00f 	mov	lr, pc
  5f1734:	e59cf014 	ldr	pc, [ip, #20]
  5f1738:	e3a03001 	mov	r3, #1	; 0x1
  5f173c:	e3530000 	cmp	r3, #0	; 0x0
  5f1740:	e58d3000 	str	r3, [sp]
  5f1744:	1a00000f 	bne	5f1788 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x7c>
  5f1748:	e2853005 	add	r3, r5, #5	; 0x5
  5f174c:	e2852006 	add	r2, r5, #6	; 0x6
  5f1750:	e5d20001 	ldrb	r0, [r2, #1]
  5f1754:	e1530002 	cmp	r3, r2
  5f1758:	e5531001 	ldrb	r1, [r3, #-1]
  5f175c:	e0201001 	eor	r1, r0, r1
  5f1760:	e5431001 	strb	r1, [r3, #-1]
  5f1764:	e5d20001 	ldrb	r0, [r2, #1]
  5f1768:	e0211000 	eor	r1, r1, r0
  5f176c:	e5c21001 	strb	r1, [r2, #1]
  5f1770:	e5530001 	ldrb	r0, [r3, #-1]
  5f1774:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1778:	e0211000 	eor	r1, r1, r0
  5f177c:	e5431001 	strb	r1, [r3, #-1]
  5f1780:	e2833001 	add	r3, r3, #1	; 0x1
  5f1784:	3afffff1 	bcc	5f1750 <_ZN4Data18ActorUnequipWeapon4readEP11IStreamBase+0x44>
  5f1788:	e28d6004 	add	r6, sp, #4	; 0x4
  5f178c:	e3a02004 	mov	r2, #4	; 0x4
  5f1790:	e3a03000 	mov	r3, #0	; 0x0
  5f1794:	e594c000 	ldr	ip, [r4]
  5f1798:	e1a00004 	mov	r0, r4
  5f179c:	e1a01006 	mov	r1, r6
  5f17a0:	e1a0e00f 	mov	lr, pc
  5f17a4:	e59cf014 	ldr	pc, [ip, #20]
  5f17a8:	e2855008 	add	r5, r5, #8	; 0x8
  5f17ac:	e1a00006 	mov	r0, r6
  5f17b0:	eb00927a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f17b4:	e59d1004 	ldr	r1, [sp, #4]
  5f17b8:	e1a00005 	mov	r0, r5
  5f17bc:	ebfd5c59 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f17c0:	e1a00005 	mov	r0, r5
  5f17c4:	eb0099c6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f17c8:	e59d2004 	ldr	r2, [sp, #4]
  5f17cc:	e3a03000 	mov	r3, #0	; 0x0
  5f17d0:	e1a01000 	mov	r1, r0
  5f17d4:	e1a00004 	mov	r0, r4
  5f17d8:	ebf67710 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f17dc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f17e0:	e8bd8070 	pop	{r4, r5, r6, pc}
