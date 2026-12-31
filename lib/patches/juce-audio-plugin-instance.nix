# Clang 23 rejects forwarding a decayed array pointer to AudioProcessor.
# Match the initializer_list overload provided by both bundled JUCE versions.
juceRoot: ''
  substituteInPlace "${juceRoot}/modules/juce_audio_processors/processors/juce_AudioPluginInstance.h" \
    --replace-fail 'template <size_t numLayouts>' "" \
    --replace-fail 'const short channelLayoutList[numLayouts][2]' \
                   'const std::initializer_list<const short[2]>& channelLayoutList'
''
