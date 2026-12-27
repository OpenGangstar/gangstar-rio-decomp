/* _Z16openDoorCallbackPN6glitch5scene19ITimelineControllerEPv
 * openDoorCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2886
 * Address: 0x0061973c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:openDoorCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2886
 * Status: analysis listing
 */

0061973c <_Z16openDoorCallbackPN6glitch5scene19ITimelineControllerEPv>:
  61973c:	e5913004 	ldr	r3, [r1, #4]
  619740:	e3530000 	cmp	r3, #0	; 0x0
  619744:	b12fff1e 	bxlt	lr
  619748:	e5912000 	ldr	r2, [r1]
  61974c:	e59217d4 	ldr	r1, [r2, #2004]
  619750:	e1530001 	cmp	r3, r1
  619754:	b3a0102c 	movlt	r1, #44	; 0x2c
  619758:	b59227e8 	ldrlt	r2, [r2, #2024]
  61975c:	b0232391 	mlalt	r3, r1, r3, r2
  619760:	b3a02002 	movlt	r2, #2	; 0x2
  619764:	b5832008 	strlt	r2, [r3, #8]
  619768:	e12fff1e 	bx	lr
