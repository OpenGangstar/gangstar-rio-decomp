/* _ZN8Tracking10deleteFileEv
 * Tracking::deleteFile()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23233
 * Address: 0x0045d8d8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23233
 * Status: analysis listing
 */

0045d8d8 <_ZN8Tracking10deleteFileEv>:
  45d8d8:	e59f0008 	ldr	r0, [pc, #8]	; 45d8e8 <_ZN8Tracking10deleteFileEv+0x10>
  45d8dc:	e3a01080 	mov	r1, #128	; 0x80
  45d8e0:	e08f0000 	add	r0, pc, r0
  45d8e4:	ea036175 	b	535ec0 <_ZN10FileStream6DeleteEPKci>
  45d8e8:	008da070 	.word	0x008da070
