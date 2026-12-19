"""Regression checks for the owner's six seed and enrichment exclusions."""
import pathlib
import tempfile
import unittest
from unittest.mock import patch

import enrich_from_wikipedia as enrichment
import seed_from_wikipedia as seed


class ListingExclusionTests(unittest.TestCase):
    def test_each_excluded_listing_is_skipped_on_every_generation_path(self):
        cases = [
            ("The Birds", "the-birds"),
            ("Confessor", "confessor"),
            ("Renee Maurice", "renee-maurice"),
            ("Nurture", "nurture"),
            ("Suzanne Paul", "suzanne-paul"),
            ("Vayne", "vayne"),
        ]
        for name, slug in cases:
            with self.subTest(slug=slug), tempfile.TemporaryDirectory() as tmp:
                page = f'<h2 id="0-9"><li>{name}</li><li>Lorde</li><h2 id="References">'
                self.assertEqual([r["slug"] for r in seed.parse(page)], ["lorde"])
                output = pathlib.Path(tmp) / "seed.sql"
                rows = [{"name": n, "slug": s, "wikipedia_url": None}
                        for n, s in [(name, slug), ("Lorde", "lorde")]]
                with patch.object(seed, "OUT", output):
                    seed.write_seed(rows)
                self.assertNotIn(f"'{slug}'", output.read_text())
                self.assertIn("'lorde'", output.read_text())
                # Enrichment also rejects stale seeds created before the exclusion.
                output.write_text("\n".join(
                    f"  ('{r['name']}', '{r['slug']}', NULL)," for r in rows))
                self.assertEqual([r["slug"] for r in enrichment.parse_seed_sql(output)], ["lorde"])
                enriched = [{**r, "genre": "Pop", "city": None, "region": None,
                             "bio_short": "Test biography", "image": {
                                 "status": "pd_found", "url": "https://example.com/photo.jpg",
                                 "license": "CC0", "description_url": None}}
                            for r in rows]
                for writer, destination in [(enrichment.write_sql_updates, "OUT_SQL"),
                                            (enrichment.write_image_migration, "OUT_IMG_MIGRATION")]:
                    with patch.object(enrichment, destination, output):
                        writer(enriched)
                    self.assertNotIn(f"'{slug}'", output.read_text())
                    self.assertIn("WHERE slug = 'lorde';", output.read_text())


if __name__ == "__main__":
    unittest.main()