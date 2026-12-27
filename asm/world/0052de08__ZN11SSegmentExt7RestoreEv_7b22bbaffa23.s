/* _ZN11SSegmentExt7RestoreEv
 * SSegmentExt::Restore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12367
 * Address: 0x0052de08  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12367
 * Status: analysis listing
 */

0052de08 <_ZN11SSegmentExt7RestoreEv>:
  52de08:	e92d4070 	push	{r4, r5, r6, lr}
  52de0c:	e1d030f0 	ldrsh	r3, [r0]
  52de10:	e59f406c 	ldr	r4, [pc, #108]	; 52de84 <_ZN11SSegmentExt7RestoreEv+0x7c>
  52de14:	e3530005 	cmp	r3, #5	; 0x5
  52de18:	e08f4004 	add	r4, pc, r4
  52de1c:	18bd8070 	popne	{r4, r5, r6, pc}
  52de20:	e59f2060 	ldr	r2, [pc, #96]	; 52de88 <_ZN11SSegmentExt7RestoreEv+0x80>
  52de24:	e1d030b2 	ldrh	r3, [r0, #2]
  52de28:	e7945002 	ldr	r5, [r4, r2]
  52de2c:	e3c33010 	bic	r3, r3, #16	; 0x10
  52de30:	e1c030b2 	strh	r3, [r0, #2]
  52de34:	e5953000 	ldr	r3, [r5]
  52de38:	e3130001 	tst	r3, #1	; 0x1
  52de3c:	18bd8070 	popne	{r4, r5, r6, pc}
  52de40:	e1a00005 	mov	r0, r5
  52de44:	ebf90c1b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  52de48:	e3500000 	cmp	r0, #0	; 0x0
  52de4c:	08bd8070 	popeq	{r4, r5, r6, pc}
  52de50:	e59f3034 	ldr	r3, [pc, #52]	; 52de8c <_ZN11SSegmentExt7RestoreEv+0x84>
  52de54:	e7946003 	ldr	r6, [r4, r3]
  52de58:	e1a00006 	mov	r0, r6
  52de5c:	eb028b7c 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  52de60:	e1a00005 	mov	r0, r5
  52de64:	ebf90cc1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  52de68:	e59f3020 	ldr	r3, [pc, #32]	; 52de90 <_ZN11SSegmentExt7RestoreEv+0x88>
  52de6c:	e1a00006 	mov	r0, r6
  52de70:	e7941003 	ldr	r1, [r4, r3]
  52de74:	e59f3018 	ldr	r3, [pc, #24]	; 52de94 <_ZN11SSegmentExt7RestoreEv+0x8c>
  52de78:	e7942003 	ldr	r2, [r4, r3]
  52de7c:	e8bd4070 	pop	{r4, r5, r6, lr}
  52de80:	eaf90ae6 	b	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  52de84:	0095768c 	.word	0x0095768c
  52de88:	00002a20 	.word	0x00002a20
  52de8c:	000037d8 	.word	0x000037d8
  52de90:	00003878 	.word	0x00003878
  52de94:	00001838 	.word	0x00001838
