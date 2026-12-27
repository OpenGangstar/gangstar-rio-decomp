/* _ZNK9Character5brakeEf
 * Character::brake(float) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28091
 * Address: 0x0056ad34  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28091
 * Status: analysis listing
 */

0056ad34 <_ZNK9Character5brakeEf>:
  56ad34:	e5900884 	ldr	r0, [r0, #2180]
  56ad38:	e3500000 	cmp	r0, #0	; 0x0
  56ad3c:	012fff1e 	bxeq	lr
  56ad40:	ea02d7ac 	b	620bf8 <_ZN7Vehicle5brakeEf>
