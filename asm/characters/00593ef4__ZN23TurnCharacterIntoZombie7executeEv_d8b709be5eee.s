/* _ZN23TurnCharacterIntoZombie7executeEv
 * TurnCharacterIntoZombie::execute()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7922
 * Address: 0x00593ef4  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:TurnCharacterIntoZombie
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7922
 * Status: analysis listing
 */

00593ef4 <_ZN23TurnCharacterIntoZombie7executeEv>:
  593ef4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  593ef8:	e24dd014 	sub	sp, sp, #20	; 0x14
  593efc:	e1a04000 	mov	r4, r0
  593f00:	ebfcb26c 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  593f04:	e28d5004 	add	r5, sp, #4	; 0x4
  593f08:	e5943008 	ldr	r3, [r4, #8]
  593f0c:	e594600c 	ldr	r6, [r4, #12]
  593f10:	e1a01003 	mov	r1, r3
  593f14:	e5933000 	ldr	r3, [r3]
  593f18:	e1a07000 	mov	r7, r0
  593f1c:	e1a00005 	mov	r0, r5
  593f20:	e1a0e00f 	mov	lr, pc
  593f24:	e593f06c 	ldr	pc, [r3, #108]
  593f28:	e5943008 	ldr	r3, [r4, #8]
  593f2c:	e1a00007 	mov	r0, r7
  593f30:	e1a01006 	mov	r1, r6
  593f34:	e1a02005 	mov	r2, r5
  593f38:	e59338c0 	ldr	r3, [r3, #2240]
  593f3c:	ebfcc634 	bl	4c5814 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi>
  593f40:	e5940008 	ldr	r0, [r4, #8]
  593f44:	e3a01000 	mov	r1, #0	; 0x0
  593f48:	eb000026 	bl	593fe8 <_ZN9Character9setHealthEi>
  593f4c:	e5943008 	ldr	r3, [r4, #8]
  593f50:	e3a01000 	mov	r1, #0	; 0x0
  593f54:	e1a00003 	mov	r0, r3
  593f58:	e5933000 	ldr	r3, [r3]
  593f5c:	e1a0e00f 	mov	lr, pc
  593f60:	e593f0dc 	ldr	pc, [r3, #220]
  593f64:	e28dd014 	add	sp, sp, #20	; 0x14
  593f68:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
