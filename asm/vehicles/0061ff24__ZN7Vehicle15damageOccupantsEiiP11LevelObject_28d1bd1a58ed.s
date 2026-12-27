/* _ZN7Vehicle15damageOccupantsEiiP11LevelObject
 * Vehicle::damageOccupants(int, int, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10174
 * Address: 0x0061ff24  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10174
 * Status: analysis listing
 */

0061ff24 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject>:
  61ff24:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61ff28:	e1a06000 	mov	r6, r0
  61ff2c:	e24dd014 	sub	sp, sp, #20	; 0x14
  61ff30:	e59f00ac 	ldr	r0, [pc, #172]	; 61ffe4 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0xc0>
  61ff34:	e59677d0 	ldr	r7, [r6, #2000]
  61ff38:	e1a08001 	mov	r8, r1
  61ff3c:	e08f0000 	add	r0, pc, r0
  61ff40:	e1a09002 	mov	r9, r2
  61ff44:	e3570000 	cmp	r7, #0	; 0x0
  61ff48:	e58d0008 	str	r0, [sp, #8]
  61ff4c:	e1a0a003 	mov	sl, r3
  61ff50:	da000019 	ble	61ffbc <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0x98>
  61ff54:	e3a04000 	mov	r4, #0	; 0x0
  61ff58:	e59f2088 	ldr	r2, [pc, #136]	; 61ffe8 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0xc4>
  61ff5c:	e1a05004 	mov	r5, r4
  61ff60:	e3e0b000 	mvn	fp, #0	; 0x0
  61ff64:	e58d200c 	str	r2, [sp, #12]
  61ff68:	e59607dc 	ldr	r0, [r6, #2012]
  61ff6c:	e1a01008 	mov	r1, r8
  61ff70:	e1a02009 	mov	r2, r9
  61ff74:	e1a0300a 	mov	r3, sl
  61ff78:	e790c004 	ldr	ip, [r0, r4]
  61ff7c:	e25c0000 	subs	r0, ip, #0	; 0x0
  61ff80:	0a000009 	beq	61ffac <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0x88>
  61ff84:	e59cc000 	ldr	ip, [ip]
  61ff88:	e58db000 	str	fp, [sp]
  61ff8c:	e1a0e00f 	mov	lr, pc
  61ff90:	e59cf0d0 	ldr	pc, [ip, #208]
  61ff94:	e59637dc 	ldr	r3, [r6, #2012]
  61ff98:	e7930004 	ldr	r0, [r3, r4]
  61ff9c:	ebfd2b58 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  61ffa0:	e3500000 	cmp	r0, #0	; 0x0
  61ffa4:	1a000006 	bne	61ffc4 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0xa0>
  61ffa8:	e59677d0 	ldr	r7, [r6, #2000]
  61ffac:	e2855001 	add	r5, r5, #1	; 0x1
  61ffb0:	e2844014 	add	r4, r4, #20	; 0x14
  61ffb4:	e1550007 	cmp	r5, r7
  61ffb8:	baffffea 	blt	61ff68 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0x44>
  61ffbc:	e28dd014 	add	sp, sp, #20	; 0x14
  61ffc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61ffc4:	e1a00006 	mov	r0, r6
  61ffc8:	eb0036e4 	bl	62db60 <_ZN7Vehicle14pokeHudLifeBarEv>
  61ffcc:	e59d2008 	ldr	r2, [sp, #8]
  61ffd0:	e59d300c 	ldr	r3, [sp, #12]
  61ffd4:	e1a01008 	mov	r1, r8
  61ffd8:	e7920003 	ldr	r0, [r2, r3]
  61ffdc:	ebf900d5 	bl	460338 <_ZN18AchievementManager12recordDamageEi>
  61ffe0:	eafffff0 	b	61ffa8 <_ZN7Vehicle15damageOccupantsEiiP11LevelObject+0x84>
  61ffe4:	00865568 	.word	0x00865568
  61ffe8:	00001670 	.word	0x00001670
