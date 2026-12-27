/* _ZN10GSMinisave4ctorEPK12StateMachine
 * GSMinisave::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29043
 * Address: 0x003c33b0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29043
 * Status: analysis listing
 */

003c33b0 <_ZN10GSMinisave4ctorEPK12StateMachine>:
  3c33b0:	e59f3040 	ldr	r3, [pc, #64]	; 3c33f8 <_ZN10GSMinisave4ctorEPK12StateMachine+0x48>
  3c33b4:	e92d4010 	push	{r4, lr}
  3c33b8:	e79f3003 	ldr	r3, [pc, r3]
  3c33bc:	e5930000 	ldr	r0, [r3]
  3c33c0:	eb05b074 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c33c4:	ebff3615 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c33c8:	eb0647e4 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3c33cc:	ebff1dc9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c33d0:	eb017e80 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c33d4:	ebff358c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c33d8:	e5903004 	ldr	r3, [r0, #4]
  3c33dc:	e3530000 	cmp	r3, #0	; 0x0
  3c33e0:	08bd8010 	popeq	{r4, pc}
  3c33e4:	ebff3588 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c33e8:	e3031152 	movw	r1, #12626	; 0x3152
  3c33ec:	e5900004 	ldr	r0, [r0, #4]
  3c33f0:	e8bd4010 	pop	{r4, lr}
  3c33f4:	ea07ec8d 	b	5be630 <_ZN16InGameTextLayout14showConfirmBoxEi>
  3c33f8:	00ac2740 	.word	0x00ac2740
