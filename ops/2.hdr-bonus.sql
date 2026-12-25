-- HDR and Dolby Vision bonuses.
-- Scores add up: SDR 0, HDR10 500, HDR10+ 600, Dolby Vision 1500, Dolby Vision with HDR10+ 1600.
-- Quality still comes first, so a 1080p Dolby Vision release never replaces a 2160p file.

INSERT INTO tags (name) VALUES ('HDR Formats');

-- Regular expressions
INSERT INTO regular_expressions (name, pattern, regex101_id, description) VALUES ('HDR', '\b(HDR(10)?(\+|P(lus)?)?|DV|DoVi|Dolby[ ._-]?Vision)\b', NULL, 'Any HDR tag in the release title: HDR, HDR10, HDR10+, or Dolby Vision, which always carries HDR.');
INSERT INTO regular_expressions (name, pattern, regex101_id, description) VALUES ('HDR10+', '\bHDR10(\+|P(lus)?\b)', NULL, 'HDR10+ dynamic metadata tag in the release title.');
INSERT INTO regular_expressions (name, pattern, regex101_id, description) VALUES ('Dolby Vision', '\b(DV|DoVi|Dolby[ ._-]?Vision)\b', NULL, 'Dolby Vision tag in the release title: DV, DoVi or Dolby Vision.');

-- Custom formats
INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('HDR', 'Release is HDR of any kind.', 0);
INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('HDR10+', 'Release carries HDR10+ dynamic metadata.', 0);
INSERT INTO custom_formats (name, description, include_in_rename) VALUES ('Dolby Vision', 'Release carries Dolby Vision.', 0);
INSERT INTO custom_format_tags (custom_format_name, tag_name) VALUES ('HDR', 'HDR Formats');
INSERT INTO custom_format_tags (custom_format_name, tag_name) VALUES ('HDR10+', 'HDR Formats');
INSERT INTO custom_format_tags (custom_format_name, tag_name) VALUES ('Dolby Vision', 'HDR Formats');
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('HDR', 'HDR', 'release_title', 'all', 0, 1);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('HDR10+', 'HDR10+', 'release_title', 'all', 0, 1);
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('Dolby Vision', 'Dolby Vision', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('HDR', 'HDR', 'HDR');
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('HDR10+', 'HDR10+', 'HDR10+');
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('Dolby Vision', 'Dolby Vision', 'Dolby Vision');

-- Profile scores
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('Slonick - Movies', 'HDR', 'radarr', 500);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('Slonick - Movies', 'HDR10+', 'radarr', 100);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('Slonick - Movies', 'Dolby Vision', 'radarr', 1000);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('Slonick - Series', 'HDR', 'sonarr', 500);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('Slonick - Series', 'HDR10+', 'sonarr', 100);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('Slonick - Series', 'Dolby Vision', 'sonarr', 1000);

-- Keep upgrading until Dolby Vision with HDR10+.
UPDATE quality_profiles SET upgrade_until_score = 1600 WHERE name IN ('Slonick - Movies', 'Slonick - Series');

-- Put the dynamic range in file names, so the score of a file on disk doesn't depend on whether its release name was kept.
UPDATE radarr_naming SET movie_format = '{Movie Title} ({Release Year}){ Edition Tags} {Quality Full}{ [MediaInfo VideoDynamicRangeType]} {MediaInfo AudioLanguages}' WHERE name = 'Slonick - Movies';
UPDATE sonarr_naming SET standard_episode_format = '{Series Title} - S{season:00}E{episode:00} - {Episode Title} {Quality Full}{ [MediaInfo VideoDynamicRangeType]} {MediaInfo AudioLanguages}', daily_episode_format = '{Series Title} - {Air-Date} - {Episode Title} {Quality Full}{ [MediaInfo VideoDynamicRangeType]} {MediaInfo AudioLanguages}', anime_episode_format = '{Series Title} - S{season:00}E{episode:00} - {Episode Title} {Quality Full}{ [MediaInfo VideoDynamicRangeType]} {MediaInfo AudioLanguages}' WHERE name = 'Slonick - Series';
