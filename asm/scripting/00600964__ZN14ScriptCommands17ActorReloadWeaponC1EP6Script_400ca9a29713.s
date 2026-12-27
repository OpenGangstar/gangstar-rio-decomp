/* _ZN14ScriptCommands17ActorReloadWeaponC1EP6Script
 * ScriptCommands::ActorReloadWeapon::ActorReloadWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30815
 * Address: 0x00600964  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30815
 * Status: analysis listing
 */

00600964 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script>:
  600964:	e59f2040 	ldr	r2, [pc, #64]	; 6009ac <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script+0x48>
  600968:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60096c:	e59fc03c 	ldr	ip, [pc, #60]	; 6009b0 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script+0x4c>
  600970:	e59f403c 	ldr	r4, [pc, #60]	; 6009b4 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script+0x50>
  600974:	e08f2002 	add	r2, pc, r2
  600978:	e5801004 	str	r1, [r0, #4]
  60097c:	e792c00c 	ldr	ip, [r2, ip]
  600980:	e7924004 	ldr	r4, [r2, r4]
  600984:	e3a02000 	mov	r2, #0	; 0x0
  600988:	e580200c 	str	r2, [r0, #12]
  60098c:	e28c2040 	add	r2, ip, #64	; 0x40
  600990:	e284400c 	add	r4, r4, #12	; 0xc
  600994:	e28cc008 	add	ip, ip, #8	; 0x8
  600998:	e5804010 	str	r4, [r0, #16]
  60099c:	e5802008 	str	r2, [r0, #8]
  6009a0:	e580c000 	str	ip, [r0]
  6009a4:	e8bd0010 	pop	{r4}
  6009a8:	e12fff1e 	bx	lr
  6009ac:	00884b30 	.word	0x00884b30
  6009b0:	00003a68 	.word	0x00003a68
  6009b4:	000041b8 	.word	0x000041b8
