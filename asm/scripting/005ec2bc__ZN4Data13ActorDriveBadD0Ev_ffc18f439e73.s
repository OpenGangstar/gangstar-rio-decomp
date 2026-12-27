/* _ZN4Data13ActorDriveBadD0Ev
 * Data::ActorDriveBad::~ActorDriveBad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13820
 * Address: 0x005ec2bc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveBad
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13820
 * Status: analysis listing
 */

005ec2bc <_ZN4Data13ActorDriveBadD0Ev>:
  5ec2bc:	e59f3038 	ldr	r3, [pc, #56]	; 5ec2fc <_ZN4Data13ActorDriveBadD0Ev+0x40>
  5ec2c0:	e59f2038 	ldr	r2, [pc, #56]	; 5ec300 <_ZN4Data13ActorDriveBadD0Ev+0x44>
  5ec2c4:	e92d4010 	push	{r4, lr}
  5ec2c8:	e08f3003 	add	r3, pc, r3
  5ec2cc:	e1a04000 	mov	r4, r0
  5ec2d0:	e590000c 	ldr	r0, [r0, #12]
  5ec2d4:	e7932002 	ldr	r2, [r3, r2]
  5ec2d8:	e3500000 	cmp	r0, #0	; 0x0
  5ec2dc:	e2822008 	add	r2, r2, #8	; 0x8
  5ec2e0:	e5842000 	str	r2, [r4]
  5ec2e4:	0a000000 	beq	5ec2ec <_ZN4Data13ActorDriveBadD0Ev+0x30>
  5ec2e8:	ebf680df 	bl	38c66c <_ZdaPv>
  5ec2ec:	e1a00004 	mov	r0, r4
  5ec2f0:	ebf680db 	bl	38c664 <_ZdlPv>
  5ec2f4:	e1a00004 	mov	r0, r4
  5ec2f8:	e8bd8010 	pop	{r4, pc}
  5ec2fc:	008991dc 	.word	0x008991dc
  5ec300:	000023bc 	.word	0x000023bc
