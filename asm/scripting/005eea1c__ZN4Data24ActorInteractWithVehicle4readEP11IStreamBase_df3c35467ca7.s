/* _ZN4Data24ActorInteractWithVehicle4readEP11IStreamBase
 * Data::ActorInteractWithVehicle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33640
 * Address: 0x005eea1c  Size: 0x154
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorInteractWithVehicle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33640
 * Status: analysis listing
 */

005eea1c <_ZN4Data24ActorInteractWithVehicle4readEP11IStreamBase>:
  5eea1c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5eea20:	e1a04001 	mov	r4, r1
  5eea24:	e24dd014 	sub	sp, sp, #20	; 0x14
  5eea28:	e2801004 	add	r1, r0, #4	; 0x4
  5eea2c:	e3a03000 	mov	r3, #0	; 0x0
  5eea30:	e1a05000 	mov	r5, r0
  5eea34:	e594c000 	ldr	ip, [r4]
  5eea38:	e1a00004 	mov	r0, r4
  5eea3c:	e3a02004 	mov	r2, #4	; 0x4
  5eea40:	e1a0e00f 	mov	lr, pc
  5eea44:	e59cf014 	ldr	pc, [ip, #20]
  5eea48:	e3a03001 	mov	r3, #1	; 0x1
  5eea4c:	e3530000 	cmp	r3, #0	; 0x0
  5eea50:	e58d3004 	str	r3, [sp, #4]
  5eea54:	1a00000f 	bne	5eea98 <_ZN4Data24ActorInteractWithVehicle4readEP11IStreamBase+0x7c>
  5eea58:	e2853005 	add	r3, r5, #5	; 0x5
  5eea5c:	e2852006 	add	r2, r5, #6	; 0x6
  5eea60:	e5d20001 	ldrb	r0, [r2, #1]
  5eea64:	e1530002 	cmp	r3, r2
  5eea68:	e5531001 	ldrb	r1, [r3, #-1]
  5eea6c:	e0201001 	eor	r1, r0, r1
  5eea70:	e5431001 	strb	r1, [r3, #-1]
  5eea74:	e5d20001 	ldrb	r0, [r2, #1]
  5eea78:	e0211000 	eor	r1, r1, r0
  5eea7c:	e5c21001 	strb	r1, [r2, #1]
  5eea80:	e5530001 	ldrb	r0, [r3, #-1]
  5eea84:	e2422001 	sub	r2, r2, #1	; 0x1
  5eea88:	e0211000 	eor	r1, r1, r0
  5eea8c:	e5431001 	strb	r1, [r3, #-1]
  5eea90:	e2833001 	add	r3, r3, #1	; 0x1
  5eea94:	3afffff1 	bcc	5eea60 <_ZN4Data24ActorInteractWithVehicle4readEP11IStreamBase+0x44>
  5eea98:	e2857008 	add	r7, r5, #8	; 0x8
  5eea9c:	e594c000 	ldr	ip, [r4]
  5eeaa0:	e3a02004 	mov	r2, #4	; 0x4
  5eeaa4:	e3a03000 	mov	r3, #0	; 0x0
  5eeaa8:	e1a00004 	mov	r0, r4
  5eeaac:	e1a01007 	mov	r1, r7
  5eeab0:	e1a0e00f 	mov	lr, pc
  5eeab4:	e59cf014 	ldr	pc, [ip, #20]
  5eeab8:	e28d600c 	add	r6, sp, #12	; 0xc
  5eeabc:	e1a00007 	mov	r0, r7
  5eeac0:	e285700c 	add	r7, r5, #12	; 0xc
  5eeac4:	ebfd653f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5eeac8:	e594c000 	ldr	ip, [r4]
  5eeacc:	e3a02004 	mov	r2, #4	; 0x4
  5eead0:	e3a03000 	mov	r3, #0	; 0x0
  5eead4:	e1a00004 	mov	r0, r4
  5eead8:	e1a01006 	mov	r1, r6
  5eeadc:	e1a0e00f 	mov	lr, pc
  5eeae0:	e59cf014 	ldr	pc, [ip, #20]
  5eeae4:	e1a00006 	mov	r0, r6
  5eeae8:	eb009dac 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eeaec:	e59d100c 	ldr	r1, [sp, #12]
  5eeaf0:	e1a00007 	mov	r0, r7
  5eeaf4:	e28d6008 	add	r6, sp, #8	; 0x8
  5eeaf8:	ebfd678a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eeafc:	e1a00007 	mov	r0, r7
  5eeb00:	eb00a4f7 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eeb04:	e59d200c 	ldr	r2, [sp, #12]
  5eeb08:	e3a03000 	mov	r3, #0	; 0x0
  5eeb0c:	e2855010 	add	r5, r5, #16	; 0x10
  5eeb10:	e1a01000 	mov	r1, r0
  5eeb14:	e1a00004 	mov	r0, r4
  5eeb18:	ebf68240 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eeb1c:	e3a02004 	mov	r2, #4	; 0x4
  5eeb20:	e3a03000 	mov	r3, #0	; 0x0
  5eeb24:	e594c000 	ldr	ip, [r4]
  5eeb28:	e1a00004 	mov	r0, r4
  5eeb2c:	e1a01006 	mov	r1, r6
  5eeb30:	e1a0e00f 	mov	lr, pc
  5eeb34:	e59cf014 	ldr	pc, [ip, #20]
  5eeb38:	e1a00006 	mov	r0, r6
  5eeb3c:	eb009d97 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eeb40:	e59d1008 	ldr	r1, [sp, #8]
  5eeb44:	e1a00005 	mov	r0, r5
  5eeb48:	ebfd6776 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eeb4c:	e1a00005 	mov	r0, r5
  5eeb50:	eb00a4e3 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eeb54:	e59d2008 	ldr	r2, [sp, #8]
  5eeb58:	e3a03000 	mov	r3, #0	; 0x0
  5eeb5c:	e1a01000 	mov	r1, r0
  5eeb60:	e1a00004 	mov	r0, r4
  5eeb64:	ebf6822d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eeb68:	e28dd014 	add	sp, sp, #20	; 0x14
  5eeb6c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
