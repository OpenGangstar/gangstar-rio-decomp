/* _ZN17CharacterAnimatorD2Ev
 * CharacterAnimator::~CharacterAnimator()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20480
 * Address: 0x004cd328  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20480
 * Status: analysis listing
 */

004cd328 <_ZN17CharacterAnimatorD2Ev>:
  4cd328:	e59f3014 	ldr	r3, [pc, #20]	; 4cd344 <_ZN17CharacterAnimatorD2Ev+0x1c>
  4cd32c:	e59f2014 	ldr	r2, [pc, #20]	; 4cd348 <_ZN17CharacterAnimatorD2Ev+0x20>
  4cd330:	e08f3003 	add	r3, pc, r3
  4cd334:	e7932002 	ldr	r2, [r3, r2]
  4cd338:	e2822008 	add	r2, r2, #8	; 0x8
  4cd33c:	e58023c0 	str	r2, [r0, #960]
  4cd340:	e12fff1e 	bx	lr
  4cd344:	009b8174 	.word	0x009b8174
  4cd348:	00001510 	.word	0x00001510
