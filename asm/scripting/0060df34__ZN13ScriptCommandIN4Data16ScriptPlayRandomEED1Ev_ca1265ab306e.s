/* _ZN13ScriptCommandIN4Data16ScriptPlayRandomEED1Ev
 * ScriptCommand<Data::ScriptPlayRandom>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30077
 * Address: 0x0060df34  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30077
 * Status: analysis listing
 */

0060df34 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED1Ev>:
  60df34:	e59f3044 	ldr	r3, [pc, #68]	; 60df80 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED1Ev+0x4c>
  60df38:	e92d4010 	push	{r4, lr}
  60df3c:	e59f1040 	ldr	r1, [pc, #64]	; 60df84 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED1Ev+0x50>
  60df40:	e1a04000 	mov	r4, r0
  60df44:	e59f003c 	ldr	r0, [pc, #60]	; 60df88 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED1Ev+0x54>
  60df48:	e08f3003 	add	r3, pc, r3
  60df4c:	e1a02004 	mov	r2, r4
  60df50:	e7930000 	ldr	r0, [r3, r0]
  60df54:	e7931001 	ldr	r1, [r3, r1]
  60df58:	e2800008 	add	r0, r0, #8	; 0x8
  60df5c:	e4820008 	str	r0, [r2], #8
  60df60:	e2811008 	add	r1, r1, #8	; 0x8
  60df64:	e5841008 	str	r1, [r4, #8]
  60df68:	e592000c 	ldr	r0, [r2, #12]
  60df6c:	e3500000 	cmp	r0, #0	; 0x0
  60df70:	0a000000 	beq	60df78 <_ZN13ScriptCommandIN4Data16ScriptPlayRandomEED1Ev+0x44>
  60df74:	ebf5f9bc 	bl	38c66c <_ZdaPv>
  60df78:	e1a00004 	mov	r0, r4
  60df7c:	e8bd8010 	pop	{r4, pc}
  60df80:	0087755c 	.word	0x0087755c
  60df84:	00003f1c 	.word	0x00003f1c
  60df88:	000029a4 	.word	0x000029a4
