/* _ZN4Data13ObjectDisable4readEP11IStreamBase
 * Data::ObjectDisable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32705
 * Address: 0x005f3b84  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectDisable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32705
 * Status: analysis listing
 */

005f3b84 <_ZN4Data13ObjectDisable4readEP11IStreamBase>:
  5f3b84:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f3b88:	e2807004 	add	r7, r0, #4	; 0x4
  5f3b8c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f3b90:	e1a04001 	mov	r4, r1
  5f3b94:	e591c000 	ldr	ip, [r1]
  5f3b98:	e3a02004 	mov	r2, #4	; 0x4
  5f3b9c:	e3a03000 	mov	r3, #0	; 0x0
  5f3ba0:	e1a06000 	mov	r6, r0
  5f3ba4:	e1a00001 	mov	r0, r1
  5f3ba8:	e1a01007 	mov	r1, r7
  5f3bac:	e1a0e00f 	mov	lr, pc
  5f3bb0:	e59cf014 	ldr	pc, [ip, #20]
  5f3bb4:	e28d5004 	add	r5, sp, #4	; 0x4
  5f3bb8:	e1a00007 	mov	r0, r7
  5f3bbc:	e2866008 	add	r6, r6, #8	; 0x8
  5f3bc0:	ebfd5100 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3bc4:	e3a02004 	mov	r2, #4	; 0x4
  5f3bc8:	e3a03000 	mov	r3, #0	; 0x0
  5f3bcc:	e594c000 	ldr	ip, [r4]
  5f3bd0:	e1a00004 	mov	r0, r4
  5f3bd4:	e1a01005 	mov	r1, r5
  5f3bd8:	e1a0e00f 	mov	lr, pc
  5f3bdc:	e59cf014 	ldr	pc, [ip, #20]
  5f3be0:	e1a00005 	mov	r0, r5
  5f3be4:	eb00896d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3be8:	e59d1004 	ldr	r1, [sp, #4]
  5f3bec:	e1a00006 	mov	r0, r6
  5f3bf0:	ebfd534c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3bf4:	e1a00006 	mov	r0, r6
  5f3bf8:	eb0090b9 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3bfc:	e59d2004 	ldr	r2, [sp, #4]
  5f3c00:	e3a03000 	mov	r3, #0	; 0x0
  5f3c04:	e1a01000 	mov	r1, r0
  5f3c08:	e1a00004 	mov	r0, r4
  5f3c0c:	ebf66e03 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3c10:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f3c14:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
