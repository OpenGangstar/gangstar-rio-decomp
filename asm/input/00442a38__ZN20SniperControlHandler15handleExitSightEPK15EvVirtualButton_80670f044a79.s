/* _ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton
 * SniperControlHandler::handleExitSight(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12242
 * Address: 0x00442a38  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12242
 * Status: analysis listing
 */

00442a38 <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton>:
  442a38:	e5913008 	ldr	r3, [r1, #8]
  442a3c:	e3530002 	cmp	r3, #2	; 0x2
  442a40:	112fff1e 	bxne	lr
  442a44:	e59f001c 	ldr	r0, [pc, #28]	; 442a68 <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton+0x30>
  442a48:	e3073af4 	movw	r3, #31476	; 0x7af4
  442a4c:	e3403001 	movt	r3, #1	; 0x1
  442a50:	e3a01001 	mov	r1, #1	; 0x1
  442a54:	e79f0000 	ldr	r0, [pc, r0]
  442a58:	e3a02000 	mov	r2, #0	; 0x0
  442a5c:	e5900000 	ldr	r0, [r0]
  442a60:	e7900003 	ldr	r0, [r0, r3]
  442a64:	eaffee1e 	b	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  442a68:	00a47230 	.word	0x00a47230
