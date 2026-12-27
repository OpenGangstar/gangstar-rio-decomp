/* _ZN6Player18triggerExitVehicleEbb
 * Player::triggerExitVehicle(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4828
 * Address: 0x004b70cc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 4828
 * Status: analysis listing
 */

004b70cc <_ZN6Player18triggerExitVehicleEbb>:
  4b70cc:	e92d4070 	push	{r4, r5, r6, lr}
  4b70d0:	e1a04001 	mov	r4, r1
  4b70d4:	e1a06002 	mov	r6, r2
  4b70d8:	e1a05000 	mov	r5, r0
  4b70dc:	eb012930 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b70e0:	e3a01000 	mov	r1, #0	; 0x0
  4b70e4:	eb012c73 	bl	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  4b70e8:	e1a00005 	mov	r0, r5
  4b70ec:	e1a01004 	mov	r1, r4
  4b70f0:	e1a02006 	mov	r2, r6
  4b70f4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b70f8:	ea033301 	b	583d04 <_ZN9Character18triggerExitVehicleEbb>
