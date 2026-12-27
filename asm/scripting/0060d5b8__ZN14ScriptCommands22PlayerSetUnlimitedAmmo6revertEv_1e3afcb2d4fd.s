/* _ZN14ScriptCommands22PlayerSetUnlimitedAmmo6revertEv
 * ScriptCommands::PlayerSetUnlimitedAmmo::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21424
 * Address: 0x0060d5b8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21424
 * Status: analysis listing
 */

0060d5b8 <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo6revertEv>:
  60d5b8:	e92d4010 	push	{r4, lr}
  60d5bc:	e1a04000 	mov	r4, r0
  60d5c0:	ebf60e17 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  60d5c4:	e59f3018 	ldr	r3, [pc, #24]	; 60d5e4 <_ZN14ScriptCommands22PlayerSetUnlimitedAmmo6revertEv+0x2c>
  60d5c8:	e5d42010 	ldrb	r2, [r4, #16]
  60d5cc:	e79f3003 	ldr	r3, [pc, r3]
  60d5d0:	e2222001 	eor	r2, r2, #1	; 0x1
  60d5d4:	e5933000 	ldr	r3, [r3]
  60d5d8:	e5931700 	ldr	r1, [r3, #1792]
  60d5dc:	e8bd4010 	pop	{r4, lr}
  60d5e0:	eaf8f84f 	b	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  60d5e4:	0087b620 	.word	0x0087b620
