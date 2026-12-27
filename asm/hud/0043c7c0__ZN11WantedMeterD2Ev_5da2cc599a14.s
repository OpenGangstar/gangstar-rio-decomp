/* _ZN11WantedMeterD2Ev
 * WantedMeter::~WantedMeter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24865
 * Address: 0x0043c7c0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24865
 * Status: analysis listing
 */

0043c7c0 <_ZN11WantedMeterD2Ev>:
  43c7c0:	e59f2030 	ldr	r2, [pc, #48]	; 43c7f8 <_ZN11WantedMeterD2Ev+0x38>
  43c7c4:	e59f3030 	ldr	r3, [pc, #48]	; 43c7fc <_ZN11WantedMeterD2Ev+0x3c>
  43c7c8:	e08f2002 	add	r2, pc, r2
  43c7cc:	e92d4010 	push	{r4, lr}
  43c7d0:	e7923003 	ldr	r3, [r2, r3]
  43c7d4:	e1a04000 	mov	r4, r0
  43c7d8:	e2832080 	add	r2, r3, #128	; 0x80
  43c7dc:	e580200c 	str	r2, [r0, #12]
  43c7e0:	e2832008 	add	r2, r3, #8	; 0x8
  43c7e4:	e2833060 	add	r3, r3, #96	; 0x60
  43c7e8:	e880000c 	stm	r0, {r2, r3}
  43c7ec:	ebffd70e 	bl	43242c <_ZN10HudElementD2Ev>
  43c7f0:	e1a00004 	mov	r0, r4
  43c7f4:	e8bd8010 	pop	{r4, pc}
  43c7f8:	00a48cdc 	.word	0x00a48cdc
  43c7fc:	00001530 	.word	0x00001530
