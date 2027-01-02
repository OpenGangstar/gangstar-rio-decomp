// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "EngineCar.h"

EngineCar *EngineCar::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) EngineCar(unknown);
}

EngineCar *EngineCar::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::EngineCar data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

EngineCar *EngineCar::NewAndLoad(const Structs::EngineCar &data, bool unknown)
{
    EngineCar *car = New(unknown);
    car->Load(data);
    car->WarmUp();
    return car;
}

EngineCar::EngineCar(bool unknown)
    : TrainCar(unknown), path(0), isForward(true), startDelay(3000), stopDelay(0), isWaiting(true), speed(20.0f),
      isVisible(true), lastKnownSpeed(0.0f)
{
}

void EngineCar::Release()
{
    clean();
    TrainCar::Release();
}

void EngineCar::Load(const Structs::EngineCar &data) { TrainCar::Load(data); }

void EngineCar::init()
{
    TrainCar::init();
    if (path) {
        isForward = true;
        startDelay = 3000;
        resetPosition();
    }
}

void EngineCar::enable()
{
    TrainCar::enable();
    if (path)
        TrainManager::getInstance()->registerTrain(this);
}

void EngineCar::disable() { TrainCar::disable(); }

void EngineCar::disableAll()
{
    // Disabling a car changes the list of the train.
    TrainCarList copy(cars);
    for (TrainCarList::iterator car = copy.begin(); car != copy.end(); ++car)
        GameObjectManager::sGom.disable(*car, false);
    GameObjectManager::sGom.disable(this, false);
}

void EngineCar::clean() { TrainCar::clean(); }

void EngineCar::SetSpeed(float value)
{
    speed = value;
    isStopped = false;
}

void EngineCar::SetPosition(float position)
{
    const float pathLength = path->getLength();
    const float trainLength = getTrainLength();
    if (position > pathLength)
        position = pathLength;
    if (position < trainLength)
        position = trainLength;
    bool atEnd = false;
    Vector3 front;
    Vector3 direction;
    Vector3 carPosition;
    distance = position - length * 0.5f;
    float half = length * 0.4f;
    front = path->getPointAtLength(distance - half, segment, atEnd);
    const Vector3 back = front;
    unsigned int frontSegment = segment;
    movePointOnPath(true, half + half, front, frontSegment, atEnd);
    direction = front - back;
    direction.normalizeInline();
    carPosition = back + direction * half;
    TrainCar::SetPosition(carPosition);
    SetRotation(direction);

    float offset = length;
    TrainCarList::iterator i = cars.begin();
    while (i != cars.end()) {
        TrainCar *car = *i;
        ++i;
        float half = car->length * 0.4f;
        offset += car->length * 0.5f + CAR_GAP;
        car->distance = position - offset;
        front = path->getPointAtLength(car->distance - half, car->segment, atEnd);
        const Vector3 back = front;
        unsigned int frontSegment = car->segment;
        movePointOnPath(true, half + half, front, frontSegment, atEnd);
        direction = front - back;
        direction.normalizeInline();
        carPosition = back + direction * half;
        car->SetPosition(carPosition);
        car->SetRotation(direction);
        offset += car->length * 0.5f;
    }
}

void EngineCar::SetPositionByIndex(unsigned int index)
{
    SetPosition(path->getLengthAt(index));
}

void EngineCar::SetPath(Path *value)
{
    path = value;
    isForward = true;
    segment = 0;
}

void EngineCar::ChangeDirection()
{
    startDelay = 3000;
    isForward = !isForward;
    stopDelay = 0;
    TrainManager::getInstance()->switchTrain();
    if (!isVisible)
        SetPosition(path->getLength());
}

void EngineCar::AppendEngineCar(bool reversed)
{
    EngineCar *car = static_cast<EngineCar *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(214));
    if (!car->isEnabled())
        car->enable();
    if (reversed)
        car->isReversed = !car->isReversed;
    cars.push_back(car);
    car->setMasterTrainCar(this);
}

void EngineCar::AppendPassengerCar(bool reversed)
{
    PassengerCar *car = static_cast<PassengerCar *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(344));
    if (!car->isEnabled())
        car->enable();
    if (reversed)
        car->isReversed = !car->isReversed;
    cars.push_back(car);
    car->setMasterTrainCar(this);
}

