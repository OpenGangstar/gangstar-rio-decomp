/* _ZN4Data14ActorAimTarget4readEP11IStreamBase
 * Data::ActorAimTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19962
 * Address: 0x005ecae0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorAimTarget
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19962
 * Status: analysis listing
 */

005ecae0 <_ZN4Data14ActorAimTarget4readEP11IStreamBase>:
  5ecae0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ecae4:	e2807004 	add	r7, r0, #4	; 0x4
  5ecae8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ecaec:	e1a04001 	mov	r4, r1
  5ecaf0:	e591c000 	ldr	ip, [r1]
  5ecaf4:	e3a02004 	mov	r2, #4	; 0x4
  5ecaf8:	e3a03000 	mov	r3, #0	; 0x0
  5ecafc:	e1a06000 	mov	r6, r0
  5ecb00:	e1a00001 	mov	r0, r1
  5ecb04:	e1a01007 	mov	r1, r7
  5ecb08:	e1a0e00f 	mov	lr, pc
  5ecb0c:	e59cf014 	ldr	pc, [ip, #20]
  5ecb10:	e28d5004 	add	r5, sp, #4	; 0x4
  5ecb14:	e1a00007 	mov	r0, r7
  5ecb18:	e2866008 	add	r6, r6, #8	; 0x8
  5ecb1c:	ebfd6d29 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ecb20:	e3a02004 	mov	r2, #4	; 0x4
  5ecb24:	e3a03000 	mov	r3, #0	; 0x0
  5ecb28:	e594c000 	ldr	ip, [r4]
  5ecb2c:	e1a00004 	mov	r0, r4
  5ecb30:	e1a01005 	mov	r1, r5
  5ecb34:	e1a0e00f 	mov	lr, pc
  5ecb38:	e59cf014 	ldr	pc, [ip, #20]
  5ecb3c:	e1a00005 	mov	r0, r5
  5ecb40:	eb00a596 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecb44:	e59d1004 	ldr	r1, [sp, #4]
  5ecb48:	e1a00006 	mov	r0, r6
  5ecb4c:	ebfd6f75 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ecb50:	e1a00006 	mov	r0, r6
  5ecb54:	eb00ace2 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecb58:	e59d2004 	ldr	r2, [sp, #4]
  5ecb5c:	e3a03000 	mov	r3, #0	; 0x0
  5ecb60:	e1a01000 	mov	r1, r0
  5ecb64:	e1a00004 	mov	r0, r4
  5ecb68:	ebf68a2c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecb6c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ecb70:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
