/* _ZN9EngineCar4StopEv
 * EngineCar::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18579
 * Address: 0x004fcce8  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18579
 * Status: analysis listing
 */

004fcce8 <_ZN9EngineCar4StopEv>:
  4fcce8:	e59030b0 	ldr	r3, [r0, #176]
  4fccec:	e92d0030 	push	{r4, r5}
  4fccf0:	e5932000 	ldr	r2, [r3]
  4fccf4:	e3520000 	cmp	r2, #0	; 0x0
  4fccf8:	0a000006 	beq	4fcd18 <_ZN9EngineCar4StopEv+0x30>
  4fccfc:	eddf7a23 	flds	s15, [pc, #140]
  4fcd00:	edc37a15 	fsts	s15, [r3, #84]
  4fcd04:	edc37a16 	fsts	s15, [r3, #88]
  4fcd08:	e59030b0 	ldr	r3, [r0, #176]
  4fcd0c:	e5932000 	ldr	r2, [r3]
  4fcd10:	e3520000 	cmp	r2, #0	; 0x0
  4fcd14:	1dc37a17 	fstsne	s15, [r3, #92]
  4fcd18:	e5905174 	ldr	r5, [r0, #372]
  4fcd1c:	e5901170 	ldr	r1, [r0, #368]
  4fcd20:	e0613005 	rsb	r3, r1, r5
  4fcd24:	e1b03123 	lsrs	r3, r3, #2
  4fcd28:	0a000014 	beq	4fcd80 <_ZN9EngineCar4StopEv+0x98>
  4fcd2c:	e3a02000 	mov	r2, #0	; 0x0
  4fcd30:	eddf7a16 	flds	s15, [pc, #88]
  4fcd34:	e1a03002 	mov	r3, r2
  4fcd38:	e791c102 	ldr	ip, [r1, r2, lsl #2]
  4fcd3c:	e59c20b0 	ldr	r2, [ip, #176]
  4fcd40:	e5924000 	ldr	r4, [r2]
  4fcd44:	e3540000 	cmp	r4, #0	; 0x0
  4fcd48:	0a000007 	beq	4fcd6c <_ZN9EngineCar4StopEv+0x84>
  4fcd4c:	edc27a15 	fsts	s15, [r2, #84]
  4fcd50:	edc27a16 	fsts	s15, [r2, #88]
  4fcd54:	e59c20b0 	ldr	r2, [ip, #176]
  4fcd58:	e5921000 	ldr	r1, [r2]
  4fcd5c:	e3510000 	cmp	r1, #0	; 0x0
  4fcd60:	1dc27a17 	fstsne	s15, [r2, #92]
  4fcd64:	e5905174 	ldr	r5, [r0, #372]
  4fcd68:	e5901170 	ldr	r1, [r0, #368]
  4fcd6c:	e061c005 	rsb	ip, r1, r5
  4fcd70:	e2833001 	add	r3, r3, #1	; 0x1
  4fcd74:	e1a02003 	mov	r2, r3
  4fcd78:	e153014c 	cmp	r3, ip, asr #2
  4fcd7c:	3affffed 	bcc	4fcd38 <_ZN9EngineCar4StopEv+0x50>
  4fcd80:	e3a03001 	mov	r3, #1	; 0x1
  4fcd84:	e5c03168 	strb	r3, [r0, #360]
  4fcd88:	e8bd0030 	pop	{r4, r5}
  4fcd8c:	e12fff1e 	bx	lr
  4fcd90:	00000000 	.word	0x00000000
