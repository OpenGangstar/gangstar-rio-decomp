/* _ZN11CHudManager15drawNitroButtonEPKv
 * CHudManager::drawNitroButton(void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31521
 * Address: 0x004206b8  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 31521
 * Status: analysis listing
 */

004206b8 <_ZN11CHudManager15drawNitroButtonEPKv>:
  4206b8:	e59f30ac 	ldr	r3, [pc, #172]	; 42076c <_ZN11CHudManager15drawNitroButtonEPKv+0xb4>
  4206bc:	e92d4070 	push	{r4, r5, r6, lr}
  4206c0:	ed2d8b02 	vstmdb	sp!, {d8}
  4206c4:	e79f5003 	ldr	r5, [pc, r3]
  4206c8:	e24dd018 	sub	sp, sp, #24	; 0x18
  4206cc:	e1a04000 	mov	r4, r0
  4206d0:	e5956000 	ldr	r6, [r5]
  4206d4:	e3560000 	cmp	r6, #0	; 0x0
  4206d8:	0a00001f 	beq	42075c <_ZN11CHudManager15drawNitroButtonEPKv+0xa4>
  4206dc:	e1a00006 	mov	r0, r6
  4206e0:	eb02533b 	bl	4b53d4 <_ZN6Player6decodeEv>
  4206e4:	e5963b3c 	ldr	r3, [r6, #2876]
  4206e8:	e3530000 	cmp	r3, #0	; 0x0
  4206ec:	da00001a 	ble	42075c <_ZN11CHudManager15drawNitroButtonEPKv+0xa4>
  4206f0:	e28d1008 	add	r1, sp, #8	; 0x8
  4206f4:	e3a020dd 	mov	r2, #221	; 0xdd
  4206f8:	e1a00004 	mov	r0, r4
  4206fc:	eddf7a19 	flds	s15, [pc, #100]
  420700:	edcd7a05 	fsts	s15, [sp, #20]
  420704:	edcd7a02 	fsts	s15, [sp, #8]
  420708:	edcd7a03 	fsts	s15, [sp, #12]
  42070c:	edcd7a04 	fsts	s15, [sp, #16]
  420710:	eb004770 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  420714:	eddd8a02 	flds	s17, [sp, #8]
  420718:	ed9d8a03 	flds	s16, [sp, #12]
  42071c:	eefd8ae8 	ftosizs	s17, s17
  420720:	e1a00004 	mov	r0, r4
  420724:	eb0047e9 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  420728:	e5955000 	ldr	r5, [r5]
  42072c:	e1a00005 	mov	r0, r5
  420730:	eb025327 	bl	4b53d4 <_ZN6Player6decodeEv>
  420734:	e5951b3c 	ldr	r1, [r5, #2876]
  420738:	e1a00004 	mov	r0, r4
  42073c:	e3e0c001 	mvn	ip, #1	; 0x1
  420740:	eebd8ac8 	ftosizs	s16, s16
  420744:	ee182a90 	fmrs	r2, s17
  420748:	e58dc000 	str	ip, [sp]
  42074c:	ee183a10 	fmrs	r3, s16
  420750:	eb0048c9 	bl	432a7c <_ZNK10HudElement13drawBigNumberEiiii>
  420754:	e1a00004 	mov	r0, r4
  420758:	eb004881 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  42075c:	e28dd018 	add	sp, sp, #24	; 0x18
  420760:	ecbd8b02 	vldmia	sp!, {d8}
  420764:	e8bd8070 	pop	{r4, r5, r6, pc}
  420768:	00000000 	.word	0x00000000
  42076c:	00a68528 	.word	0x00a68528
