/* _ZNK22RandomEncounterManager19findRandomEncounterEP11LevelObject
 * RandomEncounterManager::findRandomEncounter(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23563
 * Address: 0x00481ea4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 23563
 * Status: analysis listing
 */

00481ea4 <_ZNK22RandomEncounterManager19findRandomEncounterEP11LevelObject>:
  481ea4:	e5902008 	ldr	r2, [r0, #8]
  481ea8:	e591c050 	ldr	ip, [r1, #80]
  481eac:	e3520000 	cmp	r2, #0	; 0x0
  481eb0:	da00000d 	ble	481eec <_ZNK22RandomEncounterManager19findRandomEncounterEP11LevelObject+0x48>
  481eb4:	e5901014 	ldr	r1, [r0, #20]
  481eb8:	e5913018 	ldr	r3, [r1, #24]
  481ebc:	e15c0003 	cmp	ip, r3
  481ec0:	03a00000 	moveq	r0, #0	; 0x0
  481ec4:	13a00000 	movne	r0, #0	; 0x0
  481ec8:	1a000003 	bne	481edc <_ZNK22RandomEncounterManager19findRandomEncounterEP11LevelObject+0x38>
  481ecc:	e12fff1e 	bx	lr
  481ed0:	e5933018 	ldr	r3, [r3, #24]
  481ed4:	e15c0003 	cmp	ip, r3
  481ed8:	012fff1e 	bxeq	lr
  481edc:	e2800001 	add	r0, r0, #1	; 0x1
  481ee0:	e1500002 	cmp	r0, r2
  481ee4:	e0813280 	add	r3, r1, r0, lsl #5
  481ee8:	1afffff8 	bne	481ed0 <_ZNK22RandomEncounterManager19findRandomEncounterEP11LevelObject+0x2c>
  481eec:	e3e00000 	mvn	r0, #0	; 0x0
  481ef0:	e12fff1e 	bx	lr
