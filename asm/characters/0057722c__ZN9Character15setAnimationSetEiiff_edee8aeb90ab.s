/* _ZN9Character15setAnimationSetEiiff
 * Character::setAnimationSet(int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10660
 * Address: 0x0057722c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10660
 * Status: analysis listing
 */

0057722c <_ZN9Character15setAnimationSetEiiff>:
  57722c:	e92d4070 	push	{r4, r5, r6, lr}
  577230:	e24dd008 	sub	sp, sp, #8	; 0x8
  577234:	e1a04003 	mov	r4, r3
  577238:	e1a06000 	mov	r6, r0
  57723c:	e1a05001 	mov	r5, r1
  577240:	ebffffd9 	bl	5771ac <_ZN9Character9setActionEii>
  577244:	eddd7a06 	flds	s15, [sp, #24]
  577248:	eefd7ae7 	ftosizs	s15, s15
  57724c:	e59fc028 	ldr	ip, [pc, #40]	; 57727c <_ZN9Character15setAnimationSetEiiff+0x50>
  577250:	e1a00006 	mov	r0, r6
  577254:	e1a01005 	mov	r1, r5
  577258:	e1a02004 	mov	r2, r4
  57725c:	e79fc00c 	ldr	ip, [pc, ip]
  577260:	e58dc000 	str	ip, [sp]
  577264:	e3a0c000 	mov	ip, #0	; 0x0
  577268:	e58dc004 	str	ip, [sp, #4]
  57726c:	ee173a90 	fmrs	r3, s15
  577270:	eb000002 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  577274:	e28dd008 	add	sp, sp, #8	; 0x8
  577278:	e8bd8070 	pop	{r4, r5, r6, pc}
  57727c:	00910588 	.word	0x00910588
