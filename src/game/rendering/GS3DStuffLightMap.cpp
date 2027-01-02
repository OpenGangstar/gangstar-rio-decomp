// FLAGS: -O3
// These members stand apart from GS3DStuff.cpp because GS3DStuff::getClosestVehicle no longer matches
// there when the class declares them.

class GS3DStuff {
public:
    static float s_LightMapPercentage[2];
    static bool b_isAutoOri;
};

// Shares of the two light maps that DayTime::updateInfo blends.
float GS3DStuff::s_LightMapPercentage[2] = {1.0f, 0.0f};
bool GS3DStuff::b_isAutoOri = true; // No function of the library reads it.
