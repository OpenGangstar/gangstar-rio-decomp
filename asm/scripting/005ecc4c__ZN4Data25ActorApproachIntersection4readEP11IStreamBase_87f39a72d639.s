/* _ZN4Data25ActorApproachIntersection4readEP11IStreamBase
 * Data::ActorApproachIntersection::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7726
 * Address: 0x005ecc4c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorApproachIntersection
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7726
 * Status: analysis listing
 */

005ecc4c <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase>:
  5ecc4c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ecc50:	e2807004 	add	r7, r0, #4	; 0x4
  5ecc54:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ecc58:	e1a04001 	mov	r4, r1
  5ecc5c:	e591c000 	ldr	ip, [r1]
  5ecc60:	e1a05000 	mov	r5, r0
  5ecc64:	e3a02004 	mov	r2, #4	; 0x4
  5ecc68:	e3a03000 	mov	r3, #0	; 0x0
  5ecc6c:	e1a00001 	mov	r0, r1
  5ecc70:	e1a01007 	mov	r1, r7
  5ecc74:	e1a0e00f 	mov	lr, pc
  5ecc78:	e59cf014 	ldr	pc, [ip, #20]
  5ecc7c:	e1a00007 	mov	r0, r7
  5ecc80:	ebfd6cd0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ecc84:	e28d6004 	add	r6, sp, #4	; 0x4
  5ecc88:	e594c000 	ldr	ip, [r4]
  5ecc8c:	e3a02001 	mov	r2, #1	; 0x1
  5ecc90:	e3a03000 	mov	r3, #0	; 0x0
  5ecc94:	e1a00004 	mov	r0, r4
  5ecc98:	e2851008 	add	r1, r5, #8	; 0x8
  5ecc9c:	e285500c 	add	r5, r5, #12	; 0xc
  5ecca0:	e1a0e00f 	mov	lr, pc
  5ecca4:	e59cf014 	ldr	pc, [ip, #20]
  5ecca8:	e3a02004 	mov	r2, #4	; 0x4
  5eccac:	e3a03000 	mov	r3, #0	; 0x0
  5eccb0:	e594c000 	ldr	ip, [r4]
  5eccb4:	e1a00004 	mov	r0, r4
  5eccb8:	e1a01006 	mov	r1, r6
  5eccbc:	e1a0e00f 	mov	lr, pc
  5eccc0:	e59cf014 	ldr	pc, [ip, #20]
  5eccc4:	e1a00006 	mov	r0, r6
  5eccc8:	eb00a534 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecccc:	e59d1004 	ldr	r1, [sp, #4]
  5eccd0:	e1a00005 	mov	r0, r5
  5eccd4:	ebfd6f13 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eccd8:	e1a00005 	mov	r0, r5
  5eccdc:	eb00ac80 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecce0:	e59d2004 	ldr	r2, [sp, #4]
  5ecce4:	e3a03000 	mov	r3, #0	; 0x0
  5ecce8:	e1a01000 	mov	r1, r0
  5eccec:	e1a00004 	mov	r0, r4
  5eccf0:	ebf689ca 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eccf4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5eccf8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
