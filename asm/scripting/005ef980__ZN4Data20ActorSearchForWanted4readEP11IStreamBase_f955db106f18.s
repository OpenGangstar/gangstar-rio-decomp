/* _ZN4Data20ActorSearchForWanted4readEP11IStreamBase
 * Data::ActorSearchForWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33748
 * Address: 0x005ef980  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSearchForWanted
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33748
 * Status: analysis listing
 */

005ef980 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase>:
  5ef980:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ef984:	e2807004 	add	r7, r0, #4	; 0x4
  5ef988:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ef98c:	e1a04001 	mov	r4, r1
  5ef990:	e591c000 	ldr	ip, [r1]
  5ef994:	e3a02004 	mov	r2, #4	; 0x4
  5ef998:	e3a03000 	mov	r3, #0	; 0x0
  5ef99c:	e1a06000 	mov	r6, r0
  5ef9a0:	e1a00001 	mov	r0, r1
  5ef9a4:	e1a01007 	mov	r1, r7
  5ef9a8:	e1a0e00f 	mov	lr, pc
  5ef9ac:	e59cf014 	ldr	pc, [ip, #20]
  5ef9b0:	e28d5004 	add	r5, sp, #4	; 0x4
  5ef9b4:	e1a00007 	mov	r0, r7
  5ef9b8:	e2866008 	add	r6, r6, #8	; 0x8
  5ef9bc:	ebfd6181 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ef9c0:	e3a02004 	mov	r2, #4	; 0x4
  5ef9c4:	e3a03000 	mov	r3, #0	; 0x0
  5ef9c8:	e594c000 	ldr	ip, [r4]
  5ef9cc:	e1a00004 	mov	r0, r4
  5ef9d0:	e1a01005 	mov	r1, r5
  5ef9d4:	e1a0e00f 	mov	lr, pc
  5ef9d8:	e59cf014 	ldr	pc, [ip, #20]
  5ef9dc:	e1a00005 	mov	r0, r5
  5ef9e0:	eb0099ee 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef9e4:	e59d1004 	ldr	r1, [sp, #4]
  5ef9e8:	e1a00006 	mov	r0, r6
  5ef9ec:	ebfd63cd 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef9f0:	e1a00006 	mov	r0, r6
  5ef9f4:	eb00a13a 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef9f8:	e59d2004 	ldr	r2, [sp, #4]
  5ef9fc:	e3a03000 	mov	r3, #0	; 0x0
  5efa00:	e1a01000 	mov	r1, r0
  5efa04:	e1a00004 	mov	r0, r4
  5efa08:	ebf67e84 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5efa0c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5efa10:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
