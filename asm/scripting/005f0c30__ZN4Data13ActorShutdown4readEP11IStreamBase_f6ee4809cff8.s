/* _ZN4Data13ActorShutdown4readEP11IStreamBase
 * Data::ActorShutdown::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5416
 * Address: 0x005f0c30  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorShutdown
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5416
 * Status: analysis listing
 */

005f0c30 <_ZN4Data13ActorShutdown4readEP11IStreamBase>:
  5f0c30:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f0c34:	e2807004 	add	r7, r0, #4	; 0x4
  5f0c38:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0c3c:	e1a04001 	mov	r4, r1
  5f0c40:	e591c000 	ldr	ip, [r1]
  5f0c44:	e3a02004 	mov	r2, #4	; 0x4
  5f0c48:	e3a03000 	mov	r3, #0	; 0x0
  5f0c4c:	e1a06000 	mov	r6, r0
  5f0c50:	e1a00001 	mov	r0, r1
  5f0c54:	e1a01007 	mov	r1, r7
  5f0c58:	e1a0e00f 	mov	lr, pc
  5f0c5c:	e59cf014 	ldr	pc, [ip, #20]
  5f0c60:	e28d5004 	add	r5, sp, #4	; 0x4
  5f0c64:	e1a00007 	mov	r0, r7
  5f0c68:	e2866008 	add	r6, r6, #8	; 0x8
  5f0c6c:	ebfd5cd5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0c70:	e3a02004 	mov	r2, #4	; 0x4
  5f0c74:	e3a03000 	mov	r3, #0	; 0x0
  5f0c78:	e594c000 	ldr	ip, [r4]
  5f0c7c:	e1a00004 	mov	r0, r4
  5f0c80:	e1a01005 	mov	r1, r5
  5f0c84:	e1a0e00f 	mov	lr, pc
  5f0c88:	e59cf014 	ldr	pc, [ip, #20]
  5f0c8c:	e1a00005 	mov	r0, r5
  5f0c90:	eb009542 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0c94:	e59d1004 	ldr	r1, [sp, #4]
  5f0c98:	e1a00006 	mov	r0, r6
  5f0c9c:	ebfd5f21 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0ca0:	e1a00006 	mov	r0, r6
  5f0ca4:	eb009c8e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0ca8:	e59d2004 	ldr	r2, [sp, #4]
  5f0cac:	e3a03000 	mov	r3, #0	; 0x0
  5f0cb0:	e1a01000 	mov	r1, r0
  5f0cb4:	e1a00004 	mov	r0, r4
  5f0cb8:	ebf679d8 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0cbc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f0cc0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
