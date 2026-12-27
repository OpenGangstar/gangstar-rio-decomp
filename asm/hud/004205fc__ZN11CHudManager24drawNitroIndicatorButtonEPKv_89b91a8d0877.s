/* _ZN11CHudManager24drawNitroIndicatorButtonEPKv
 * CHudManager::drawNitroIndicatorButton(void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12578
 * Address: 0x004205fc  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 12578
 * Status: analysis listing
 */

004205fc <_ZN11CHudManager24drawNitroIndicatorButtonEPKv>:
  4205fc:	e59f30ac 	ldr	r3, [pc, #172]	; 4206b0 <_ZN11CHudManager24drawNitroIndicatorButtonEPKv+0xb4>
  420600:	e92d4070 	push	{r4, r5, r6, lr}
  420604:	ed2d8b02 	vstmdb	sp!, {d8}
  420608:	e79f5003 	ldr	r5, [pc, r3]
  42060c:	e24dd018 	sub	sp, sp, #24	; 0x18
  420610:	e1a04000 	mov	r4, r0
  420614:	e5956000 	ldr	r6, [r5]
  420618:	e3560000 	cmp	r6, #0	; 0x0
  42061c:	0a00001f 	beq	4206a0 <_ZN11CHudManager24drawNitroIndicatorButtonEPKv+0xa4>
  420620:	e1a00006 	mov	r0, r6
  420624:	eb02536a 	bl	4b53d4 <_ZN6Player6decodeEv>
  420628:	e5963b3c 	ldr	r3, [r6, #2876]
  42062c:	e3530000 	cmp	r3, #0	; 0x0
  420630:	da00001a 	ble	4206a0 <_ZN11CHudManager24drawNitroIndicatorButtonEPKv+0xa4>
  420634:	e28d1008 	add	r1, sp, #8	; 0x8
  420638:	e3a020dd 	mov	r2, #221	; 0xdd
  42063c:	e1a00004 	mov	r0, r4
  420640:	eddf7a19 	flds	s15, [pc, #100]
  420644:	edcd7a05 	fsts	s15, [sp, #20]
  420648:	edcd7a02 	fsts	s15, [sp, #8]
  42064c:	edcd7a03 	fsts	s15, [sp, #12]
  420650:	edcd7a04 	fsts	s15, [sp, #16]
  420654:	eb00479f 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  420658:	eddd8a02 	flds	s17, [sp, #8]
  42065c:	ed9d8a03 	flds	s16, [sp, #12]
  420660:	eefd8ae8 	ftosizs	s17, s17
  420664:	e1a00004 	mov	r0, r4
  420668:	eb004818 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  42066c:	e5955000 	ldr	r5, [r5]
  420670:	e1a00005 	mov	r0, r5
  420674:	eb025356 	bl	4b53d4 <_ZN6Player6decodeEv>
  420678:	e5951b3c 	ldr	r1, [r5, #2876]
  42067c:	e1a00004 	mov	r0, r4
  420680:	e3e0c001 	mvn	ip, #1	; 0x1
  420684:	eebd8ac8 	ftosizs	s16, s16
  420688:	ee182a90 	fmrs	r2, s17
  42068c:	e58dc000 	str	ip, [sp]
  420690:	ee183a10 	fmrs	r3, s16
  420694:	eb0048b8 	bl	43297c <_ZNK10HudElement10drawNumberEiiii>
  420698:	e1a00004 	mov	r0, r4
  42069c:	eb0048b0 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  4206a0:	e28dd018 	add	sp, sp, #24	; 0x18
  4206a4:	ecbd8b02 	vldmia	sp!, {d8}
  4206a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4206ac:	00000000 	.word	0x00000000
  4206b0:	00a685e4 	.word	0x00a685e4
