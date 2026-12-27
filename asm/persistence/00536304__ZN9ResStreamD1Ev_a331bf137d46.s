/* _ZN9ResStreamD1Ev
 * ResStream::~ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1113
 * Address: 0x00536304  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1113
 * Status: analysis listing
 */

00536304 <_ZN9ResStreamD1Ev>:
  536304:	e59f303c 	ldr	r3, [pc, #60]	; 536348 <_ZN9ResStreamD1Ev+0x44>
  536308:	e59f203c 	ldr	r2, [pc, #60]	; 53634c <_ZN9ResStreamD1Ev+0x48>
  53630c:	e08f3003 	add	r3, pc, r3
  536310:	e92d4010 	push	{r4, lr}
  536314:	e7932002 	ldr	r2, [r3, r2]
  536318:	e1a04000 	mov	r4, r0
  53631c:	e2822008 	add	r2, r2, #8	; 0x8
  536320:	e5802000 	str	r2, [r0]
  536324:	ebfff104 	bl	53273c <_ZN12BufferStream5CloseEv>
  536328:	e594040c 	ldr	r0, [r4, #1036]
  53632c:	e3500000 	cmp	r0, #0	; 0x0
  536330:	0a000000 	beq	536338 <_ZN9ResStreamD1Ev+0x34>
  536334:	ebf958cc 	bl	38c66c <_ZdaPv>
  536338:	e1a00004 	mov	r0, r4
  53633c:	ebfff0b7 	bl	532620 <_ZN12BufferStreamD2Ev>
  536340:	e1a00004 	mov	r0, r4
  536344:	e8bd8010 	pop	{r4, pc}
  536348:	0094f198 	.word	0x0094f198
  53634c:	0000326c 	.word	0x0000326c
