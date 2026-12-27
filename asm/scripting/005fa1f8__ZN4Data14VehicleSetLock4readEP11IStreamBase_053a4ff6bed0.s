/* _ZN4Data14VehicleSetLock4readEP11IStreamBase
 * Data::VehicleSetLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5432
 * Address: 0x005fa1f8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleSetLock
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5432
 * Status: analysis listing
 */

005fa1f8 <_ZN4Data14VehicleSetLock4readEP11IStreamBase>:
  5fa1f8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5fa1fc:	e2807004 	add	r7, r0, #4	; 0x4
  5fa200:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fa204:	e1a04001 	mov	r4, r1
  5fa208:	e591c000 	ldr	ip, [r1]
  5fa20c:	e1a05000 	mov	r5, r0
  5fa210:	e3a02004 	mov	r2, #4	; 0x4
  5fa214:	e3a03000 	mov	r3, #0	; 0x0
  5fa218:	e1a00001 	mov	r0, r1
  5fa21c:	e1a01007 	mov	r1, r7
  5fa220:	e1a0e00f 	mov	lr, pc
  5fa224:	e59cf014 	ldr	pc, [ip, #20]
  5fa228:	e1a00007 	mov	r0, r7
  5fa22c:	ebfd3765 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5fa230:	e28d6004 	add	r6, sp, #4	; 0x4
  5fa234:	e594c000 	ldr	ip, [r4]
  5fa238:	e3a02001 	mov	r2, #1	; 0x1
  5fa23c:	e3a03000 	mov	r3, #0	; 0x0
  5fa240:	e1a00004 	mov	r0, r4
  5fa244:	e2851008 	add	r1, r5, #8	; 0x8
  5fa248:	e285500c 	add	r5, r5, #12	; 0xc
  5fa24c:	e1a0e00f 	mov	lr, pc
  5fa250:	e59cf014 	ldr	pc, [ip, #20]
  5fa254:	e3a02004 	mov	r2, #4	; 0x4
  5fa258:	e3a03000 	mov	r3, #0	; 0x0
  5fa25c:	e594c000 	ldr	ip, [r4]
  5fa260:	e1a00004 	mov	r0, r4
  5fa264:	e1a01006 	mov	r1, r6
  5fa268:	e1a0e00f 	mov	lr, pc
  5fa26c:	e59cf014 	ldr	pc, [ip, #20]
  5fa270:	e1a00006 	mov	r0, r6
  5fa274:	eb006fc9 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5fa278:	e59d1004 	ldr	r1, [sp, #4]
  5fa27c:	e1a00005 	mov	r0, r5
  5fa280:	ebfd39a8 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5fa284:	e1a00005 	mov	r0, r5
  5fa288:	eb007715 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5fa28c:	e59d2004 	ldr	r2, [sp, #4]
  5fa290:	e3a03000 	mov	r3, #0	; 0x0
  5fa294:	e1a01000 	mov	r1, r0
  5fa298:	e1a00004 	mov	r0, r4
  5fa29c:	ebf6545f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5fa2a0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fa2a4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