void EngineCar::AppendCargoCar(bool reversed)
{
    CargoCar *car = static_cast<CargoCar *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(77));
    if (!car->isEnabled())
        car->enable();
    if (reversed)
        car->isReversed = !car->isReversed;
    cars.push_back(car);
    car->setMasterTrainCar(this);
}

void EngineCar::AppendExplosiveCar(bool reversed)
{
    ExplosiveCar *car = static_cast<ExplosiveCar *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(236));
    if (!car->isEnabled())
        car->enable();
    if (reversed)
        car->isReversed = !car->isReversed;
    cars.push_back(car);
    car->setMasterTrainCar(this);
}

void EngineCar::AppendCar(TrainCar *car, bool reversed)
{
    if (car) {
        if (!car->isEnabled())
            car->enable();
        if (reversed)
            car->isReversed = !car->isReversed;
        cars.push_back(car);
        car->setMasterTrainCar(this);
    }
}

void EngineCar::resetPosition()
{
    float total = length;
    for (TrainCarList::iterator car = cars.begin(); car != cars.end(); ++car)
        total += (*car)->length + CAR_GAP;
    SetPosition(total);
}

float EngineCar::getLastKnownSpeed() const { return lastKnownSpeed; }

bool EngineCar::isMoving() { return !isWaiting && stopDelay == 0; }

void EngineCar::ForceCarRotation(TrainCar *car)
{
    const Path *track = path;
    int start = car->segment;
    Vector3 from;
    Vector3 to;
    Vector3 direction;
    track->getWaypoint(start, from);
    track->getWaypoint(start + 1, to);
    direction = Vector3(to.X - from.X, to.Y - from.Y, 0.0f);
    direction.normalizeInline();
    car->SetRotation(direction);
}

void EngineCar::spinWheels(TrainCar *car, float elapsed)
{
    const float DEGREES_TO_RADIANS = 0.0174532925f;

    const b2Vec2 velocity = car->body->GetLinearVelocity();
    float sign = 1.0f;
    if (!isForward)
        sign = -1.0f;
    const float squared = Vector3(velocity.x, velocity.y, 0.0f).getLengthSQ();
    unknown_13c += squared;
    unknown_140 += squared;
    const float rate = elapsed / (wheelRadius * 0.01f);
    Vector3 first;
    Vector3 second;
    car->wheels[2]->getRotation().toEulerDegree(first);
    first *= DEGREES_TO_RADIANS;
    car->wheels[3]->getRotation().toEulerDegree(second);
    second *= DEGREES_TO_RADIANS;
#define TURN Vector3(sign * sqrtf(velocity.x * velocity.x + velocity.y * velocity.y) * rate, 0.0f, 0.0f)
    car->wheels[2]->setRotation(first + TURN);
    car->wheels[3]->setRotation(second + TURN);
    car->wheels[0]->setRotation(first + TURN);
    car->wheels[1]->setRotation(second + TURN);
#undef TURN
}

void EngineCar::updatePostPhysics()
{
    LevelObject::Update(0);
    if (!body)
        return;
    Path *track = path;
    Vector3 position(body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f, 0.0f);
    Vector3 closest;
    Line3 line = track->getClosestSegment(position, closest);
    Vector3 direction;
    line.getVector(direction);
    direction.normalize();
    position.Z = closest.Z;
    TrainCar::updatePostPhysics(line, position);
    for (int i = 0; static_cast<unsigned int>(i) < cars.size(); ++i) {
        b2Body *carBody = cars[i]->getBody();
        position.set(carBody->GetPosition().x * 100.0f, carBody->GetPosition().y * 100.0f, 0.0f);
        line = track->getClosestSegment(position, closest);
        position.Z = closest.Z;
        cars[i]->updatePostPhysics(line, position);
    }
}

void EngineCar::Stop()
{
    const b2Vec2 zero = {0.0f, 0.0f};
    body->SetLinearVelocity(zero);
    body->SetAngularVelocity(0.0f);
    for (int i = 0; static_cast<unsigned int>(i) < cars.size(); ++i) {
        TrainCar *car = cars[i];
        car->body->SetLinearVelocity(zero);
        car->body->SetAngularVelocity(0.0f);
    }
    isStopped = true;
}

float EngineCar::getTrainLength()
{
    float total = length;
    for (TrainCarList::iterator car = cars.begin(); car != cars.end(); ++car)
        total += (*car)->length + CAR_GAP;
    return total;
}

GameObjectType::Enum EngineCar::sType = GameObjectType::ENGINE_CAR;
