/* _ZN4Data10ActorDrive4readEP11IStreamBase
 * Data::ActorDrive::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22731
 * Address: 0x005ed9bc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDrive
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22731
 * Status: analysis listing
 */

005ed9bc <_ZN4Data10ActorDrive4readEP11IStreamBase>:
  5ed9bc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ed9c0:	e2807004 	add	r7, r0, #4	; 0x4
  5ed9c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ed9c8:	e1a04001 	mov	r4, r1
  5ed9cc:	e591c000 	ldr	ip, [r1]
  5ed9d0:	e3a02004 	mov	r2, #4	; 0x4
  5ed9d4:	e3a03000 	mov	r3, #0	; 0x0
  5ed9d8:	e1a06000 	mov	r6, r0
  5ed9dc:	e1a00001 	mov	r0, r1
  5ed9e0:	e1a01007 	mov	r1, r7
  5ed9e4:	e1a0e00f 	mov	lr, pc
  5ed9e8:	e59cf014 	ldr	pc, [ip, #20]
  5ed9ec:	e28d5004 	add	r5, sp, #4	; 0x4
  5ed9f0:	e1a00007 	mov	r0, r7
  5ed9f4:	e2866008 	add	r6, r6, #8	; 0x8
  5ed9f8:	ebfd6972 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ed9fc:	e3a02004 	mov	r2, #4	; 0x4
  5eda00:	e3a03000 	mov	r3, #0	; 0x0
  5eda04:	e594c000 	ldr	ip, [r4]
  5eda08:	e1a00004 	mov	r0, r4
  5eda0c:	e1a01005 	mov	r1, r5
  5eda10:	e1a0e00f 	mov	lr, pc
  5eda14:	e59cf014 	ldr	pc, [ip, #20]
  5eda18:	e1a00005 	mov	r0, r5
  5eda1c:	eb00a1df 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eda20:	e59d1004 	ldr	r1, [sp, #4]
  5eda24:	e1a00006 	mov	r0, r6
  5eda28:	ebfd6bbe 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eda2c:	e1a00006 	mov	r0, r6
  5eda30:	eb00a92b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eda34:	e59d2004 	ldr	r2, [sp, #4]
  5eda38:	e3a03000 	mov	r3, #0	; 0x0
  5eda3c:	e1a01000 	mov	r1, r0
  5eda40:	e1a00004 	mov	r0, r4
  5eda44:	ebf68675 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eda48:	e28dd00c 	add	sp, sp, #12	; 0xc
  5eda4c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
