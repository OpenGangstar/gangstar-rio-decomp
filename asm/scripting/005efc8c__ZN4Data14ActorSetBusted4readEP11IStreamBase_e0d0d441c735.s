/* _ZN4Data14ActorSetBusted4readEP11IStreamBase
 * Data::ActorSetBusted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17438
 * Address: 0x005efc8c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetBusted
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17438
 * Status: analysis listing
 */

005efc8c <_ZN4Data14ActorSetBusted4readEP11IStreamBase>:
  5efc8c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5efc90:	e2807004 	add	r7, r0, #4	; 0x4
  5efc94:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5efc98:	e1a04001 	mov	r4, r1
  5efc9c:	e591c000 	ldr	ip, [r1]
  5efca0:	e1a05000 	mov	r5, r0
  5efca4:	e3a02004 	mov	r2, #4	; 0x4
  5efca8:	e3a03000 	mov	r3, #0	; 0x0
  5efcac:	e1a00001 	mov	r0, r1
  5efcb0:	e1a01007 	mov	r1, r7
  5efcb4:	e1a0e00f 	mov	lr, pc
  5efcb8:	e59cf014 	ldr	pc, [ip, #20]
  5efcbc:	e1a00007 	mov	r0, r7
  5efcc0:	ebfd60c0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efcc4:	e28d6004 	add	r6, sp, #4	; 0x4
  5efcc8:	e594c000 	ldr	ip, [r4]
  5efccc:	e3a02001 	mov	r2, #1	; 0x1
  5efcd0:	e3a03000 	mov	r3, #0	; 0x0
  5efcd4:	e1a00004 	mov	r0, r4
  5efcd8:	e2851008 	add	r1, r5, #8	; 0x8
  5efcdc:	e285500c 	add	r5, r5, #12	; 0xc
  5efce0:	e1a0e00f 	mov	lr, pc
  5efce4:	e59cf014 	ldr	pc, [ip, #20]
  5efce8:	e3a02004 	mov	r2, #4	; 0x4
  5efcec:	e3a03000 	mov	r3, #0	; 0x0
  5efcf0:	e594c000 	ldr	ip, [r4]
  5efcf4:	e1a00004 	mov	r0, r4
  5efcf8:	e1a01006 	mov	r1, r6
  5efcfc:	e1a0e00f 	mov	lr, pc
  5efd00:	e59cf014 	ldr	pc, [ip, #20]
  5efd04:	e1a00006 	mov	r0, r6
  5efd08:	eb009924 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5efd0c:	e59d1004 	ldr	r1, [sp, #4]
  5efd10:	e1a00005 	mov	r0, r5
  5efd14:	ebfd6303 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5efd18:	e1a00005 	mov	r0, r5
  5efd1c:	eb00a070 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5efd20:	e59d2004 	ldr	r2, [sp, #4]
  5efd24:	e3a03000 	mov	r3, #0	; 0x0
  5efd28:	e1a01000 	mov	r1, r0
  5efd2c:	e1a00004 	mov	r0, r4
  5efd30:	ebf67dba 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5efd34:	e28dd00c 	add	sp, sp, #12	; 0xc
  5efd38:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
