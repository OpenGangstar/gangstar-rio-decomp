/* _ZN4Data15ObjectToProtect4readEP11IStreamBase
 * Data::ObjectToProtect::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13904
 * Address: 0x005f5b1c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectToProtect
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13904
 * Status: analysis listing
 */

005f5b1c <_ZN4Data15ObjectToProtect4readEP11IStreamBase>:
  5f5b1c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f5b20:	e2807004 	add	r7, r0, #4	; 0x4
  5f5b24:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5b28:	e1a04001 	mov	r4, r1
  5f5b2c:	e1a05000 	mov	r5, r0
  5f5b30:	e591c000 	ldr	ip, [r1]
  5f5b34:	e3a02004 	mov	r2, #4	; 0x4
  5f5b38:	e3a03000 	mov	r3, #0	; 0x0
  5f5b3c:	e1a00001 	mov	r0, r1
  5f5b40:	e1a01007 	mov	r1, r7
  5f5b44:	e1a0e00f 	mov	lr, pc
  5f5b48:	e59cf014 	ldr	pc, [ip, #20]
  5f5b4c:	e2856008 	add	r6, r5, #8	; 0x8
  5f5b50:	e1a00007 	mov	r0, r7
  5f5b54:	e28d7004 	add	r7, sp, #4	; 0x4
  5f5b58:	ebfd491a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5b5c:	e594c000 	ldr	ip, [r4]
  5f5b60:	e3a02004 	mov	r2, #4	; 0x4
  5f5b64:	e3a03000 	mov	r3, #0	; 0x0
  5f5b68:	e1a00004 	mov	r0, r4
  5f5b6c:	e1a01006 	mov	r1, r6
  5f5b70:	e1a0e00f 	mov	lr, pc
  5f5b74:	e59cf014 	ldr	pc, [ip, #20]
  5f5b78:	e1a00006 	mov	r0, r6
  5f5b7c:	ebfd4911 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5b80:	e594c000 	ldr	ip, [r4]
  5f5b84:	e3a02001 	mov	r2, #1	; 0x1
  5f5b88:	e3a03000 	mov	r3, #0	; 0x0
  5f5b8c:	e1a00004 	mov	r0, r4
  5f5b90:	e285100c 	add	r1, r5, #12	; 0xc
  5f5b94:	e1a0e00f 	mov	lr, pc
  5f5b98:	e59cf014 	ldr	pc, [ip, #20]
  5f5b9c:	e3a02004 	mov	r2, #4	; 0x4
  5f5ba0:	e3a03000 	mov	r3, #0	; 0x0
  5f5ba4:	e594c000 	ldr	ip, [r4]
  5f5ba8:	e1a00004 	mov	r0, r4
  5f5bac:	e1a01007 	mov	r1, r7
  5f5bb0:	e1a0e00f 	mov	lr, pc
  5f5bb4:	e59cf014 	ldr	pc, [ip, #20]
  5f5bb8:	e2855010 	add	r5, r5, #16	; 0x10
  5f5bbc:	e1a00007 	mov	r0, r7
  5f5bc0:	eb008176 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5bc4:	e59d1004 	ldr	r1, [sp, #4]
  5f5bc8:	e1a00005 	mov	r0, r5
  5f5bcc:	ebfd4b55 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5bd0:	e1a00005 	mov	r0, r5
  5f5bd4:	eb0088c2 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5bd8:	e59d2004 	ldr	r2, [sp, #4]
  5f5bdc:	e3a03000 	mov	r3, #0	; 0x0
  5f5be0:	e1a01000 	mov	r1, r0
  5f5be4:	e1a00004 	mov	r0, r4
  5f5be8:	ebf6660c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5bec:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5bf0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
