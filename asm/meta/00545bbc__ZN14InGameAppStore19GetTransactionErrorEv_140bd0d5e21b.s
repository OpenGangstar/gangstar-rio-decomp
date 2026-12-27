/* _ZN14InGameAppStore19GetTransactionErrorEv
 * InGameAppStore::GetTransactionError()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10960
 * Address: 0x00545bbc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10960
 * Status: analysis listing
 */

00545bbc <_ZN14InGameAppStore19GetTransactionErrorEv>:
  545bbc:	e92d4010 	push	{r4, lr}
  545bc0:	e5900010 	ldr	r0, [r0, #16]
  545bc4:	eb14764f 	bl	a63508 <_ZN3iap10InAppStore21GetCurrentTransactionEv>
  545bc8:	e2503000 	subs	r3, r0, #0	; 0x0
  545bcc:	03e00000 	mvneq	r0, #0	; 0x0
  545bd0:	08bd8010 	popeq	{r4, pc}
  545bd4:	e5933000 	ldr	r3, [r3]
  545bd8:	e1a0e00f 	mov	lr, pc
  545bdc:	e593f010 	ldr	pc, [r3, #16]
  545be0:	e8bd8010 	pop	{r4, pc}
