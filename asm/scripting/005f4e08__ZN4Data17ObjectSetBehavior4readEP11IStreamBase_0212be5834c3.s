/* _ZN4Data17ObjectSetBehavior4readEP11IStreamBase
 * Data::ObjectSetBehavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17327
 * Address: 0x005f4e08  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetBehavior
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17327
 * Status: analysis listing
 */

005f4e08 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase>:
  5f4e08:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f4e0c:	e2807004 	add	r7, r0, #4	; 0x4
  5f4e10:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f4e14:	e1a04001 	mov	r4, r1
  5f4e18:	e591c000 	ldr	ip, [r1]
  5f4e1c:	e1a05000 	mov	r5, r0
  5f4e20:	e3a02004 	mov	r2, #4	; 0x4
  5f4e24:	e3a03000 	mov	r3, #0	; 0x0
  5f4e28:	e1a00001 	mov	r0, r1
  5f4e2c:	e1a01007 	mov	r1, r7
  5f4e30:	e1a0e00f 	mov	lr, pc
  5f4e34:	e59cf014 	ldr	pc, [ip, #20]
  5f4e38:	e2856008 	add	r6, r5, #8	; 0x8
  5f4e3c:	e1a00007 	mov	r0, r7
  5f4e40:	e28d7004 	add	r7, sp, #4	; 0x4
  5f4e44:	ebfd4c5f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4e48:	e594c000 	ldr	ip, [r4]
  5f4e4c:	e3a02004 	mov	r2, #4	; 0x4
  5f4e50:	e3a03000 	mov	r3, #0	; 0x0
  5f4e54:	e1a00004 	mov	r0, r4
  5f4e58:	e1a01006 	mov	r1, r6
  5f4e5c:	e1a0e00f 	mov	lr, pc
  5f4e60:	e59cf014 	ldr	pc, [ip, #20]
  5f4e64:	e1a00006 	mov	r0, r6
  5f4e68:	ebfd4c56 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4e6c:	e3a02004 	mov	r2, #4	; 0x4
  5f4e70:	e3a03000 	mov	r3, #0	; 0x0
  5f4e74:	e594c000 	ldr	ip, [r4]
  5f4e78:	e1a00004 	mov	r0, r4
  5f4e7c:	e1a01007 	mov	r1, r7
  5f4e80:	e1a0e00f 	mov	lr, pc
  5f4e84:	e59cf014 	ldr	pc, [ip, #20]
  5f4e88:	e285500c 	add	r5, r5, #12	; 0xc
  5f4e8c:	e1a00007 	mov	r0, r7
  5f4e90:	eb0084c2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4e94:	e59d1004 	ldr	r1, [sp, #4]
  5f4e98:	e1a00005 	mov	r0, r5
  5f4e9c:	ebfd4ea1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4ea0:	e1a00005 	mov	r0, r5
  5f4ea4:	eb008c0e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4ea8:	e59d2004 	ldr	r2, [sp, #4]
  5f4eac:	e3a03000 	mov	r3, #0	; 0x0
  5f4eb0:	e1a01000 	mov	r1, r0
  5f4eb4:	e1a00004 	mov	r0, r4
  5f4eb8:	ebf66958 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4ebc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f4ec0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
