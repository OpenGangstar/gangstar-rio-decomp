/* _ZN4Data18VehicleChasePlayer4readEP11IStreamBase
 * Data::VehicleChasePlayer::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4854
 * Address: 0x005f9ed0  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleChasePlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4854
 * Status: analysis listing
 */

005f9ed0 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase>:
  5f9ed0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f9ed4:	e2806004 	add	r6, r0, #4	; 0x4
  5f9ed8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f9edc:	e1a04001 	mov	r4, r1
  5f9ee0:	e591c000 	ldr	ip, [r1]
  5f9ee4:	e1a05000 	mov	r5, r0
  5f9ee8:	e3a02004 	mov	r2, #4	; 0x4
  5f9eec:	e3a03000 	mov	r3, #0	; 0x0
  5f9ef0:	e1a00001 	mov	r0, r1
  5f9ef4:	e1a01006 	mov	r1, r6
  5f9ef8:	e1a0e00f 	mov	lr, pc
  5f9efc:	e59cf014 	ldr	pc, [ip, #20]
  5f9f00:	e28d7004 	add	r7, sp, #4	; 0x4
  5f9f04:	e1a00006 	mov	r0, r6
  5f9f08:	e2856008 	add	r6, r5, #8	; 0x8
  5f9f0c:	ebfd382d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9f10:	e594c000 	ldr	ip, [r4]
  5f9f14:	e3a02004 	mov	r2, #4	; 0x4
  5f9f18:	e3a03000 	mov	r3, #0	; 0x0
  5f9f1c:	e1a00004 	mov	r0, r4
  5f9f20:	e1a01007 	mov	r1, r7
  5f9f24:	e1a0e00f 	mov	lr, pc
  5f9f28:	e59cf014 	ldr	pc, [ip, #20]
  5f9f2c:	e1a00007 	mov	r0, r7
  5f9f30:	eb00709a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f9f34:	e59d1004 	ldr	r1, [sp, #4]
  5f9f38:	e1a00006 	mov	r0, r6
  5f9f3c:	e3a07000 	mov	r7, #0	; 0x0
  5f9f40:	ebfd3a78 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f9f44:	e1a00006 	mov	r0, r6
  5f9f48:	eb0077e5 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f9f4c:	e59d2004 	ldr	r2, [sp, #4]
  5f9f50:	e1a03007 	mov	r3, r7
  5f9f54:	e285500c 	add	r5, r5, #12	; 0xc
  5f9f58:	e1a0600d 	mov	r6, sp
  5f9f5c:	e1a01000 	mov	r1, r0
  5f9f60:	e1a00004 	mov	r0, r4
  5f9f64:	ebf6552d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f9f68:	e3a02004 	mov	r2, #4	; 0x4
  5f9f6c:	e3a03000 	mov	r3, #0	; 0x0
  5f9f70:	e594c000 	ldr	ip, [r4]
  5f9f74:	e1a00004 	mov	r0, r4
  5f9f78:	e1a0100d 	mov	r1, sp
  5f9f7c:	e1a0e00f 	mov	lr, pc
  5f9f80:	e59cf014 	ldr	pc, [ip, #20]
  5f9f84:	e1a0000d 	mov	r0, sp
  5f9f88:	eb007084 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f9f8c:	e59d1000 	ldr	r1, [sp]
  5f9f90:	e1a00005 	mov	r0, r5
  5f9f94:	ebfd3a63 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f9f98:	e1a00005 	mov	r0, r5
  5f9f9c:	eb0077d0 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f9fa0:	e1a03007 	mov	r3, r7
  5f9fa4:	e59d2000 	ldr	r2, [sp]
  5f9fa8:	e1a01000 	mov	r1, r0
  5f9fac:	e1a00004 	mov	r0, r4
  5f9fb0:	ebf6551a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f9fb4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f9fb8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
