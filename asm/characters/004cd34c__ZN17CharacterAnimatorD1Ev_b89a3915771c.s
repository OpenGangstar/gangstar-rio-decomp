/* _ZN17CharacterAnimatorD1Ev
 * CharacterAnimator::~CharacterAnimator()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23639
 * Address: 0x004cd34c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23639
 * Status: analysis listing
 */

004cd34c <_ZN17CharacterAnimatorD1Ev>:
  4cd34c:	e59f3014 	ldr	r3, [pc, #20]	; 4cd368 <_ZN17CharacterAnimatorD1Ev+0x1c>
  4cd350:	e59f2014 	ldr	r2, [pc, #20]	; 4cd36c <_ZN17CharacterAnimatorD1Ev+0x20>
  4cd354:	e08f3003 	add	r3, pc, r3
  4cd358:	e7932002 	ldr	r2, [r3, r2]
  4cd35c:	e2822008 	add	r2, r2, #8	; 0x8
  4cd360:	e58023c0 	str	r2, [r0, #960]
  4cd364:	e12fff1e 	bx	lr
  4cd368:	009b8150 	.word	0x009b8150
  4cd36c:	00001510 	.word	0x00001510
