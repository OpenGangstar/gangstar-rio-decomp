/* _ZN6Player29initClosestRentBoatSpawnPointEv
 * Player::initClosestRentBoatSpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5434
 * Address: 0x004b1d98  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 5434
 * Status: analysis listing
 */

004b1d98 <_ZN6Player29initClosestRentBoatSpawnPointEv>:
  4b1d98:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b1d9c:	e1a04000 	mov	r4, r0
  4b1da0:	e24dd024 	sub	sp, sp, #36	; 0x24
  4b1da4:	e1a01004 	mov	r1, r4
  4b1da8:	e28d6014 	add	r6, sp, #20	; 0x14
  4b1dac:	e5943000 	ldr	r3, [r4]
  4b1db0:	e1a00006 	mov	r0, r6
  4b1db4:	e28d5008 	add	r5, sp, #8	; 0x8
  4b1db8:	e1a0e00f 	mov	lr, pc
  4b1dbc:	e593f06c 	ldr	pc, [r3, #108]
  4b1dc0:	e59f3050 	ldr	r3, [pc, #80]	; 4b1e18 <_ZN6Player29initClosestRentBoatSpawnPointEv+0x80>
  4b1dc4:	e3a02002 	mov	r2, #2	; 0x2
  4b1dc8:	e1a01006 	mov	r1, r6
  4b1dcc:	e79f6003 	ldr	r6, [pc, r3]
  4b1dd0:	e1a03002 	mov	r3, r2
  4b1dd4:	e1a00006 	mov	r0, r6
  4b1dd8:	e3a0c001 	mov	ip, #1	; 0x1
  4b1ddc:	e58dc000 	str	ip, [sp]
  4b1de0:	eb004cb1 	bl	4c50ac <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib>
  4b1de4:	e5943000 	ldr	r3, [r4]
  4b1de8:	e1a01004 	mov	r1, r4
  4b1dec:	e1a07000 	mov	r7, r0
  4b1df0:	e1a00005 	mov	r0, r5
  4b1df4:	e1a0e00f 	mov	lr, pc
  4b1df8:	e593f06c 	ldr	pc, [r3, #108]
  4b1dfc:	e1a00006 	mov	r0, r6
  4b1e00:	e1a01005 	mov	r1, r5
  4b1e04:	eb004df6 	bl	4c55e4 <_ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE>
  4b1e08:	e5840cf0 	str	r0, [r4, #3312]
  4b1e0c:	e1a00007 	mov	r0, r7
  4b1e10:	e28dd024 	add	sp, sp, #36	; 0x24
  4b1e14:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b1e18:	009d60cc 	.word	0x009d60cc
