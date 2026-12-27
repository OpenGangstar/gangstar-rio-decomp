/* _ZN6MyMath10GetZRotMatEff
 * MyMath::GetZRotMat(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17288
 * Address: 0x0038d124  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17288
 * Status: analysis listing
 */

0038d124 <_ZN6MyMath10GetZRotMatEff>:
  38d124:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  38d128:	eddf7a49 	flds	s15, [pc, #292]
  38d12c:	e24dd080 	sub	sp, sp, #128	; 0x80
  38d130:	ee061a90 	fmsr	s13, r1
  38d134:	e28d3070 	add	r3, sp, #112	; 0x70
  38d138:	e1a0c000 	mov	ip, r0
  38d13c:	edcd7a1e 	fsts	s15, [sp, #120]
  38d140:	edcd7a1f 	fsts	s15, [sp, #124]
  38d144:	e1a05002 	mov	r5, r2
  38d148:	e58d1074 	str	r1, [sp, #116]
  38d14c:	e58d2070 	str	r2, [sp, #112]
  38d150:	eeb77a00 	fconsts	s14, #112
  38d154:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d158:	edcd7a1a 	fsts	s15, [sp, #104]
  38d15c:	e28d4030 	add	r4, sp, #48	; 0x30
  38d160:	edcd7a1b 	fsts	s15, [sp, #108]
  38d164:	e28d6060 	add	r6, sp, #96	; 0x60
  38d168:	e58d5064 	str	r5, [sp, #100]
  38d16c:	e28d8050 	add	r8, sp, #80	; 0x50
  38d170:	e28d5020 	add	r5, sp, #32	; 0x20
  38d174:	edcd7a14 	fsts	s15, [sp, #80]
  38d178:	edcd7a15 	fsts	s15, [sp, #84]
  38d17c:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38d180:	edcd7a17 	fsts	s15, [sp, #92]
  38d184:	e28da010 	add	sl, sp, #16	; 0x10
  38d188:	edcd7a12 	fsts	s15, [sp, #72]
  38d18c:	e28d7040 	add	r7, sp, #64	; 0x40
  38d190:	edcd7a10 	fsts	s15, [sp, #64]
  38d194:	edcd7a11 	fsts	s15, [sp, #68]
  38d198:	e1a0400d 	mov	r4, sp
  38d19c:	eef16a66 	fnegs	s13, s13
  38d1a0:	ed8d7a16 	fsts	s14, [sp, #88]
  38d1a4:	ed8d7a13 	fsts	s14, [sp, #76]
  38d1a8:	edcd6a18 	fsts	s13, [sp, #96]
  38d1ac:	e896000f 	ldm	r6, {r0, r1, r2, r3}
  38d1b0:	e885000f 	stm	r5, {r0, r1, r2, r3}
  38d1b4:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38d1b8:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38d1bc:	eddd7a0c 	flds	s15, [sp, #48]
  38d1c0:	edcc7a00 	fsts	s15, [ip]
  38d1c4:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  38d1c8:	eddd7a08 	flds	s15, [sp, #32]
  38d1cc:	edcc7a04 	fsts	s15, [ip, #16]
  38d1d0:	eddd7a04 	flds	s15, [sp, #16]
  38d1d4:	edcc7a08 	fsts	s15, [ip, #32]
  38d1d8:	eddd7a0d 	flds	s15, [sp, #52]
  38d1dc:	edcc7a01 	fsts	s15, [ip, #4]
  38d1e0:	eddd7a09 	flds	s15, [sp, #36]
  38d1e4:	edcc7a05 	fsts	s15, [ip, #20]
  38d1e8:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38d1ec:	eddd7a00 	flds	s15, [sp]
  38d1f0:	edcc7a0c 	fsts	s15, [ip, #48]
  38d1f4:	e1a0000c 	mov	r0, ip
  38d1f8:	eddd7a05 	flds	s15, [sp, #20]
  38d1fc:	edcc7a09 	fsts	s15, [ip, #36]
  38d200:	eddd7a01 	flds	s15, [sp, #4]
  38d204:	edcc7a0d 	fsts	s15, [ip, #52]
  38d208:	eddd7a0e 	flds	s15, [sp, #56]
  38d20c:	edcc7a02 	fsts	s15, [ip, #8]
  38d210:	eddd7a0a 	flds	s15, [sp, #40]
  38d214:	edcc7a06 	fsts	s15, [ip, #24]
  38d218:	eddd7a06 	flds	s15, [sp, #24]
  38d21c:	edcc7a0a 	fsts	s15, [ip, #40]
  38d220:	eddd7a02 	flds	s15, [sp, #8]
  38d224:	edcc7a0e 	fsts	s15, [ip, #56]
  38d228:	eddd7a0f 	flds	s15, [sp, #60]
  38d22c:	edcc7a03 	fsts	s15, [ip, #12]
  38d230:	eddd7a0b 	flds	s15, [sp, #44]
  38d234:	edcc7a07 	fsts	s15, [ip, #28]
  38d238:	eddd7a07 	flds	s15, [sp, #28]
  38d23c:	edcc7a0b 	fsts	s15, [ip, #44]
  38d240:	eddd7a03 	flds	s15, [sp, #12]
  38d244:	edcc7a0f 	fsts	s15, [ip, #60]
  38d248:	e28dd080 	add	sp, sp, #128	; 0x80
  38d24c:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  38d250:	e12fff1e 	bx	lr
  38d254:	00000000 	.word	0x00000000
