/* _ZN4Data13PropStopShoot4readEP11IStreamBase
 * Data::PropStopShoot::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2703
 * Address: 0x005f6698  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PropStopShoot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2703
 * Status: analysis listing
 */

005f6698 <_ZN4Data13PropStopShoot4readEP11IStreamBase>:
  5f6698:	e92d4070 	push	{r4, r5, r6, lr}
  5f669c:	e1a04001 	mov	r4, r1
  5f66a0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f66a4:	e2801004 	add	r1, r0, #4	; 0x4
  5f66a8:	e3a03000 	mov	r3, #0	; 0x0
  5f66ac:	e1a05000 	mov	r5, r0
  5f66b0:	e594c000 	ldr	ip, [r4]
  5f66b4:	e1a00004 	mov	r0, r4
  5f66b8:	e3a02004 	mov	r2, #4	; 0x4
  5f66bc:	e1a0e00f 	mov	lr, pc
  5f66c0:	e59cf014 	ldr	pc, [ip, #20]
  5f66c4:	e3a03001 	mov	r3, #1	; 0x1
  5f66c8:	e3530000 	cmp	r3, #0	; 0x0
  5f66cc:	e58d3000 	str	r3, [sp]
  5f66d0:	1a00000f 	bne	5f6714 <_ZN4Data13PropStopShoot4readEP11IStreamBase+0x7c>
  5f66d4:	e2853005 	add	r3, r5, #5	; 0x5
  5f66d8:	e2852006 	add	r2, r5, #6	; 0x6
  5f66dc:	e5d20001 	ldrb	r0, [r2, #1]
  5f66e0:	e1530002 	cmp	r3, r2
  5f66e4:	e5531001 	ldrb	r1, [r3, #-1]
  5f66e8:	e0201001 	eor	r1, r0, r1
  5f66ec:	e5431001 	strb	r1, [r3, #-1]
  5f66f0:	e5d20001 	ldrb	r0, [r2, #1]
  5f66f4:	e0211000 	eor	r1, r1, r0
  5f66f8:	e5c21001 	strb	r1, [r2, #1]
  5f66fc:	e5530001 	ldrb	r0, [r3, #-1]
  5f6700:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6704:	e0211000 	eor	r1, r1, r0
  5f6708:	e5431001 	strb	r1, [r3, #-1]
  5f670c:	e2833001 	add	r3, r3, #1	; 0x1
  5f6710:	3afffff1 	bcc	5f66dc <_ZN4Data13PropStopShoot4readEP11IStreamBase+0x44>
  5f6714:	e28d6004 	add	r6, sp, #4	; 0x4
  5f6718:	e3a02004 	mov	r2, #4	; 0x4
  5f671c:	e3a03000 	mov	r3, #0	; 0x0
  5f6720:	e594c000 	ldr	ip, [r4]
  5f6724:	e1a00004 	mov	r0, r4
  5f6728:	e1a01006 	mov	r1, r6
  5f672c:	e1a0e00f 	mov	lr, pc
  5f6730:	e59cf014 	ldr	pc, [ip, #20]
  5f6734:	e2855008 	add	r5, r5, #8	; 0x8
  5f6738:	e1a00006 	mov	r0, r6
  5f673c:	eb007e97 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6740:	e59d1004 	ldr	r1, [sp, #4]
  5f6744:	e1a00005 	mov	r0, r5
  5f6748:	ebfd4876 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f674c:	e1a00005 	mov	r0, r5
  5f6750:	eb0085e3 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f6754:	e59d2004 	ldr	r2, [sp, #4]
  5f6758:	e3a03000 	mov	r3, #0	; 0x0
  5f675c:	e1a01000 	mov	r1, r0
  5f6760:	e1a00004 	mov	r0, r4
  5f6764:	ebf6632d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6768:	e28dd008 	add	sp, sp, #8	; 0x8
  5f676c:	e8bd8070 	pop	{r4, r5, r6, pc}
