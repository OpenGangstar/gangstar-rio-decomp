/* _ZN6MyMath14GetScaleMatrixENS_6Vect4DE
 * MyMath::GetScaleMatrix(MyMath::Vect4D)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15996
 * Address: 0x0038dab8  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15996
 * Status: analysis listing
 */

0038dab8 <_ZN6MyMath14GetScaleMatrixENS_6Vect4DE>:
  38dab8:	e24dd010 	sub	sp, sp, #16	; 0x10
  38dabc:	e1a0c000 	mov	ip, r0
  38dac0:	eddf7a4c 	flds	s15, [pc, #304]
  38dac4:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  38dac8:	e24dd080 	sub	sp, sp, #128	; 0x80
  38dacc:	e28d509c 	add	r5, sp, #156	; 0x9c
  38dad0:	e28d4070 	add	r4, sp, #112	; 0x70
  38dad4:	e28d6030 	add	r6, sp, #48	; 0x30
  38dad8:	e28da020 	add	sl, sp, #32	; 0x20
  38dadc:	e885000e 	stm	r5, {r1, r2, r3}
  38dae0:	edcd7a1d 	fsts	s15, [sp, #116]
  38dae4:	ed9d7a27 	flds	s14, [sp, #156]
  38dae8:	edcd7a1e 	fsts	s15, [sp, #120]
  38daec:	ed8d7a1c 	fsts	s14, [sp, #112]
  38daf0:	edcd7a1f 	fsts	s15, [sp, #124]
  38daf4:	ed9d7a28 	flds	s14, [sp, #160]
  38daf8:	e894000f 	ldm	r4, {r0, r1, r2, r3}
  38dafc:	ed8d7a19 	fsts	s14, [sp, #100]
  38db00:	eeb77a00 	fconsts	s14, #112
  38db04:	e28d5060 	add	r5, sp, #96	; 0x60
  38db08:	edcd7a18 	fsts	s15, [sp, #96]
  38db0c:	edcd7a1a 	fsts	s15, [sp, #104]
  38db10:	edcd7a1b 	fsts	s15, [sp, #108]
  38db14:	e28d4050 	add	r4, sp, #80	; 0x50
  38db18:	edcd7a12 	fsts	s15, [sp, #72]
  38db1c:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38db20:	edcd7a14 	fsts	s15, [sp, #80]
  38db24:	edcd7a15 	fsts	s15, [sp, #84]
  38db28:	edcd7a17 	fsts	s15, [sp, #92]
  38db2c:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38db30:	e28d7010 	add	r7, sp, #16	; 0x10
  38db34:	e28d8040 	add	r8, sp, #64	; 0x40
  38db38:	e1a0500d 	mov	r5, sp
  38db3c:	ed8d7a13 	fsts	s14, [sp, #76]
  38db40:	ed9d7a29 	flds	s14, [sp, #164]
  38db44:	ed8d7a16 	fsts	s14, [sp, #88]
  38db48:	edcd7a10 	fsts	s15, [sp, #64]
  38db4c:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38db50:	edcd7a11 	fsts	s15, [sp, #68]
  38db54:	eddd7a0c 	flds	s15, [sp, #48]
  38db58:	edcc7a00 	fsts	s15, [ip]
  38db5c:	e894000f 	ldm	r4, {r0, r1, r2, r3}
  38db60:	eddd7a08 	flds	s15, [sp, #32]
  38db64:	edcc7a04 	fsts	s15, [ip, #16]
  38db68:	eddd7a0d 	flds	s15, [sp, #52]
  38db6c:	edcc7a01 	fsts	s15, [ip, #4]
  38db70:	eddd7a09 	flds	s15, [sp, #36]
  38db74:	edcc7a05 	fsts	s15, [ip, #20]
  38db78:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38db7c:	eddd7a04 	flds	s15, [sp, #16]
  38db80:	edcc7a08 	fsts	s15, [ip, #32]
  38db84:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38db88:	eddd7a05 	flds	s15, [sp, #20]
  38db8c:	edcc7a09 	fsts	s15, [ip, #36]
  38db90:	e885000f 	stm	r5, {r0, r1, r2, r3}
  38db94:	eddd7a00 	flds	s15, [sp]
  38db98:	edcc7a0c 	fsts	s15, [ip, #48]
  38db9c:	eddd7a01 	flds	s15, [sp, #4]
  38dba0:	edcc7a0d 	fsts	s15, [ip, #52]
  38dba4:	e1a0000c 	mov	r0, ip
  38dba8:	eddd7a0e 	flds	s15, [sp, #56]
  38dbac:	edcc7a02 	fsts	s15, [ip, #8]
  38dbb0:	eddd7a0a 	flds	s15, [sp, #40]
  38dbb4:	edcc7a06 	fsts	s15, [ip, #24]
  38dbb8:	eddd7a06 	flds	s15, [sp, #24]
  38dbbc:	edcc7a0a 	fsts	s15, [ip, #40]
  38dbc0:	eddd7a02 	flds	s15, [sp, #8]
  38dbc4:	edcc7a0e 	fsts	s15, [ip, #56]
  38dbc8:	eddd7a0f 	flds	s15, [sp, #60]
  38dbcc:	edcc7a03 	fsts	s15, [ip, #12]
  38dbd0:	eddd7a0b 	flds	s15, [sp, #44]
  38dbd4:	edcc7a07 	fsts	s15, [ip, #28]
  38dbd8:	eddd7a07 	flds	s15, [sp, #28]
  38dbdc:	edcc7a0b 	fsts	s15, [ip, #44]
  38dbe0:	eddd7a03 	flds	s15, [sp, #12]
  38dbe4:	edcc7a0f 	fsts	s15, [ip, #60]
  38dbe8:	e28dd080 	add	sp, sp, #128	; 0x80
  38dbec:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  38dbf0:	e28dd010 	add	sp, sp, #16	; 0x10
  38dbf4:	e12fff1e 	bx	lr
  38dbf8:	00000000 	.word	0x00000000
