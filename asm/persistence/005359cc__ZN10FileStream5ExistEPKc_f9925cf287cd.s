/* _ZN10FileStream5ExistEPKc
 * FileStream::Exist(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1006
 * Address: 0x005359cc  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1006
 * Status: analysis listing
 */

005359cc <_ZN10FileStream5ExistEPKc>:
  5359cc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5359d0:	e59f407c 	ldr	r4, [pc, #124]	; 535a54 <_ZN10FileStream5ExistEPKc+0x88>
  5359d4:	e59f607c 	ldr	r6, [pc, #124]	; 535a58 <_ZN10FileStream5ExistEPKc+0x8c>
  5359d8:	e24ddd16 	sub	sp, sp, #1408	; 0x580
  5359dc:	e08f4004 	add	r4, pc, r4
  5359e0:	e24dd004 	sub	sp, sp, #4	; 0x4
  5359e4:	e1a07000 	mov	r7, r0
  5359e8:	e1a0000d 	mov	r0, sp
  5359ec:	e7943006 	ldr	r3, [r4, r6]
  5359f0:	e1a0500d 	mov	r5, sp
  5359f4:	e5933000 	ldr	r3, [r3]
  5359f8:	e58d357c 	str	r3, [sp, #1404]
  5359fc:	eb000027 	bl	535aa0 <_ZN10FileStreamC1Ev>
  535a00:	e1a01007 	mov	r1, r7
  535a04:	e1a0000d 	mov	r0, sp
  535a08:	e3a02001 	mov	r2, #1	; 0x1
  535a0c:	eb00008f 	bl	535c50 <_ZN10FileStream4OpenEPKci>
  535a10:	e2507000 	subs	r7, r0, #0	; 0x0
  535a14:	0a000002 	beq	535a24 <_ZN10FileStream5ExistEPKc+0x58>
  535a18:	e1a0000d 	mov	r0, sp
  535a1c:	e3a07001 	mov	r7, #1	; 0x1
  535a20:	eb0000dc 	bl	535d98 <_ZN10FileStream5CloseEv>
  535a24:	e1a0000d 	mov	r0, sp
  535a28:	eb00006e 	bl	535be8 <_ZN10FileStreamD1Ev>
  535a2c:	e7943006 	ldr	r3, [r4, r6]
  535a30:	e59d257c 	ldr	r2, [sp, #1404]
  535a34:	e1a00007 	mov	r0, r7
  535a38:	e5933000 	ldr	r3, [r3]
  535a3c:	e1520003 	cmp	r2, r3
  535a40:	1a000002 	bne	535a50 <_ZN10FileStream5ExistEPKc+0x84>
  535a44:	e28ddf61 	add	sp, sp, #388	; 0x184
  535a48:	e28ddb01 	add	sp, sp, #1024	; 0x400
  535a4c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  535a50:	ebf8ebf5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  535a54:	0094fac8 	.word	0x0094fac8
  535a58:	00004038 	.word	0x00004038
