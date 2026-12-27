/* _ZN4Data12RaceAddRival4readEP11IStreamBase
 * Data::RaceAddRival::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25680
 * Address: 0x005f6848  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::RaceAddRival
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25680
 * Status: analysis listing
 */

005f6848 <_ZN4Data12RaceAddRival4readEP11IStreamBase>:
  5f6848:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f684c:	e2806004 	add	r6, r0, #4	; 0x4
  5f6850:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f6854:	e1a04001 	mov	r4, r1
  5f6858:	e1a05000 	mov	r5, r0
  5f685c:	e591c000 	ldr	ip, [r1]
  5f6860:	e3a02004 	mov	r2, #4	; 0x4
  5f6864:	e3a03000 	mov	r3, #0	; 0x0
  5f6868:	e1a00001 	mov	r0, r1
  5f686c:	e1a01006 	mov	r1, r6
  5f6870:	e1a0e00f 	mov	lr, pc
  5f6874:	e59cf014 	ldr	pc, [ip, #20]
  5f6878:	e28d7004 	add	r7, sp, #4	; 0x4
  5f687c:	e1a00006 	mov	r0, r6
  5f6880:	e2856008 	add	r6, r5, #8	; 0x8
  5f6884:	ebfd45cf 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6888:	e594c000 	ldr	ip, [r4]
  5f688c:	e3a02004 	mov	r2, #4	; 0x4
  5f6890:	e3a03000 	mov	r3, #0	; 0x0
  5f6894:	e1a00004 	mov	r0, r4
  5f6898:	e1a01007 	mov	r1, r7
  5f689c:	e1a0e00f 	mov	lr, pc
  5f68a0:	e59cf014 	ldr	pc, [ip, #20]
  5f68a4:	e1a00007 	mov	r0, r7
  5f68a8:	eb007e3c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f68ac:	e59d1004 	ldr	r1, [sp, #4]
  5f68b0:	e1a00006 	mov	r0, r6
  5f68b4:	e3a08000 	mov	r8, #0	; 0x0
  5f68b8:	ebfd481a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f68bc:	e1a00006 	mov	r0, r6
  5f68c0:	eb008587 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f68c4:	e59d2004 	ldr	r2, [sp, #4]
  5f68c8:	e1a03008 	mov	r3, r8
  5f68cc:	e285600c 	add	r6, r5, #12	; 0xc
  5f68d0:	e2855010 	add	r5, r5, #16	; 0x10
  5f68d4:	e1a0700d 	mov	r7, sp
  5f68d8:	e1a01000 	mov	r1, r0
  5f68dc:	e1a00004 	mov	r0, r4
  5f68e0:	ebf662ce 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f68e4:	e594c000 	ldr	ip, [r4]
  5f68e8:	e3a02004 	mov	r2, #4	; 0x4
  5f68ec:	e3a03000 	mov	r3, #0	; 0x0
  5f68f0:	e1a00004 	mov	r0, r4
  5f68f4:	e1a0100d 	mov	r1, sp
  5f68f8:	e1a0e00f 	mov	lr, pc
  5f68fc:	e59cf014 	ldr	pc, [ip, #20]
  5f6900:	e1a0000d 	mov	r0, sp
  5f6904:	eb007e25 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6908:	e59d1000 	ldr	r1, [sp]
  5f690c:	e1a00006 	mov	r0, r6
  5f6910:	ebfd4804 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6914:	e1a00006 	mov	r0, r6
  5f6918:	eb008571 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f691c:	e1a03008 	mov	r3, r8
  5f6920:	e59d2000 	ldr	r2, [sp]
  5f6924:	e1a01000 	mov	r1, r0
  5f6928:	e1a00004 	mov	r0, r4
  5f692c:	ebf662bb 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6930:	e1a00004 	mov	r0, r4
  5f6934:	e594c000 	ldr	ip, [r4]
  5f6938:	e1a01005 	mov	r1, r5
  5f693c:	e3a02004 	mov	r2, #4	; 0x4
  5f6940:	e3a03000 	mov	r3, #0	; 0x0
  5f6944:	e1a0e00f 	mov	lr, pc
  5f6948:	e59cf014 	ldr	pc, [ip, #20]
  5f694c:	e1a00005 	mov	r0, r5
  5f6950:	ebfd459c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6954:	e28dd008 	add	sp, sp, #8	; 0x8
  5f6958:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
