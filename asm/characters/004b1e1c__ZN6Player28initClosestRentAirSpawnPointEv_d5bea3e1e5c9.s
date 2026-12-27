/* _ZN6Player28initClosestRentAirSpawnPointEv
 * Player::initClosestRentAirSpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34106
 * Address: 0x004b1e1c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 34106
 * Status: analysis listing
 */

004b1e1c <_ZN6Player28initClosestRentAirSpawnPointEv>:
  4b1e1c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b1e20:	e1a04000 	mov	r4, r0
  4b1e24:	e24dd024 	sub	sp, sp, #36	; 0x24
  4b1e28:	e1a01004 	mov	r1, r4
  4b1e2c:	e28d6014 	add	r6, sp, #20	; 0x14
  4b1e30:	e5943000 	ldr	r3, [r4]
  4b1e34:	e1a00006 	mov	r0, r6
  4b1e38:	e28d5008 	add	r5, sp, #8	; 0x8
  4b1e3c:	e1a0e00f 	mov	lr, pc
  4b1e40:	e593f06c 	ldr	pc, [r3, #108]
  4b1e44:	e59f3050 	ldr	r3, [pc, #80]	; 4b1e9c <_ZN6Player28initClosestRentAirSpawnPointEv+0x80>
  4b1e48:	e1a01006 	mov	r1, r6
  4b1e4c:	e3a02002 	mov	r2, #2	; 0x2
  4b1e50:	e79f6003 	ldr	r6, [pc, r3]
  4b1e54:	e3a03004 	mov	r3, #4	; 0x4
  4b1e58:	e1a00006 	mov	r0, r6
  4b1e5c:	e3a0c001 	mov	ip, #1	; 0x1
  4b1e60:	e58dc000 	str	ip, [sp]
  4b1e64:	eb004c90 	bl	4c50ac <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib>
  4b1e68:	e5943000 	ldr	r3, [r4]
  4b1e6c:	e1a01004 	mov	r1, r4
  4b1e70:	e1a07000 	mov	r7, r0
  4b1e74:	e1a00005 	mov	r0, r5
  4b1e78:	e1a0e00f 	mov	lr, pc
  4b1e7c:	e593f06c 	ldr	pc, [r3, #108]
  4b1e80:	e1a00006 	mov	r0, r6
  4b1e84:	e1a01005 	mov	r1, r5
  4b1e88:	eb004e1b 	bl	4c56fc <_ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE>
  4b1e8c:	e5840cf4 	str	r0, [r4, #3316]
  4b1e90:	e1a00007 	mov	r0, r7
  4b1e94:	e28dd024 	add	sp, sp, #36	; 0x24
  4b1e98:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b1e9c:	009d6048 	.word	0x009d6048
