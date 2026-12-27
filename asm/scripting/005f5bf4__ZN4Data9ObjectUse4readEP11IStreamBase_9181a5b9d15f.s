/* _ZN4Data9ObjectUse4readEP11IStreamBase
 * Data::ObjectUse::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14524
 * Address: 0x005f5bf4  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectUse
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14524
 * Status: analysis listing
 */

005f5bf4 <_ZN4Data9ObjectUse4readEP11IStreamBase>:
  5f5bf4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f5bf8:	e2807004 	add	r7, r0, #4	; 0x4
  5f5bfc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5c00:	e1a04001 	mov	r4, r1
  5f5c04:	e591c000 	ldr	ip, [r1]
  5f5c08:	e3a02004 	mov	r2, #4	; 0x4
  5f5c0c:	e3a03000 	mov	r3, #0	; 0x0
  5f5c10:	e1a06000 	mov	r6, r0
  5f5c14:	e1a00001 	mov	r0, r1
  5f5c18:	e1a01007 	mov	r1, r7
  5f5c1c:	e1a0e00f 	mov	lr, pc
  5f5c20:	e59cf014 	ldr	pc, [ip, #20]
  5f5c24:	e28d5004 	add	r5, sp, #4	; 0x4
  5f5c28:	e1a00007 	mov	r0, r7
  5f5c2c:	e2866008 	add	r6, r6, #8	; 0x8
  5f5c30:	ebfd48e4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5c34:	e3a02004 	mov	r2, #4	; 0x4
  5f5c38:	e3a03000 	mov	r3, #0	; 0x0
  5f5c3c:	e594c000 	ldr	ip, [r4]
  5f5c40:	e1a00004 	mov	r0, r4
  5f5c44:	e1a01005 	mov	r1, r5
  5f5c48:	e1a0e00f 	mov	lr, pc
  5f5c4c:	e59cf014 	ldr	pc, [ip, #20]
  5f5c50:	e1a00005 	mov	r0, r5
  5f5c54:	eb008151 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5c58:	e59d1004 	ldr	r1, [sp, #4]
  5f5c5c:	e1a00006 	mov	r0, r6
  5f5c60:	ebfd4b30 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5c64:	e1a00006 	mov	r0, r6
  5f5c68:	eb00889d 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5c6c:	e59d2004 	ldr	r2, [sp, #4]
  5f5c70:	e3a03000 	mov	r3, #0	; 0x0
  5f5c74:	e1a01000 	mov	r1, r0
  5f5c78:	e1a00004 	mov	r0, r4
  5f5c7c:	ebf665e7 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5c80:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5c84:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
