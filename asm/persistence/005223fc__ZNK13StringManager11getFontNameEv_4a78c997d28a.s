/* _ZNK13StringManager11getFontNameEv
 * StringManager::getFontName() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19790
 * Address: 0x005223fc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19790
 * Status: analysis listing
 */

005223fc <_ZNK13StringManager11getFontNameEv>:
  5223fc:	e590301c 	ldr	r3, [r0, #28]
  522400:	e3530005 	cmp	r3, #5	; 0x5
  522404:	0a00000b 	beq	522438 <_ZNK13StringManager11getFontNameEv+0x3c>
  522408:	e3530006 	cmp	r3, #6	; 0x6
  52240c:	0a00000c 	beq	522444 <_ZNK13StringManager11getFontNameEv+0x48>
  522410:	e3530007 	cmp	r3, #7	; 0x7
  522414:	0a00000d 	beq	522450 <_ZNK13StringManager11getFontNameEv+0x54>
  522418:	e3530009 	cmp	r3, #9	; 0x9
  52241c:	0a000002 	beq	52242c <_ZNK13StringManager11getFontNameEv+0x30>
  522420:	e59f0034 	ldr	r0, [pc, #52]	; 52245c <_ZNK13StringManager11getFontNameEv+0x60>
  522424:	e08f0000 	add	r0, pc, r0
  522428:	e12fff1e 	bx	lr
  52242c:	e59f002c 	ldr	r0, [pc, #44]	; 522460 <_ZNK13StringManager11getFontNameEv+0x64>
  522430:	e08f0000 	add	r0, pc, r0
  522434:	e12fff1e 	bx	lr
  522438:	e59f0024 	ldr	r0, [pc, #36]	; 522464 <_ZNK13StringManager11getFontNameEv+0x68>
  52243c:	e08f0000 	add	r0, pc, r0
  522440:	e12fff1e 	bx	lr
  522444:	e59f001c 	ldr	r0, [pc, #28]	; 522468 <_ZNK13StringManager11getFontNameEv+0x6c>
  522448:	e08f0000 	add	r0, pc, r0
  52244c:	e12fff1e 	bx	lr
  522450:	e59f0014 	ldr	r0, [pc, #20]	; 52246c <_ZNK13StringManager11getFontNameEv+0x70>
  522454:	e08f0000 	add	r0, pc, r0
  522458:	e12fff1e 	bx	lr
  52245c:	00823110 	.word	0x00823110
  522460:	00823114 	.word	0x00823114
  522464:	008230c0 	.word	0x008230c0
  522468:	008230c8 	.word	0x008230c8
  52246c:	008230cc 	.word	0x008230cc
