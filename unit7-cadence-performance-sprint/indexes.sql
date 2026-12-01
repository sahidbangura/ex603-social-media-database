-- Initial Unit 7 time-range index, helpful to Report B if selected by planner.
CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON plays (played_at);

-- Report A equality predicate then timestamp range.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_at
ON plays (user_id, played_at);

-- Both have different leading keys and support different queries.
ANALYZE plays;
