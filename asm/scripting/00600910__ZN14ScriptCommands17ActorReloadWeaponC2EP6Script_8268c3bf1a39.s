/* _ZN14ScriptCommands17ActorReloadWeaponC2EP6Script
 * ScriptCommands::ActorReloadWeapon::ActorReloadWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9652
 * Address: 0x00600910  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9652
 * Status: analysis listing
 */

00600910 <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script>:
  600910:	e59f2040 	ldr	r2, [pc, #64]	; 600958 <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script+0x48>
  600914:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600918:	e59fc03c 	ldr	ip, [pc, #60]	; 60095c <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script+0x4c>
  60091c:	e59f403c 	ldr	r4, [pc, #60]	; 600960 <_ZN14ScriptCommands17ActorReloadWeaponC2EP6Script+0x50>
  600920:	e08f2002 	add	r2, pc, r2
  600924:	e5801004 	str	r1, [r0, #4]
  600928:	e792c00c 	ldr	ip, [r2, ip]
  60092c:	e7924004 	ldr	r4, [r2, r4]
  600930:	e3a02000 	mov	r2, #0	; 0x0
  600934:	e580200c 	str	r2, [r0, #12]
  600938:	e28c2040 	add	r2, ip, #64	; 0x40
  60093c:	e284400c 	add	r4, r4, #12	; 0xc
  600940:	e28cc008 	add	ip, ip, #8	; 0x8
  600944:	e5804010 	str	r4, [r0, #16]
  600948:	e5802008 	str	r2, [r0, #8]
  60094c:	e580c000 	str	ip, [r0]
  600950:	e8bd0010 	pop	{r4}
  600954:	e12fff1e 	bx	lr
  600958:	00884b84 	.word	0x00884b84
  60095c:	00003a68 	.word	0x00003a68
  600960:	000041b8 	.word	0x000041b8
