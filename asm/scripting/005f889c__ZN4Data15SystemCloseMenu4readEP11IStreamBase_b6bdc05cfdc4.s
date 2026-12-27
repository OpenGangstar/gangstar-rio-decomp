/* _ZN4Data15SystemCloseMenu4readEP11IStreamBase
 * Data::SystemCloseMenu::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25048
 * Address: 0x005f889c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemCloseMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25048
 * Status: analysis listing
 */

005f889c <_ZN4Data15SystemCloseMenu4readEP11IStreamBase>:
  5f889c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f88a0:	e2807004 	add	r7, r0, #4	; 0x4
  5f88a4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f88a8:	e1a04001 	mov	r4, r1
  5f88ac:	e591c000 	ldr	ip, [r1]
  5f88b0:	e3a02004 	mov	r2, #4	; 0x4
  5f88b4:	e3a03000 	mov	r3, #0	; 0x0
  5f88b8:	e1a06000 	mov	r6, r0
  5f88bc:	e1a00001 	mov	r0, r1
  5f88c0:	e1a01007 	mov	r1, r7
  5f88c4:	e1a0e00f 	mov	lr, pc
  5f88c8:	e59cf014 	ldr	pc, [ip, #20]
  5f88cc:	e28d5004 	add	r5, sp, #4	; 0x4
  5f88d0:	e1a00007 	mov	r0, r7
  5f88d4:	e2866008 	add	r6, r6, #8	; 0x8
  5f88d8:	ebfd3dba 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f88dc:	e3a02004 	mov	r2, #4	; 0x4
  5f88e0:	e3a03000 	mov	r3, #0	; 0x0
  5f88e4:	e594c000 	ldr	ip, [r4]
  5f88e8:	e1a00004 	mov	r0, r4
  5f88ec:	e1a01005 	mov	r1, r5
  5f88f0:	e1a0e00f 	mov	lr, pc
  5f88f4:	e59cf014 	ldr	pc, [ip, #20]
  5f88f8:	e1a00005 	mov	r0, r5
  5f88fc:	eb007627 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8900:	e59d1004 	ldr	r1, [sp, #4]
  5f8904:	e1a00006 	mov	r0, r6
  5f8908:	ebfd4006 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f890c:	e1a00006 	mov	r0, r6
  5f8910:	eb007d73 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8914:	e59d2004 	ldr	r2, [sp, #4]
  5f8918:	e3a03000 	mov	r3, #0	; 0x0
  5f891c:	e1a01000 	mov	r1, r0
  5f8920:	e1a00004 	mov	r0, r4
  5f8924:	ebf65abd 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8928:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f892c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
