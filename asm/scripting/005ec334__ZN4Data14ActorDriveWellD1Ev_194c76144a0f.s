/* _ZN4Data14ActorDriveWellD1Ev
 * Data::ActorDriveWell::~ActorDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34812
 * Address: 0x005ec334  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34812
 * Status: analysis listing
 */

005ec334 <_ZN4Data14ActorDriveWellD1Ev>:
  5ec334:	e59f3030 	ldr	r3, [pc, #48]	; 5ec36c <_ZN4Data14ActorDriveWellD1Ev+0x38>
  5ec338:	e59f2030 	ldr	r2, [pc, #48]	; 5ec370 <_ZN4Data14ActorDriveWellD1Ev+0x3c>
  5ec33c:	e92d4010 	push	{r4, lr}
  5ec340:	e08f3003 	add	r3, pc, r3
  5ec344:	e1a04000 	mov	r4, r0
  5ec348:	e590000c 	ldr	r0, [r0, #12]
  5ec34c:	e7932002 	ldr	r2, [r3, r2]
  5ec350:	e3500000 	cmp	r0, #0	; 0x0
  5ec354:	e2822008 	add	r2, r2, #8	; 0x8
  5ec358:	e5842000 	str	r2, [r4]
  5ec35c:	0a000000 	beq	5ec364 <_ZN4Data14ActorDriveWellD1Ev+0x30>
  5ec360:	ebf680c1 	bl	38c66c <_ZdaPv>
  5ec364:	e1a00004 	mov	r0, r4
  5ec368:	e8bd8010 	pop	{r4, pc}
  5ec36c:	00899164 	.word	0x00899164
  5ec370:	00001c3c 	.word	0x00001c3c
