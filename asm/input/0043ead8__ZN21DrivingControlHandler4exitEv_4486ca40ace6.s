/* _ZN21DrivingControlHandler4exitEv
 * DrivingControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7352
 * Address: 0x0043ead8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7352
 * Status: analysis listing
 */

0043ead8 <_ZN21DrivingControlHandler4exitEv>:
  43ead8:	e92d4010 	push	{r4, lr}
  43eadc:	eb030ab0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43eae0:	e3a01000 	mov	r1, #0	; 0x0
  43eae4:	e8bd4010 	pop	{r4, lr}
  43eae8:	ea030df2 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
