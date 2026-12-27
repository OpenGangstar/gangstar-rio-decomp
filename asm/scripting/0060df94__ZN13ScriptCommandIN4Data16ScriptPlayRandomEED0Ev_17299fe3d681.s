/* _ZN13ScriptCommandIN4Data16ScriptPlayRandomEED0Ev
 * ScriptCommand<Data::ScriptPlayRandom>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23736
 * Address: 0x0060df94  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23736
 * Status: analysis listing
 */

0060df94 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED0Ev>:
  60df94:	e59f304c 	ldr	r3, [pc, #76]	; 60dfe8 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED0Ev+0x54>
  60df98:	e92d4010 	push	{r4, lr}
  60df9c:	e59f1048 	ldr	r1, [pc, #72]	; 60dfec <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED0Ev+0x58>
  60dfa0:	e1a04000 	mov	r4, r0
  60dfa4:	e59f0044 	ldr	r0, [pc, #68]	; 60dff0 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED0Ev+0x5c>
  60dfa8:	e08f3003 	add	r3, pc, r3
  60dfac:	e1a02004 	mov	r2, r4
  60dfb0:	e7930000 	ldr	r0, [r3, r0]
  60dfb4:	e7931001 	ldr	r1, [r3, r1]
  60dfb8:	e2800008 	add	r0, r0, #8	; 0x8
  60dfbc:	e4820008 	str	r0, [r2], #8
  60dfc0:	e2811008 	add	r1, r1, #8	; 0x8
  60dfc4:	e5841008 	str	r1, [r4, #8]
  60dfc8:	e592000c 	ldr	r0, [r2, #12]
  60dfcc:	e3500000 	cmp	r0, #0	; 0x0
  60dfd0:	0a000000 	beq	60dfd8 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED0Ev+0x44>
  60dfd4:	ebf5f9a4 	bl	38c66c <_ZdaPv>
  60dfd8:	e1a00004 	mov	r0, r4
  60dfdc:	ebf5f9a0 	bl	38c664 <_ZdlPv>
  60dfe0:	e1a00004 	mov	r0, r4
  60dfe4:	e8bd8010 	pop	{r4, pc}
  60dfe8:	008774fc 	.word	0x008774fc
  60dfec:	00003f1c 	.word	0x00003f1c
  60dff0:	000029a4 	.word	0x000029a4
