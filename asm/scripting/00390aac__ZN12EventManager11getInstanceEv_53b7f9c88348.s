/* _ZN12EventManager11getInstanceEv
 * EventManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24407
 * Address: 0x00390aac  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24407
 * Status: analysis listing
 */

00390aac <_ZN12EventManager11getInstanceEv>:
  390aac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  390ab0:	e59f4068 	ldr	r4, [pc, #104]	; 390b20 <_ZN12EventManager11getInstanceEv+0x74>
  390ab4:	e59f3068 	ldr	r3, [pc, #104]	; 390b24 <_ZN12EventManager11getInstanceEv+0x78>
  390ab8:	e08f4004 	add	r4, pc, r4
  390abc:	e7946003 	ldr	r6, [r4, r3]
  390ac0:	e5963000 	ldr	r3, [r6]
  390ac4:	e3130001 	tst	r3, #1	; 0x1
  390ac8:	0a000002 	beq	390ad8 <_ZN12EventManager11getInstanceEv+0x2c>
  390acc:	e59f5054 	ldr	r5, [pc, #84]	; 390b28 <_ZN12EventManager11getInstanceEv+0x7c>
  390ad0:	e7940005 	ldr	r0, [r4, r5]
  390ad4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390ad8:	e1a00006 	mov	r0, r6
  390adc:	ebff80f5 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  390ae0:	e3500000 	cmp	r0, #0	; 0x0
  390ae4:	0afffff8 	beq	390acc <_ZN12EventManager11getInstanceEv+0x20>
  390ae8:	e59f5038 	ldr	r5, [pc, #56]	; 390b28 <_ZN12EventManager11getInstanceEv+0x7c>
  390aec:	e7947005 	ldr	r7, [r4, r5]
  390af0:	e1a00007 	mov	r0, r7
  390af4:	eb08dd9e 	bl	5c8174 <_ZN12EventManagerC1Ev>
  390af8:	e1a00006 	mov	r0, r6
  390afc:	ebff819b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  390b00:	e59f3024 	ldr	r3, [pc, #36]	; 390b2c <_ZN12EventManager11getInstanceEv+0x80>
  390b04:	e1a00007 	mov	r0, r7
  390b08:	e7941003 	ldr	r1, [r4, r3]
  390b0c:	e59f301c 	ldr	r3, [pc, #28]	; 390b30 <_ZN12EventManager11getInstanceEv+0x84>
  390b10:	e7942003 	ldr	r2, [r4, r3]
  390b14:	ebff7fc1 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  390b18:	e7940005 	ldr	r0, [r4, r5]
  390b1c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390b20:	00af49ec 	.word	0x00af49ec
  390b24:	000045cc 	.word	0x000045cc
  390b28:	000007b0 	.word	0x000007b0
  390b2c:	000039e0 	.word	0x000039e0
  390b30:	00001838 	.word	0x00001838
