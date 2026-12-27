/* _ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE
 * Character::getNextWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 388
 * Address: 0x00569e24  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 388
 * Status: analysis listing
 */

00569e24 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE>:
  569e24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  569e28:	e5903914 	ldr	r3, [r0, #2324]
  569e2c:	e1a02001 	mov	r2, r1
  569e30:	e3530000 	cmp	r3, #0	; 0x0
  569e34:	0a00000f 	beq	569e78 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x54>
  569e38:	e5d0191c 	ldrb	r1, [r0, #2332]
  569e3c:	e3510000 	cmp	r1, #0	; 0x0
  569e40:	1a00000f 	bne	569e84 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x60>
  569e44:	e593c0a4 	ldr	ip, [r3, #164]
  569e48:	e59340a8 	ldr	r4, [r3, #168]
  569e4c:	e5901924 	ldr	r1, [r0, #2340]
  569e50:	e06c0004 	rsb	r0, ip, r4
  569e54:	e2811001 	add	r1, r1, #1	; 0x1
  569e58:	e1a00140 	asr	r0, r0, #2
  569e5c:	e080c100 	add	ip, r0, r0, lsl #2
  569e60:	e08cc20c 	add	ip, ip, ip, lsl #4
  569e64:	e08cc40c 	add	ip, ip, ip, lsl #8
  569e68:	e08cc80c 	add	ip, ip, ip, lsl #16
  569e6c:	e080008c 	add	r0, r0, ip, lsl #1
  569e70:	e1510000 	cmp	r1, r0
  569e74:	ba00000f 	blt	569eb8 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x94>
  569e78:	e3a00000 	mov	r0, #0	; 0x0
  569e7c:	e8bd0010 	pop	{r4}
  569e80:	e12fff1e 	bx	lr
  569e84:	e593c0a4 	ldr	ip, [r3, #164]
  569e88:	e59340a8 	ldr	r4, [r3, #168]
  569e8c:	e5901924 	ldr	r1, [r0, #2340]
  569e90:	e06c0004 	rsb	r0, ip, r4
  569e94:	e2811001 	add	r1, r1, #1	; 0x1
  569e98:	e1a00140 	asr	r0, r0, #2
  569e9c:	e080c100 	add	ip, r0, r0, lsl #2
  569ea0:	e08cc20c 	add	ip, ip, ip, lsl #4
  569ea4:	e08cc40c 	add	ip, ip, ip, lsl #8
  569ea8:	e08cc80c 	add	ip, ip, ip, lsl #16
  569eac:	e080008c 	add	r0, r0, ip, lsl #1
  569eb0:	e1510000 	cmp	r1, r0
  569eb4:	aa000002 	bge	569ec4 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0xa0>
  569eb8:	e1a00003 	mov	r0, r3
  569ebc:	e8bd0010 	pop	{r4}
  569ec0:	eafd13f9 	b	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569ec4:	e1a00003 	mov	r0, r3
  569ec8:	e3a01000 	mov	r1, #0	; 0x0
  569ecc:	e8bd0010 	pop	{r4}
  569ed0:	eafd13f5 	b	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
