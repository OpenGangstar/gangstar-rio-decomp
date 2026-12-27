/* _ZN9Character20endThrowOutOfVehicleEP7Vehiclei
 * Character::endThrowOutOfVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8368
 * Address: 0x0058305c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8368
 * Status: analysis listing
 */

0058305c <_ZN9Character20endThrowOutOfVehicleEP7Vehiclei>:
  58305c:	e5903670 	ldr	r3, [r0, #1648]
  583060:	e3130002 	tst	r3, #2	; 0x2
  583064:	e3c33c01 	bic	r3, r3, #256	; 0x100
  583068:	03e02000 	mvneq	r2, #0	; 0x0
  58306c:	05802704 	streq	r2, [r0, #1796]
  583070:	e3510000 	cmp	r1, #0	; 0x0
  583074:	e5803670 	str	r3, [r0, #1648]
  583078:	012fff1e 	bxeq	lr
  58307c:	e1a00001 	mov	r0, r1
  583080:	ea0294a6 	b	628320 <_ZN7Vehicle8mobilizeEv>
