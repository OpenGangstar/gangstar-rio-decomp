/* _ZN4Data15ActorWaitAndSet4readEP11IStreamBase
 * Data::ActorWaitAndSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25597
 * Address: 0x005f18bc  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWaitAndSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25597
 * Status: analysis listing
 */

005f18bc <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase>:
  5f18bc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f18c0:	e1a04001 	mov	r4, r1
  5f18c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f18c8:	e2801004 	add	r1, r0, #4	; 0x4
  5f18cc:	e3a03000 	mov	r3, #0	; 0x0
  5f18d0:	e1a05000 	mov	r5, r0
  5f18d4:	e594c000 	ldr	ip, [r4]
  5f18d8:	e1a00004 	mov	r0, r4
  5f18dc:	e3a02004 	mov	r2, #4	; 0x4
  5f18e0:	e1a0e00f 	mov	lr, pc
  5f18e4:	e59cf014 	ldr	pc, [ip, #20]
  5f18e8:	e3a03001 	mov	r3, #1	; 0x1
  5f18ec:	e3530000 	cmp	r3, #0	; 0x0
  5f18f0:	e58d3000 	str	r3, [sp]
  5f18f4:	1a00000f 	bne	5f1938 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x7c>
  5f18f8:	e2853005 	add	r3, r5, #5	; 0x5
  5f18fc:	e2852006 	add	r2, r5, #6	; 0x6
  5f1900:	e5d20001 	ldrb	r0, [r2, #1]
  5f1904:	e1530002 	cmp	r3, r2
  5f1908:	e5531001 	ldrb	r1, [r3, #-1]
  5f190c:	e0201001 	eor	r1, r0, r1
  5f1910:	e5431001 	strb	r1, [r3, #-1]
  5f1914:	e5d20001 	ldrb	r0, [r2, #1]
  5f1918:	e0211000 	eor	r1, r1, r0
  5f191c:	e5c21001 	strb	r1, [r2, #1]
  5f1920:	e5530001 	ldrb	r0, [r3, #-1]
  5f1924:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1928:	e0211000 	eor	r1, r1, r0
  5f192c:	e5431001 	strb	r1, [r3, #-1]
  5f1930:	e2833001 	add	r3, r3, #1	; 0x1
  5f1934:	3afffff1 	bcc	5f1900 <_ZN4Data15ActorWaitAndSet4readEP11IStreamBase+0x44>
  5f1938:	e2857008 	add	r7, r5, #8	; 0x8
  5f193c:	e594c000 	ldr	ip, [r4]
  5f1940:	e3a02004 	mov	r2, #4	; 0x4
  5f1944:	e3a03000 	mov	r3, #0	; 0x0
  5f1948:	e1a00004 	mov	r0, r4
  5f194c:	e1a01007 	mov	r1, r7
  5f1950:	e1a0e00f 	mov	lr, pc
  5f1954:	e59cf014 	ldr	pc, [ip, #20]
  5f1958:	e28d6004 	add	r6, sp, #4	; 0x4
  5f195c:	e1a00007 	mov	r0, r7
  5f1960:	e285700c 	add	r7, r5, #12	; 0xc
  5f1964:	ebfd5997 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1968:	e594c000 	ldr	ip, [r4]
  5f196c:	e3a02004 	mov	r2, #4	; 0x4
  5f1970:	e3a03000 	mov	r3, #0	; 0x0
  5f1974:	e1a00004 	mov	r0, r4
  5f1978:	e1a01006 	mov	r1, r6
  5f197c:	e1a0e00f 	mov	lr, pc
  5f1980:	e59cf014 	ldr	pc, [ip, #20]
  5f1984:	e1a00006 	mov	r0, r6
  5f1988:	eb009204 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f198c:	e59d1004 	ldr	r1, [sp, #4]
  5f1990:	e1a00007 	mov	r0, r7
  5f1994:	e2856010 	add	r6, r5, #16	; 0x10
  5f1998:	ebfd5be2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f199c:	e1a00007 	mov	r0, r7
  5f19a0:	eb00994f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f19a4:	e59d2004 	ldr	r2, [sp, #4]
  5f19a8:	e3a03000 	mov	r3, #0	; 0x0
  5f19ac:	e2855014 	add	r5, r5, #20	; 0x14
  5f19b0:	e1a01000 	mov	r1, r0
  5f19b4:	e1a00004 	mov	r0, r4
  5f19b8:	ebf67698 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f19bc:	e594c000 	ldr	ip, [r4]
  5f19c0:	e3a02004 	mov	r2, #4	; 0x4
  5f19c4:	e3a03000 	mov	r3, #0	; 0x0
  5f19c8:	e1a00004 	mov	r0, r4
  5f19cc:	e1a01006 	mov	r1, r6
  5f19d0:	e1a0e00f 	mov	lr, pc
  5f19d4:	e59cf014 	ldr	pc, [ip, #20]
  5f19d8:	e1a00006 	mov	r0, r6
  5f19dc:	ebfd5979 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f19e0:	e1a00004 	mov	r0, r4
  5f19e4:	e594c000 	ldr	ip, [r4]
  5f19e8:	e1a01005 	mov	r1, r5
  5f19ec:	e3a02004 	mov	r2, #4	; 0x4
  5f19f0:	e3a03000 	mov	r3, #0	; 0x0
  5f19f4:	e1a0e00f 	mov	lr, pc
  5f19f8:	e59cf014 	ldr	pc, [ip, #20]
  5f19fc:	e1a00005 	mov	r0, r5
  5f1a00:	ebfd5970 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1a04:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f1a08:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
