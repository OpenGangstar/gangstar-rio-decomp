/* _ZN4Data15ActorStartClimb4readEP11IStreamBase
 * Data::ActorStartClimb::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6044
 * Address: 0x005f0efc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStartClimb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6044
 * Status: analysis listing
 */

005f0efc <_ZN4Data15ActorStartClimb4readEP11IStreamBase>:
  5f0efc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f0f00:	e2807004 	add	r7, r0, #4	; 0x4
  5f0f04:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0f08:	e1a04001 	mov	r4, r1
  5f0f0c:	e591c000 	ldr	ip, [r1]
  5f0f10:	e3a02004 	mov	r2, #4	; 0x4
  5f0f14:	e3a03000 	mov	r3, #0	; 0x0
  5f0f18:	e1a06000 	mov	r6, r0
  5f0f1c:	e1a00001 	mov	r0, r1
  5f0f20:	e1a01007 	mov	r1, r7
  5f0f24:	e1a0e00f 	mov	lr, pc
  5f0f28:	e59cf014 	ldr	pc, [ip, #20]
  5f0f2c:	e28d5004 	add	r5, sp, #4	; 0x4
  5f0f30:	e1a00007 	mov	r0, r7
  5f0f34:	e2866008 	add	r6, r6, #8	; 0x8
  5f0f38:	ebfd5c22 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0f3c:	e3a02004 	mov	r2, #4	; 0x4
  5f0f40:	e3a03000 	mov	r3, #0	; 0x0
  5f0f44:	e594c000 	ldr	ip, [r4]
  5f0f48:	e1a00004 	mov	r0, r4
  5f0f4c:	e1a01005 	mov	r1, r5
  5f0f50:	e1a0e00f 	mov	lr, pc
  5f0f54:	e59cf014 	ldr	pc, [ip, #20]
  5f0f58:	e1a00005 	mov	r0, r5
  5f0f5c:	eb00948f 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0f60:	e59d1004 	ldr	r1, [sp, #4]
  5f0f64:	e1a00006 	mov	r0, r6
  5f0f68:	ebfd5e6e 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0f6c:	e1a00006 	mov	r0, r6
  5f0f70:	eb009bdb 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0f74:	e59d2004 	ldr	r2, [sp, #4]
  5f0f78:	e3a03000 	mov	r3, #0	; 0x0
  5f0f7c:	e1a01000 	mov	r1, r0
  5f0f80:	e1a00004 	mov	r0, r4
  5f0f84:	ebf67925 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0f88:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f0f8c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
