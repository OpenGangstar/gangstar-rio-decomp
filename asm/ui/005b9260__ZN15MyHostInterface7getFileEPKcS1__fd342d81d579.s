/* _ZN15MyHostInterface7getFileEPKcS1_
 * MyHostInterface::getFile(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25124
 * Address: 0x005b9260  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyHostInterface
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25124
 * Status: analysis listing
 */

005b9260 <_ZN15MyHostInterface7getFileEPKcS1_>:
  5b9260:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b9264:	e59f40b8 	ldr	r4, [pc, #184]	; 5b9324 <_ZN15MyHostInterface7getFileEPKcS1_+0xc4>
  5b9268:	e59f60b8 	ldr	r6, [pc, #184]	; 5b9328 <_ZN15MyHostInterface7getFileEPKcS1_+0xc8>
  5b926c:	e24ddf42 	sub	sp, sp, #264	; 0x108
  5b9270:	e08f4004 	add	r4, pc, r4
  5b9274:	e28d5004 	add	r5, sp, #4	; 0x4
  5b9278:	e1a00005 	mov	r0, r5
  5b927c:	e1a07002 	mov	r7, r2
  5b9280:	e7943006 	ldr	r3, [r4, r6]
  5b9284:	e5933000 	ldr	r3, [r3]
  5b9288:	e58d3104 	str	r3, [sp, #260]
  5b928c:	ebf6de6d 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5b9290:	e59f1094 	ldr	r1, [pc, #148]	; 5b932c <_ZN15MyHostInterface7getFileEPKcS1_+0xcc>
  5b9294:	e1a00005 	mov	r0, r5
  5b9298:	e08f1001 	add	r1, pc, r1
  5b929c:	ebf6e016 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5b92a0:	e3500000 	cmp	r0, #0	; 0x0
  5b92a4:	0a000003 	beq	5b92b8 <_ZN15MyHostInterface7getFileEPKcS1_+0x58>
  5b92a8:	e59f1080 	ldr	r1, [pc, #128]	; 5b9330 <_ZN15MyHostInterface7getFileEPKcS1_+0xd0>
  5b92ac:	e3a02005 	mov	r2, #5	; 0x5
  5b92b0:	e08f1001 	add	r1, pc, r1
  5b92b4:	ebf6df3e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5b92b8:	e59f1074 	ldr	r1, [pc, #116]	; 5b9334 <_ZN15MyHostInterface7getFileEPKcS1_+0xd4>
  5b92bc:	e3002163 	movw	r2, #355	; 0x163
  5b92c0:	e3a03001 	mov	r3, #1	; 0x1
  5b92c4:	e3a00024 	mov	r0, #36	; 0x24
  5b92c8:	e08f1001 	add	r1, pc, r1
  5b92cc:	ebf74bf6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5b92d0:	e1a08000 	mov	r8, r0
  5b92d4:	eb0d421e 	bl	909b54 <_ZN3glf8IOStreamC2Ev>
  5b92d8:	e59f3058 	ldr	r3, [pc, #88]	; 5b9338 <_ZN15MyHostInterface7getFileEPKcS1_+0xd8>
  5b92dc:	e1a02007 	mov	r2, r7
  5b92e0:	e3a00000 	mov	r0, #0	; 0x0
  5b92e4:	e1a01005 	mov	r1, r5
  5b92e8:	e5880020 	str	r0, [r8, #32]
  5b92ec:	e1a00008 	mov	r0, r8
  5b92f0:	e7943003 	ldr	r3, [r4, r3]
  5b92f4:	e2833008 	add	r3, r3, #8	; 0x8
  5b92f8:	e5883000 	str	r3, [r8]
  5b92fc:	ebfffe18 	bl	5b8b64 <_ZN10MyIoStream4OpenEPKcS1_>
  5b9300:	e7943006 	ldr	r3, [r4, r6]
  5b9304:	e59d2104 	ldr	r2, [sp, #260]
  5b9308:	e1a00008 	mov	r0, r8
  5b930c:	e5933000 	ldr	r3, [r3]
  5b9310:	e1520003 	cmp	r2, r3
  5b9314:	1a000001 	bne	5b9320 <_ZN15MyHostInterface7getFileEPKcS1_+0xc0>
  5b9318:	e28ddf42 	add	sp, sp, #264	; 0x108
  5b931c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b9320:	ebf6ddc1 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5b9324:	008cc234 	.word	0x008cc234
  5b9328:	00004038 	.word	0x00004038
  5b932c:	007985dc 	.word	0x007985dc
  5b9330:	00798a38 	.word	0x00798a38
  5b9334:	007984f0 	.word	0x007984f0
  5b9338:	00003210 	.word	0x00003210
