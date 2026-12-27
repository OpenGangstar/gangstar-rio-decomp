/* _ZN4Data16ActorEquipWeapon4readEP11IStreamBase
 * Data::ActorEquipWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25374
 * Address: 0x005ee040  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorEquipWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25374
 * Status: analysis listing
 */

005ee040 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase>:
  5ee040:	e92d4070 	push	{r4, r5, r6, lr}
  5ee044:	e1a04001 	mov	r4, r1
  5ee048:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ee04c:	e2801004 	add	r1, r0, #4	; 0x4
  5ee050:	e3a03000 	mov	r3, #0	; 0x0
  5ee054:	e1a05000 	mov	r5, r0
  5ee058:	e594c000 	ldr	ip, [r4]
  5ee05c:	e1a00004 	mov	r0, r4
  5ee060:	e3a02004 	mov	r2, #4	; 0x4
  5ee064:	e1a0e00f 	mov	lr, pc
  5ee068:	e59cf014 	ldr	pc, [ip, #20]
  5ee06c:	e3a03001 	mov	r3, #1	; 0x1
  5ee070:	e3530000 	cmp	r3, #0	; 0x0
  5ee074:	e58d3000 	str	r3, [sp]
  5ee078:	1a00000f 	bne	5ee0bc <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x7c>
  5ee07c:	e2853005 	add	r3, r5, #5	; 0x5
  5ee080:	e2852006 	add	r2, r5, #6	; 0x6
  5ee084:	e5d20001 	ldrb	r0, [r2, #1]
  5ee088:	e1530002 	cmp	r3, r2
  5ee08c:	e5531001 	ldrb	r1, [r3, #-1]
  5ee090:	e0201001 	eor	r1, r0, r1
  5ee094:	e5431001 	strb	r1, [r3, #-1]
  5ee098:	e5d20001 	ldrb	r0, [r2, #1]
  5ee09c:	e0211000 	eor	r1, r1, r0
  5ee0a0:	e5c21001 	strb	r1, [r2, #1]
  5ee0a4:	e5530001 	ldrb	r0, [r3, #-1]
  5ee0a8:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee0ac:	e0211000 	eor	r1, r1, r0
  5ee0b0:	e5431001 	strb	r1, [r3, #-1]
  5ee0b4:	e2833001 	add	r3, r3, #1	; 0x1
  5ee0b8:	3afffff1 	bcc	5ee084 <_ZN4Data16ActorEquipWeapon4readEP11IStreamBase+0x44>
  5ee0bc:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee0c0:	e3a02004 	mov	r2, #4	; 0x4
  5ee0c4:	e3a03000 	mov	r3, #0	; 0x0
  5ee0c8:	e594c000 	ldr	ip, [r4]
  5ee0cc:	e1a00004 	mov	r0, r4
  5ee0d0:	e1a01006 	mov	r1, r6
  5ee0d4:	e1a0e00f 	mov	lr, pc
  5ee0d8:	e59cf014 	ldr	pc, [ip, #20]
  5ee0dc:	e2855008 	add	r5, r5, #8	; 0x8
  5ee0e0:	e1a00006 	mov	r0, r6
  5ee0e4:	eb00a02d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee0e8:	e59d1004 	ldr	r1, [sp, #4]
  5ee0ec:	e1a00005 	mov	r0, r5
  5ee0f0:	ebfd6a0c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee0f4:	e1a00005 	mov	r0, r5
  5ee0f8:	eb00a779 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee0fc:	e59d2004 	ldr	r2, [sp, #4]
  5ee100:	e3a03000 	mov	r3, #0	; 0x0
  5ee104:	e1a01000 	mov	r1, r0
  5ee108:	e1a00004 	mov	r0, r4
  5ee10c:	ebf684c3 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee110:	e28dd008 	add	sp, sp, #8	; 0x8
  5ee114:	e8bd8070 	pop	{r4, r5, r6, pc}
