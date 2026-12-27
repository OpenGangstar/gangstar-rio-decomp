/* _ZN26MissionConditionProtectCarC2EP7Vehiclei
 * MissionConditionProtectCar::MissionConditionProtectCar(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28378
 * Address: 0x0047e6e4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28378
 * Status: analysis listing
 */

0047e6e4 <_ZN26MissionConditionProtectCarC2EP7Vehiclei>:
  47e6e4:	e59f302c 	ldr	r3, [pc, #44]	; 47e718 <_ZN26MissionConditionProtectCarC2EP7Vehiclei+0x34>
  47e6e8:	e92d4010 	push	{r4, lr}
  47e6ec:	e1a04000 	mov	r4, r0
  47e6f0:	e59f0024 	ldr	r0, [pc, #36]	; 47e71c <_ZN26MissionConditionProtectCarC2EP7Vehiclei+0x38>
  47e6f4:	e08f3003 	add	r3, pc, r3
  47e6f8:	e9840006 	stmib	r4, {r1, r2}
  47e6fc:	e7930000 	ldr	r0, [r3, r0]
  47e700:	e2800008 	add	r0, r0, #8	; 0x8
  47e704:	e5840000 	str	r0, [r4]
  47e708:	ebfc30fa 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47e70c:	ebfe96f9 	bl	4242f8 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>
  47e710:	e1a00004 	mov	r0, r4
  47e714:	e8bd8010 	pop	{r4, pc}
  47e718:	00a06db0 	.word	0x00a06db0
  47e71c:	00002628 	.word	0x00002628
