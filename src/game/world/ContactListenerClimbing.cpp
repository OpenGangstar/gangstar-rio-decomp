// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// ContactListener::checkForClimbingAndHurdle: a character that runs into a fixture climbs or hurdles it, or grabs its edge
// while falling.

#include "ContactListener.h"

void ContactListener::checkForClimbingAndHurdle(b2Contact *contact, b2Vec2 &normal, b2Fixture *fixture, Box2DUserInfo *info,
                                                Box2DUserInfo *otherInfo, LevelObject *object, LevelObject *other)
{
    if (!object || !object->isHuman())
        return;
    if (fixture->IsSensor() || other)
        return;
    Character *character = static_cast<Character *>(object);
    character->isTouchingObject = true;
    if (character->climbState == 0) {
        float waterOffset = 0.0f;
        float testHeight = 320.0f;
        float testDepth = -320.0f;
        float maxHeight = 310.0f;
        float minHeight = 30.0f;
        float edgeOffset = -30.0f;
        float wallHeight = 120.0f;
        if (character->isInWater()) {
            waterOffset = 140.0f;
            testHeight = 460.0f;
            testDepth = -460.0f;
            maxHeight = 450.0f;
            minHeight = 170.0f;
            edgeOffset = -170.0f;
            wallHeight = 260.0f;
        }
        bool isFacing = true;
        if (character->isCurrentPlayer()) {
            glitch::core::quaternion rotation;
            Vector3 direction = CameraManager::getInstance()->getLookAt() - CameraManager::getInstance()->getPosition();
            direction.Z = 0.0f;
            direction.normalize();
            Vector3 opposite(-normal.x, -normal.y, 0.0f);
            rotation.fromAngleAxis(Player::s_player->unknown_ba0, Vector3(0.0f, 0.0f, 1.0f));
            isFacing = opposite.dotProduct(rotation * direction) > 0.707f;
        }
        if (isFacing && character->GetFront().dotProduct(Vector3(normal.x, normal.y, 0.0f)) <= -0.707f) {
            Vector3 hit(0.0f, 0.0f, 0.0f);
            Vector3 hitPosition(0.0f, 0.0f, 0.0f);
            Vector3 hitNormal(0.0f, 0.0f, 0.0f);
            if (!character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, testHeight)
                                        - Vector3(normal.x, normal.y, 0.0f) * 35.0f,
                                    Vector3(0.0f, 0.0f, testDepth), false, false, false, true, &hitPosition, &hitNormal, 0, 0)
                && hitNormal.Z > 0.707f) {
                float height = hitPosition.Z - character->GetPosition().Z;
                if (character->canClimb(height) && height <= maxHeight && (height >= minHeight || waterOffset != 0.0f)
                    && fixture->GetShape()->GetType() == b2Shape::e_polygon) {
                    if (character->TestRay(character->GetPosition(),
                                           Vector3(0.0f, 0.0f,
                                                   height + character->getBoundingBox().getExtent().Z + 10.0f + waterOffset),
                                           false, false, false, true, 0, 0, 0, 0)) {
                        if (height > 110.0f || height < 50.0f) {
                            if (character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, height + 10.0f + waterOffset),
                                                   -Vector3(normal.x, normal.y, 0.0f) * 80.0f, false, false, false, true,
                                                   &hitPosition, 0, 0, 0)) {
                                hitPosition.set(0.0f, 0.0f, 0.0f);
                                if (character->TestRay(character->GetPosition()
                                                           + Vector3(0.0f, 0.0f, height + 10.0f + waterOffset)
                                                           - Vector3(normal.x, normal.y, 0.0f) * 80.0f,
                                                       Vector3(0.0f, 0.0f, character->getBoundingBox().getExtent().Z), false,
                                                       false, false, true, 0, 0, 0, 0))
                                    character->climb(height, Vector3(normal.x, normal.y, 0.0f));
                            }
                        } else if (!character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, minHeight)
                                                           - Vector3(normal.x, normal.y, 0.0f) * 200.0f,
                                                       Vector3(normal.x, normal.y, 0.0f) * 149.0f, false, false, false, true,
                                                       &hit, 0, 0, 0)) {
                            const float distance = (hit - (character->GetPosition()
                                                           - Vector3(normal.x * 30.0f, normal.y * 30.0f, edgeOffset))).getLengthSQ();
                            if (distance > 25.0f) {
                                hitPosition = Vector3(0.0f, 0.0f, 0.0f);
                                if (character->TestRay(character->GetPosition()
                                                           + Vector3(0.0f, 0.0f, height + 10.0f + waterOffset),
                                                       -Vector3(normal.x, normal.y, 0.0f) * 200.0f, false, false, false, true,
                                                       &hitPosition, 0, 0, 0)) {
                                    if (distance <= 12100.0f
                                        && !character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, 120.0f)
                                                                   - Vector3(normal.x, normal.y, 0.0f) * 200.0f,
                                                               Vector3(0.0f, 0.0f, -180.0f), false, true, false, true,
                                                               &hitPosition, 0, 0, 0)
                                        && character->GetPosition().Z + 20.0f > hitPosition.Z) {
                                        character->hurdle(height, distance, Vector3(normal.x, normal.y, 0.0f));
                                        return;
                                    }
                                    if (character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, wallHeight)
                                                               - Vector3(normal.x, normal.y, 0.0f) * 80.0f,
                                                           Vector3(0.0f, 0.0f, character->getBoundingBox().getExtent().Z),
                                                           false, false, false, true, 0, 0, 0, 0))
                                        character->climb(height, Vector3(normal.x, normal.y, 0.0f));
                                } else if (character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, wallHeight)
                                                                  - Vector3(normal.x, normal.y, 0.0f) * 80.0f,
                                                              Vector3(0.0f, 0.0f, character->getBoundingBox().getExtent().Z),
                                                              false, false, false, true, 0, 0, 0, 0)) {
                                    character->climb(height, Vector3(normal.x, normal.y, 0.0f));
                                }
                            }
                        } else {
                            hitPosition = Vector3(0.0f, 0.0f, 0.0f);
                            if (character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, height + 10.0f + waterOffset)
                                                       - Vector3(normal.x, normal.y, 0.0f) * 80.0f,
                                                   Vector3(0.0f, 0.0f, character->getBoundingBox().getExtent().Z), false, false,
                                                   false, true, 0, 0, 0, 0))
                                character->climb(height, Vector3(normal.x, normal.y, 0.0f));
                        }
                    }
                }
            }
        }
    } else if (character->climbState == 1 || character->climbState == 6) {
        if (character->GetFront().dotProduct(Vector3(normal.x, normal.y, 0.0f)) <= -0.707f) {
            Vector3 hitPosition(0.0f, 0.0f, 0.0f);
            Vector3 hitNormal(0.0f, 0.0f, 0.0f);
            if (!character->TestRay(character->GetPosition() + Vector3(0.0f, 0.0f, 320.0f)
                                        - Vector3(normal.x, normal.y, 0.0f) * 35.0f,
                                    Vector3(0.0f, 0.0f, -320.0f), false, false, false, true, &hitPosition, &hitNormal, 0, 0)
                && hitNormal.Z > 0.707f) {
                float height = hitPosition.Z - character->GetPosition().Z;
                if (height < 150.0f) {
                    character->climbState = 3;
                    character->setAnimation(102, 1.0f, 0, &Character::onAnimationEnd, false);
                    character->unknown_65c = true;
                    character->climbRotation = character->attachNode->getPosition().Z;
                    character->unknown_640 = 0.0f;
                    character->climbHeight = height;
                    character->climbStep = 0.0f;
                    character->unknown_64c = 0.0f;
                    character->unknown_650 = 1;
                    character->unknown_654 = true;
                    character->unknown_658 = 5000.0f;
                    if (character->isCurrentPlayer())
                        CameraManager::getInstance()->setClimbingMode(true);
                }
            }
        }
    }
}
