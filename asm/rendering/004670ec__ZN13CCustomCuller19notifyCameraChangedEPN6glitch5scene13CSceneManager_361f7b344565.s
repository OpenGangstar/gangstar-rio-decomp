/* _ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE
 * CCustomCuller::notifyCameraChanged(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23304
 * Address: 0x004670ec  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomCuller; source candidate from embedded path
 * Source file candidate: CCustomCuller.cpp
 * Section: .text
 * Alias symbol indices: 23304
 * Status: analysis listing
 */

004670ec <_ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE>:
  4670ec:	e92d4070 	push	{r4, r5, r6, lr}
  4670f0:	e5903014 	ldr	r3, [r0, #20]
  4670f4:	e3a02001 	mov	r2, #1	; 0x1
  4670f8:	e1a04000 	mov	r4, r0
  4670fc:	e3530000 	cmp	r3, #0	; 0x0
  467100:	e1a05001 	mov	r5, r1
  467104:	e5c02028 	strb	r2, [r0, #40]
  467108:	0a000005 	beq	467124 <_ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE+0x38>
  46710c:	e1a00003 	mov	r0, r3
  467110:	e1a01005 	mov	r1, r5
  467114:	e5933000 	ldr	r3, [r3]
  467118:	e1a0e00f 	mov	lr, pc
  46711c:	e593f020 	ldr	pc, [r3, #32]
  467120:	e8bd8070 	pop	{r4, r5, r6, pc}
  467124:	e59f0020 	ldr	r0, [pc, #32]	; 46714c <_ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE+0x60>
  467128:	e3a010a6 	mov	r1, #166	; 0xa6
  46712c:	e59f201c 	ldr	r2, [pc, #28]	; 467150 <_ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE+0x64>
  467130:	e59f301c 	ldr	r3, [pc, #28]	; 467154 <_ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE+0x68>
  467134:	e08f0000 	add	r0, pc, r0
  467138:	e08f2002 	add	r2, pc, r2
  46713c:	e08f3003 	add	r3, pc, r3
  467140:	ebfc288e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  467144:	e5943014 	ldr	r3, [r4, #20]
  467148:	eaffffef 	b	46710c <_ZN13CCustomCuller19notifyCameraChangedEPN6glitch5scene13CSceneManagerE+0x20>
  46714c:	008c2c60 	.word	0x008c2c60
  467150:	008d300c 	.word	0x008d300c
  467154:	008c2c94 	.word	0x008c2c94
