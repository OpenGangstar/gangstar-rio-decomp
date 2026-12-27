/* _Z17closeDoorCallbackPN6glitch5scene19ITimelineControllerEPv
 * closeDoorCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20927
 * Address: 0x0061976c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:closeDoorCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20927
 * Status: analysis listing
 */

0061976c <_Z17closeDoorCallbackPN6glitch5scene19ITimelineControllerEPv>:
  61976c:	e5913004 	ldr	r3, [r1, #4]
  619770:	e3530000 	cmp	r3, #0	; 0x0
  619774:	ba000008 	blt	61979c <_Z17closeDoorCallbackPN6glitch5scene19ITimelineControllerEPv+0x30>
  619778:	e5910000 	ldr	r0, [r1]
  61977c:	e59027d4 	ldr	r2, [r0, #2004]
  619780:	e1530002 	cmp	r3, r2
  619784:	aa000005 	bge	6197a0 <_Z17closeDoorCallbackPN6glitch5scene19ITimelineControllerEPv+0x34>
  619788:	e59027e8 	ldr	r2, [r0, #2024]
  61978c:	e3a0002c 	mov	r0, #44	; 0x2c
  619790:	e0232390 	mla	r3, r0, r3, r2
  619794:	e3a02000 	mov	r2, #0	; 0x0
  619798:	e5832008 	str	r2, [r3, #8]
  61979c:	e5910000 	ldr	r0, [r1]
  6197a0:	ea002dc6 	b	624ec0 <_ZN7Vehicle12onDoorClosedEv>
