/* _ZN9Character10accelerateEf
 * Character::accelerate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33406
 * Address: 0x0056ad24  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33406
 * Status: analysis listing
 */

0056ad24 <_ZN9Character10accelerateEf>:
  56ad24:	e5900884 	ldr	r0, [r0, #2180]
  56ad28:	e3500000 	cmp	r0, #0	; 0x0
  56ad2c:	012fff1e 	bxeq	lr
  56ad30:	ea02d78c 	b	620b68 <_ZN7Vehicle10accelerateEf>
