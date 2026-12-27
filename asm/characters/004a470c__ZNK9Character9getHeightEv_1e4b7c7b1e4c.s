/* _ZNK9Character9getHeightEv
 * Character::getHeight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17547
 * Address: 0x004a470c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17547
 * Status: analysis listing
 */

004a470c <_ZNK9Character9getHeightEv>:
  4a470c:	e1a03000 	mov	r3, r0
  4a4710:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  4a4714:	e24dd014 	sub	sp, sp, #20	; 0x14
  4a4718:	e28d0004 	add	r0, sp, #4	; 0x4
  4a471c:	e1a01003 	mov	r1, r3
  4a4720:	e5933000 	ldr	r3, [r3]
  4a4724:	e1a0e00f 	mov	lr, pc
  4a4728:	e593f06c 	ldr	pc, [r3, #108]
  4a472c:	e59d000c 	ldr	r0, [sp, #12]
  4a4730:	e28dd014 	add	sp, sp, #20	; 0x14
  4a4734:	e8bd8000 	pop	{pc}
