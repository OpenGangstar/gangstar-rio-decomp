/* _ZN26MissionConditionProtectCarD2Ev
 * MissionConditionProtectCar::~MissionConditionProtectCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34811
 * Address: 0x0047e75c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34811
 * Status: analysis listing
 */

0047e75c <_ZN26MissionConditionProtectCarD2Ev>:
  47e75c:	e59f3028 	ldr	r3, [pc, #40]	; 47e78c <_ZN26MissionConditionProtectCarD2Ev+0x30>
  47e760:	e59f2028 	ldr	r2, [pc, #40]	; 47e790 <_ZN26MissionConditionProtectCarD2Ev+0x34>
  47e764:	e08f3003 	add	r3, pc, r3
  47e768:	e92d4010 	push	{r4, lr}
  47e76c:	e7932002 	ldr	r2, [r3, r2]
  47e770:	e1a04000 	mov	r4, r0
  47e774:	e2822008 	add	r2, r2, #8	; 0x8
  47e778:	e5802000 	str	r2, [r0]
  47e77c:	ebfc30dd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47e780:	ebfe96de 	bl	424300 <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  47e784:	e1a00004 	mov	r0, r4
  47e788:	e8bd8010 	pop	{r4, pc}
  47e78c:	00a06d40 	.word	0x00a06d40
  47e790:	00002628 	.word	0x00002628
