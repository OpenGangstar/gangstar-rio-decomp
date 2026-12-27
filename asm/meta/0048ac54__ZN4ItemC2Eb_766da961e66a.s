/* _ZN4ItemC2Eb
 * Item::Item(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29911
 * Address: 0x0048ac54  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29911
 * Status: analysis listing
 */

0048ac54 <_ZN4ItemC2Eb>:
  48ac54:	e92d4070 	push	{r4, r5, r6, lr}
  48ac58:	e59f505c 	ldr	r5, [pc, #92]	; 48acbc <_ZN4ItemC2Eb+0x68>
  48ac5c:	e1a04000 	mov	r4, r0
  48ac60:	eb00f6c9 	bl	4c878c <_ZN14TransformationC2Eb>
  48ac64:	e59f2054 	ldr	r2, [pc, #84]	; 48acc0 <_ZN4ItemC2Eb+0x6c>
  48ac68:	e08f5005 	add	r5, pc, r5
  48ac6c:	e59fc050 	ldr	ip, [pc, #80]	; 48acc4 <_ZN4ItemC2Eb+0x70>
  48ac70:	e3a03000 	mov	r3, #0	; 0x0
  48ac74:	e3e01000 	mvn	r1, #0	; 0x0
  48ac78:	e1a00004 	mov	r0, r4
  48ac7c:	e7952002 	ldr	r2, [r5, r2]
  48ac80:	e795c00c 	ldr	ip, [r5, ip]
  48ac84:	e5c4309c 	strb	r3, [r4, #156]
  48ac88:	e2825f45 	add	r5, r2, #276	; 0x114
  48ac8c:	e28cc00c 	add	ip, ip, #12	; 0xc
  48ac90:	e2822008 	add	r2, r2, #8	; 0x8
  48ac94:	e58410a4 	str	r1, [r4, #164]
  48ac98:	e5845004 	str	r5, [r4, #4]
  48ac9c:	e584c0a0 	str	ip, [r4, #160]
  48aca0:	e5842000 	str	r2, [r4]
  48aca4:	e5c43088 	strb	r3, [r4, #136]
  48aca8:	e584108c 	str	r1, [r4, #140]
  48acac:	e5843090 	str	r3, [r4, #144]
  48acb0:	e5841094 	str	r1, [r4, #148]
  48acb4:	e1c439b8 	strh	r3, [r4, #152]
  48acb8:	e8bd8070 	pop	{r4, r5, r6, pc}
  48acbc:	009fa83c 	.word	0x009fa83c
  48acc0:	0000443c 	.word	0x0000443c
  48acc4:	000041b8 	.word	0x000041b8
