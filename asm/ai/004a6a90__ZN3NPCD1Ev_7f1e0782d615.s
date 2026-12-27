/* _ZN3NPCD1Ev
 * NPC::~NPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33034
 * Address: 0x004a6a90  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33034
 * Status: analysis listing
 */

004a6a90 <_ZN3NPCD1Ev>:
  4a6a90:	e59f2038 	ldr	r2, [pc, #56]	; 4a6ad0 <_ZN3NPCD1Ev+0x40>
  4a6a94:	e59f3038 	ldr	r3, [pc, #56]	; 4a6ad4 <_ZN3NPCD1Ev+0x44>
  4a6a98:	e08f2002 	add	r2, pc, r2
  4a6a9c:	e92d4010 	push	{r4, lr}
  4a6aa0:	e7923003 	ldr	r3, [r2, r3]
  4a6aa4:	e1a04000 	mov	r4, r0
  4a6aa8:	e2800eb2 	add	r0, r0, #2848	; 0xb20
  4a6aac:	e2832f87 	add	r2, r3, #540	; 0x21c
  4a6ab0:	e2833008 	add	r3, r3, #8	; 0x8
  4a6ab4:	e5842004 	str	r2, [r4, #4]
  4a6ab8:	e5843000 	str	r3, [r4]
  4a6abc:	eb11c74d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4a6ac0:	e1a00004 	mov	r0, r4
  4a6ac4:	ebfff694 	bl	4a451c <_ZN9CharacterD2Ev>
  4a6ac8:	e1a00004 	mov	r0, r4
  4a6acc:	e8bd8010 	pop	{r4, pc}
  4a6ad0:	009dea0c 	.word	0x009dea0c
  4a6ad4:	00003c1c 	.word	0x00003c1c
