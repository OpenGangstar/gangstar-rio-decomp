/* _ZN4Data23ObjectSetIndestructible4readEP11IStreamBase
 * Data::ObjectSetIndestructible::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20123
 * Address: 0x005f4fb8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetIndestructible
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20123
 * Status: analysis listing
 */

005f4fb8 <_ZN4Data23ObjectSetIndestructible4readEP11IStreamBase>:
  5f4fb8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f4fbc:	e2807004 	add	r7, r0, #4	; 0x4
  5f4fc0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f4fc4:	e1a04001 	mov	r4, r1
  5f4fc8:	e591c000 	ldr	ip, [r1]
  5f4fcc:	e1a05000 	mov	r5, r0
  5f4fd0:	e3a02004 	mov	r2, #4	; 0x4
  5f4fd4:	e3a03000 	mov	r3, #0	; 0x0
  5f4fd8:	e1a00001 	mov	r0, r1
  5f4fdc:	e1a01007 	mov	r1, r7
  5f4fe0:	e1a0e00f 	mov	lr, pc
  5f4fe4:	e59cf014 	ldr	pc, [ip, #20]
  5f4fe8:	e1a00007 	mov	r0, r7
  5f4fec:	ebfd4bf5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4ff0:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4ff4:	e594c000 	ldr	ip, [r4]
  5f4ff8:	e3a02001 	mov	r2, #1	; 0x1
  5f4ffc:	e3a03000 	mov	r3, #0	; 0x0
  5f5000:	e1a00004 	mov	r0, r4
  5f5004:	e2851008 	add	r1, r5, #8	; 0x8
  5f5008:	e285500c 	add	r5, r5, #12	; 0xc
  5f500c:	e1a0e00f 	mov	lr, pc
  5f5010:	e59cf014 	ldr	pc, [ip, #20]
  5f5014:	e3a02004 	mov	r2, #4	; 0x4
  5f5018:	e3a03000 	mov	r3, #0	; 0x0
  5f501c:	e594c000 	ldr	ip, [r4]
  5f5020:	e1a00004 	mov	r0, r4
  5f5024:	e1a01006 	mov	r1, r6
  5f5028:	e1a0e00f 	mov	lr, pc
  5f502c:	e59cf014 	ldr	pc, [ip, #20]
  5f5030:	e1a00006 	mov	r0, r6
  5f5034:	eb008459 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5038:	e59d1004 	ldr	r1, [sp, #4]
  5f503c:	e1a00005 	mov	r0, r5
  5f5040:	ebfd4e38 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5044:	e1a00005 	mov	r0, r5
  5f5048:	eb008ba5 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f504c:	e59d2004 	ldr	r2, [sp, #4]
  5f5050:	e3a03000 	mov	r3, #0	; 0x0
  5f5054:	e1a01000 	mov	r1, r0
  5f5058:	e1a00004 	mov	r0, r4
  5f505c:	ebf668ef 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5060:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5064:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
