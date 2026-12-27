/* _ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb
 * GPSManager::update(glitch::core::vector3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2151
 * Address: 0x00431508  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPSManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2151
 * Status: analysis listing
 */

00431508 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb>:
  431508:	e59f30b0 	ldr	r3, [pc, #176]	; 4315c0 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb+0xb8>
  43150c:	e92d4070 	push	{r4, r5, r6, lr}
  431510:	e79f3003 	ldr	r3, [pc, r3]
  431514:	e1a04000 	mov	r4, r0
  431518:	e1a05002 	mov	r5, r2
  43151c:	e5933000 	ldr	r3, [r3]
  431520:	e1a00003 	mov	r0, r3
  431524:	e5933000 	ldr	r3, [r3]
  431528:	e1a0e00f 	mov	lr, pc
  43152c:	e593f140 	ldr	pc, [r3, #320]
  431530:	e3500000 	cmp	r0, #0	; 0x0
  431534:	08bd8070 	popeq	{r4, r5, r6, pc}
  431538:	e5903050 	ldr	r3, [r0, #80]
  43153c:	e59f1080 	ldr	r1, [pc, #128]	; 4315c4 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb+0xbc>
  431540:	e79f1001 	ldr	r1, [pc, r1]
  431544:	e1a02303 	lsl	r2, r3, #6
  431548:	e5911010 	ldr	r1, [r1, #16]
  43154c:	e0422183 	sub	r2, r2, r3, lsl #3
  431550:	e0812002 	add	r2, r1, r2
  431554:	e5922010 	ldr	r2, [r2, #16]
  431558:	e3520004 	cmp	r2, #4	; 0x4
  43155c:	0a000003 	beq	431570 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb+0x68>
  431560:	e3520005 	cmp	r2, #5	; 0x5
  431564:	0a000001 	beq	431570 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb+0x68>
  431568:	e3530005 	cmp	r3, #5	; 0x5
  43156c:	18bd8070 	popne	{r4, r5, r6, pc}
  431570:	e5940000 	ldr	r0, [r4]
  431574:	ebfffc2f 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  431578:	e3500000 	cmp	r0, #0	; 0x0
  43157c:	1a000007 	bne	4315a0 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb+0x98>
  431580:	e5940004 	ldr	r0, [r4, #4]
  431584:	ebfffc2b 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  431588:	e3500000 	cmp	r0, #0	; 0x0
  43158c:	08bd8070 	popeq	{r4, r5, r6, pc}
  431590:	e5940004 	ldr	r0, [r4, #4]
  431594:	e1a01005 	mov	r1, r5
  431598:	e8bd4070 	pop	{r4, r5, r6, lr}
  43159c:	eafffa1d 	b	42fe18 <_ZN3GPS6updateEb>
  4315a0:	e5940000 	ldr	r0, [r4]
  4315a4:	e1a01005 	mov	r1, r5
  4315a8:	ebfffa1a 	bl	42fe18 <_ZN3GPS6updateEb>
  4315ac:	e5940004 	ldr	r0, [r4, #4]
  4315b0:	ebfffc20 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  4315b4:	e3500000 	cmp	r0, #0	; 0x0
  4315b8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4315bc:	eafffff3 	b	431590 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb+0x88>
  4315c0:	00a576dc 	.word	0x00a576dc
  4315c4:	00a57564 	.word	0x00a57564
