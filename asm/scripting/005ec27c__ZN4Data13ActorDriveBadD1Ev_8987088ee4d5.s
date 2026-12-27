/* _ZN4Data13ActorDriveBadD1Ev
 * Data::ActorDriveBad::~ActorDriveBad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11154
 * Address: 0x005ec27c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveBad
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11154
 * Status: analysis listing
 */

005ec27c <_ZN4Data13ActorDriveBadD1Ev>:
  5ec27c:	e59f3030 	ldr	r3, [pc, #48]	; 5ec2b4 <_ZN4Data13ActorDriveBadD1Ev+0x38>
  5ec280:	e59f2030 	ldr	r2, [pc, #48]	; 5ec2b8 <_ZN4Data13ActorDriveBadD1Ev+0x3c>
  5ec284:	e92d4010 	push	{r4, lr}
  5ec288:	e08f3003 	add	r3, pc, r3
  5ec28c:	e1a04000 	mov	r4, r0
  5ec290:	e590000c 	ldr	r0, [r0, #12]
  5ec294:	e7932002 	ldr	r2, [r3, r2]
  5ec298:	e3500000 	cmp	r0, #0	; 0x0
  5ec29c:	e2822008 	add	r2, r2, #8	; 0x8
  5ec2a0:	e5842000 	str	r2, [r4]
  5ec2a4:	0a000000 	beq	5ec2ac <_ZN4Data13ActorDriveBadD1Ev+0x30>
  5ec2a8:	ebf680ef 	bl	38c66c <_ZdaPv>
  5ec2ac:	e1a00004 	mov	r0, r4
  5ec2b0:	e8bd8010 	pop	{r4, pc}
  5ec2b4:	0089921c 	.word	0x0089921c
  5ec2b8:	000023bc 	.word	0x000023bc
