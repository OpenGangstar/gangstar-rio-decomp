/* _ZN9Character11motionPitchEf
 * Character::motionPitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33786
 * Address: 0x0056ad68  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33786
 * Status: analysis listing
 */

0056ad68 <_ZN9Character11motionPitchEf>:
  56ad68:	e92d4010 	push	{r4, lr}
  56ad6c:	e5903884 	ldr	r3, [r0, #2180]
  56ad70:	e58016ac 	str	r1, [r0, #1708]
  56ad74:	e3530000 	cmp	r3, #0	; 0x0
  56ad78:	08bd8010 	popeq	{r4, pc}
  56ad7c:	e1a00003 	mov	r0, r3
  56ad80:	e5933000 	ldr	r3, [r3]
  56ad84:	e1a0e00f 	mov	lr, pc
  56ad88:	e593f12c 	ldr	pc, [r3, #300]
  56ad8c:	e8bd8010 	pop	{r4, pc}
