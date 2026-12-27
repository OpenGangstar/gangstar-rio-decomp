/* _ZN4ItemC1Eb
 * Item::Item(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17802
 * Address: 0x0048acc8  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17802
 * Status: analysis listing
 */

0048acc8 <_ZN4ItemC1Eb>:
  48acc8:	e92d4070 	push	{r4, r5, r6, lr}
  48accc:	e59f505c 	ldr	r5, [pc, #92]	; 48ad30 <_ZN4ItemC1Eb+0x68>
  48acd0:	e1a04000 	mov	r4, r0
  48acd4:	eb00f6ac 	bl	4c878c <_ZN14TransformationC2Eb>
  48acd8:	e59f2054 	ldr	r2, [pc, #84]	; 48ad34 <_ZN4ItemC1Eb+0x6c>
  48acdc:	e08f5005 	add	r5, pc, r5
  48ace0:	e59fc050 	ldr	ip, [pc, #80]	; 48ad38 <_ZN4ItemC1Eb+0x70>
  48ace4:	e3a03000 	mov	r3, #0	; 0x0
  48ace8:	e3e01000 	mvn	r1, #0	; 0x0
  48acec:	e1a00004 	mov	r0, r4
  48acf0:	e7952002 	ldr	r2, [r5, r2]
  48acf4:	e795c00c 	ldr	ip, [r5, ip]
  48acf8:	e5c4309c 	strb	r3, [r4, #156]
  48acfc:	e2825f45 	add	r5, r2, #276	; 0x114
  48ad00:	e28cc00c 	add	ip, ip, #12	; 0xc
  48ad04:	e2822008 	add	r2, r2, #8	; 0x8
  48ad08:	e58410a4 	str	r1, [r4, #164]
  48ad0c:	e5845004 	str	r5, [r4, #4]
  48ad10:	e584c0a0 	str	ip, [r4, #160]
  48ad14:	e5842000 	str	r2, [r4]
  48ad18:	e5c43088 	strb	r3, [r4, #136]
  48ad1c:	e584108c 	str	r1, [r4, #140]
  48ad20:	e5843090 	str	r3, [r4, #144]
  48ad24:	e5841094 	str	r1, [r4, #148]
  48ad28:	e1c439b8 	strh	r3, [r4, #152]
  48ad2c:	e8bd8070 	pop	{r4, r5, r6, pc}
  48ad30:	009fa7c8 	.word	0x009fa7c8
  48ad34:	0000443c 	.word	0x0000443c
  48ad38:	000041b8 	.word	0x000041b8
