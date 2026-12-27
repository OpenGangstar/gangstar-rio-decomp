/* _ZNK9Character8getSpeedEv
 * Character::getSpeed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32257
 * Address: 0x0056ad90  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32257
 * Status: analysis listing
 */

0056ad90 <_ZNK9Character8getSpeedEv>:
  56ad90:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  56ad94:	e5902884 	ldr	r2, [r0, #2180]
  56ad98:	e1a03000 	mov	r3, r0
  56ad9c:	e3520000 	cmp	r2, #0	; 0x0
  56ada0:	0a000007 	beq	56adc4 <_ZNK9Character8getSpeedEv+0x34>
  56ada4:	e30028b8 	movw	r2, #2232	; 0x8b8
  56ada8:	e3a06c01 	mov	r6, #256	; 0x100
  56adac:	e3a07000 	mov	r7, #0	; 0x0
  56adb0:	e18080d2 	ldrd	r8, [r0, r2]
  56adb4:	e0084006 	and	r4, r8, r6
  56adb8:	e0095007 	and	r5, r9, r7
  56adbc:	e3540c01 	cmp	r4, #256	; 0x100
  56adc0:	0a000001 	beq	56adcc <_ZNK9Character8getSpeedEv+0x3c>
  56adc4:	e5930618 	ldr	r0, [r3, #1560]
  56adc8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  56adcc:	e3550000 	cmp	r5, #0	; 0x0
  56add0:	1afffffb 	bne	56adc4 <_ZNK9Character8getSpeedEv+0x34>
  56add4:	e5903000 	ldr	r3, [r0]
  56add8:	e1a0e00f 	mov	lr, pc
  56addc:	e593f140 	ldr	pc, [r3, #320]
  56ade0:	e5903000 	ldr	r3, [r0]
  56ade4:	e1a0e00f 	mov	lr, pc
  56ade8:	e593f0a0 	ldr	pc, [r3, #160]
  56adec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
