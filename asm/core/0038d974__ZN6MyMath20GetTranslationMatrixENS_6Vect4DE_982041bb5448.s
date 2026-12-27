/* _ZN6MyMath20GetTranslationMatrixENS_6Vect4DE
 * MyMath::GetTranslationMatrix(MyMath::Vect4D)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18072
 * Address: 0x0038d974  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18072
 * Status: analysis listing
 */

0038d974 <_ZN6MyMath20GetTranslationMatrixENS_6Vect4DE>:
  38d974:	eeb77a00 	fconsts	s14, #112
  38d978:	e24dd010 	sub	sp, sp, #16	; 0x10
  38d97c:	e1a0c000 	mov	ip, r0
  38d980:	eddf7a4b 	flds	s15, [pc, #300]
  38d984:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  38d988:	e24dd080 	sub	sp, sp, #128	; 0x80
  38d98c:	e28d40a4 	add	r4, sp, #164	; 0xa4
  38d990:	e28d6070 	add	r6, sp, #112	; 0x70
  38d994:	e28d5030 	add	r5, sp, #48	; 0x30
  38d998:	e28d7060 	add	r7, sp, #96	; 0x60
  38d99c:	e884000e 	stm	r4, {r1, r2, r3}
  38d9a0:	edcd7a1d 	fsts	s15, [sp, #116]
  38d9a4:	edcd7a1e 	fsts	s15, [sp, #120]
  38d9a8:	edcd7a1f 	fsts	s15, [sp, #124]
  38d9ac:	edcd7a18 	fsts	s15, [sp, #96]
  38d9b0:	edcd7a1a 	fsts	s15, [sp, #104]
  38d9b4:	edcd7a1b 	fsts	s15, [sp, #108]
  38d9b8:	e28d8020 	add	r8, sp, #32	; 0x20
  38d9bc:	ed8d7a1c 	fsts	s14, [sp, #112]
  38d9c0:	e896000f 	ldm	r6, {r0, r1, r2, r3}
  38d9c4:	ed8d7a19 	fsts	s14, [sp, #100]
  38d9c8:	e28da050 	add	sl, sp, #80	; 0x50
  38d9cc:	edcd7a17 	fsts	s15, [sp, #92]
  38d9d0:	edcd7a14 	fsts	s15, [sp, #80]
  38d9d4:	ed8d7a13 	fsts	s14, [sp, #76]
  38d9d8:	e28d9010 	add	r9, sp, #16	; 0x10
  38d9dc:	e28db040 	add	fp, sp, #64	; 0x40
  38d9e0:	e1a0400d 	mov	r4, sp
  38d9e4:	e885000f 	stm	r5, {r0, r1, r2, r3}
  38d9e8:	eddd6a29 	flds	s13, [sp, #164]
  38d9ec:	edcd6a10 	fsts	s13, [sp, #64]
  38d9f0:	eddd6a2a 	flds	s13, [sp, #168]
  38d9f4:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  38d9f8:	edcd6a11 	fsts	s13, [sp, #68]
  38d9fc:	eddd6a2b 	flds	s13, [sp, #172]
  38da00:	edcd6a12 	fsts	s13, [sp, #72]
  38da04:	edcd7a15 	fsts	s15, [sp, #84]
  38da08:	ed8d7a16 	fsts	s14, [sp, #88]
  38da0c:	eddd7a0c 	flds	s15, [sp, #48]
  38da10:	e888000f 	stm	r8, {r0, r1, r2, r3}
  38da14:	edcc7a00 	fsts	s15, [ip]
  38da18:	eddd7a08 	flds	s15, [sp, #32]
  38da1c:	e89a000f 	ldm	sl, {r0, r1, r2, r3}
  38da20:	edcc7a04 	fsts	s15, [ip, #16]
  38da24:	eddd7a0d 	flds	s15, [sp, #52]
  38da28:	edcc7a01 	fsts	s15, [ip, #4]
  38da2c:	eddd7a09 	flds	s15, [sp, #36]
  38da30:	edcc7a05 	fsts	s15, [ip, #20]
  38da34:	e889000f 	stm	r9, {r0, r1, r2, r3}
  38da38:	eddd7a04 	flds	s15, [sp, #16]
  38da3c:	edcc7a08 	fsts	s15, [ip, #32]
  38da40:	e89b000f 	ldm	fp, {r0, r1, r2, r3}
  38da44:	eddd7a05 	flds	s15, [sp, #20]
  38da48:	edcc7a09 	fsts	s15, [ip, #36]
  38da4c:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38da50:	eddd7a00 	flds	s15, [sp]
  38da54:	edcc7a0c 	fsts	s15, [ip, #48]
  38da58:	eddd7a01 	flds	s15, [sp, #4]
  38da5c:	edcc7a0d 	fsts	s15, [ip, #52]
  38da60:	e1a0000c 	mov	r0, ip
  38da64:	eddd7a0e 	flds	s15, [sp, #56]
  38da68:	edcc7a02 	fsts	s15, [ip, #8]
  38da6c:	eddd7a0a 	flds	s15, [sp, #40]
  38da70:	edcc7a06 	fsts	s15, [ip, #24]
  38da74:	eddd7a06 	flds	s15, [sp, #24]
  38da78:	edcc7a0a 	fsts	s15, [ip, #40]
  38da7c:	eddd7a02 	flds	s15, [sp, #8]
  38da80:	edcc7a0e 	fsts	s15, [ip, #56]
  38da84:	eddd7a0f 	flds	s15, [sp, #60]
  38da88:	edcc7a03 	fsts	s15, [ip, #12]
  38da8c:	eddd7a0b 	flds	s15, [sp, #44]
  38da90:	edcc7a07 	fsts	s15, [ip, #28]
  38da94:	eddd7a07 	flds	s15, [sp, #28]
  38da98:	edcc7a0b 	fsts	s15, [ip, #44]
  38da9c:	eddd7a03 	flds	s15, [sp, #12]
  38daa0:	edcc7a0f 	fsts	s15, [ip, #60]
  38daa4:	e28dd080 	add	sp, sp, #128	; 0x80
  38daa8:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  38daac:	e28dd010 	add	sp, sp, #16	; 0x10
  38dab0:	e12fff1e 	bx	lr
  38dab4:	00000000 	.word	0x00000000
