/* _ZN4Data19ObjectSpawnFromListD2Ev
 * Data::ObjectSpawnFromList::~ObjectSpawnFromList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31277
 * Address: 0x005ec604  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSpawnFromList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31277
 * Status: analysis listing
 */

005ec604 <_ZN4Data19ObjectSpawnFromListD2Ev>:
  5ec604:	e59f3058 	ldr	r3, [pc, #88]	; 5ec664 <_ZN4Data19ObjectSpawnFromListD2Ev+0x60>
  5ec608:	e59f2058 	ldr	r2, [pc, #88]	; 5ec668 <_ZN4Data19ObjectSpawnFromListD2Ev+0x64>
  5ec60c:	e92d4010 	push	{r4, lr}
  5ec610:	e08f3003 	add	r3, pc, r3
  5ec614:	e1a04000 	mov	r4, r0
  5ec618:	e5900010 	ldr	r0, [r0, #16]
  5ec61c:	e7932002 	ldr	r2, [r3, r2]
  5ec620:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ec624:	e3500000 	cmp	r0, #0	; 0x0
  5ec628:	e2822008 	add	r2, r2, #8	; 0x8
  5ec62c:	e5842000 	str	r2, [r4]
  5ec630:	0a000000 	beq	5ec638 <_ZN4Data19ObjectSpawnFromListD2Ev+0x34>
  5ec634:	ebf6800c 	bl	38c66c <_ZdaPv>
  5ec638:	e5940014 	ldr	r0, [r4, #20]
  5ec63c:	e28d1004 	add	r1, sp, #4	; 0x4
  5ec640:	e240000c 	sub	r0, r0, #12	; 0xc
  5ec644:	ebf86285 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ec648:	e5940008 	ldr	r0, [r4, #8]
  5ec64c:	e1a0100d 	mov	r1, sp
  5ec650:	e240000c 	sub	r0, r0, #12	; 0xc
  5ec654:	ebf86281 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5ec658:	e1a00004 	mov	r0, r4
  5ec65c:	e28dd008 	add	sp, sp, #8	; 0x8
  5ec660:	e8bd8010 	pop	{r4, pc}
  5ec664:	00898e94 	.word	0x00898e94
  5ec668:	00000df8 	.word	0x00000df8
