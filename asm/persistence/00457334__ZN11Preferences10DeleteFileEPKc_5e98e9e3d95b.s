/* _ZN11Preferences10DeleteFileEPKc
 * Preferences::DeleteFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9381
 * Address: 0x00457334  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9381
 * Status: analysis listing
 */

00457334 <_ZN11Preferences10DeleteFileEPKc>:
  457334:	e59f3018 	ldr	r3, [pc, #24]	; 457354 <_ZN11Preferences10DeleteFileEPKc+0x20>
  457338:	e79f3003 	ldr	r3, [pc, r3]
  45733c:	e5d33000 	ldrb	r3, [r3]
  457340:	e3530000 	cmp	r3, #0	; 0x0
  457344:	012fff1e 	bxeq	lr
  457348:	e1a00001 	mov	r0, r1
  45734c:	e3a01080 	mov	r1, #128	; 0x80
  457350:	ea037ada 	b	535ec0 <_ZN10FileStream6DeleteEPKci>
  457354:	00a31d0c 	.word	0x00a31d0c
