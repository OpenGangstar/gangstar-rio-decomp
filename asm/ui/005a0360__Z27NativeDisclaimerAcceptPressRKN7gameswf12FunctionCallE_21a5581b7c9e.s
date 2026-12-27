/* _Z27NativeDisclaimerAcceptPressRKN7gameswf12FunctionCallE
 * NativeDisclaimerAcceptPress(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18724
 * Address: 0x005a0360  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18724
 * Status: analysis listing
 */

005a0360 <_Z27NativeDisclaimerAcceptPressRKN7gameswf12FunctionCallE>:
  5a0360:	e59f102c 	ldr	r1, [pc, #44]	; 5a0394 <_Z27NativeDisclaimerAcceptPressRKN7gameswf12FunctionCallE+0x34>
  5a0364:	e3a00004 	mov	r0, #4	; 0x4
  5a0368:	e59f2028 	ldr	r2, [pc, #40]	; 5a0398 <_Z27NativeDisclaimerAcceptPressRKN7gameswf12FunctionCallE+0x38>
  5a036c:	e92d4010 	push	{r4, lr}
  5a0370:	e08f1001 	add	r1, pc, r1
  5a0374:	e08f2002 	add	r2, pc, r2
  5a0378:	ebf7414b 	bl	3708ac <_ZN3glf11GlobalsBaseD1Ev-0xc9c>
  5a037c:	e59f3018 	ldr	r3, [pc, #24]	; 5a039c <_Z27NativeDisclaimerAcceptPressRKN7gameswf12FunctionCallE+0x3c>
  5a0380:	e3a02000 	mov	r2, #0	; 0x0
  5a0384:	e79f3003 	ldr	r3, [pc, r3]
  5a0388:	e5c32000 	strb	r2, [r3]
  5a038c:	e8bd4010 	pop	{r4, lr}
  5a0390:	eaf74722 	b	372020 <_ZN3glf22AndroidSetDoneAcceptPPEv>
  5a0394:	006ef490 	.word	0x006ef490
  5a0398:	007af958 	.word	0x007af958
  5a039c:	008e6afc 	.word	0x008e6afc
