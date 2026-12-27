/* _ZN21DrivingControlHandler17handleNitroButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleNitroButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5065
 * Address: 0x0043f4fc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5065
 * Status: analysis listing
 */

0043f4fc <_ZN21DrivingControlHandler17handleNitroButtonEPK15EvVirtualButton>:
  43f4fc:	e5913008 	ldr	r3, [r1, #8]
  43f500:	e2433002 	sub	r3, r3, #2	; 0x2
  43f504:	e3530001 	cmp	r3, #1	; 0x1
  43f508:	812fff1e 	bxhi	lr
  43f50c:	e59f3008 	ldr	r3, [pc, #8]	; 43f51c <_ZN21DrivingControlHandler17handleNitroButtonEPK15EvVirtualButton+0x20>
  43f510:	e79f3003 	ldr	r3, [pc, r3]
  43f514:	e5930000 	ldr	r0, [r3]
  43f518:	ea01e76e 	b	4b92d8 <_ZN6Player9useNitrosEv>
  43f51c:	00a496dc 	.word	0x00a496dc
