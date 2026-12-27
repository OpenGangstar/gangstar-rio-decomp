/* _ZN22RandomEncounterManager6updateEi
 * RandomEncounterManager::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7527
 * Address: 0x00481dfc  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 7527
 * Status: analysis listing
 */

00481dfc <_ZN22RandomEncounterManager6updateEi>:
  481dfc:	e92d4070 	push	{r4, r5, r6, lr}
  481e00:	e5d05010 	ldrb	r5, [r0, #16]
  481e04:	e1a04000 	mov	r4, r0
  481e08:	e3550000 	cmp	r5, #0	; 0x0
  481e0c:	18bd8070 	popne	{r4, r5, r6, pc}
  481e10:	e5903004 	ldr	r3, [r0, #4]
  481e14:	e0611003 	rsb	r1, r1, r3
  481e18:	e5801004 	str	r1, [r0, #4]
  481e1c:	e3510000 	cmp	r1, #0	; 0x0
  481e20:	da00000c 	ble	481e58 <_ZN22RandomEncounterManager6updateEi+0x5c>
  481e24:	e5d03011 	ldrb	r3, [r0, #17]
  481e28:	e3530000 	cmp	r3, #0	; 0x0
  481e2c:	08bd8070 	popeq	{r4, r5, r6, pc}
  481e30:	e5903028 	ldr	r3, [r0, #40]
  481e34:	e3530000 	cmp	r3, #0	; 0x0
  481e38:	08bd8070 	popeq	{r4, r5, r6, pc}
  481e3c:	eb00fa9d 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  481e40:	eb00f268 	bl	4be7e8 <_ZNK8SpawnMgr24CanSpawnRandomEncountersEv>
  481e44:	e3500000 	cmp	r0, #0	; 0x0
  481e48:	08bd8070 	popeq	{r4, r5, r6, pc}
  481e4c:	e1a00004 	mov	r0, r4
  481e50:	e8bd4070 	pop	{r4, r5, r6, lr}
  481e54:	ea00011f 	b	4822d8 <_ZN22RandomEncounterManager14spawnEncounterEv>
  481e58:	e5903028 	ldr	r3, [r0, #40]
  481e5c:	e3530000 	cmp	r3, #0	; 0x0
  481e60:	0a000007 	beq	481e84 <_ZN22RandomEncounterManager6updateEi+0x88>
  481e64:	ebfc3b6d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  481e68:	e5943028 	ldr	r3, [r4, #40]
  481e6c:	e1a02005 	mov	r2, r5
  481e70:	e593101c 	ldr	r1, [r3, #28]
  481e74:	eb035221 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  481e78:	e590301c 	ldr	r3, [r0, #28]
  481e7c:	e3530002 	cmp	r3, #2	; 0x2
  481e80:	08bd8070 	popeq	{r4, r5, r6, pc}
  481e84:	e1a00004 	mov	r0, r4
  481e88:	eb000157 	bl	4823ec <_ZN22RandomEncounterManager16despawnEncounterEv>
  481e8c:	e1a00004 	mov	r0, r4
  481e90:	eb0000dc 	bl	482208 <_ZN22RandomEncounterManager17preSpawnEncounterEv>
  481e94:	e3043e20 	movw	r3, #20000	; 0x4e20
  481e98:	e5843004 	str	r3, [r4, #4]
  481e9c:	e8bd8070 	pop	{r4, r5, r6, pc}
