/* _ZN4Data16ActorStartHurdle4readEP11IStreamBase
 * Data::ActorStartHurdle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30274
 * Address: 0x005f0fc4  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStartHurdle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30274
 * Status: analysis listing
 */

005f0fc4 <_ZN4Data16ActorStartHurdle4readEP11IStreamBase>:
  5f0fc4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f0fc8:	e2807004 	add	r7, r0, #4	; 0x4
  5f0fcc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0fd0:	e1a04001 	mov	r4, r1
  5f0fd4:	e591c000 	ldr	ip, [r1]
  5f0fd8:	e3a02004 	mov	r2, #4	; 0x4
  5f0fdc:	e3a03000 	mov	r3, #0	; 0x0
  5f0fe0:	e1a06000 	mov	r6, r0
  5f0fe4:	e1a00001 	mov	r0, r1
  5f0fe8:	e1a01007 	mov	r1, r7
  5f0fec:	e1a0e00f 	mov	lr, pc
  5f0ff0:	e59cf014 	ldr	pc, [ip, #20]
  5f0ff4:	e28d5004 	add	r5, sp, #4	; 0x4
  5f0ff8:	e1a00007 	mov	r0, r7
  5f0ffc:	e2866008 	add	r6, r6, #8	; 0x8
  5f1000:	ebfd5bf0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1004:	e3a02004 	mov	r2, #4	; 0x4
  5f1008:	e3a03000 	mov	r3, #0	; 0x0
  5f100c:	e594c000 	ldr	ip, [r4]
  5f1010:	e1a00004 	mov	r0, r4
  5f1014:	e1a01005 	mov	r1, r5
  5f1018:	e1a0e00f 	mov	lr, pc
  5f101c:	e59cf014 	ldr	pc, [ip, #20]
  5f1020:	e1a00005 	mov	r0, r5
  5f1024:	eb00945d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1028:	e59d1004 	ldr	r1, [sp, #4]
  5f102c:	e1a00006 	mov	r0, r6
  5f1030:	ebfd5e3c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1034:	e1a00006 	mov	r0, r6
  5f1038:	eb009ba9 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f103c:	e59d2004 	ldr	r2, [sp, #4]
  5f1040:	e3a03000 	mov	r3, #0	; 0x0
  5f1044:	e1a01000 	mov	r1, r0
  5f1048:	e1a00004 	mov	r0, r4
  5f104c:	ebf678f3 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1050:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f1054:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
