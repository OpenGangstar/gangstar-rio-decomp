/* _ZN4Data20ActorDriveRecklessly4readEP11IStreamBase
 * Data::ActorDriveRecklessly::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16664
 * Address: 0x005edbcc  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveRecklessly
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16664
 * Status: analysis listing
 */

005edbcc <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase>:
  5edbcc:	e92d4070 	push	{r4, r5, r6, lr}
  5edbd0:	e1a04001 	mov	r4, r1
  5edbd4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5edbd8:	e2801004 	add	r1, r0, #4	; 0x4
  5edbdc:	e3a03000 	mov	r3, #0	; 0x0
  5edbe0:	e1a05000 	mov	r5, r0
  5edbe4:	e594c000 	ldr	ip, [r4]
  5edbe8:	e1a00004 	mov	r0, r4
  5edbec:	e3a02004 	mov	r2, #4	; 0x4
  5edbf0:	e1a0e00f 	mov	lr, pc
  5edbf4:	e59cf014 	ldr	pc, [ip, #20]
  5edbf8:	e3a03001 	mov	r3, #1	; 0x1
  5edbfc:	e3530000 	cmp	r3, #0	; 0x0
  5edc00:	e58d3000 	str	r3, [sp]
  5edc04:	1a00000f 	bne	5edc48 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x7c>
  5edc08:	e2853005 	add	r3, r5, #5	; 0x5
  5edc0c:	e2852006 	add	r2, r5, #6	; 0x6
  5edc10:	e5d20001 	ldrb	r0, [r2, #1]
  5edc14:	e1520003 	cmp	r2, r3
  5edc18:	e5531001 	ldrb	r1, [r3, #-1]
  5edc1c:	e0201001 	eor	r1, r0, r1
  5edc20:	e5431001 	strb	r1, [r3, #-1]
  5edc24:	e5d20001 	ldrb	r0, [r2, #1]
  5edc28:	e0211000 	eor	r1, r1, r0
  5edc2c:	e5c21001 	strb	r1, [r2, #1]
  5edc30:	e5530001 	ldrb	r0, [r3, #-1]
  5edc34:	e2422001 	sub	r2, r2, #1	; 0x1
  5edc38:	e0211000 	eor	r1, r1, r0
  5edc3c:	e5431001 	strb	r1, [r3, #-1]
  5edc40:	e2833001 	add	r3, r3, #1	; 0x1
  5edc44:	8afffff1 	bhi	5edc10 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x44>
  5edc48:	e28d6004 	add	r6, sp, #4	; 0x4
  5edc4c:	e594c000 	ldr	ip, [r4]
  5edc50:	e3a02001 	mov	r2, #1	; 0x1
  5edc54:	e3a03000 	mov	r3, #0	; 0x0
  5edc58:	e1a00004 	mov	r0, r4
  5edc5c:	e2851008 	add	r1, r5, #8	; 0x8
  5edc60:	e1a0e00f 	mov	lr, pc
  5edc64:	e59cf014 	ldr	pc, [ip, #20]
  5edc68:	e3a02004 	mov	r2, #4	; 0x4
  5edc6c:	e3a03000 	mov	r3, #0	; 0x0
  5edc70:	e594c000 	ldr	ip, [r4]
  5edc74:	e1a00004 	mov	r0, r4
  5edc78:	e1a01006 	mov	r1, r6
  5edc7c:	e1a0e00f 	mov	lr, pc
  5edc80:	e59cf014 	ldr	pc, [ip, #20]
  5edc84:	e285500c 	add	r5, r5, #12	; 0xc
  5edc88:	e1a00006 	mov	r0, r6
  5edc8c:	eb00a143 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5edc90:	e59d1004 	ldr	r1, [sp, #4]
  5edc94:	e1a00005 	mov	r0, r5
  5edc98:	ebfd6b22 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5edc9c:	e1a00005 	mov	r0, r5
  5edca0:	eb00a88f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5edca4:	e59d2004 	ldr	r2, [sp, #4]
  5edca8:	e3a03000 	mov	r3, #0	; 0x0
  5edcac:	e1a01000 	mov	r1, r0
  5edcb0:	e1a00004 	mov	r0, r4
  5edcb4:	ebf685d9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5edcb8:	e28dd008 	add	sp, sp, #8	; 0x8
  5edcbc:	e8bd8070 	pop	{r4, r5, r6, pc}
