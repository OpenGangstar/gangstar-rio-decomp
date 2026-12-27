/* _ZN4Data17ActorUpdateHurdle4readEP11IStreamBase
 * Data::ActorUpdateHurdle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16184
 * Address: 0x005f17e4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorUpdateHurdle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16184
 * Status: analysis listing
 */

005f17e4 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase>:
  5f17e4:	e92d4070 	push	{r4, r5, r6, lr}
  5f17e8:	e1a04001 	mov	r4, r1
  5f17ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f17f0:	e2801004 	add	r1, r0, #4	; 0x4
  5f17f4:	e3a03000 	mov	r3, #0	; 0x0
  5f17f8:	e1a05000 	mov	r5, r0
  5f17fc:	e594c000 	ldr	ip, [r4]
  5f1800:	e1a00004 	mov	r0, r4
  5f1804:	e3a02004 	mov	r2, #4	; 0x4
  5f1808:	e1a0e00f 	mov	lr, pc
  5f180c:	e59cf014 	ldr	pc, [ip, #20]
  5f1810:	e3a03001 	mov	r3, #1	; 0x1
  5f1814:	e3530000 	cmp	r3, #0	; 0x0
  5f1818:	e58d3000 	str	r3, [sp]
  5f181c:	1a00000f 	bne	5f1860 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x7c>
  5f1820:	e2853005 	add	r3, r5, #5	; 0x5
  5f1824:	e2852006 	add	r2, r5, #6	; 0x6
  5f1828:	e5d20001 	ldrb	r0, [r2, #1]
  5f182c:	e1530002 	cmp	r3, r2
  5f1830:	e5531001 	ldrb	r1, [r3, #-1]
  5f1834:	e0201001 	eor	r1, r0, r1
  5f1838:	e5431001 	strb	r1, [r3, #-1]
  5f183c:	e5d20001 	ldrb	r0, [r2, #1]
  5f1840:	e0211000 	eor	r1, r1, r0
  5f1844:	e5c21001 	strb	r1, [r2, #1]
  5f1848:	e5530001 	ldrb	r0, [r3, #-1]
  5f184c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1850:	e0211000 	eor	r1, r1, r0
  5f1854:	e5431001 	strb	r1, [r3, #-1]
  5f1858:	e2833001 	add	r3, r3, #1	; 0x1
  5f185c:	3afffff1 	bcc	5f1828 <_ZN4Data17ActorUpdateHurdle4readEP11IStreamBase+0x44>
  5f1860:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1864:	e3a02004 	mov	r2, #4	; 0x4
  5f1868:	e3a03000 	mov	r3, #0	; 0x0
  5f186c:	e594c000 	ldr	ip, [r4]
  5f1870:	e1a00004 	mov	r0, r4
  5f1874:	e1a01006 	mov	r1, r6
  5f1878:	e1a0e00f 	mov	lr, pc
  5f187c:	e59cf014 	ldr	pc, [ip, #20]
  5f1880:	e2855008 	add	r5, r5, #8	; 0x8
  5f1884:	e1a00006 	mov	r0, r6
  5f1888:	eb009244 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f188c:	e59d1004 	ldr	r1, [sp, #4]
  5f1890:	e1a00005 	mov	r0, r5
  5f1894:	ebfd5c23 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1898:	e1a00005 	mov	r0, r5
  5f189c:	eb009990 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f18a0:	e59d2004 	ldr	r2, [sp, #4]
  5f18a4:	e3a03000 	mov	r3, #0	; 0x0
  5f18a8:	e1a01000 	mov	r1, r0
  5f18ac:	e1a00004 	mov	r0, r4
  5f18b0:	ebf676da 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f18b4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f18b8:	e8bd8070 	pop	{r4, r5, r6, pc}
