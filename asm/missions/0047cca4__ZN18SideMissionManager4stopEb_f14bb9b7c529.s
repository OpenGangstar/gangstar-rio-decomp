/* _ZN18SideMissionManager4stopEb
 * SideMissionManager::stop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12795
 * Address: 0x0047cca4  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 12795
 * Status: analysis listing
 */

0047cca4 <_ZN18SideMissionManager4stopEb>:
  47cca4:	e92d4030 	push	{r4, r5, lr}
  47cca8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47ccac:	e1a05000 	mov	r5, r0
  47ccb0:	eb0000f0 	bl	47d078 <_ZN18SideMissionManager15isInSideMissionEv>
  47ccb4:	e3500000 	cmp	r0, #0	; 0x0
  47ccb8:	0a000024 	beq	47cd50 <_ZN18SideMissionManager4stopEb+0xac>
  47ccbc:	e59f3094 	ldr	r3, [pc, #148]	; 47cd58 <_ZN18SideMissionManager4stopEb+0xb4>
  47ccc0:	e79f4003 	ldr	r4, [pc, r3]
  47ccc4:	e5940000 	ldr	r0, [r4]
  47ccc8:	e3500000 	cmp	r0, #0	; 0x0
  47cccc:	0a000003 	beq	47cce0 <_ZN18SideMissionManager4stopEb+0x3c>
  47ccd0:	e1a01005 	mov	r1, r5
  47ccd4:	ebfffd63 	bl	47c268 <_ZN11SideMission4stopEb>
  47ccd8:	e3a03000 	mov	r3, #0	; 0x0
  47ccdc:	e5843000 	str	r3, [r4]
  47cce0:	ebfc4f49 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47cce4:	e5903004 	ldr	r3, [r0, #4]
  47cce8:	e3530000 	cmp	r3, #0	; 0x0
  47ccec:	0a000007 	beq	47cd10 <_ZN18SideMissionManager4stopEb+0x6c>
  47ccf0:	ebfc4f45 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ccf4:	e3a0c000 	mov	ip, #0	; 0x0
  47ccf8:	e1a0100c 	mov	r1, ip
  47ccfc:	e1a0200c 	mov	r2, ip
  47cd00:	e1a0300c 	mov	r3, ip
  47cd04:	e5900004 	ldr	r0, [r0, #4]
  47cd08:	e58dc000 	str	ip, [sp]
  47cd0c:	eb0501af 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47cd10:	ebfc3778 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47cd14:	e3a01000 	mov	r1, #0	; 0x0
  47cd18:	ebfe9d8e 	bl	424358 <_ZN11CHudManager13toggleRadioCBEb>
  47cd1c:	ebfed168 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47cd20:	e1a04000 	mov	r4, r0
  47cd24:	e5900000 	ldr	r0, [r0]
  47cd28:	ebfece06 	bl	430548 <_ZN3GPS5cleanEv>
  47cd2c:	e5943044 	ldr	r3, [r4, #68]
  47cd30:	e5843048 	str	r3, [r4, #72]
  47cd34:	ebfed162 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47cd38:	e3a01000 	mov	r1, #0	; 0x0
  47cd3c:	ebfed1ef 	bl	431500 <_ZN10GPSManager14showMissionGPSEb>
  47cd40:	e59f3014 	ldr	r3, [pc, #20]	; 47cd5c <_ZN18SideMissionManager4stopEb+0xb8>
  47cd44:	e3a02000 	mov	r2, #0	; 0x0
  47cd48:	e79f3003 	ldr	r3, [pc, r3]
  47cd4c:	e5832000 	str	r2, [r3]
  47cd50:	e28dd00c 	add	sp, sp, #12	; 0xc
  47cd54:	e8bd8030 	pop	{r4, r5, pc}
  47cd58:	00a0ae1c 	.word	0x00a0ae1c
  47cd5c:	00a0b8e8 	.word	0x00a0b8e8
