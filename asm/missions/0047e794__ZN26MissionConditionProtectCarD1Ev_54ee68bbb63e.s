/* _ZN26MissionConditionProtectCarD1Ev
 * MissionConditionProtectCar::~MissionConditionProtectCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36363
 * Address: 0x0047e794  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36363
 * Status: analysis listing
 */

0047e794 <_ZN26MissionConditionProtectCarD1Ev>:
  47e794:	e59f3028 	ldr	r3, [pc, #40]	; 47e7c4 <_ZN26MissionConditionProtectCarD1Ev+0x30>
  47e798:	e59f2028 	ldr	r2, [pc, #40]	; 47e7c8 <_ZN26MissionConditionProtectCarD1Ev+0x34>
  47e79c:	e08f3003 	add	r3, pc, r3
  47e7a0:	e92d4010 	push	{r4, lr}
  47e7a4:	e7932002 	ldr	r2, [r3, r2]
  47e7a8:	e1a04000 	mov	r4, r0
  47e7ac:	e2822008 	add	r2, r2, #8	; 0x8
  47e7b0:	e5802000 	str	r2, [r0]
  47e7b4:	ebfc30cf 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47e7b8:	ebfe96d0 	bl	424300 <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  47e7bc:	e1a00004 	mov	r0, r4
  47e7c0:	e8bd8010 	pop	{r4, pc}
  47e7c4:	00a06d08 	.word	0x00a06d08
  47e7c8:	00002628 	.word	0x00002628
