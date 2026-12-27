/* _ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE
 * CollisionMesh::transform(glitch::core::CMatrix4<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5044
 * Address: 0x003e4190  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5044
 * Status: analysis listing
 */

003e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>:
  3e4190:	e590c000 	ldr	ip, [r0]
  3e4194:	eddf7a67 	flds	s15, [pc, #412]
  3e4198:	e5903004 	ldr	r3, [r0, #4]
  3e419c:	edc07a0b 	fsts	s15, [r0, #44]
  3e41a0:	edc07a09 	fsts	s15, [r0, #36]
  3e41a4:	edc07a0a 	fsts	s15, [r0, #40]
  3e41a8:	e06c3003 	rsb	r3, ip, r3
  3e41ac:	eddf7a62 	flds	s15, [pc, #392]
  3e41b0:	e92d00f0 	push	{r4, r5, r6, r7}
  3e41b4:	edc07a0e 	fsts	s15, [r0, #56]
  3e41b8:	e1a03143 	asr	r3, r3, #2
  3e41bc:	edc07a0c 	fsts	s15, [r0, #48]
  3e41c0:	edc07a0d 	fsts	s15, [r0, #52]
  3e41c4:	e0832103 	add	r2, r3, r3, lsl #2
  3e41c8:	e0822202 	add	r2, r2, r2, lsl #4
  3e41cc:	e0822402 	add	r2, r2, r2, lsl #8
  3e41d0:	e0822802 	add	r2, r2, r2, lsl #16
  3e41d4:	e0833082 	add	r3, r3, r2, lsl #1
  3e41d8:	e3530000 	cmp	r3, #0	; 0x0
  3e41dc:	0a000053 	beq	3e4330 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x1a0>
  3e41e0:	e3a03000 	mov	r3, #0	; 0x0
  3e41e4:	e590400c 	ldr	r4, [r0, #12]
  3e41e8:	e1a05003 	mov	r5, r3
  3e41ec:	e08c2003 	add	r2, ip, r3
  3e41f0:	edd17a04 	flds	s15, [r1, #16]
  3e41f4:	ed927a01 	flds	s14, [r2, #4]
  3e41f8:	ee677a27 	fmuls	s15, s14, s15
  3e41fc:	ed925a00 	flds	s10, [r2]
  3e4200:	edd15a00 	flds	s11, [r1]
  3e4204:	ed926a02 	flds	s12, [r2, #8]
  3e4208:	edd16a08 	flds	s13, [r1, #32]
  3e420c:	ed917a0c 	flds	s14, [r1, #48]
  3e4210:	e0846003 	add	r6, r4, r3
  3e4214:	e2855001 	add	r5, r5, #1	; 0x1
  3e4218:	ee457a25 	fmacs	s15, s10, s11
  3e421c:	ee467a26 	fmacs	s15, s12, s13
  3e4220:	ee777a87 	fadds	s15, s15, s14
  3e4224:	ee177a90 	fmrs	r7, s15
  3e4228:	e7847003 	str	r7, [r4, r3]
  3e422c:	ed927a01 	flds	s14, [r2, #4]
  3e4230:	edd17a05 	flds	s15, [r1, #20]
  3e4234:	ee677a27 	fmuls	s15, s14, s15
  3e4238:	ed925a00 	flds	s10, [r2]
  3e423c:	edd15a01 	flds	s11, [r1, #4]
  3e4240:	ed926a02 	flds	s12, [r2, #8]
  3e4244:	edd16a09 	flds	s13, [r1, #36]
  3e4248:	ed917a0d 	flds	s14, [r1, #52]
  3e424c:	ee457a25 	fmacs	s15, s10, s11
  3e4250:	ee467a26 	fmacs	s15, s12, s13
  3e4254:	ee777a87 	fadds	s15, s15, s14
  3e4258:	edc67a01 	fsts	s15, [r6, #4]
  3e425c:	ed927a01 	flds	s14, [r2, #4]
  3e4260:	edd17a06 	flds	s15, [r1, #24]
  3e4264:	ee677a27 	fmuls	s15, s14, s15
  3e4268:	ed925a00 	flds	s10, [r2]
  3e426c:	edd15a02 	flds	s11, [r1, #8]
  3e4270:	ed926a02 	flds	s12, [r2, #8]
  3e4274:	edd16a0a 	flds	s13, [r1, #40]
  3e4278:	ed917a0e 	flds	s14, [r1, #56]
  3e427c:	ee457a25 	fmacs	s15, s10, s11
  3e4280:	ee467a26 	fmacs	s15, s12, s13
  3e4284:	ee777a87 	fadds	s15, s15, s14
  3e4288:	edc67a02 	fsts	s15, [r6, #8]
  3e428c:	e590400c 	ldr	r4, [r0, #12]
  3e4290:	ed906a0c 	flds	s12, [r0, #48]
  3e4294:	e0842003 	add	r2, r4, r3
  3e4298:	edd26a00 	flds	s13, [r2]
  3e429c:	eef46ac6 	fcmpes	s13, s12
  3e42a0:	ed927a01 	flds	s14, [r2, #4]
  3e42a4:	ed906a0d 	flds	s12, [r0, #52]
  3e42a8:	edd27a02 	flds	s15, [r2, #8]
  3e42ac:	e283300c 	add	r3, r3, #12	; 0xc
  3e42b0:	eef1fa10 	fmstat
  3e42b4:	eeb47ac6 	fcmpes	s14, s12
  3e42b8:	cdc06a0c 	fstsgt	s13, [r0, #48]
  3e42bc:	ed906a0e 	flds	s12, [r0, #56]
  3e42c0:	eef1fa10 	fmstat
  3e42c4:	eef47ac6 	fcmpes	s15, s12
  3e42c8:	cd807a0d 	fstsgt	s14, [r0, #52]
  3e42cc:	eef1fa10 	fmstat
  3e42d0:	cdc07a0e 	fstsgt	s15, [r0, #56]
  3e42d4:	e590c000 	ldr	ip, [r0]
  3e42d8:	ed906a09 	flds	s12, [r0, #36]
  3e42dc:	e5902004 	ldr	r2, [r0, #4]
  3e42e0:	eef46ac6 	fcmpes	s13, s12
  3e42e4:	e06c2002 	rsb	r2, ip, r2
  3e42e8:	e1a02142 	asr	r2, r2, #2
  3e42ec:	eef1fa10 	fmstat
  3e42f0:	4dc06a09 	fstsmi	s13, [r0, #36]
  3e42f4:	edd06a0a 	flds	s13, [r0, #40]
  3e42f8:	e0826102 	add	r6, r2, r2, lsl #2
  3e42fc:	eeb47ae6 	fcmpes	s14, s13
  3e4300:	e0866206 	add	r6, r6, r6, lsl #4
  3e4304:	e0866406 	add	r6, r6, r6, lsl #8
  3e4308:	eef1fa10 	fmstat
  3e430c:	4d807a0a 	fstsmi	s14, [r0, #40]
  3e4310:	ed907a0b 	flds	s14, [r0, #44]
  3e4314:	eef47ac7 	fcmpes	s15, s14
  3e4318:	e0866806 	add	r6, r6, r6, lsl #16
  3e431c:	e0822086 	add	r2, r2, r6, lsl #1
  3e4320:	eef1fa10 	fmstat
  3e4324:	4dc07a0b 	fstsmi	s15, [r0, #44]
  3e4328:	e1550002 	cmp	r5, r2
  3e432c:	3affffae 	bcc	3e41ec <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE+0x5c>
  3e4330:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3e4334:	e12fff1e 	bx	lr
  3e4338:	7f7fffff 	.word	0x7f7fffff
  3e433c:	ff7fffff 	.word	0xff7fffff
