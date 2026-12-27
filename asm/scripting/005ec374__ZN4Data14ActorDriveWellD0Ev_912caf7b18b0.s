/* _ZN4Data14ActorDriveWellD0Ev
 * Data::ActorDriveWell::~ActorDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1910
 * Address: 0x005ec374  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1910
 * Status: analysis listing
 */

005ec374 <_ZN4Data14ActorDriveWellD0Ev>:
  5ec374:	e59f3038 	ldr	r3, [pc, #56]	; 5ec3b4 <_ZN4Data14ActorDriveWellD0Ev+0x40>
  5ec378:	e59f2038 	ldr	r2, [pc, #56]	; 5ec3b8 <_ZN4Data14ActorDriveWellD0Ev+0x44>
  5ec37c:	e92d4010 	push	{r4, lr}
  5ec380:	e08f3003 	add	r3, pc, r3
  5ec384:	e1a04000 	mov	r4, r0
  5ec388:	e590000c 	ldr	r0, [r0, #12]
  5ec38c:	e7932002 	ldr	r2, [r3, r2]
  5ec390:	e3500000 	cmp	r0, #0	; 0x0
  5ec394:	e2822008 	add	r2, r2, #8	; 0x8
  5ec398:	e5842000 	str	r2, [r4]
  5ec39c:	0a000000 	beq	5ec3a4 <_ZN4Data14ActorDriveWellD0Ev+0x30>
  5ec3a0:	ebf680b1 	bl	38c66c <_ZdaPv>
  5ec3a4:	e1a00004 	mov	r0, r4
  5ec3a8:	ebf680ad 	bl	38c664 <_ZdlPv>
  5ec3ac:	e1a00004 	mov	r0, r4
  5ec3b0:	e8bd8010 	pop	{r4, pc}
  5ec3b4:	00899124 	.word	0x00899124
  5ec3b8:	00001c3c 	.word	0x00001c3c
