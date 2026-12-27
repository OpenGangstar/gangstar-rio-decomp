/* _ZN11WantedMeterD1Ev
 * WantedMeter::~WantedMeter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22185
 * Address: 0x0043c808  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22185
 * Status: analysis listing
 */

0043c808 <_ZN11WantedMeterD1Ev>:
  43c808:	e59f2030 	ldr	r2, [pc, #48]	; 43c840 <_ZN11WantedMeterD1Ev+0x38>
  43c80c:	e59f3030 	ldr	r3, [pc, #48]	; 43c844 <_ZN11WantedMeterD1Ev+0x3c>
  43c810:	e08f2002 	add	r2, pc, r2
  43c814:	e92d4010 	push	{r4, lr}
  43c818:	e7923003 	ldr	r3, [r2, r3]
  43c81c:	e1a04000 	mov	r4, r0
  43c820:	e2832080 	add	r2, r3, #128	; 0x80
  43c824:	e580200c 	str	r2, [r0, #12]
  43c828:	e2832008 	add	r2, r3, #8	; 0x8
  43c82c:	e2833060 	add	r3, r3, #96	; 0x60
  43c830:	e880000c 	stm	r0, {r2, r3}
  43c834:	ebffd6fc 	bl	43242c <_ZN10HudElementD2Ev>
  43c838:	e1a00004 	mov	r0, r4
  43c83c:	e8bd8010 	pop	{r4, pc}
  43c840:	00a48c94 	.word	0x00a48c94
  43c844:	00001530 	.word	0x00001530
