/* _ZN13BatchUserDataC1Ev
 * BatchUserData::BatchUserData()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27846
 * Address: 0x00529c14  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:BatchUserData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27846
 * Status: analysis listing
 */

00529c14 <_ZN13BatchUserDataC1Ev>:
  529c14:	e59f3050 	ldr	r3, [pc, #80]	; 529c6c <_ZN13BatchUserDataC1Ev+0x58>
  529c18:	e2802014 	add	r2, r0, #20	; 0x14
  529c1c:	e92d0030 	push	{r4, r5}
  529c20:	e59f5048 	ldr	r5, [pc, #72]	; 529c70 <_ZN13BatchUserDataC1Ev+0x5c>
  529c24:	e08f3003 	add	r3, pc, r3
  529c28:	e3a04000 	mov	r4, #0	; 0x0
  529c2c:	e1a01004 	mov	r1, r4
  529c30:	e280c08c 	add	ip, r0, #140	; 0x8c
  529c34:	e7935005 	ldr	r5, [r3, r5]
  529c38:	e5804008 	str	r4, [r0, #8]
  529c3c:	e2855008 	add	r5, r5, #8	; 0x8
  529c40:	e580400c 	str	r4, [r0, #12]
  529c44:	e5805000 	str	r5, [r0]
  529c48:	e5804010 	str	r4, [r0, #16]
  529c4c:	e5821000 	str	r1, [r2]
  529c50:	e5821004 	str	r1, [r2, #4]
  529c54:	e5821008 	str	r1, [r2, #8]
  529c58:	e282200c 	add	r2, r2, #12	; 0xc
  529c5c:	e152000c 	cmp	r2, ip
  529c60:	1afffff9 	bne	529c4c <_ZN13BatchUserDataC1Ev+0x38>
  529c64:	e8bd0030 	pop	{r4, r5}
  529c68:	e12fff1e 	bx	lr
  529c6c:	0095b880 	.word	0x0095b880
  529c70:	00003d0c 	.word	0x00003d0c
