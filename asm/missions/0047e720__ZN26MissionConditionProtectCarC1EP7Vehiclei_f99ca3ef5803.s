/* _ZN26MissionConditionProtectCarC1EP7Vehiclei
 * MissionConditionProtectCar::MissionConditionProtectCar(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6905
 * Address: 0x0047e720  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6905
 * Status: analysis listing
 */

0047e720 <_ZN26MissionConditionProtectCarC1EP7Vehiclei>:
  47e720:	e59f302c 	ldr	r3, [pc, #44]	; 47e754 <_ZN26MissionConditionProtectCarC1EP7Vehiclei+0x34>
  47e724:	e92d4010 	push	{r4, lr}
  47e728:	e1a04000 	mov	r4, r0
  47e72c:	e59f0024 	ldr	r0, [pc, #36]	; 47e758 <_ZN26MissionConditionProtectCarC1EP7Vehiclei+0x38>
  47e730:	e08f3003 	add	r3, pc, r3
  47e734:	e9840006 	stmib	r4, {r1, r2}
  47e738:	e7930000 	ldr	r0, [r3, r0]
  47e73c:	e2800008 	add	r0, r0, #8	; 0x8
  47e740:	e5840000 	str	r0, [r4]
  47e744:	ebfc30eb 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47e748:	ebfe96ea 	bl	4242f8 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>
  47e74c:	e1a00004 	mov	r0, r4
  47e750:	e8bd8010 	pop	{r4, pc}
  47e754:	00a06d74 	.word	0x00a06d74
  47e758:	00002628 	.word	0x00002628
