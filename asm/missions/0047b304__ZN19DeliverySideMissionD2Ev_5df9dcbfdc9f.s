/* _ZN19DeliverySideMissionD2Ev
 * DeliverySideMission::~DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29389
 * Address: 0x0047b304  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29389
 * Status: analysis listing
 */

0047b304 <_ZN19DeliverySideMissionD2Ev>:
  47b304:	e92d4030 	push	{r4, r5, lr}
  47b308:	e59f505c 	ldr	r5, [pc, #92]	; 47b36c <_ZN19DeliverySideMissionD2Ev+0x68>
  47b30c:	e59f305c 	ldr	r3, [pc, #92]	; 47b370 <_ZN19DeliverySideMissionD2Ev+0x6c>
  47b310:	e1a04000 	mov	r4, r0
  47b314:	e08f5005 	add	r5, pc, r5
  47b318:	e5900028 	ldr	r0, [r0, #40]
  47b31c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47b320:	e7953003 	ldr	r3, [r5, r3]
  47b324:	e3500000 	cmp	r0, #0	; 0x0
  47b328:	e584002c 	str	r0, [r4, #44]
  47b32c:	e2833008 	add	r3, r3, #8	; 0x8
  47b330:	e5843000 	str	r3, [r4]
  47b334:	0a000001 	beq	47b340 <_ZN19DeliverySideMissionD2Ev+0x3c>
  47b338:	e3a01000 	mov	r1, #0	; 0x0
  47b33c:	ebfc440f 	bl	38c380 <_Z10CustomFreePvi>
  47b340:	e59f302c 	ldr	r3, [pc, #44]	; 47b374 <_ZN19DeliverySideMissionD2Ev+0x70>
  47b344:	e28d1004 	add	r1, sp, #4	; 0x4
  47b348:	e5940024 	ldr	r0, [r4, #36]
  47b34c:	e7953003 	ldr	r3, [r5, r3]
  47b350:	e240000c 	sub	r0, r0, #12	; 0xc
  47b354:	e2833008 	add	r3, r3, #8	; 0x8
  47b358:	e5843000 	str	r3, [r4]
  47b35c:	ebfe273f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47b360:	e1a00004 	mov	r0, r4
  47b364:	e28dd00c 	add	sp, sp, #12	; 0xc
  47b368:	e8bd8030 	pop	{r4, r5, pc}
  47b36c:	00a0a190 	.word	0x00a0a190
  47b370:	00001b58 	.word	0x00001b58
  47b374:	0000455c 	.word	0x0000455c
