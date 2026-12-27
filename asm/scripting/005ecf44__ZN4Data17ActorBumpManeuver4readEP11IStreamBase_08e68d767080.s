/* _ZN4Data17ActorBumpManeuver4readEP11IStreamBase
 * Data::ActorBumpManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6084
 * Address: 0x005ecf44  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorBumpManeuver
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6084
 * Status: analysis listing
 */

005ecf44 <_ZN4Data17ActorBumpManeuver4readEP11IStreamBase>:
  5ecf44:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ecf48:	e2807004 	add	r7, r0, #4	; 0x4
  5ecf4c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ecf50:	e1a04001 	mov	r4, r1
  5ecf54:	e591c000 	ldr	ip, [r1]
  5ecf58:	e3a02004 	mov	r2, #4	; 0x4
  5ecf5c:	e3a03000 	mov	r3, #0	; 0x0
  5ecf60:	e1a06000 	mov	r6, r0
  5ecf64:	e1a00001 	mov	r0, r1
  5ecf68:	e1a01007 	mov	r1, r7
  5ecf6c:	e1a0e00f 	mov	lr, pc
  5ecf70:	e59cf014 	ldr	pc, [ip, #20]
  5ecf74:	e28d5004 	add	r5, sp, #4	; 0x4
  5ecf78:	e1a00007 	mov	r0, r7
  5ecf7c:	e2866008 	add	r6, r6, #8	; 0x8
  5ecf80:	ebfd6c10 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ecf84:	e3a02004 	mov	r2, #4	; 0x4
  5ecf88:	e3a03000 	mov	r3, #0	; 0x0
  5ecf8c:	e594c000 	ldr	ip, [r4]
  5ecf90:	e1a00004 	mov	r0, r4
  5ecf94:	e1a01005 	mov	r1, r5
  5ecf98:	e1a0e00f 	mov	lr, pc
  5ecf9c:	e59cf014 	ldr	pc, [ip, #20]
  5ecfa0:	e1a00005 	mov	r0, r5
  5ecfa4:	eb00a47d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecfa8:	e59d1004 	ldr	r1, [sp, #4]
  5ecfac:	e1a00006 	mov	r0, r6
  5ecfb0:	ebfd6e5c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ecfb4:	e1a00006 	mov	r0, r6
  5ecfb8:	eb00abc9 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecfbc:	e59d2004 	ldr	r2, [sp, #4]
  5ecfc0:	e3a03000 	mov	r3, #0	; 0x0
  5ecfc4:	e1a01000 	mov	r1, r0
  5ecfc8:	e1a00004 	mov	r0, r4
  5ecfcc:	ebf68913 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecfd0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ecfd4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
