/* _ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase
 * Data::ActorWaitCurrentAnimAndSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30545
 * Address: 0x005f1a0c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWaitCurrentAnimAndSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30545
 * Status: analysis listing
 */

005f1a0c <_ZN4Data26ActorWaitCurrentAnimAndSet4readEP11IStreamBase>:
  5f1a0c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f1a10:	e2807004 	add	r7, r0, #4	; 0x4
  5f1a14:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f1a18:	e1a04001 	mov	r4, r1
  5f1a1c:	e1a05000 	mov	r5, r0
  5f1a20:	e591c000 	ldr	ip, [r1]
  5f1a24:	e3a02004 	mov	r2, #4	; 0x4
  5f1a28:	e3a03000 	mov	r3, #0	; 0x0
  5f1a2c:	e1a00001 	mov	r0, r1
  5f1a30:	e1a01007 	mov	r1, r7
  5f1a34:	e1a0e00f 	mov	lr, pc
  5f1a38:	e59cf014 	ldr	pc, [ip, #20]
  5f1a3c:	e2856008 	add	r6, r5, #8	; 0x8
  5f1a40:	e1a00007 	mov	r0, r7
  5f1a44:	e28d7004 	add	r7, sp, #4	; 0x4
  5f1a48:	ebfd595e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1a4c:	e594c000 	ldr	ip, [r4]
  5f1a50:	e3a02004 	mov	r2, #4	; 0x4
  5f1a54:	e3a03000 	mov	r3, #0	; 0x0
  5f1a58:	e1a00004 	mov	r0, r4
  5f1a5c:	e1a01006 	mov	r1, r6
  5f1a60:	e1a0e00f 	mov	lr, pc
  5f1a64:	e59cf014 	ldr	pc, [ip, #20]
  5f1a68:	e1a00006 	mov	r0, r6
  5f1a6c:	ebfd5955 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1a70:	e594c000 	ldr	ip, [r4]
  5f1a74:	e3a02001 	mov	r2, #1	; 0x1
  5f1a78:	e3a03000 	mov	r3, #0	; 0x0
  5f1a7c:	e1a00004 	mov	r0, r4
  5f1a80:	e285100c 	add	r1, r5, #12	; 0xc
  5f1a84:	e1a0e00f 	mov	lr, pc
  5f1a88:	e59cf014 	ldr	pc, [ip, #20]
  5f1a8c:	e594c000 	ldr	ip, [r4]
  5f1a90:	e3a02004 	mov	r2, #4	; 0x4
  5f1a94:	e3a03000 	mov	r3, #0	; 0x0
  5f1a98:	e1a00004 	mov	r0, r4
  5f1a9c:	e1a01007 	mov	r1, r7
  5f1aa0:	e1a0e00f 	mov	lr, pc
  5f1aa4:	e59cf014 	ldr	pc, [ip, #20]
  5f1aa8:	e2856010 	add	r6, r5, #16	; 0x10
  5f1aac:	e1a00007 	mov	r0, r7
  5f1ab0:	e2855014 	add	r5, r5, #20	; 0x14
  5f1ab4:	eb0091b9 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1ab8:	e59d1004 	ldr	r1, [sp, #4]
  5f1abc:	e1a00006 	mov	r0, r6
  5f1ac0:	ebfd5b98 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1ac4:	e1a00006 	mov	r0, r6
  5f1ac8:	eb009905 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1acc:	e59d2004 	ldr	r2, [sp, #4]
  5f1ad0:	e3a03000 	mov	r3, #0	; 0x0
  5f1ad4:	e1a01000 	mov	r1, r0
  5f1ad8:	e1a00004 	mov	r0, r4
  5f1adc:	ebf6764f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1ae0:	e1a00004 	mov	r0, r4
  5f1ae4:	e594c000 	ldr	ip, [r4]
  5f1ae8:	e1a01005 	mov	r1, r5
  5f1aec:	e3a02004 	mov	r2, #4	; 0x4
  5f1af0:	e3a03000 	mov	r3, #0	; 0x0
  5f1af4:	e1a0e00f 	mov	lr, pc
  5f1af8:	e59cf014 	ldr	pc, [ip, #20]
  5f1afc:	e1a00005 	mov	r0, r5
  5f1b00:	ebfd5930 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1b04:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f1b08:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
