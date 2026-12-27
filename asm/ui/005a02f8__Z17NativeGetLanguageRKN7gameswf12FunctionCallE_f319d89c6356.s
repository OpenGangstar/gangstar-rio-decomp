/* _Z17NativeGetLanguageRKN7gameswf12FunctionCallE
 * NativeGetLanguage(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19204
 * Address: 0x005a02f8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19204
 * Status: analysis listing
 */

005a02f8 <_Z17NativeGetLanguageRKN7gameswf12FunctionCallE>:
  5a02f8:	e59f205c 	ldr	r2, [pc, #92]	; 5a035c <_Z17NativeGetLanguageRKN7gameswf12FunctionCallE+0x64>
  5a02fc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5a0300:	e92d4030 	push	{r4, r5, lr}
  5a0304:	e79f2002 	ldr	r2, [pc, r2]
  5a0308:	e3403001 	movt	r3, #1	; 0x1
  5a030c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5a0310:	e5922000 	ldr	r2, [r2]
  5a0314:	e1a05000 	mov	r5, r0
  5a0318:	e28d4004 	add	r4, sp, #4	; 0x4
  5a031c:	e7920003 	ldr	r0, [r2, r3]
  5a0320:	ebfe0712 	bl	521f70 <_ZNK13StringManager20getCurrentPackStringEv>
  5a0324:	e5955000 	ldr	r5, [r5]
  5a0328:	e3a03000 	mov	r3, #0	; 0x0
  5a032c:	e5cd3005 	strb	r3, [sp, #5]
  5a0330:	e5cd3004 	strb	r3, [sp, #4]
  5a0334:	e1a01000 	mov	r1, r0
  5a0338:	e1a00004 	mov	r0, r4
  5a033c:	eb11e3da 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a0340:	e1a00005 	mov	r0, r5
  5a0344:	e1a01004 	mov	r1, r4
  5a0348:	eb11e083 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a034c:	e1a00004 	mov	r0, r4
  5a0350:	eb11e15c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a0354:	e28dd014 	add	sp, sp, #20	; 0x14
  5a0358:	e8bd8030 	pop	{r4, r5, pc}
  5a035c:	008e9980 	.word	0x008e9980
