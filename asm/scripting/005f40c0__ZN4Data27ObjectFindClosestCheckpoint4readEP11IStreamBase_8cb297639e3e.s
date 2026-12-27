/* _ZN4Data27ObjectFindClosestCheckpoint4readEP11IStreamBase
 * Data::ObjectFindClosestCheckpoint::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15068
 * Address: 0x005f40c0  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectFindClosestCheckpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15068
 * Status: analysis listing
 */

005f40c0 <_ZN4Data27ObjectFindClosestCheckpoint4readEP11IStreamBase>:
  5f40c0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5f40c4:	e2807004 	add	r7, r0, #4	; 0x4
  5f40c8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f40cc:	e1a04001 	mov	r4, r1
  5f40d0:	e1a05000 	mov	r5, r0
  5f40d4:	e591c000 	ldr	ip, [r1]
  5f40d8:	e3a02004 	mov	r2, #4	; 0x4
  5f40dc:	e3a03000 	mov	r3, #0	; 0x0
  5f40e0:	e1a00001 	mov	r0, r1
  5f40e4:	e1a01007 	mov	r1, r7
  5f40e8:	e1a0e00f 	mov	lr, pc
  5f40ec:	e59cf014 	ldr	pc, [ip, #20]
  5f40f0:	e28d600c 	add	r6, sp, #12	; 0xc
  5f40f4:	e1a00007 	mov	r0, r7
  5f40f8:	e2857008 	add	r7, r5, #8	; 0x8
  5f40fc:	ebfd4fb1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4100:	e594c000 	ldr	ip, [r4]
  5f4104:	e3a02004 	mov	r2, #4	; 0x4
  5f4108:	e3a03000 	mov	r3, #0	; 0x0
  5f410c:	e1a00004 	mov	r0, r4
  5f4110:	e1a01006 	mov	r1, r6
  5f4114:	e1a0e00f 	mov	lr, pc
  5f4118:	e59cf014 	ldr	pc, [ip, #20]
  5f411c:	e1a00006 	mov	r0, r6
  5f4120:	eb00881e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4124:	e59d100c 	ldr	r1, [sp, #12]
  5f4128:	e1a00007 	mov	r0, r7
  5f412c:	e3a06000 	mov	r6, #0	; 0x0
  5f4130:	ebfd51fc 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4134:	e1a00007 	mov	r0, r7
  5f4138:	eb008f69 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f413c:	e28d7008 	add	r7, sp, #8	; 0x8
  5f4140:	e59d200c 	ldr	r2, [sp, #12]
  5f4144:	e1a03006 	mov	r3, r6
  5f4148:	e285800c 	add	r8, r5, #12	; 0xc
  5f414c:	e28da004 	add	sl, sp, #4	; 0x4
  5f4150:	e2855010 	add	r5, r5, #16	; 0x10
  5f4154:	e1a01000 	mov	r1, r0
  5f4158:	e1a00004 	mov	r0, r4
  5f415c:	ebf66caf 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4160:	e594c000 	ldr	ip, [r4]
  5f4164:	e3a02004 	mov	r2, #4	; 0x4
  5f4168:	e3a03000 	mov	r3, #0	; 0x0
  5f416c:	e1a00004 	mov	r0, r4
  5f4170:	e1a01007 	mov	r1, r7
  5f4174:	e1a0e00f 	mov	lr, pc
  5f4178:	e59cf014 	ldr	pc, [ip, #20]
  5f417c:	e1a00007 	mov	r0, r7
  5f4180:	eb008806 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4184:	e59d1008 	ldr	r1, [sp, #8]
  5f4188:	e1a00008 	mov	r0, r8
  5f418c:	ebfd51e5 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4190:	e1a00008 	mov	r0, r8
  5f4194:	eb008f52 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4198:	e59d2008 	ldr	r2, [sp, #8]
  5f419c:	e1a03006 	mov	r3, r6
  5f41a0:	e1a01000 	mov	r1, r0
  5f41a4:	e1a00004 	mov	r0, r4
  5f41a8:	ebf66c9c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f41ac:	e3a02004 	mov	r2, #4	; 0x4
  5f41b0:	e3a03000 	mov	r3, #0	; 0x0
  5f41b4:	e594c000 	ldr	ip, [r4]
  5f41b8:	e1a00004 	mov	r0, r4
  5f41bc:	e1a0100a 	mov	r1, sl
  5f41c0:	e1a0e00f 	mov	lr, pc
  5f41c4:	e59cf014 	ldr	pc, [ip, #20]
  5f41c8:	e1a0000a 	mov	r0, sl
  5f41cc:	eb0087f3 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f41d0:	e59d1004 	ldr	r1, [sp, #4]
  5f41d4:	e1a00005 	mov	r0, r5
  5f41d8:	ebfd51d2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f41dc:	e1a00005 	mov	r0, r5
  5f41e0:	eb008f3f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f41e4:	e1a03006 	mov	r3, r6
  5f41e8:	e59d2004 	ldr	r2, [sp, #4]
  5f41ec:	e1a01000 	mov	r1, r0
  5f41f0:	e1a00004 	mov	r0, r4
  5f41f4:	ebf66c89 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f41f8:	e28dd014 	add	sp, sp, #20	; 0x14
  5f41fc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
