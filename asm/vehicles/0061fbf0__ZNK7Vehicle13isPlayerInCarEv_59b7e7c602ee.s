/* _ZNK7Vehicle13isPlayerInCarEv
 * Vehicle::isPlayerInCar() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5401
 * Address: 0x0061fbf0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5401
 * Status: analysis listing
 */

0061fbf0 <_ZNK7Vehicle13isPlayerInCarEv>:
  61fbf0:	e590c7d0 	ldr	ip, [r0, #2000]
  61fbf4:	e35c0000 	cmp	ip, #0	; 0x0
  61fbf8:	da00000e 	ble	61fc38 <_ZNK7Vehicle13isPlayerInCarEv+0x48>
  61fbfc:	e59f3044 	ldr	r3, [pc, #68]	; 61fc48 <_ZNK7Vehicle13isPlayerInCarEv+0x58>
  61fc00:	e59027dc 	ldr	r2, [r0, #2012]
  61fc04:	e79f3003 	ldr	r3, [pc, r3]
  61fc08:	e5930000 	ldr	r0, [r3]
  61fc0c:	e5923000 	ldr	r3, [r2]
  61fc10:	e1530000 	cmp	r3, r0
  61fc14:	13a03000 	movne	r3, #0	; 0x0
  61fc18:	1a000003 	bne	61fc2c <_ZNK7Vehicle13isPlayerInCarEv+0x3c>
  61fc1c:	ea000007 	b	61fc40 <_ZNK7Vehicle13isPlayerInCarEv+0x50>
  61fc20:	e5b21014 	ldr	r1, [r2, #20]!
  61fc24:	e1510000 	cmp	r1, r0
  61fc28:	0a000004 	beq	61fc40 <_ZNK7Vehicle13isPlayerInCarEv+0x50>
  61fc2c:	e2833001 	add	r3, r3, #1	; 0x1
  61fc30:	e153000c 	cmp	r3, ip
  61fc34:	1afffff9 	bne	61fc20 <_ZNK7Vehicle13isPlayerInCarEv+0x30>
  61fc38:	e3a00000 	mov	r0, #0	; 0x0
  61fc3c:	e12fff1e 	bx	lr
  61fc40:	e3a00001 	mov	r0, #1	; 0x1
  61fc44:	e12fff1e 	bx	lr
  61fc48:	00868fe8 	.word	0x00868fe8
