/* _ZN4Data17ObjectRemoveAlias4readEP11IStreamBase
 * Data::ObjectRemoveAlias::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6621
 * Address: 0x005f4d74  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectRemoveAlias
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6621
 * Status: analysis listing
 */

005f4d74 <_ZN4Data17ObjectRemoveAlias4readEP11IStreamBase>:
  5f4d74:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f4d78:	e2807004 	add	r7, r0, #4	; 0x4
  5f4d7c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f4d80:	e1a04001 	mov	r4, r1
  5f4d84:	e591c000 	ldr	ip, [r1]
  5f4d88:	e3a02004 	mov	r2, #4	; 0x4
  5f4d8c:	e3a03000 	mov	r3, #0	; 0x0
  5f4d90:	e1a06000 	mov	r6, r0
  5f4d94:	e1a00001 	mov	r0, r1
  5f4d98:	e1a01007 	mov	r1, r7
  5f4d9c:	e1a0e00f 	mov	lr, pc
  5f4da0:	e59cf014 	ldr	pc, [ip, #20]
  5f4da4:	e28d5004 	add	r5, sp, #4	; 0x4
  5f4da8:	e1a00007 	mov	r0, r7
  5f4dac:	e2866008 	add	r6, r6, #8	; 0x8
  5f4db0:	ebfd4c84 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4db4:	e3a02004 	mov	r2, #4	; 0x4
  5f4db8:	e3a03000 	mov	r3, #0	; 0x0
  5f4dbc:	e594c000 	ldr	ip, [r4]
  5f4dc0:	e1a00004 	mov	r0, r4
  5f4dc4:	e1a01005 	mov	r1, r5
  5f4dc8:	e1a0e00f 	mov	lr, pc
  5f4dcc:	e59cf014 	ldr	pc, [ip, #20]
  5f4dd0:	e1a00005 	mov	r0, r5
  5f4dd4:	eb0084f1 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4dd8:	e59d1004 	ldr	r1, [sp, #4]
  5f4ddc:	e1a00006 	mov	r0, r6
  5f4de0:	ebfd4ed0 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4de4:	e1a00006 	mov	r0, r6
  5f4de8:	eb008c3d 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4dec:	e59d2004 	ldr	r2, [sp, #4]
  5f4df0:	e3a03000 	mov	r3, #0	; 0x0
  5f4df4:	e1a01000 	mov	r1, r0
  5f4df8:	e1a00004 	mov	r0, r4
  5f4dfc:	ebf66987 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4e00:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f4e04:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
