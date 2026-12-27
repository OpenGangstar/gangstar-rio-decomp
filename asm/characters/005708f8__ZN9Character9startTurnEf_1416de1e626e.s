/* _ZN9Character9startTurnEf
 * Character::startTurn(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13825
 * Address: 0x005708f8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13825
 * Status: analysis listing
 */

005708f8 <_ZN9Character9startTurnEf>:
  5708f8:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5708fc:	e1a02001 	mov	r2, r1
  570900:	e2801e97 	add	r1, r0, #2416	; 0x970
  570904:	edd17a00 	flds	s15, [r1]
  570908:	ee677aa7 	fmuls	s15, s15, s15
  57090c:	e2801e96 	add	r1, r0, #2400	; 0x960
  570910:	e281100c 	add	r1, r1, #12	; 0xc
  570914:	edd16a00 	flds	s13, [r1]
  570918:	e2801e97 	add	r1, r0, #2416	; 0x970
  57091c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  570920:	e2811004 	add	r1, r1, #4	; 0x4
  570924:	ed917a00 	flds	s14, [r1]
  570928:	ee467aa6 	fmacs	s15, s13, s13
  57092c:	ee477a07 	fmacs	s15, s14, s14
  570930:	eef57ac0 	fcmpezs	s15
  570934:	eef1fa10 	fmstat
  570938:	da00000b 	ble	57096c <_ZN9Character9startTurnEf+0x74>
  57093c:	e59fc030 	ldr	ip, [pc, #48]	; 570974 <_ZN9Character9startTurnEf+0x7c>
  570940:	e3a01001 	mov	r1, #1	; 0x1
  570944:	e5802978 	str	r2, [r0, #2424]
  570948:	e3a0307d 	mov	r3, #125	; 0x7d
  57094c:	e5c0197c 	strb	r1, [r0, #2428]
  570950:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  570954:	e3a010ab 	mov	r1, #171	; 0xab
  570958:	e79fc00c 	ldr	ip, [pc, ip]
  57095c:	e58dc000 	str	ip, [sp]
  570960:	e3a0c000 	mov	ip, #0	; 0x0
  570964:	e58dc004 	str	ip, [sp, #4]
  570968:	eb001a44 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57096c:	e28dd00c 	add	sp, sp, #12	; 0xc
  570970:	e8bd8000 	pop	{pc}
  570974:	00916e8c 	.word	0x00916e8c
