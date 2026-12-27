/* _ZN3NPCD0Ev
 * NPC::~NPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14326
 * Address: 0x004a6ad8  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14326
 * Status: analysis listing
 */

004a6ad8 <_ZN3NPCD0Ev>:
  4a6ad8:	e59f2040 	ldr	r2, [pc, #64]	; 4a6b20 <_ZN3NPCD0Ev+0x48>
  4a6adc:	e59f3040 	ldr	r3, [pc, #64]	; 4a6b24 <_ZN3NPCD0Ev+0x4c>
  4a6ae0:	e08f2002 	add	r2, pc, r2
  4a6ae4:	e92d4010 	push	{r4, lr}
  4a6ae8:	e7923003 	ldr	r3, [r2, r3]
  4a6aec:	e1a04000 	mov	r4, r0
  4a6af0:	e2800eb2 	add	r0, r0, #2848	; 0xb20
  4a6af4:	e2832f87 	add	r2, r3, #540	; 0x21c
  4a6af8:	e2833008 	add	r3, r3, #8	; 0x8
  4a6afc:	e5842004 	str	r2, [r4, #4]
  4a6b00:	e5843000 	str	r3, [r4]
  4a6b04:	eb11c73b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a6b08:	e1a00004 	mov	r0, r4
  4a6b0c:	ebfff682 	bl	4a451c <_ZN9CharacterD2Ev>
  4a6b10:	e1a00004 	mov	r0, r4
  4a6b14:	ebfb96d2 	bl	38c664 <_ZdlPv>
  4a6b18:	e1a00004 	mov	r0, r4
  4a6b1c:	e8bd8010 	pop	{r4, pc}
  4a6b20:	009de9c4 	.word	0x009de9c4
  4a6b24:	00003c1c 	.word	0x00003c1c
