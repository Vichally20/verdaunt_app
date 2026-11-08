import time
import pandas as pd
from google_play_scraper import Sort, reviews

def get_targeted_reviews(app_id, target_per_score=2000):
    collected_reviews = []

    # Filter for 1-star (bugs/outages) and 2-star (feature friction/suggestions)
    for score in [1, 2, 3]:
        print(f"Fetching {score}-star reviews...")
        continuation_token = None
        count_for_score = 0

        while count_for_score < target_per_score:
            # Determine batch size (max 200 per request)
            batch_size = min(200, target_per_score - count_for_score)

            batch, continuation_token = reviews(
                app_id,
                lang="en",
                country="us",
                sort=Sort.NEWEST,
                count=batch_size,
                filter_score_with=score,
                continuation_token=continuation_token
            )

            if not batch:
                break

            collected_reviews.extend(batch)
            count_for_score += len(batch)

            if not continuation_token:
                break

            # Gentle delay to keep your local IP under rate-limit thresholds
            time.sleep(1.5)

    return collected_reviews

# Example run for an app ID
raw_data = get_targeted_reviews("com.spotify.music", target_per_score=2000)

# Format into a DataFrame
df = pd.DataFrame(raw_data)
df = df[["userName", "score", "content", "at", "appVersion", "thumbsUpCount"]]
df.to_csv("critical_reviews.csv", index=False)

print(f"Saved {len(df)} reviews to critical_reviews.csv")