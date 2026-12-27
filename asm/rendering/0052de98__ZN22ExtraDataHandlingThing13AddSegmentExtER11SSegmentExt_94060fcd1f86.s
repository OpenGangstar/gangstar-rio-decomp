/* _ZN22ExtraDataHandlingThing13AddSegmentExtER11SSegmentExt
 * ExtraDataHandlingThing::AddSegmentExt(SSegmentExt&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26664
 * Address: 0x0052de98  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ExtraDataHandlingThing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26664
 * Status: analysis listing
 */

0052de98 <_ZN22ExtraDataHandlingThing13AddSegmentExtER11SSegmentExt>:
  52de98:	e1d030f0 	ldrsh	r3, [r0]
  52de9c:	e3730001 	cmn	r3, #1	; 0x1
  52dea0:	012fff1e 	bxeq	lr
  52dea4:	e59f3008 	ldr	r3, [pc, #8]	; 52deb4 <_ZN22ExtraDataHandlingThing13AddSegmentExtER11SSegmentExt+0x1c>
  52dea8:	e1a01000 	mov	r1, r0
  52deac:	e79f0003 	ldr	r0, [pc, r3]
  52deb0:	eafb0337 	b	3eeb94 <_ZN5World3AddER11SSegmentExt>
  52deb4:	00959bac 	.word	0x00959bac
