/* _ZN9Character4fallEv
 * Character::fall()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26795
 * Address: 0x00570e30  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26795
 * Status: analysis listing
 */

00570e30 <_ZN9Character4fallEv>:
  570e30:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  570e34:	e59fc028 	ldr	ip, [pc, #40]	; 570e64 <_ZN9Character4fallEv+0x34>
  570e38:	e24dd00c 	sub	sp, sp, #12	; 0xc
  570e3c:	e3a01045 	mov	r1, #69	; 0x45
  570e40:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  570e44:	e3a0307d 	mov	r3, #125	; 0x7d
  570e48:	e79fc00c 	ldr	ip, [pc, ip]
  570e4c:	e58dc000 	str	ip, [sp]
  570e50:	e3a0c000 	mov	ip, #0	; 0x0
  570e54:	e58dc004 	str	ip, [sp, #4]
  570e58:	eb001908 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  570e5c:	e28dd00c 	add	sp, sp, #12	; 0xc
  570e60:	e8bd8000 	pop	{pc}
  570e64:	0091699c 	.word	0x0091699c
