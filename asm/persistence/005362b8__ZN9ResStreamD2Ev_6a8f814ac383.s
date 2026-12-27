/* _ZN9ResStreamD2Ev
 * ResStream::~ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12243
 * Address: 0x005362b8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12243
 * Status: analysis listing
 */

005362b8 <_ZN9ResStreamD2Ev>:
  5362b8:	e59f303c 	ldr	r3, [pc, #60]	; 5362fc <_ZN9ResStreamD2Ev+0x44>
  5362bc:	e59f203c 	ldr	r2, [pc, #60]	; 536300 <_ZN9ResStreamD2Ev+0x48>
  5362c0:	e08f3003 	add	r3, pc, r3
  5362c4:	e92d4010 	push	{r4, lr}
  5362c8:	e7932002 	ldr	r2, [r3, r2]
  5362cc:	e1a04000 	mov	r4, r0
  5362d0:	e2822008 	add	r2, r2, #8	; 0x8
  5362d4:	e5802000 	str	r2, [r0]
  5362d8:	ebfff117 	bl	53273c <_ZN12BufferStream5CloseEv>
  5362dc:	e594040c 	ldr	r0, [r4, #1036]
  5362e0:	e3500000 	cmp	r0, #0	; 0x0
  5362e4:	0a000000 	beq	5362ec <_ZN9ResStreamD2Ev+0x34>
  5362e8:	ebf958df 	bl	38c66c <_ZdaPv>
  5362ec:	e1a00004 	mov	r0, r4
  5362f0:	ebfff0ca 	bl	532620 <_ZN12BufferStreamD2Ev>
  5362f4:	e1a00004 	mov	r0, r4
  5362f8:	e8bd8010 	pop	{r4, pc}
  5362fc:	0094f1e4 	.word	0x0094f1e4
  536300:	0000326c 	.word	0x0000326c
