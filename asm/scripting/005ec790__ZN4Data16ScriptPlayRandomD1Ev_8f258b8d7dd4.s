/* _ZN4Data16ScriptPlayRandomD1Ev
 * Data::ScriptPlayRandom::~ScriptPlayRandom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14302
 * Address: 0x005ec790  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptPlayRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14302
 * Status: analysis listing
 */

005ec790 <_ZN4Data16ScriptPlayRandomD1Ev>:
  5ec790:	e59f3030 	ldr	r3, [pc, #48]	; 5ec7c8 <_ZN4Data16ScriptPlayRandomD1Ev+0x38>
  5ec794:	e59f2030 	ldr	r2, [pc, #48]	; 5ec7cc <_ZN4Data16ScriptPlayRandomD1Ev+0x3c>
  5ec798:	e92d4010 	push	{r4, lr}
  5ec79c:	e08f3003 	add	r3, pc, r3
  5ec7a0:	e1a04000 	mov	r4, r0
  5ec7a4:	e590000c 	ldr	r0, [r0, #12]
  5ec7a8:	e7932002 	ldr	r2, [r3, r2]
  5ec7ac:	e3500000 	cmp	r0, #0	; 0x0
  5ec7b0:	e2822008 	add	r2, r2, #8	; 0x8
  5ec7b4:	e5842000 	str	r2, [r4]
  5ec7b8:	0a000000 	beq	5ec7c0 <_ZN4Data16ScriptPlayRandomD1Ev+0x30>
  5ec7bc:	ebf67faa 	bl	38c66c <_ZdaPv>
  5ec7c0:	e1a00004 	mov	r0, r4
  5ec7c4:	e8bd8010 	pop	{r4, pc}
  5ec7c8:	00898d08 	.word	0x00898d08
  5ec7cc:	00003f1c 	.word	0x00003f1c
