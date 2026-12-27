/* _ZN14ScriptCommands14SystemPushMenu5setupEv
 * ScriptCommands::SystemPushMenu::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25953
 * Address: 0x006123a8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25953
 * Status: analysis listing
 */

006123a8 <_ZN14ScriptCommands14SystemPushMenu5setupEv>:
  6123a8:	e92d4070 	push	{r4, r5, r6, lr}
  6123ac:	e5905010 	ldr	r5, [r0, #16]
  6123b0:	e3550000 	cmp	r5, #0	; 0x0
  6123b4:	1a000002 	bne	6123c4 <_ZN14ScriptCommands14SystemPushMenu5setupEv+0x1c>
  6123b8:	ebf5fac7 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  6123bc:	e8bd4070 	pop	{r4, r5, r6, lr}
  6123c0:	ea000fce 	b	616300 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v>
  6123c4:	e3550001 	cmp	r5, #1	; 0x1
  6123c8:	18bd8070 	popne	{r4, r5, r6, pc}
  6123cc:	ebf5fac2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  6123d0:	e59f102c 	ldr	r1, [pc, #44]	; 612404 <_ZN14ScriptCommands14SystemPushMenu5setupEv+0x5c>
  6123d4:	e1a03005 	mov	r3, r5
  6123d8:	e3a0205f 	mov	r2, #95	; 0x5f
  6123dc:	e08f1001 	add	r1, pc, r1
  6123e0:	e1a04000 	mov	r4, r0
  6123e4:	e3a00058 	mov	r0, #88	; 0x58
  6123e8:	ebf5e7af 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6123ec:	e1a05000 	mov	r5, r0
  6123f0:	ebf6b2b5 	bl	3beecc <_ZN16GSCustomShopMenuC1Ev>
  6123f4:	e1a00004 	mov	r0, r4
  6123f8:	e1a01005 	mov	r1, r5
  6123fc:	e8bd4070 	pop	{r4, r5, r6, lr}
  612400:	eaf64f7f 	b	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  612404:	00718074 	.word	0x00718074
