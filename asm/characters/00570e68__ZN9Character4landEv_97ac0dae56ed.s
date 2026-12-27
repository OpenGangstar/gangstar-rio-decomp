/* _ZN9Character4landEv
 * Character::land()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4011
 * Address: 0x00570e68  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4011
 * Status: analysis listing
 */

00570e68 <_ZN9Character4landEv>:
  570e68:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  570e6c:	e59fc028 	ldr	ip, [pc, #40]	; 570e9c <_ZN9Character4landEv+0x34>
  570e70:	e24dd00c 	sub	sp, sp, #12	; 0xc
  570e74:	e3a0106d 	mov	r1, #109	; 0x6d
  570e78:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  570e7c:	e3a0307d 	mov	r3, #125	; 0x7d
  570e80:	e79fc00c 	ldr	ip, [pc, ip]
  570e84:	e58dc000 	str	ip, [sp]
  570e88:	e3a0c000 	mov	ip, #0	; 0x0
  570e8c:	e58dc004 	str	ip, [sp, #4]
  570e90:	eb0018fa 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  570e94:	e28dd00c 	add	sp, sp, #12	; 0xc
  570e98:	e8bd8000 	pop	{pc}
  570e9c:	00916964 	.word	0x00916964
