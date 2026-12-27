/* _ZN6Player16switchConsumableEib
 * Player::switchConsumable(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15506
 * Address: 0x004b93f8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 15506
 * Status: analysis listing
 */

004b93f8 <_ZN6Player16switchConsumableEib>:
  4b93f8:	e3510000 	cmp	r1, #0	; 0x0
  4b93fc:	e92d4010 	push	{r4, lr}
  4b9400:	e1a04000 	mov	r4, r0
  4b9404:	da000006 	ble	4b9424 <_ZN6Player16switchConsumableEib+0x2c>
  4b9408:	e3e01000 	mvn	r1, #0	; 0x0
  4b940c:	ebffffed 	bl	4b93c8 <_ZN6Player21getNextConsumableTypeEi>
  4b9410:	e1a01000 	mov	r1, r0
  4b9414:	e5840b64 	str	r0, [r4, #2916]
  4b9418:	e1a00004 	mov	r0, r4
  4b941c:	e8bd4010 	pop	{r4, lr}
  4b9420:	ea000004 	b	4b9438 <_ZN6Player13setConsumableEN14ConsumableType4EnumE>
  4b9424:	e3e01000 	mvn	r1, #0	; 0x0
  4b9428:	ebffffec 	bl	4b93e0 <_ZN6Player21getPrevConsumableTypeEi>
  4b942c:	e1a01000 	mov	r1, r0
  4b9430:	e5840b64 	str	r0, [r4, #2916]
  4b9434:	eafffff7 	b	4b9418 <_ZN6Player16switchConsumableEib+0x20>
