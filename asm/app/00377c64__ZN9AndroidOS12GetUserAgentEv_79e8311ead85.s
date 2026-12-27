/* _ZN9AndroidOS12GetUserAgentEv
 * AndroidOS::GetUserAgent()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34013
 * Address: 0x00377c64  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidOS
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34013
 * Status: analysis listing
 */

00377c64 <_ZN9AndroidOS12GetUserAgentEv>:
  377c64:	e92d4010 	push	{r4, lr}
  377c68:	ebfffe4b 	bl	37759c <AndroidOS_GetEnv>
  377c6c:	e59f3034 	ldr	r3, [pc, #52]	; 377ca8 <_ZN9AndroidOS12GetUserAgentEv+0x44>
  377c70:	e79f3003 	ldr	r3, [pc, r3]
  377c74:	e5931000 	ldr	r1, [r3]
  377c78:	e59f302c 	ldr	r3, [pc, #44]	; 377cac <_ZN9AndroidOS12GetUserAgentEv+0x48>
  377c7c:	e79f3003 	ldr	r3, [pc, r3]
  377c80:	e5932000 	ldr	r2, [r3]
  377c84:	e1a04000 	mov	r4, r0
  377c88:	ebffe6b2 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  377c8c:	e3a02000 	mov	r2, #0	; 0x0
  377c90:	e5943000 	ldr	r3, [r4]
  377c94:	e1a01000 	mov	r1, r0
  377c98:	e1a00004 	mov	r0, r4
  377c9c:	e1a0e00f 	mov	lr, pc
  377ca0:	e593f2a4 	ldr	pc, [r3, #676]
  377ca4:	e8bd8010 	pop	{r4, pc}
  377ca8:	00b0faa0 	.word	0x00b0faa0
  377cac:	00b1232c 	.word	0x00b1232c
