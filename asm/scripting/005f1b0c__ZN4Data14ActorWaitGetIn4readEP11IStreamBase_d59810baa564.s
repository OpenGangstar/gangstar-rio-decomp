/* _ZN4Data14ActorWaitGetIn4readEP11IStreamBase
 * Data::ActorWaitGetIn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8604
 * Address: 0x005f1b0c  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWaitGetIn
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8604
 * Status: analysis listing
 */

005f1b0c <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase>:
  5f1b0c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f1b10:	e2806004 	add	r6, r0, #4	; 0x4
  5f1b14:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f1b18:	e1a04001 	mov	r4, r1
  5f1b1c:	e591c000 	ldr	ip, [r1]
  5f1b20:	e1a05000 	mov	r5, r0
  5f1b24:	e3a02004 	mov	r2, #4	; 0x4
  5f1b28:	e3a03000 	mov	r3, #0	; 0x0
  5f1b2c:	e1a00001 	mov	r0, r1
  5f1b30:	e1a01006 	mov	r1, r6
  5f1b34:	e1a0e00f 	mov	lr, pc
  5f1b38:	e59cf014 	ldr	pc, [ip, #20]
  5f1b3c:	e28d7004 	add	r7, sp, #4	; 0x4
  5f1b40:	e1a00006 	mov	r0, r6
  5f1b44:	e2856008 	add	r6, r5, #8	; 0x8
  5f1b48:	ebfd591e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1b4c:	e594c000 	ldr	ip, [r4]
  5f1b50:	e3a02004 	mov	r2, #4	; 0x4
  5f1b54:	e3a03000 	mov	r3, #0	; 0x0
  5f1b58:	e1a00004 	mov	r0, r4
  5f1b5c:	e1a01007 	mov	r1, r7
  5f1b60:	e1a0e00f 	mov	lr, pc
  5f1b64:	e59cf014 	ldr	pc, [ip, #20]
  5f1b68:	e1a00007 	mov	r0, r7
  5f1b6c:	eb00918b 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1b70:	e59d1004 	ldr	r1, [sp, #4]
  5f1b74:	e1a00006 	mov	r0, r6
  5f1b78:	e3a07000 	mov	r7, #0	; 0x0
  5f1b7c:	ebfd5b69 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1b80:	e1a00006 	mov	r0, r6
  5f1b84:	eb0098d6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1b88:	e59d2004 	ldr	r2, [sp, #4]
  5f1b8c:	e1a03007 	mov	r3, r7
  5f1b90:	e285500c 	add	r5, r5, #12	; 0xc
  5f1b94:	e1a0600d 	mov	r6, sp
  5f1b98:	e1a01000 	mov	r1, r0
  5f1b9c:	e1a00004 	mov	r0, r4
  5f1ba0:	ebf6761e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1ba4:	e3a02004 	mov	r2, #4	; 0x4
  5f1ba8:	e3a03000 	mov	r3, #0	; 0x0
  5f1bac:	e594c000 	ldr	ip, [r4]
  5f1bb0:	e1a00004 	mov	r0, r4
  5f1bb4:	e1a0100d 	mov	r1, sp
  5f1bb8:	e1a0e00f 	mov	lr, pc
  5f1bbc:	e59cf014 	ldr	pc, [ip, #20]
  5f1bc0:	e1a0000d 	mov	r0, sp
  5f1bc4:	eb009175 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1bc8:	e59d1000 	ldr	r1, [sp]
  5f1bcc:	e1a00005 	mov	r0, r5
  5f1bd0:	ebfd5b54 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1bd4:	e1a00005 	mov	r0, r5
  5f1bd8:	eb0098c1 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1bdc:	e1a03007 	mov	r3, r7
  5f1be0:	e59d2000 	ldr	r2, [sp]
  5f1be4:	e1a01000 	mov	r1, r0
  5f1be8:	e1a00004 	mov	r0, r4
  5f1bec:	ebf6760b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1bf0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f1bf4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
