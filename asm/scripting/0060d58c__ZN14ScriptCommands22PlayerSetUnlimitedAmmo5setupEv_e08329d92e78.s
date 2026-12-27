/* _ZN14ScriptCommands22PlayerSetUnlimitedAmmo5setupEv
 * ScriptCommands::PlayerSetUnlimitedAmmo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28364
 * Address: 0x0060d58c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28364
 * Status: analysis listing
 */

0060d58c <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo5setupEv>:
  60d58c:	e92d4010 	push	{r4, lr}
  60d590:	e1a04000 	mov	r4, r0
  60d594:	ebf60e22 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  60d598:	e59f3014 	ldr	r3, [pc, #20]	; 60d5b4 <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo5setupEv+0x28>
  60d59c:	e5d42010 	ldrb	r2, [r4, #16]
  60d5a0:	e79f3003 	ldr	r3, [pc, r3]
  60d5a4:	e5933000 	ldr	r3, [r3]
  60d5a8:	e5931700 	ldr	r1, [r3, #1792]
  60d5ac:	e8bd4010 	pop	{r4, lr}
  60d5b0:	eaf8f85b 	b	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  60d5b4:	0087b64c 	.word	0x0087b64c
