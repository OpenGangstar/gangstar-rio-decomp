/* _ZN12TargetMarker11getInstanceEv
 * TargetMarker::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17191
 * Address: 0x00432d60  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:TargetMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17191
 * Status: analysis listing
 */

00432d60 <_ZN12TargetMarker11getInstanceEv>:
  432d60:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  432d64:	e59f4068 	ldr	r4, [pc, #104]	; 432dd4 <_ZN12TargetMarker11getInstanceEv+0x74>
  432d68:	e59f3068 	ldr	r3, [pc, #104]	; 432dd8 <_ZN12TargetMarker11getInstanceEv+0x78>
  432d6c:	e08f4004 	add	r4, pc, r4
  432d70:	e7946003 	ldr	r6, [r4, r3]
  432d74:	e5963000 	ldr	r3, [r6]
  432d78:	e3130001 	tst	r3, #1	; 0x1
  432d7c:	0a000002 	beq	432d8c <_ZN12TargetMarker11getInstanceEv+0x2c>
  432d80:	e59f5054 	ldr	r5, [pc, #84]	; 432ddc <_ZN12TargetMarker11getInstanceEv+0x7c>
  432d84:	e7940005 	ldr	r0, [r4, r5]
  432d88:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  432d8c:	e1a00006 	mov	r0, r6
  432d90:	ebfcf848 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  432d94:	e3500000 	cmp	r0, #0	; 0x0
  432d98:	0afffff8 	beq	432d80 <_ZN12TargetMarker11getInstanceEv+0x20>
  432d9c:	e59f5038 	ldr	r5, [pc, #56]	; 432ddc <_ZN12TargetMarker11getInstanceEv+0x7c>
  432da0:	e7947005 	ldr	r7, [r4, r5]
  432da4:	e1a00007 	mov	r0, r7
  432da8:	eb002319 	bl	43ba14 <_ZN12TargetMarkerC1Ev>
  432dac:	e1a00006 	mov	r0, r6
  432db0:	ebfcf8ee 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  432db4:	e59f3024 	ldr	r3, [pc, #36]	; 432de0 <_ZN12TargetMarker11getInstanceEv+0x80>
  432db8:	e1a00007 	mov	r0, r7
  432dbc:	e7941003 	ldr	r1, [r4, r3]
  432dc0:	e59f301c 	ldr	r3, [pc, #28]	; 432de4 <_ZN12TargetMarker11getInstanceEv+0x84>
  432dc4:	e7942003 	ldr	r2, [r4, r3]
  432dc8:	ebfcf714 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  432dcc:	e7940005 	ldr	r0, [r4, r5]
  432dd0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  432dd4:	00a52738 	.word	0x00a52738
  432dd8:	00001f54 	.word	0x00001f54
  432ddc:	00000f74 	.word	0x00000f74
  432de0:	000021a4 	.word	0x000021a4
  432de4:	00001838 	.word	0x00001838
