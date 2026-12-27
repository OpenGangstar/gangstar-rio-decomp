/* _ZN6Player21initializeExitVehicleEb
 * Player::initializeExitVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14488
 * Address: 0x004b6cc8  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 14488
 * Status: analysis listing
 */

004b6cc8 <_ZN6Player21initializeExitVehicleEb>:
  4b6cc8:	e92d4070 	push	{r4, r5, r6, lr}
  4b6ccc:	e1a04000 	mov	r4, r0
  4b6cd0:	e5903000 	ldr	r3, [r0]
  4b6cd4:	e1a05001 	mov	r5, r1
  4b6cd8:	e1a0e00f 	mov	lr, pc
  4b6cdc:	e593f140 	ldr	pc, [r3, #320]
  4b6ce0:	eb058717 	bl	618944 <_ZN7Vehicle14resetMaxSpeedsEv>
  4b6ce4:	e5943000 	ldr	r3, [r4]
  4b6ce8:	e1a00004 	mov	r0, r4
  4b6cec:	e1a0e00f 	mov	lr, pc
  4b6cf0:	e593f140 	ldr	pc, [r3, #320]
  4b6cf4:	eb05dbda 	bl	62dc64 <_ZN7Vehicle14clearWithNitroEv>
  4b6cf8:	e1a00004 	mov	r0, r4
  4b6cfc:	e1a01005 	mov	r1, r5
  4b6d00:	eb0333bd 	bl	583bfc <_ZN9Character21initializeExitVehicleEb>
  4b6d04:	e1a00004 	mov	r0, r4
  4b6d08:	eb02cffd 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b6d0c:	e3500000 	cmp	r0, #0	; 0x0
  4b6d10:	08bd8070 	popeq	{r4, r5, r6, pc}
  4b6d14:	ebfb6842 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b6d18:	e5941700 	ldr	r1, [r4, #1792]
  4b6d1c:	ebfe52dd 	bl	44b898 <_ZN13WeaponManager21clearAltVehicleWeaponER11WeaponInfos>
  4b6d20:	e1a00004 	mov	r0, r4
  4b6d24:	e5943000 	ldr	r3, [r4]
  4b6d28:	e1a0e00f 	mov	lr, pc
  4b6d2c:	e593f158 	ldr	pc, [r3, #344]
  4b6d30:	e1a00004 	mov	r0, r4
  4b6d34:	e5943000 	ldr	r3, [r4]
  4b6d38:	e1a0e00f 	mov	lr, pc
  4b6d3c:	e593f200 	ldr	pc, [r3, #512]
  4b6d40:	e59f2068 	ldr	r2, [pc, #104]	; 4b6db0 <_ZN6Player21initializeExitVehicleEb+0xe8>
  4b6d44:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b6d48:	e79f2002 	ldr	r2, [pc, r2]
  4b6d4c:	e3403001 	movt	r3, #1	; 0x1
  4b6d50:	e5922000 	ldr	r2, [r2]
  4b6d54:	e7926003 	ldr	r6, [r2, r3]
  4b6d58:	ebfb67b0 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b6d5c:	eb027eea 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4b6d60:	e1a02005 	mov	r2, r5
  4b6d64:	e2201001 	eor	r1, r0, #1	; 0x1
  4b6d68:	e1a00006 	mov	r0, r6
  4b6d6c:	e6ef1071 	uxtb	r1, r1
  4b6d70:	ebfe1d08 	bl	43e198 <_ZN15CControlManager11exitVehicleEbb>
  4b6d74:	e5943884 	ldr	r3, [r4, #2180]
  4b6d78:	e3530000 	cmp	r3, #0	; 0x0
  4b6d7c:	0a000006 	beq	4b6d9c <_ZN6Player21initializeExitVehicleEb+0xd4>
  4b6d80:	e3a02000 	mov	r2, #0	; 0x0
  4b6d84:	e5c327d9 	strb	r2, [r3, #2009]
  4b6d88:	e5943884 	ldr	r3, [r4, #2180]
  4b6d8c:	e1a00003 	mov	r0, r3
  4b6d90:	e5933000 	ldr	r3, [r3]
  4b6d94:	e1a0e00f 	mov	lr, pc
  4b6d98:	e593f11c 	ldr	pc, [r3, #284]
  4b6d9c:	ebff48e1 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4b6da0:	ebff4aeb 	bl	489954 <_ZN10EnvZoneMgr17StartAmbientSoundEv>
  4b6da4:	ebfb67e1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b6da8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b6dac:	ea02323d 	b	5436a8 <_ZN12SoundManager9stopRadioEv>
  4b6db0:	009d2f3c 	.word	0x009d2f3c
