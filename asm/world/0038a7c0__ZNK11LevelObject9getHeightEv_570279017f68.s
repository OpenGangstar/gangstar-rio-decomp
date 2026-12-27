/* _ZNK11LevelObject9getHeightEv
 * LevelObject::getHeight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20970
 * Address: 0x0038a7c0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 20970
 * Status: analysis listing
 */

0038a7c0 <_ZNK11LevelObject9getHeightEv>:
  38a7c0:	e1a03000 	mov	r3, r0
  38a7c4:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  38a7c8:	e24dd014 	sub	sp, sp, #20	; 0x14
  38a7cc:	e28d0004 	add	r0, sp, #4	; 0x4
  38a7d0:	e1a01003 	mov	r1, r3
  38a7d4:	e5933000 	ldr	r3, [r3]
  38a7d8:	e1a0e00f 	mov	lr, pc
  38a7dc:	e593f06c 	ldr	pc, [r3, #108]
  38a7e0:	e59d000c 	ldr	r0, [sp, #12]
  38a7e4:	e28dd014 	add	sp, sp, #20	; 0x14
  38a7e8:	e8bd8000 	pop	{pc}
