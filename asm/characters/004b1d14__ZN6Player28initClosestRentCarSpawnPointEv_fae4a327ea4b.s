/* _ZN6Player28initClosestRentCarSpawnPointEv
 * Player::initClosestRentCarSpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7169
 * Address: 0x004b1d14  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7169
 * Status: analysis listing
 */

004b1d14 <_ZN6Player28initClosestRentCarSpawnPointEv>:
  4b1d14:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b1d18:	e1a04000 	mov	r4, r0
  4b1d1c:	e24dd024 	sub	sp, sp, #36	; 0x24
  4b1d20:	e1a01004 	mov	r1, r4
  4b1d24:	e28d6014 	add	r6, sp, #20	; 0x14
  4b1d28:	e5943000 	ldr	r3, [r4]
  4b1d2c:	e1a00006 	mov	r0, r6
  4b1d30:	e28d5008 	add	r5, sp, #8	; 0x8
  4b1d34:	e1a0e00f 	mov	lr, pc
  4b1d38:	e593f06c 	ldr	pc, [r3, #108]
  4b1d3c:	e59f3050 	ldr	r3, [pc, #80]	; 4b1d94 <_ZN6Player28initClosestRentCarSpawnPointEv+0x80>
  4b1d40:	e3a0c001 	mov	ip, #1	; 0x1
  4b1d44:	e1a01006 	mov	r1, r6
  4b1d48:	e79f6003 	ldr	r6, [pc, r3]
  4b1d4c:	e3a02002 	mov	r2, #2	; 0x2
  4b1d50:	e1a0300c 	mov	r3, ip
  4b1d54:	e1a00006 	mov	r0, r6
  4b1d58:	e58dc000 	str	ip, [sp]
  4b1d5c:	eb004cd2 	bl	4c50ac <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib>
  4b1d60:	e5943000 	ldr	r3, [r4]
  4b1d64:	e1a01004 	mov	r1, r4
  4b1d68:	e1a07000 	mov	r7, r0
  4b1d6c:	e1a00005 	mov	r0, r5
  4b1d70:	e1a0e00f 	mov	lr, pc
  4b1d74:	e593f06c 	ldr	pc, [r3, #108]
  4b1d78:	e1a00006 	mov	r0, r6
  4b1d7c:	e1a01005 	mov	r1, r5
  4b1d80:	eb004dd1 	bl	4c54cc <_ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE>
  4b1d84:	e5840cec 	str	r0, [r4, #3308]
  4b1d88:	e1a00007 	mov	r0, r7
  4b1d8c:	e28dd024 	add	sp, sp, #36	; 0x24
  4b1d90:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b1d94:	009d6150 	.word	0x009d6150
