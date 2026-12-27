/* _ZN4Data23ObjectFindClosestByName4readEP11IStreamBase
 * Data::ObjectFindClosestByName::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11191
 * Address: 0x005f3f80  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectFindClosestByName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11191
 * Status: analysis listing
 */

005f3f80 <_ZN4Data23ObjectFindClosestByName4readEP11IStreamBase>:
  5f3f80:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5f3f84:	e2807004 	add	r7, r0, #4	; 0x4
  5f3f88:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f3f8c:	e1a04001 	mov	r4, r1
  5f3f90:	e1a05000 	mov	r5, r0
  5f3f94:	e591c000 	ldr	ip, [r1]
  5f3f98:	e3a02004 	mov	r2, #4	; 0x4
  5f3f9c:	e3a03000 	mov	r3, #0	; 0x0
  5f3fa0:	e1a00001 	mov	r0, r1
  5f3fa4:	e1a01007 	mov	r1, r7
  5f3fa8:	e1a0e00f 	mov	lr, pc
  5f3fac:	e59cf014 	ldr	pc, [ip, #20]
  5f3fb0:	e28d600c 	add	r6, sp, #12	; 0xc
  5f3fb4:	e1a00007 	mov	r0, r7
  5f3fb8:	e2857008 	add	r7, r5, #8	; 0x8
  5f3fbc:	ebfd5001 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3fc0:	e594c000 	ldr	ip, [r4]
  5f3fc4:	e3a02004 	mov	r2, #4	; 0x4
  5f3fc8:	e3a03000 	mov	r3, #0	; 0x0
  5f3fcc:	e1a00004 	mov	r0, r4
  5f3fd0:	e1a01006 	mov	r1, r6
  5f3fd4:	e1a0e00f 	mov	lr, pc
  5f3fd8:	e59cf014 	ldr	pc, [ip, #20]
  5f3fdc:	e1a00006 	mov	r0, r6
  5f3fe0:	eb00886e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3fe4:	e59d100c 	ldr	r1, [sp, #12]
  5f3fe8:	e1a00007 	mov	r0, r7
  5f3fec:	e3a06000 	mov	r6, #0	; 0x0
  5f3ff0:	ebfd524c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3ff4:	e1a00007 	mov	r0, r7
  5f3ff8:	eb008fb9 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3ffc:	e28d7008 	add	r7, sp, #8	; 0x8
  5f4000:	e59d200c 	ldr	r2, [sp, #12]
  5f4004:	e1a03006 	mov	r3, r6
  5f4008:	e285800c 	add	r8, r5, #12	; 0xc
  5f400c:	e28da004 	add	sl, sp, #4	; 0x4
  5f4010:	e2855010 	add	r5, r5, #16	; 0x10
  5f4014:	e1a01000 	mov	r1, r0
  5f4018:	e1a00004 	mov	r0, r4
  5f401c:	ebf66cff 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4020:	e594c000 	ldr	ip, [r4]
  5f4024:	e3a02004 	mov	r2, #4	; 0x4
  5f4028:	e3a03000 	mov	r3, #0	; 0x0
  5f402c:	e1a00004 	mov	r0, r4
  5f4030:	e1a01007 	mov	r1, r7
  5f4034:	e1a0e00f 	mov	lr, pc
  5f4038:	e59cf014 	ldr	pc, [ip, #20]
  5f403c:	e1a00007 	mov	r0, r7
  5f4040:	eb008856 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4044:	e59d1008 	ldr	r1, [sp, #8]
  5f4048:	e1a00008 	mov	r0, r8
  5f404c:	ebfd5235 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4050:	e1a00008 	mov	r0, r8
  5f4054:	eb008fa2 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4058:	e59d2008 	ldr	r2, [sp, #8]
  5f405c:	e1a03006 	mov	r3, r6
  5f4060:	e1a01000 	mov	r1, r0
  5f4064:	e1a00004 	mov	r0, r4
  5f4068:	ebf66cec 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f406c:	e3a02004 	mov	r2, #4	; 0x4
  5f4070:	e3a03000 	mov	r3, #0	; 0x0
  5f4074:	e594c000 	ldr	ip, [r4]
  5f4078:	e1a00004 	mov	r0, r4
  5f407c:	e1a0100a 	mov	r1, sl
  5f4080:	e1a0e00f 	mov	lr, pc
  5f4084:	e59cf014 	ldr	pc, [ip, #20]
  5f4088:	e1a0000a 	mov	r0, sl
  5f408c:	eb008843 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4090:	e59d1004 	ldr	r1, [sp, #4]
  5f4094:	e1a00005 	mov	r0, r5
  5f4098:	ebfd5222 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f409c:	e1a00005 	mov	r0, r5
  5f40a0:	eb008f8f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f40a4:	e1a03006 	mov	r3, r6
  5f40a8:	e59d2004 	ldr	r2, [sp, #4]
  5f40ac:	e1a01000 	mov	r1, r0
  5f40b0:	e1a00004 	mov	r0, r4
  5f40b4:	ebf66cd9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f40b8:	e28dd014 	add	sp, sp, #20	; 0x14
  5f40bc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
