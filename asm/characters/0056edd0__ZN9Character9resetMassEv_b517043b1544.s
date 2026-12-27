/* _ZN9Character9resetMassEv
 * Character::resetMass()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6481
 * Address: 0x0056edd0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6481
 * Status: analysis listing
 */

0056edd0 <_ZN9Character9resetMassEv>:
  56edd0:	e92d4010 	push	{r4, lr}
  56edd4:	e1a04000 	mov	r4, r0
  56edd8:	ebffefc9 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56eddc:	e3500000 	cmp	r0, #0	; 0x0
  56ede0:	1a000004 	bne	56edf8 <_ZN9Character9resetMassEv+0x28>
  56ede4:	e30b1717 	movw	r1, #46871	; 0xb717
  56ede8:	e1a00004 	mov	r0, r4
  56edec:	e3431851 	movt	r1, #14417	; 0x3851
  56edf0:	e8bd4010 	pop	{r4, lr}
  56edf4:	eafffff1 	b	56edc0 <_ZN9Character7setMassEf>
  56edf8:	e30b1717 	movw	r1, #46871	; 0xb717
  56edfc:	e1a00004 	mov	r0, r4
  56ee00:	e34318d1 	movt	r1, #14545	; 0x38d1
  56ee04:	e8bd4010 	pop	{r4, lr}
  56ee08:	eaffffec 	b	56edc0 <_ZN9Character7setMassEf>
