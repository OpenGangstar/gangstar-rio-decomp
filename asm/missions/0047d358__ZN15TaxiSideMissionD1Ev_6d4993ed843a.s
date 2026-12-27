/* _ZN15TaxiSideMissionD1Ev
 * TaxiSideMission::~TaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28627
 * Address: 0x0047d358  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28627
 * Status: analysis listing
 */

0047d358 <_ZN15TaxiSideMissionD1Ev>:
  47d358:	e59f3038 	ldr	r3, [pc, #56]	; 47d398 <_ZN15TaxiSideMissionD1Ev+0x40>
  47d35c:	e59f2038 	ldr	r2, [pc, #56]	; 47d39c <_ZN15TaxiSideMissionD1Ev+0x44>
  47d360:	e08f3003 	add	r3, pc, r3
  47d364:	e92d4010 	push	{r4, lr}
  47d368:	e7932002 	ldr	r2, [r3, r2]
  47d36c:	e1a04000 	mov	r4, r0
  47d370:	e5900024 	ldr	r0, [r0, #36]
  47d374:	e24dd008 	sub	sp, sp, #8	; 0x8
  47d378:	e2822008 	add	r2, r2, #8	; 0x8
  47d37c:	e28d1004 	add	r1, sp, #4	; 0x4
  47d380:	e240000c 	sub	r0, r0, #12	; 0xc
  47d384:	e5842000 	str	r2, [r4]
  47d388:	ebfe1f34 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47d38c:	e1a00004 	mov	r0, r4
  47d390:	e28dd008 	add	sp, sp, #8	; 0x8
  47d394:	e8bd8010 	pop	{r4, pc}
  47d398:	00a08144 	.word	0x00a08144
  47d39c:	0000455c 	.word	0x0000455c
