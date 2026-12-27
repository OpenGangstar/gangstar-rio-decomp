/* _ZN15TaxiSideMissionD2Ev
 * TaxiSideMission::~TaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29254
 * Address: 0x0047d310  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29254
 * Status: analysis listing
 */

0047d310 <_ZN15TaxiSideMissionD2Ev>:
  47d310:	e59f3038 	ldr	r3, [pc, #56]	; 47d350 <_ZN15TaxiSideMissionD2Ev+0x40>
  47d314:	e59f2038 	ldr	r2, [pc, #56]	; 47d354 <_ZN15TaxiSideMissionD2Ev+0x44>
  47d318:	e08f3003 	add	r3, pc, r3
  47d31c:	e92d4010 	push	{r4, lr}
  47d320:	e7932002 	ldr	r2, [r3, r2]
  47d324:	e1a04000 	mov	r4, r0
  47d328:	e5900024 	ldr	r0, [r0, #36]
  47d32c:	e24dd008 	sub	sp, sp, #8	; 0x8
  47d330:	e2822008 	add	r2, r2, #8	; 0x8
  47d334:	e28d1004 	add	r1, sp, #4	; 0x4
  47d338:	e240000c 	sub	r0, r0, #12	; 0xc
  47d33c:	e5842000 	str	r2, [r4]
  47d340:	ebfe1f46 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47d344:	e1a00004 	mov	r0, r4
  47d348:	e28dd008 	add	sp, sp, #8	; 0x8
  47d34c:	e8bd8010 	pop	{r4, pc}
  47d350:	00a0818c 	.word	0x00a0818c
  47d354:	0000455c 	.word	0x0000455c
