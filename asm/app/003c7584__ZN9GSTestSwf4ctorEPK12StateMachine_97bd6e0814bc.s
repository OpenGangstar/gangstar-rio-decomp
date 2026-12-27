/* _ZN9GSTestSwf4ctorEPK12StateMachine
 * GSTestSwf::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2930
 * Address: 0x003c7584  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSTestSwf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2930
 * Status: analysis listing
 */

003c7584 <_ZN9GSTestSwf4ctorEPK12StateMachine>:
  3c7584:	eef77a00 	fconsts	s15, #112
  3c7588:	e59f309c 	ldr	r3, [pc, #156]	; 3c762c <_ZN9GSTestSwf4ctorEPK12StateMachine+0xa8>
  3c758c:	e92d4070 	push	{r4, r5, r6, lr}
  3c7590:	e24dd038 	sub	sp, sp, #56	; 0x38
  3c7594:	e3a06000 	mov	r6, #0	; 0x0
  3c7598:	e79f3003 	ldr	r3, [pc, r3]
  3c759c:	e1a05000 	mov	r5, r0
  3c75a0:	e58d3018 	str	r3, [sp, #24]
  3c75a4:	e58d6004 	str	r6, [sp, #4]
  3c75a8:	e28d4004 	add	r4, sp, #4	; 0x4
  3c75ac:	e58d6008 	str	r6, [sp, #8]
  3c75b0:	e58d600c 	str	r6, [sp, #12]
  3c75b4:	e58d6010 	str	r6, [sp, #16]
  3c75b8:	e58d6014 	str	r6, [sp, #20]
  3c75bc:	edcd7a0b 	fsts	s15, [sp, #44]
  3c75c0:	e58d601c 	str	r6, [sp, #28]
  3c75c4:	e58d6020 	str	r6, [sp, #32]
  3c75c8:	e58d6024 	str	r6, [sp, #36]
  3c75cc:	e58d6028 	str	r6, [sp, #40]
  3c75d0:	ebff27fc 	bl	3915c8 <_Z14GetVideoDriverv>
  3c75d4:	e58d601c 	str	r6, [sp, #28]
  3c75d8:	e58d6020 	str	r6, [sp, #32]
  3c75dc:	e58d0004 	str	r0, [sp, #4]
  3c75e0:	e1a00004 	mov	r0, r4
  3c75e4:	eb16cda2 	bl	97ac74 <_ZN7gameswf10initializeERKNS_24InitializationParametersE>
  3c75e8:	e59fc040 	ldr	ip, [pc, #64]	; 3c7630 <_ZN9GSTestSwf4ctorEPK12StateMachine+0xac>
  3c75ec:	e59f3040 	ldr	r3, [pc, #64]	; 3c7634 <_ZN9GSTestSwf4ctorEPK12StateMachine+0xb0>
  3c75f0:	e3a01001 	mov	r1, #1	; 0x1
  3c75f4:	e79fc00c 	ldr	ip, [pc, ip]
  3c75f8:	e5950004 	ldr	r0, [r5, #4]
  3c75fc:	e28d2030 	add	r2, sp, #48	; 0x30
  3c7600:	e08f3003 	add	r3, pc, r3
  3c7604:	e59cc000 	ldr	ip, [ip]
  3c7608:	e58d3030 	str	r3, [sp, #48]
  3c760c:	e58dc034 	str	ip, [sp, #52]
  3c7610:	eb07cc3f 	bl	5ba714 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo>
  3c7614:	e2840010 	add	r0, r4, #16	; 0x10
  3c7618:	eb00b4e3 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3c761c:	e2840008 	add	r0, r4, #8	; 0x8
  3c7620:	eb00b4e1 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3c7624:	e28dd038 	add	sp, sp, #56	; 0x38
  3c7628:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c762c:	00ac16e0 	.word	0x00ac16e0
  3c7630:	00abedbc 	.word	0x00abedbc
  3c7634:	009fd8d8 	.word	0x009fd8d8
