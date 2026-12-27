/* _Z21GenerateVersionNumberPc
 * GenerateVersionNumber(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23997
 * Address: 0x00543aa8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GenerateVersionNumber
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23997
 * Status: analysis listing
 */

00543aa8 <_Z21GenerateVersionNumberPc>:
  543aa8:	e59f102c 	ldr	r1, [pc, #44]	; 543adc <_Z21GenerateVersionNumberPc+0x34>
  543aac:	e3a02001 	mov	r2, #1	; 0x1
  543ab0:	e92d4010 	push	{r4, lr}
  543ab4:	e24dd008 	sub	sp, sp, #8	; 0x8
  543ab8:	e1a04000 	mov	r4, r0
  543abc:	e1a03002 	mov	r3, r2
  543ac0:	e08f1001 	add	r1, pc, r1
  543ac4:	e3a0c005 	mov	ip, #5	; 0x5
  543ac8:	e58dc000 	str	ip, [sp]
  543acc:	ebf8b5ce 	bl	37120c <sprintf@plt>
  543ad0:	e1a00004 	mov	r0, r4
  543ad4:	e28dd008 	add	sp, sp, #8	; 0x8
  543ad8:	e8bd8010 	pop	{r4, pc}
  543adc:	00802f14 	.word	0x00802f14
