/* _ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle
 * MissionConditionSetUsUpTheBomb::MissionConditionSetUsUpTheBomb(int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13381
 * Address: 0x0047e91c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13381
 * Status: analysis listing
 */

0047e91c <_ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle>:
  47e91c:	e92d4070 	push	{r4, r5, r6, lr}
  47e920:	e1a06002 	mov	r6, r2
  47e924:	e59f4028 	ldr	r4, [pc, #40]	; 47e954 <_ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle+0x38>
  47e928:	e3e02000 	mvn	r2, #0	; 0x0
  47e92c:	e1a05000 	mov	r5, r0
  47e930:	ebfffc00 	bl	47d938 <_ZN23MissionConditionBeQuickC2Eii>
  47e934:	e59f301c 	ldr	r3, [pc, #28]	; 47e958 <_ZN30MissionConditionSetUsUpTheBombC1EiP7Vehicle+0x3c>
  47e938:	e08f4004 	add	r4, pc, r4
  47e93c:	e585600c 	str	r6, [r5, #12]
  47e940:	e1a00005 	mov	r0, r5
  47e944:	e7943003 	ldr	r3, [r4, r3]
  47e948:	e2833008 	add	r3, r3, #8	; 0x8
  47e94c:	e5853000 	str	r3, [r5]
  47e950:	e8bd8070 	pop	{r4, r5, r6, pc}
  47e954:	00a06b6c 	.word	0x00a06b6c
  47e958:	00002520 	.word	0x00002520
