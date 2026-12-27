/* _ZN7Vehicle15notifyDespawnedEP11LevelObject
 * Vehicle::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12922
 * Address: 0x0062d14c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12922
 * Status: analysis listing
 */

0062d14c <_ZN7Vehicle15notifyDespawnedEP11LevelObject>:
  62d14c:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  62d150:	e590339c 	ldr	r3, [r0, #924]
  62d154:	e1a05000 	mov	r5, r0
  62d158:	e1a06001 	mov	r6, r1
  62d15c:	e1530001 	cmp	r3, r1
  62d160:	03a03000 	moveq	r3, #0	; 0x0
  62d164:	0580339c 	streq	r3, [r0, #924]
  62d168:	e59034e4 	ldr	r3, [r0, #1252]
  62d16c:	e1530001 	cmp	r3, r1
  62d170:	03a03000 	moveq	r3, #0	; 0x0
  62d174:	058034e4 	streq	r3, [r0, #1252]
  62d178:	e591304c 	ldr	r3, [r1, #76]
  62d17c:	e3a00002 	mov	r0, #2	; 0x2
  62d180:	e3a01000 	mov	r1, #0	; 0x0
  62d184:	e1c381d8 	ldrd	r8, [r3, #24]
  62d188:	e0082000 	and	r2, r8, r0
  62d18c:	e0093001 	and	r3, r9, r1
  62d190:	e1921003 	orrs	r1, r2, r3
  62d194:	1a000016 	bne	62d1f4 <_ZN7Vehicle15notifyDespawnedEP11LevelObject+0xa8>
  62d198:	e595310c 	ldr	r3, [r5, #268]
  62d19c:	e1530006 	cmp	r3, r6
  62d1a0:	03a03000 	moveq	r3, #0	; 0x0
  62d1a4:	0585310c 	streq	r3, [r5, #268]
  62d1a8:	e59537d4 	ldr	r3, [r5, #2004]
  62d1ac:	e3530000 	cmp	r3, #0	; 0x0
  62d1b0:	d8bd8370 	pople	{r4, r5, r6, r8, r9, pc}
  62d1b4:	e3a04000 	mov	r4, #0	; 0x0
  62d1b8:	e1a01004 	mov	r1, r4
  62d1bc:	e1a00005 	mov	r0, r5
  62d1c0:	eb00006c 	bl	62d378 <_ZNK7Vehicle11getDoorUserEi>
  62d1c4:	e1560000 	cmp	r6, r0
  62d1c8:	0a000004 	beq	62d1e0 <_ZN7Vehicle15notifyDespawnedEP11LevelObject+0x94>
  62d1cc:	e59537d4 	ldr	r3, [r5, #2004]
  62d1d0:	e2844001 	add	r4, r4, #1	; 0x1
  62d1d4:	e1530004 	cmp	r3, r4
  62d1d8:	cafffff6 	bgt	62d1b8 <_ZN7Vehicle15notifyDespawnedEP11LevelObject+0x6c>
  62d1dc:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  62d1e0:	e1a02004 	mov	r2, r4
  62d1e4:	e1a00005 	mov	r0, r5
  62d1e8:	e3a01000 	mov	r1, #0	; 0x0
  62d1ec:	eb000041 	bl	62d2f8 <_ZN7Vehicle11setDoorUserEP9Characteri>
  62d1f0:	eafffff5 	b	62d1cc <_ZN7Vehicle15notifyDespawnedEP11LevelObject+0x80>
  62d1f4:	e1a00005 	mov	r0, r5
  62d1f8:	e1a01006 	mov	r1, r6
  62d1fc:	ebffcb33 	bl	61fed0 <_ZN7Vehicle14removeOccupantEP9Character>
  62d200:	eaffffe4 	b	62d198 <_ZN7Vehicle15notifyDespawnedEP11LevelObject+0x4c>
