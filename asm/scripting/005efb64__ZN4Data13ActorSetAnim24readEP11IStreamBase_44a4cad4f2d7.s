/* _ZN4Data13ActorSetAnim24readEP11IStreamBase
 * Data::ActorSetAnim2::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10183
 * Address: 0x005efb64  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetAnim2
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10183
 * Status: analysis listing
 */

005efb64 <_ZN4Data13ActorSetAnim24readEP11IStreamBase>:
  5efb64:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5efb68:	e1a04001 	mov	r4, r1
  5efb6c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5efb70:	e2801004 	add	r1, r0, #4	; 0x4
  5efb74:	e3a03000 	mov	r3, #0	; 0x0
  5efb78:	e1a05000 	mov	r5, r0
  5efb7c:	e594c000 	ldr	ip, [r4]
  5efb80:	e1a00004 	mov	r0, r4
  5efb84:	e3a02004 	mov	r2, #4	; 0x4
  5efb88:	e1a0e00f 	mov	lr, pc
  5efb8c:	e59cf014 	ldr	pc, [ip, #20]
  5efb90:	e3a03001 	mov	r3, #1	; 0x1
  5efb94:	e3530000 	cmp	r3, #0	; 0x0
  5efb98:	e58d3000 	str	r3, [sp]
  5efb9c:	1a00000f 	bne	5efbe0 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x7c>
  5efba0:	e2853005 	add	r3, r5, #5	; 0x5
  5efba4:	e2852006 	add	r2, r5, #6	; 0x6
  5efba8:	e5d20001 	ldrb	r0, [r2, #1]
  5efbac:	e1530002 	cmp	r3, r2
  5efbb0:	e5531001 	ldrb	r1, [r3, #-1]
  5efbb4:	e0201001 	eor	r1, r0, r1
  5efbb8:	e5431001 	strb	r1, [r3, #-1]
  5efbbc:	e5d20001 	ldrb	r0, [r2, #1]
  5efbc0:	e0211000 	eor	r1, r1, r0
  5efbc4:	e5c21001 	strb	r1, [r2, #1]
  5efbc8:	e5530001 	ldrb	r0, [r3, #-1]
  5efbcc:	e2422001 	sub	r2, r2, #1	; 0x1
  5efbd0:	e0211000 	eor	r1, r1, r0
  5efbd4:	e5431001 	strb	r1, [r3, #-1]
  5efbd8:	e2833001 	add	r3, r3, #1	; 0x1
  5efbdc:	3afffff1 	bcc	5efba8 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x44>
  5efbe0:	e2857008 	add	r7, r5, #8	; 0x8
  5efbe4:	e594c000 	ldr	ip, [r4]
  5efbe8:	e3a02004 	mov	r2, #4	; 0x4
  5efbec:	e3a03000 	mov	r3, #0	; 0x0
  5efbf0:	e1a00004 	mov	r0, r4
  5efbf4:	e1a01007 	mov	r1, r7
  5efbf8:	e1a0e00f 	mov	lr, pc
  5efbfc:	e59cf014 	ldr	pc, [ip, #20]
  5efc00:	e285600c 	add	r6, r5, #12	; 0xc
  5efc04:	e1a00007 	mov	r0, r7
  5efc08:	e28d7004 	add	r7, sp, #4	; 0x4
  5efc0c:	ebfd60ed 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efc10:	e594c000 	ldr	ip, [r4]
  5efc14:	e3a02004 	mov	r2, #4	; 0x4
  5efc18:	e3a03000 	mov	r3, #0	; 0x0
  5efc1c:	e1a00004 	mov	r0, r4
  5efc20:	e1a01006 	mov	r1, r6
  5efc24:	e1a0e00f 	mov	lr, pc
  5efc28:	e59cf014 	ldr	pc, [ip, #20]
  5efc2c:	e1a00006 	mov	r0, r6
  5efc30:	ebfd60e4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efc34:	e3a02004 	mov	r2, #4	; 0x4
  5efc38:	e3a03000 	mov	r3, #0	; 0x0
  5efc3c:	e594c000 	ldr	ip, [r4]
  5efc40:	e1a00004 	mov	r0, r4
  5efc44:	e1a01007 	mov	r1, r7
  5efc48:	e1a0e00f 	mov	lr, pc
  5efc4c:	e59cf014 	ldr	pc, [ip, #20]
  5efc50:	e2855010 	add	r5, r5, #16	; 0x10
  5efc54:	e1a00007 	mov	r0, r7
  5efc58:	eb009950 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5efc5c:	e59d1004 	ldr	r1, [sp, #4]
  5efc60:	e1a00005 	mov	r0, r5
  5efc64:	ebfd632f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5efc68:	e1a00005 	mov	r0, r5
  5efc6c:	eb00a09c 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5efc70:	e59d2004 	ldr	r2, [sp, #4]
  5efc74:	e3a03000 	mov	r3, #0	; 0x0
  5efc78:	e1a01000 	mov	r1, r0
  5efc7c:	e1a00004 	mov	r0, r4
  5efc80:	ebf67de6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5efc84:	e28dd00c 	add	sp, sp, #12	; 0xc
  5efc88:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
