/* _ZN11Application9PostInit2Ev
 * Application::PostInit2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18220
 * Address: 0x003952d0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 18220
 * Status: analysis listing
 */

003952d0 <_ZN11Application9PostInit2Ev>:
  3952d0:	e92d4010 	push	{r4, lr}
  3952d4:	ebffd607 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3952d8:	eb022dc1 	bl	4209e4 <_ZN11CHudManager4loadEv>
  3952dc:	e59f3028 	ldr	r3, [pc, #40]	; 39530c <_ZN11Application9PostInit2Ev+0x3c>
  3952e0:	e79f3003 	ldr	r3, [pc, r3]
  3952e4:	e5934000 	ldr	r4, [r3]
  3952e8:	ebffd602 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3952ec:	e1a01000 	mov	r1, r0
  3952f0:	e1a00004 	mov	r0, r4
  3952f4:	eb000c1f 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  3952f8:	e59f3010 	ldr	r3, [pc, #16]	; 395310 <_ZN11Application9PostInit2Ev+0x40>
  3952fc:	e3a02001 	mov	r2, #1	; 0x1
  395300:	e79f3003 	ldr	r3, [pc, r3]
  395304:	e5c32000 	strb	r2, [r3]
  395308:	e8bd8010 	pop	{r4, pc}
  39530c:	00af49a4 	.word	0x00af49a4
  395310:	00af3804 	.word	0x00af3804
