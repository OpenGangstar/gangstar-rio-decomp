/* _ZN3NPCC2Eb
 * NPC::NPC(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3472
 * Address: 0x004a7110  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3472
 * Status: analysis listing
 */

004a7110 <_ZN3NPCC2Eb>:
  4a7110:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a7114:	e59f5070 	ldr	r5, [pc, #112]	; 4a718c <_ZN3NPCC2Eb+0x7c>
  4a7118:	e1a04000 	mov	r4, r0
  4a711c:	eb02f8f3 	bl	5654f0 <_ZN9CharacterC2Eb>
  4a7120:	e59f1068 	ldr	r1, [pc, #104]	; 4a7190 <_ZN3NPCC2Eb+0x80>
  4a7124:	e08f5005 	add	r5, pc, r5
  4a7128:	e59f2064 	ldr	r2, [pc, #100]	; 4a7194 <_ZN3NPCC2Eb+0x84>
  4a712c:	e3a03000 	mov	r3, #0	; 0x0
  4a7130:	e3e06000 	mvn	r6, #0	; 0x0
  4a7134:	e5843b40 	str	r3, [r4, #2880]
  4a7138:	e7951001 	ldr	r1, [r5, r1]
  4a713c:	e3e07000 	mvn	r7, #0	; 0x0
  4a7140:	e7952002 	ldr	r2, [r5, r2]
  4a7144:	e1a00004 	mov	r0, r4
  4a7148:	e2811008 	add	r1, r1, #8	; 0x8
  4a714c:	e5841b20 	str	r1, [r4, #2848]
  4a7150:	e3001b28 	movw	r1, #2856	; 0xb28
  4a7154:	e282cf87 	add	ip, r2, #540	; 0x21c
  4a7158:	e3e05000 	mvn	r5, #0	; 0x0
  4a715c:	e584c004 	str	ip, [r4, #4]
  4a7160:	e5845b18 	str	r5, [r4, #2840]
  4a7164:	e2822008 	add	r2, r2, #8	; 0x8
  4a7168:	e18460f1 	strd	r6, [r4, r1]
  4a716c:	e5842000 	str	r2, [r4]
  4a7170:	e5843b0c 	str	r3, [r4, #2828]
  4a7174:	e5c43b14 	strb	r3, [r4, #2836]
  4a7178:	e5843b30 	str	r3, [r4, #2864]
  4a717c:	e5843b34 	str	r3, [r4, #2868]
  4a7180:	e5843b38 	str	r3, [r4, #2872]
  4a7184:	e5843b3c 	str	r3, [r4, #2876]
  4a7188:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a718c:	009de380 	.word	0x009de380
  4a7190:	00002e28 	.word	0x00002e28
  4a7194:	00003c1c 	.word	0x00003c1c
