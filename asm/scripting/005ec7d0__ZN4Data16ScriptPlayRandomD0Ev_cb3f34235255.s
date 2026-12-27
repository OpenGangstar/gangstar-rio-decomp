/* _ZN4Data16ScriptPlayRandomD0Ev
 * Data::ScriptPlayRandom::~ScriptPlayRandom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16725
 * Address: 0x005ec7d0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptPlayRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16725
 * Status: analysis listing
 */

005ec7d0 <_ZN4Data16ScriptPlayRandomD0Ev>:
  5ec7d0:	e59f3038 	ldr	r3, [pc, #56]	; 5ec810 <_ZN4Data16ScriptPlayRandomD0Ev+0x40>
  5ec7d4:	e59f2038 	ldr	r2, [pc, #56]	; 5ec814 <_ZN4Data16ScriptPlayRandomD0Ev+0x44>
  5ec7d8:	e92d4010 	push	{r4, lr}
  5ec7dc:	e08f3003 	add	r3, pc, r3
  5ec7e0:	e1a04000 	mov	r4, r0
  5ec7e4:	e590000c 	ldr	r0, [r0, #12]
  5ec7e8:	e7932002 	ldr	r2, [r3, r2]
  5ec7ec:	e3500000 	cmp	r0, #0	; 0x0
  5ec7f0:	e2822008 	add	r2, r2, #8	; 0x8
  5ec7f4:	e5842000 	str	r2, [r4]
  5ec7f8:	0a000000 	beq	5ec800 <_ZN4Data16ScriptPlayRandomD0Ev+0x30>
  5ec7fc:	ebf67f9a 	bl	38c66c <_ZdaPv>
  5ec800:	e1a00004 	mov	r0, r4
  5ec804:	ebf67f96 	bl	38c664 <_ZdlPv>
  5ec808:	e1a00004 	mov	r0, r4
  5ec80c:	e8bd8010 	pop	{r4, pc}
  5ec810:	00898cc8 	.word	0x00898cc8
  5ec814:	00003f1c 	.word	0x00003f1c
