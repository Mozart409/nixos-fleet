{
  config,
  pkgs,
  lib,
  ...
}: {
  options.desktop.fileManagers = {
    enable = lib.mkEnableOption "GUI file manager (COSMIC Files)";
  };

  config = lib.mkIf (config.desktop.enable && config.desktop.fileManagers.enable) {
    environment.systemPackages = with pkgs; [
      cosmic-files # file manager (Rust/iced, from COSMIC)

      file-roller # archive manager (opens .zip/.tar/.7z outside the file manager)
      unrar # RAR5 extraction for file-roller

      # Thumbnail/preview generators (freedesktop .thumbnailer files)
      ffmpegthumbnailer # video thumbnails
      poppler-utils # PDF thumbnails (pdftoppm)
      libgsf # ODF/MS Office thumbnails
      freetype # font previews
      webp-pixbuf-loader # webp image previews
      librsvg # SVG previews
      libheif # HEIF/HEIC image previews

      # GStreamer codecs (video/audio preview)
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-libav
    ];

    # Folders opened from other apps ("show in folder", xdg-open on a dir).
    xdg.mime.defaultApplications."inode/directory" = "com.system76.CosmicFiles.desktop";
  };
}
