/* _ZN9Character15clearFollowPathEv
 * Character::clearFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35443
 * Address: 0x00569b64  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35443
 * Status: analysis listing
 */

00569b64 <_ZN9Character15clearFollowPathEv>:
  569b64:	e3a0c000 	mov	ip, #0	; 0x0
  569b68:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  569b6c:	e24dd014 	sub	sp, sp, #20	; 0x14
  569b70:	e1a0100c 	mov	r1, ip
  569b74:	e1a0200c 	mov	r2, ip
  569b78:	e1a0300c 	mov	r3, ip
  569b7c:	e58dc000 	str	ip, [sp]
  569b80:	e58dc004 	str	ip, [sp, #4]
  569b84:	e58dc008 	str	ip, [sp, #8]
  569b88:	ebffff65 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  569b8c:	e28dd014 	add	sp, sp, #20	; 0x14
  569b90:	e8bd8000 	pop	{pc}
