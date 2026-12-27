/* _ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase
 * Data::ActorEquipMeleeWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16720
 * Address: 0x005edf68  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorEquipMeleeWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16720
 * Status: analysis listing
 */

005edf68 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase>:
  5edf68:	e92d4070 	push	{r4, r5, r6, lr}
  5edf6c:	e1a04001 	mov	r4, r1
  5edf70:	e24dd008 	sub	sp, sp, #8	; 0x8
  5edf74:	e2801004 	add	r1, r0, #4	; 0x4
  5edf78:	e3a03000 	mov	r3, #0	; 0x0
  5edf7c:	e1a05000 	mov	r5, r0
  5edf80:	e594c000 	ldr	ip, [r4]
  5edf84:	e1a00004 	mov	r0, r4
  5edf88:	e3a02004 	mov	r2, #4	; 0x4
  5edf8c:	e1a0e00f 	mov	lr, pc
  5edf90:	e59cf014 	ldr	pc, [ip, #20]
  5edf94:	e3a03001 	mov	r3, #1	; 0x1
  5edf98:	e3530000 	cmp	r3, #0	; 0x0
  5edf9c:	e58d3000 	str	r3, [sp]
  5edfa0:	1a00000f 	bne	5edfe4 <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x7c>
  5edfa4:	e2853005 	add	r3, r5, #5	; 0x5
  5edfa8:	e2852006 	add	r2, r5, #6	; 0x6
  5edfac:	e5d20001 	ldrb	r0, [r2, #1]
  5edfb0:	e1530002 	cmp	r3, r2
  5edfb4:	e5531001 	ldrb	r1, [r3, #-1]
  5edfb8:	e0201001 	eor	r1, r0, r1
  5edfbc:	e5431001 	strb	r1, [r3, #-1]
  5edfc0:	e5d20001 	ldrb	r0, [r2, #1]
  5edfc4:	e0211000 	eor	r1, r1, r0
  5edfc8:	e5c21001 	strb	r1, [r2, #1]
  5edfcc:	e5530001 	ldrb	r0, [r3, #-1]
  5edfd0:	e2422001 	sub	r2, r2, #1	; 0x1
  5edfd4:	e0211000 	eor	r1, r1, r0
  5edfd8:	e5431001 	strb	r1, [r3, #-1]
  5edfdc:	e2833001 	add	r3, r3, #1	; 0x1
  5edfe0:	3afffff1 	bcc	5edfac <_ZN4Data21ActorEquipMeleeWeapon4readEP11IStreamBase+0x44>
  5edfe4:	e28d6004 	add	r6, sp, #4	; 0x4
  5edfe8:	e3a02004 	mov	r2, #4	; 0x4
  5edfec:	e3a03000 	mov	r3, #0	; 0x0
  5edff0:	e594c000 	ldr	ip, [r4]
  5edff4:	e1a00004 	mov	r0, r4
  5edff8:	e1a01006 	mov	r1, r6
  5edffc:	e1a0e00f 	mov	lr, pc
  5ee000:	e59cf014 	ldr	pc, [ip, #20]
  5ee004:	e2855008 	add	r5, r5, #8	; 0x8
  5ee008:	e1a00006 	mov	r0, r6
  5ee00c:	eb00a063 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee010:	e59d1004 	ldr	r1, [sp, #4]
  5ee014:	e1a00005 	mov	r0, r5
  5ee018:	ebfd6a42 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee01c:	e1a00005 	mov	r0, r5
  5ee020:	eb00a7af 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee024:	e59d2004 	ldr	r2, [sp, #4]
  5ee028:	e3a03000 	mov	r3, #0	; 0x0
  5ee02c:	e1a01000 	mov	r1, r0
  5ee030:	e1a00004 	mov	r0, r4
  5ee034:	ebf684f9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee038:	e28dd008 	add	sp, sp, #8	; 0x8
  5ee03c:	e8bd8070 	pop	{r4, r5, r6, pc}
