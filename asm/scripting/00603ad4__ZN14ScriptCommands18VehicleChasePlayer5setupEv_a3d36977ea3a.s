/* _ZN14ScriptCommands18VehicleChasePlayer5setupEv
 * ScriptCommands::VehicleChasePlayer::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18217
 * Address: 0x00603ad4  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18217
 * Status: analysis listing
 */

00603ad4 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv>:
  603ad4:	e92d4070 	push	{r4, r5, r6, lr}
  603ad8:	e2801010 	add	r1, r0, #16	; 0x10
  603adc:	e1a05000 	mov	r5, r0
  603ae0:	e5900004 	ldr	r0, [r0, #4]
  603ae4:	ebf9fbe4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603ae8:	e2851014 	add	r1, r5, #20	; 0x14
  603aec:	e1a04000 	mov	r4, r0
  603af0:	e5950004 	ldr	r0, [r5, #4]
  603af4:	ebf9fbe0 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603af8:	e59f30ac 	ldr	r3, [pc, #172]	; 603bac <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0xd8>
  603afc:	e79f3003 	ldr	r3, [pc, r3]
  603b00:	e5935000 	ldr	r5, [r3]
  603b04:	e1a06000 	mov	r6, r0
  603b08:	e1a00004 	mov	r0, r4
  603b0c:	ebf721b8 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  603b10:	e3500000 	cmp	r0, #0	; 0x0
  603b14:	1a000009 	bne	603b40 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0x6c>
  603b18:	e1a00004 	mov	r0, r4
  603b1c:	e5943000 	ldr	r3, [r4]
  603b20:	e1a0e00f 	mov	lr, pc
  603b24:	e593f010 	ldr	pc, [r3, #16]
  603b28:	e1a01006 	mov	r1, r6
  603b2c:	e5943000 	ldr	r3, [r4]
  603b30:	e1a00004 	mov	r0, r4
  603b34:	e3a02001 	mov	r2, #1	; 0x1
  603b38:	e1a0e00f 	mov	lr, pc
  603b3c:	e593f1dc 	ldr	pc, [r3, #476]
  603b40:	e1a00004 	mov	r0, r4
  603b44:	e3a01000 	mov	r1, #0	; 0x0
  603b48:	ebfdc7c0 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  603b4c:	e1a00004 	mov	r0, r4
  603b50:	e1a01005 	mov	r1, r5
  603b54:	e3a02001 	mov	r2, #1	; 0x1
  603b58:	ebfddf82 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  603b5c:	e1a00004 	mov	r0, r4
  603b60:	e5845960 	str	r5, [r4, #2400]
  603b64:	e3a01000 	mov	r1, #0	; 0x0
  603b68:	ebfe3837 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  603b6c:	e1a00004 	mov	r0, r4
  603b70:	e5943000 	ldr	r3, [r4]
  603b74:	e3a0109b 	mov	r1, #155	; 0x9b
  603b78:	e3a02001 	mov	r2, #1	; 0x1
  603b7c:	e1a0e00f 	mov	lr, pc
  603b80:	e593f028 	ldr	pc, [r3, #40]
  603b84:	e1a00004 	mov	r0, r4
  603b88:	e3a01057 	mov	r1, #87	; 0x57
  603b8c:	e5943000 	ldr	r3, [r4]
  603b90:	e3a02001 	mov	r2, #1	; 0x1
  603b94:	e1a0e00f 	mov	lr, pc
  603b98:	e593f028 	ldr	pc, [r3, #40]
  603b9c:	e1a00004 	mov	r0, r4
  603ba0:	e3a01001 	mov	r1, #1	; 0x1
  603ba4:	e8bd4070 	pop	{r4, r5, r6, lr}
  603ba8:	eafd9c28 	b	56ac50 <_ZN9Character18setDriveRecklesslyEb>
  603bac:	008850f0 	.word	0x008850f0
