/* _ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle
 * MissionConditionSetUsUpTheBomb::MissionConditionSetUsUpTheBomb(int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8873
 * Address: 0x0047e8dc  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8873
 * Status: analysis listing
 */

0047e8dc <_ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle>:
  47e8dc:	e92d4070 	push	{r4, r5, r6, lr}
  47e8e0:	e1a06002 	mov	r6, r2
  47e8e4:	e59f4028 	ldr	r4, [pc, #40]	; 47e914 <_ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle+0x38>
  47e8e8:	e3e02000 	mvn	r2, #0	; 0x0
  47e8ec:	e1a05000 	mov	r5, r0
  47e8f0:	ebfffc10 	bl	47d938 <_ZN23MissionConditionBeQuickC2Eii>
  47e8f4:	e59f301c 	ldr	r3, [pc, #28]	; 47e918 <_ZN30MissionConditionSetUsUpTheBombC2EiP7Vehicle+0x3c>
  47e8f8:	e08f4004 	add	r4, pc, r4
  47e8fc:	e585600c 	str	r6, [r5, #12]
  47e900:	e1a00005 	mov	r0, r5
  47e904:	e7943003 	ldr	r3, [r4, r3]
  47e908:	e2833008 	add	r3, r3, #8	; 0x8
  47e90c:	e5853000 	str	r3, [r5]
  47e910:	e8bd8070 	pop	{r4, r5, r6, pc}
  47e914:	00a06bac 	.word	0x00a06bac
  47e918:	00002520 	.word	0x00002520
