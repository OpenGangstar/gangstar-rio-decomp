/* _ZN9Character15pauseFollowPathEv
 * Character::pauseFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5390
 * Address: 0x005699c0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5390
 * Status: analysis listing
 */

005699c0 <_ZN9Character15pauseFollowPathEv>:
  5699c0:	e5903914 	ldr	r3, [r0, #2324]
  5699c4:	e3530000 	cmp	r3, #0	; 0x0
  5699c8:	0a000002 	beq	5699d8 <_ZN9Character15pauseFollowPathEv+0x18>
  5699cc:	e5d0291e 	ldrb	r2, [r0, #2334]
  5699d0:	e3520000 	cmp	r2, #0	; 0x0
  5699d4:	1a000003 	bne	5699e8 <_ZN9Character15pauseFollowPathEv+0x28>
  5699d8:	e5803918 	str	r3, [r0, #2328]
  5699dc:	e3a03000 	mov	r3, #0	; 0x0
  5699e0:	e5803914 	str	r3, [r0, #2324]
  5699e4:	e12fff1e 	bx	lr
  5699e8:	e59310a8 	ldr	r1, [r3, #168]
  5699ec:	e59320a4 	ldr	r2, [r3, #164]
  5699f0:	e590c924 	ldr	ip, [r0, #2340]
  5699f4:	e0622001 	rsb	r2, r2, r1
  5699f8:	e1a02142 	asr	r2, r2, #2
  5699fc:	e0821102 	add	r1, r2, r2, lsl #2
  569a00:	e0811201 	add	r1, r1, r1, lsl #4
  569a04:	e0811401 	add	r1, r1, r1, lsl #8
  569a08:	e0811801 	add	r1, r1, r1, lsl #16
  569a0c:	e0822081 	add	r2, r2, r1, lsl #1
  569a10:	e2422001 	sub	r2, r2, #1	; 0x1
  569a14:	e15c0002 	cmp	ip, r2
  569a18:	a3a03000 	movge	r3, #0	; 0x0
  569a1c:	e5803918 	str	r3, [r0, #2328]
  569a20:	e3a03000 	mov	r3, #0	; 0x0
  569a24:	e5803914 	str	r3, [r0, #2324]
  569a28:	e12fff1e 	bx	lr
