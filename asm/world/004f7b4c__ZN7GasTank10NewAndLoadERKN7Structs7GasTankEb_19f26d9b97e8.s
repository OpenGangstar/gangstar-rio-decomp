/* _ZN7GasTank10NewAndLoadERKN7Structs7GasTankEb
 * GasTank::NewAndLoad(Structs::GasTank const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5698
 * Address: 0x004f7b4c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5698
 * Status: analysis listing
 */

004f7b4c <_ZN7GasTank10NewAndLoadERKN7Structs7GasTankEb>:
  4f7b4c:	e92d4070 	push	{r4, r5, r6, lr}
  4f7b50:	e1a05000 	mov	r5, r0
  4f7b54:	e1a00001 	mov	r0, r1
  4f7b58:	ebffffce 	bl	4f7a98 <_ZN7GasTank3NewEb>
  4f7b5c:	e1a01005 	mov	r1, r5
  4f7b60:	e3a02000 	mov	r2, #0	; 0x0
  4f7b64:	e1a04000 	mov	r4, r0
  4f7b68:	e5903000 	ldr	r3, [r0]
  4f7b6c:	e1a0e00f 	mov	lr, pc
  4f7b70:	e593f108 	ldr	pc, [r3, #264]
  4f7b74:	e1a00004 	mov	r0, r4
  4f7b78:	e5943000 	ldr	r3, [r4]
  4f7b7c:	e1a0e00f 	mov	lr, pc
  4f7b80:	e593f03c 	ldr	pc, [r3, #60]
  4f7b84:	e1a00004 	mov	r0, r4
  4f7b88:	e8bd8070 	pop	{r4, r5, r6, pc}
