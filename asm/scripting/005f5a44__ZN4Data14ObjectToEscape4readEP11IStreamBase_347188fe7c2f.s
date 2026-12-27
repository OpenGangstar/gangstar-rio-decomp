/* _ZN4Data14ObjectToEscape4readEP11IStreamBase
 * Data::ObjectToEscape::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11141
 * Address: 0x005f5a44  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectToEscape
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11141
 * Status: analysis listing
 */

005f5a44 <_ZN4Data14ObjectToEscape4readEP11IStreamBase>:
  5f5a44:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f5a48:	e2807004 	add	r7, r0, #4	; 0x4
  5f5a4c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5a50:	e1a04001 	mov	r4, r1
  5f5a54:	e1a05000 	mov	r5, r0
  5f5a58:	e591c000 	ldr	ip, [r1]
  5f5a5c:	e3a02004 	mov	r2, #4	; 0x4
  5f5a60:	e3a03000 	mov	r3, #0	; 0x0
  5f5a64:	e1a00001 	mov	r0, r1
  5f5a68:	e1a01007 	mov	r1, r7
  5f5a6c:	e1a0e00f 	mov	lr, pc
  5f5a70:	e59cf014 	ldr	pc, [ip, #20]
  5f5a74:	e1a00007 	mov	r0, r7
  5f5a78:	ebfd4952 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5a7c:	e285600c 	add	r6, r5, #12	; 0xc
  5f5a80:	e594c000 	ldr	ip, [r4]
  5f5a84:	e3a02001 	mov	r2, #1	; 0x1
  5f5a88:	e3a03000 	mov	r3, #0	; 0x0
  5f5a8c:	e1a00004 	mov	r0, r4
  5f5a90:	e2851008 	add	r1, r5, #8	; 0x8
  5f5a94:	e28d7004 	add	r7, sp, #4	; 0x4
  5f5a98:	e1a0e00f 	mov	lr, pc
  5f5a9c:	e59cf014 	ldr	pc, [ip, #20]
  5f5aa0:	e594c000 	ldr	ip, [r4]
  5f5aa4:	e3a02004 	mov	r2, #4	; 0x4
  5f5aa8:	e3a03000 	mov	r3, #0	; 0x0
  5f5aac:	e1a00004 	mov	r0, r4
  5f5ab0:	e1a01006 	mov	r1, r6
  5f5ab4:	e1a0e00f 	mov	lr, pc
  5f5ab8:	e59cf014 	ldr	pc, [ip, #20]
  5f5abc:	e1a00006 	mov	r0, r6
  5f5ac0:	ebfd4940 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5ac4:	e3a02004 	mov	r2, #4	; 0x4
  5f5ac8:	e3a03000 	mov	r3, #0	; 0x0
  5f5acc:	e594c000 	ldr	ip, [r4]
  5f5ad0:	e1a00004 	mov	r0, r4
  5f5ad4:	e1a01007 	mov	r1, r7
  5f5ad8:	e1a0e00f 	mov	lr, pc
  5f5adc:	e59cf014 	ldr	pc, [ip, #20]
  5f5ae0:	e2855010 	add	r5, r5, #16	; 0x10
  5f5ae4:	e1a00007 	mov	r0, r7
  5f5ae8:	eb0081ac 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5aec:	e59d1004 	ldr	r1, [sp, #4]
  5f5af0:	e1a00005 	mov	r0, r5
  5f5af4:	ebfd4b8b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5af8:	e1a00005 	mov	r0, r5
  5f5afc:	eb0088f8 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5b00:	e59d2004 	ldr	r2, [sp, #4]
  5f5b04:	e3a03000 	mov	r3, #0	; 0x0
  5f5b08:	e1a01000 	mov	r1, r0
  5f5b0c:	e1a00004 	mov	r0, r4
  5f5b10:	ebf66642 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5b14:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5b18:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
