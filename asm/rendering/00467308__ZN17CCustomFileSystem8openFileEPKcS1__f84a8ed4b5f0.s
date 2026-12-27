/* _ZN17CCustomFileSystem8openFileEPKcS1_
 * CCustomFileSystem::openFile(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17630
 * Address: 0x00467308  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 17630
 * Status: analysis listing
 */

00467308 <_ZN17CCustomFileSystem8openFileEPKcS1_>:
  467308:	e92d4070 	push	{r4, r5, r6, lr}
  46730c:	e5d13000 	ldrb	r3, [r1]
  467310:	e1a05000 	mov	r5, r0
  467314:	e3530000 	cmp	r3, #0	; 0x0
  467318:	03a04b02 	moveq	r4, #2048	; 0x800
  46731c:	0a00000c 	beq	467354 <_ZN17CCustomFileSystem8openFileEPKcS1_+0x4c>
  467320:	e3a04b02 	mov	r4, #2048	; 0x800
  467324:	e6af3073 	sxtb	r3, r3
  467328:	e3530072 	cmp	r3, #114	; 0x72
  46732c:	03844001 	orreq	r4, r4, #1	; 0x1
  467330:	0a000004 	beq	467348 <_ZN17CCustomFileSystem8openFileEPKcS1_+0x40>
  467334:	e3530077 	cmp	r3, #119	; 0x77
  467338:	03844002 	orreq	r4, r4, #2	; 0x2
  46733c:	0a000001 	beq	467348 <_ZN17CCustomFileSystem8openFileEPKcS1_+0x40>
  467340:	e3530061 	cmp	r3, #97	; 0x61
  467344:	03844004 	orreq	r4, r4, #4	; 0x4
  467348:	e5f13001 	ldrb	r3, [r1, #1]!
  46734c:	e3530000 	cmp	r3, #0	; 0x0
  467350:	1afffff3 	bne	467324 <_ZN17CCustomFileSystem8openFileEPKcS1_+0x1c>
  467354:	e59f1058 	ldr	r1, [pc, #88]	; 4673b4 <_ZN17CCustomFileSystem8openFileEPKcS1_+0xac>
  467358:	e3a03001 	mov	r3, #1	; 0x1
  46735c:	e3a02042 	mov	r2, #66	; 0x42
  467360:	e3a00e57 	mov	r0, #1392	; 0x570
  467364:	e08f1001 	add	r1, pc, r1
  467368:	ebfc93cf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46736c:	e1a01005 	mov	r1, r5
  467370:	e1a02004 	mov	r2, r4
  467374:	e1a06000 	mov	r6, r0
  467378:	eb1297ac 	bl	90d230 <_ZN3glf10FileStreamC1EPKcNS_3ios8openflagE>
  46737c:	e3560000 	cmp	r6, #0	; 0x0
  467380:	0a000003 	beq	467394 <_ZN17CCustomFileSystem8openFileEPKcS1_+0x8c>
  467384:	e1a00006 	mov	r0, r6
  467388:	eb1289ef 	bl	909b4c <_ZNK3glf6Stream8IsOpenedEv>
  46738c:	e2504000 	subs	r4, r0, #0	; 0x0
  467390:	0a000001 	beq	46739c <_ZN17CCustomFileSystem8openFileEPKcS1_+0x94>
  467394:	e1a00006 	mov	r0, r6
  467398:	e8bd8070 	pop	{r4, r5, r6, pc}
  46739c:	e1a00006 	mov	r0, r6
  4673a0:	e5963000 	ldr	r3, [r6]
  4673a4:	e1a0e00f 	mov	lr, pc
  4673a8:	e593f004 	ldr	pc, [r3, #4]
  4673ac:	e1a00004 	mov	r0, r4
  4673b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4673b4:	008d0898 	.word	0x008d0898
