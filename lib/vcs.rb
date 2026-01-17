#
# Video Contact Sheet Ruby
#

require_relative 'command'
require_relative 'configuration'
require_relative 'contact_sheet'
require_relative 'video'
require_relative 'frame'
require_relative 'time_index'
require_relative 'tools'
require_relative 'version'
require_relative 'FFmpeg/ffmpeg'
require_relative 'FFmpeg/ffmpeg_audio_stream'
require_relative 'FFmpeg/ffmpeg_video_stream'
require_relative 'FFmpeg/ffmpeg_meta_info'
require_relative 'libAV/libav'
require_relative 'libAV/libav_audio_stream'
require_relative 'libAV/libav_video_stream'
require_relative 'libAV/libav_meta_info'
require_relative 'MPlayer/mplayer'
require_relative 'MPlayer/mplayer_audio_stream'
require_relative 'MPlayer/mplayer_video_stream'
require_relative 'MPlayer/mplayer_meta_info'
require_relative 'MockCap/mock_capturer'

module VCSRuby
  def self.configure
    yield Configuration.instance if block_given?
  end

  def self.configuration
    Configuration.instance
  end

  def self.reset_configuration!
    Configuration.send(:reset_instance)
  end
end
