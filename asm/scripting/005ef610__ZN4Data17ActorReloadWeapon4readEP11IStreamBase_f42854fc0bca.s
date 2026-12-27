/* _ZN4Data17ActorReloadWeapon4readEP11IStreamBase
 * Data::ActorReloadWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16083
 * Address: 0x005ef610  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorReloadWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16083
 * Status: analysis listing
 */

005ef610 <_ZN4Data17ActorReloadWeapon4readEP11IStreamBase>:
  5ef610:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ef614:	e2807004 	add	r7, r0, #4	; 0x4
  5ef618:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ef61c:	e1a04001 	mov	r4, r1
  5ef620:	e591c000 	ldr	ip, [r1]
  5ef624:	e3a02004 	mov	r2, #4	; 0x4
  5ef628:	e3a03000 	mov	r3, #0	; 0x0
  5ef62c:	e1a06000 	mov	r6, r0
  5ef630:	e1a00001 	mov	r0, r1
  5ef634:	e1a01007 	mov	r1, r7
  5ef638:	e1a0e00f 	mov	lr, pc
  5ef63c:	e59cf014 	ldr	pc, [ip, #20]
  5ef640:	e28d5004 	add	r5, sp, #4	; 0x4
  5ef644:	e1a00007 	mov	r0, r7
  5ef648:	e2866008 	add	r6, r6, #8	; 0x8
  5ef64c:	ebfd625d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ef650:	e3a02004 	mov	r2, #4	; 0x4
  5ef654:	e3a03000 	mov	r3, #0	; 0x0
  5ef658:	e594c000 	ldr	ip, [r4]
  5ef65c:	e1a00004 	mov	r0, r4
  5ef660:	e1a01005 	mov	r1, r5
  5ef664:	e1a0e00f 	mov	lr, pc
  5ef668:	e59cf014 	ldr	pc, [ip, #20]
  5ef66c:	e1a00005 	mov	r0, r5
  5ef670:	eb009aca 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef674:	e59d1004 	ldr	r1, [sp, #4]
  5ef678:	e1a00006 	mov	r0, r6
  5ef67c:	ebfd64a9 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef680:	e1a00006 	mov	r0, r6
  5ef684:	eb00a216 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef688:	e59d2004 	ldr	r2, [sp, #4]
  5ef68c:	e3a03000 	mov	r3, #0	; 0x0
  5ef690:	e1a01000 	mov	r1, r0
  5ef694:	e1a00004 	mov	r0, r4
  5ef698:	ebf67f60 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef69c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ef6a0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
