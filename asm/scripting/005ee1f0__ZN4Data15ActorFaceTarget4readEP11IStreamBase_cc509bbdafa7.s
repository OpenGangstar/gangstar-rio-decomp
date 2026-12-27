/* _ZN4Data15ActorFaceTarget4readEP11IStreamBase
 * Data::ActorFaceTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24601
 * Address: 0x005ee1f0  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorFaceTarget
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24601
 * Status: analysis listing
 */

005ee1f0 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase>:
  5ee1f0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ee1f4:	e2807004 	add	r7, r0, #4	; 0x4
  5ee1f8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ee1fc:	e1a04001 	mov	r4, r1
  5ee200:	e591c000 	ldr	ip, [r1]
  5ee204:	e1a05000 	mov	r5, r0
  5ee208:	e3a02004 	mov	r2, #4	; 0x4
  5ee20c:	e3a03000 	mov	r3, #0	; 0x0
  5ee210:	e1a00001 	mov	r0, r1
  5ee214:	e1a01007 	mov	r1, r7
  5ee218:	e1a0e00f 	mov	lr, pc
  5ee21c:	e59cf014 	ldr	pc, [ip, #20]
  5ee220:	e1a00007 	mov	r0, r7
  5ee224:	ebfd6767 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ee228:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee22c:	e594c000 	ldr	ip, [r4]
  5ee230:	e3a02001 	mov	r2, #1	; 0x1
  5ee234:	e3a03000 	mov	r3, #0	; 0x0
  5ee238:	e1a00004 	mov	r0, r4
  5ee23c:	e2851008 	add	r1, r5, #8	; 0x8
  5ee240:	e285500c 	add	r5, r5, #12	; 0xc
  5ee244:	e1a0e00f 	mov	lr, pc
  5ee248:	e59cf014 	ldr	pc, [ip, #20]
  5ee24c:	e3a02004 	mov	r2, #4	; 0x4
  5ee250:	e3a03000 	mov	r3, #0	; 0x0
  5ee254:	e594c000 	ldr	ip, [r4]
  5ee258:	e1a00004 	mov	r0, r4
  5ee25c:	e1a01006 	mov	r1, r6
  5ee260:	e1a0e00f 	mov	lr, pc
  5ee264:	e59cf014 	ldr	pc, [ip, #20]
  5ee268:	e1a00006 	mov	r0, r6
  5ee26c:	eb009fcb 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee270:	e59d1004 	ldr	r1, [sp, #4]
  5ee274:	e1a00005 	mov	r0, r5
  5ee278:	ebfd69aa 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee27c:	e1a00005 	mov	r0, r5
  5ee280:	eb00a717 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee284:	e59d2004 	ldr	r2, [sp, #4]
  5ee288:	e3a03000 	mov	r3, #0	; 0x0
  5ee28c:	e1a01000 	mov	r1, r0
  5ee290:	e1a00004 	mov	r0, r4
  5ee294:	ebf68461 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee298:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ee29c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
