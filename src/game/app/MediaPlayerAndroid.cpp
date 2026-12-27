// Movie playback was left empty on Android; the Java side plays videos.
class MediaPlayerAndroid {
public:
    void playMovie(const char *name);
    void playMovie();
    void stopMovie();
    void pauseMovie();
    bool isFinish();
};

void MediaPlayerAndroid::playMovie(const char *)
{
}

void MediaPlayerAndroid::playMovie()
{
}

void MediaPlayerAndroid::stopMovie()
{
}

void MediaPlayerAndroid::pauseMovie()
{
}

bool MediaPlayerAndroid::isFinish()
{
    return true;
}
