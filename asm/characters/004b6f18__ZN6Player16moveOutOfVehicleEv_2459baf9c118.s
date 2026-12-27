/* _ZN6Player16moveOutOfVehicleEv
 * Player::moveOutOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33141
 * Address: 0x004b6f18  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 33141
 * Status: analysis listing
 */

004b6f18 <_ZN6Player16moveOutOfVehicleEv>:
  4b6f18:	e92d4010 	push	{r4, lr}
  4b6f1c:	e5903884 	ldr	r3, [r0, #2180]
  4b6f20:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b6f24:	e1a04000 	mov	r4, r0
  4b6f28:	e3530000 	cmp	r3, #0	; 0x0
  4b6f2c:	0a00001a 	beq	4b6f9c <_ZN6Player16moveOutOfVehicleEv+0x84>
  4b6f30:	eb02cf73 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b6f34:	e3500000 	cmp	r0, #0	; 0x0
  4b6f38:	1a000005 	bne	4b6f54 <_ZN6Player16moveOutOfVehicleEv+0x3c>
  4b6f3c:	e1a00004 	mov	r0, r4
  4b6f40:	eb03321b 	bl	5837b4 <_ZN9Character16moveOutOfVehicleEv>
  4b6f44:	e3a00001 	mov	r0, #1	; 0x1
  4b6f48:	e28dd008 	add	sp, sp, #8	; 0x8
  4b6f4c:	e8bd4010 	pop	{r4, lr}
  4b6f50:	eaff1753 	b	47cca4 <_ZN18SideMissionManager4stopEb>
  4b6f54:	eb012992 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b6f58:	e590301c 	ldr	r3, [r0, #28]
  4b6f5c:	e3530000 	cmp	r3, #0	; 0x0
  4b6f60:	0afffff5 	beq	4b6f3c <_ZN6Player16moveOutOfVehicleEv+0x24>
  4b6f64:	eb01298e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b6f68:	e5943884 	ldr	r3, [r4, #2180]
  4b6f6c:	e590201c 	ldr	r2, [r0, #28]
  4b6f70:	e5922004 	ldr	r2, [r2, #4]
  4b6f74:	e1530002 	cmp	r3, r2
  4b6f78:	1affffef 	bne	4b6f3c <_ZN6Player16moveOutOfVehicleEv+0x24>
  4b6f7c:	eb012988 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b6f80:	e3a0c000 	mov	ip, #0	; 0x0
  4b6f84:	e1a0100c 	mov	r1, ip
  4b6f88:	e1a02004 	mov	r2, r4
  4b6f8c:	e3a03000 	mov	r3, #0	; 0x0
  4b6f90:	e58dc000 	str	ip, [sp]
  4b6f94:	eb012cc9 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4b6f98:	eaffffe7 	b	4b6f3c <_ZN6Player16moveOutOfVehicleEv+0x24>
  4b6f9c:	e28dd008 	add	sp, sp, #8	; 0x8
  4b6fa0:	e8bd8010 	pop	{r4, pc}
