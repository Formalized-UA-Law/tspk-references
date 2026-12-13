import TspkReferences.Basic

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TspkReferences.Generated

open TspkReferences

/- Corpus commit `736055ecb1cecf8a1a739a04ae59545ebcbd44fd`. -/

/-- Every link of the text to an anchor of the same text. `named`: the article the words of
the link name (its code; 0 if they name none). `anchorAt`: the article the anchor stands
in. `partNamed`, `partAt`: the part the words name and the part the anchor stands in. -/
def references : List Ref := [
  { line := 995, source := 280000, kind := .article, named := 300000, state := .inForce, anchorAt := 300000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1007, source := 290000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1073, source := 320000, kind := .article, named := 310000, state := .inForce, anchorAt := 310000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1082, source := 330000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 1202, source := 340000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1202, source := 340000, kind := .point, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1202, source := 340000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 1208, source := 340000, kind := .part, named := 0, state := .none, anchorAt := 330000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 1247, source := 360000, kind := .article, named := 370000, state := .inForce, anchorAt := 370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1280, source := 380000, kind := .article, named := 360000, state := .inForce, anchorAt := 360000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1298, source := 390000, kind := .article, named := 360000, state := .inForce, anchorAt := 360000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1298, source := 390000, kind := .bareArticle, named := 370000, state := .inForce, anchorAt := 370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1298, source := 390000, kind := .bareArticle, named := 380000, state := .inForce, anchorAt := 380000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1301, source := 390000, kind := .article, named := 360000, state := .inForce, anchorAt := 360000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1301, source := 390000, kind := .bareArticle, named := 370000, state := .inForce, anchorAt := 370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1301, source := 390000, kind := .bareArticle, named := 380000, state := .inForce, anchorAt := 380000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1310, source := 390000, kind := .part, named := 0, state := .none, anchorAt := 360000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 1310, source := 390000, kind := .article, named := 370000, state := .inForce, anchorAt := 370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1325, source := 400000, kind := .part, named := 0, state := .none, anchorAt := 330000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1373, source := 410000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1376, source := 410000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1379, source := 410000, kind := .article, named := 370000, state := .inForce, anchorAt := 370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1475, source := 430000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 1535, source := 450000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1598, source := 490000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1622, source := 490000, kind := .part, named := 0, state := .none, anchorAt := 490000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 1622, source := 490000, kind := .part, named := 0, state := .none, anchorAt := 490000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 1622, source := 490000, kind := .other, named := 0, state := .none, anchorAt := 490000, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 1622, source := 490000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1640, source := 490000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 1720, source := 530000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1750, source := 560000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1756, source := 560000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1783, source := 570000, kind := .article, named := 560000, state := .inForce, anchorAt := 560000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1786, source := 570000, kind := .article, named := 560000, state := .inForce, anchorAt := 560000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1798, source := 570000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1843, source := 600000, kind := .article, named := 610000, state := .inForce, anchorAt := 610000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1951, source := 630000, kind := .part, named := 0, state := .none, anchorAt := 3000000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2296, source := 810000, kind := .part, named := 0, state := .none, anchorAt := 2900000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2395, source := 840000, kind := .other, named := 0, state := .none, anchorAt := 830000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 2395, source := 840000, kind := .other, named := 0, state := .none, anchorAt := 830000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 2428, source := 840000, kind := .article, named := 1160000, state := .inForce, anchorAt := 1160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2491, source := 840100, kind := .article, named := 1160000, state := .inForce, anchorAt := 1160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2542, source := 860000, kind := .article, named := 850000, state := .inForce, anchorAt := 850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2647, source := 930000, kind := .article, named := 700000, state := .inForce, anchorAt := 700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2647, source := 930000, kind := .bareArticle, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2949, source := 1100000, kind := .article, named := 890000, state := .inForce, anchorAt := 890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2970, source := 1120000, kind := .part, named := 0, state := .none, anchorAt := 1110000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 3093, source := 1170000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 3141, source := 1180000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 3141, source := 1180000, kind := .article, named := 1590000, state := .inForce, anchorAt := 1590000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3417, source := 1300000, kind := .article, named := 5020000, state := .inForce, anchorAt := 5020000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3525, source := 1350000, kind := .article, named := 1370000, state := .inForce, anchorAt := 1370000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 3525, source := 1350000, kind := .article, named := 1390000, state := .inForce, anchorAt := 1390000, anchorBody := true, partNamed := 7, partAt := 7, counted := false },
  { line := 3525, source := 1350000, kind := .article, named := 1410000, state := .inForce, anchorAt := 1410000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 3531, source := 1350000, kind := .article, named := 1410000, state := .inForce, anchorAt := 1410000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3531, source := 1350000, kind := .bareArticle, named := 1420000, state := .inForce, anchorAt := 1420000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3540, source := 1360000, kind := .article, named := 2570000, state := .inForce, anchorAt := 2570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3750, source := 1420000, kind := .part, named := 0, state := .none, anchorAt := 1410000, anchorBody := true, partNamed := 9, partAt := 9, counted := false },
  { line := 3834, source := 1470000, kind := .article, named := 700000, state := .inForce, anchorAt := 700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3864, source := 1480000, kind := .part, named := 0, state := .none, anchorAt := 2030000, anchorBody := true, partNamed := 9, partAt := 9, counted := false },
  { line := 3897, source := 1490000, kind := .article, named := 1500000, state := .inForce, anchorAt := 1500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4212, source := 1530000, kind := .article, named := 1510000, state := .inForce, anchorAt := 1510000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4212, source := 1530000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 4275, source := 1550000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4275, source := 1550000, kind := .point, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4275, source := 1550000, kind := .point, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4275, source := 1550000, kind := .point, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4275, source := 1550000, kind := .part, named := 0, state := .none, anchorAt := 2570000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4278, source := 1550000, kind := .article, named := 1590000, state := .inForce, anchorAt := 1590000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4293, source := 1550000, kind := .other, named := 0, state := .none, anchorAt := 1580000, anchorBody := true, partNamed := 0, partAt := 13, counted := false },
  { line := 4293, source := 1550000, kind := .other, named := 0, state := .none, anchorAt := 1580000, anchorBody := true, partNamed := 0, partAt := 14, counted := false },
  { line := 4293, source := 1550000, kind := .article, named := 1590000, state := .inForce, anchorAt := 1590000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4353, source := 1580000, kind := .part, named := 0, state := .none, anchorAt := 1560000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 4380, source := 1580000, kind := .part, named := 0, state := .none, anchorAt := 1560000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 4386, source := 1580000, kind := .part, named := 0, state := .none, anchorAt := 1520000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 4401, source := 1590000, kind := .part, named := 0, state := .none, anchorAt := 1550000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4413, source := 1600000, kind := .article, named := 1610000, state := .inForce, anchorAt := 1610000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4545, source := 1650000, kind := .article, named := 1630000, state := .inForce, anchorAt := 1630000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4551, source := 1650000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 4557, source := 1650000, kind := .article, named := 1610000, state := .inForce, anchorAt := 1610000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4560, source := 1650000, kind := .part, named := 0, state := .none, anchorAt := 1860000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4611, source := 1660000, kind := .part, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4611, source := 1660000, kind := .point, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4611, source := 1660000, kind := .point, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4611, source := 1660000, kind := .point, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4611, source := 1660000, kind := .point, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4617, source := 1660000, kind := .part, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4623, source := 1670000, kind := .other, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 4623, source := 1670000, kind := .other, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 4692, source := 1690000, kind := .part, named := 0, state := .none, anchorAt := 1650000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 4695, source := 1690000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4701, source := 1700000, kind := .part, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4701, source := 1700000, kind := .point, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4746, source := 1700000, kind := .part, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4749, source := 1700000, kind := .part, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4749, source := 1700000, kind := .point, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4749, source := 1700000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 4755, source := 1710000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4758, source := 1710000, kind := .part, named := 0, state := .none, anchorAt := 1700000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4761, source := 1710000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 4767, source := 1710000, kind := .article, named := 4440000, state := .inForce, anchorAt := 4440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4773, source := 1720000, kind := .part, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4773, source := 1720000, kind := .point, named := 0, state := .none, anchorAt := 1610000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4788, source := 1730000, kind := .article, named := 4320000, state := .inForce, anchorAt := 4320000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4788, source := 1730000, kind := .bareArticle, named := 4350000, state := .inForce, anchorAt := 4350000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4929, source := 1770000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5028, source := 1780000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 5043, source := 1790000, kind := .part, named := 0, state := .none, anchorAt := 1780000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 5058, source := 1800000, kind := .part, named := 0, state := .none, anchorAt := 1780000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 5073, source := 1810000, kind := .part, named := 0, state := .none, anchorAt := 1780000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 5073, source := 1810000, kind := .other, named := 0, state := .none, anchorAt := 1780000, anchorBody := true, partNamed := 0, partAt := 9, counted := false },
  { line := 5145, source := 1830000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 5166, source := 1850000, kind := .article, named := 1750000, state := .inForce, anchorAt := 1750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5166, source := 1850000, kind := .bareArticle, named := 1770000, state := .inForce, anchorAt := 1770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5169, source := 1850000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 5184, source := 1850000, kind := .part, named := 0, state := .none, anchorAt := 1850000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 5184, source := 1850000, kind := .article, named := 140000, state := .inForce, anchorAt := 140000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5196, source := 1850000, kind := .article, named := 1750000, state := .inForce, anchorAt := 1750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5196, source := 1850000, kind := .bareArticle, named := 1770000, state := .inForce, anchorAt := 1770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5208, source := 1850000, kind := .article, named := 1880000, state := .inForce, anchorAt := 1880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5268, source := 1860000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5283, source := 1870000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5331, source := 1870000, kind := .part, named := 0, state := .none, anchorAt := 1280000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 5343, source := 1870000, kind := .article, named := 310000, state := .inForce, anchorAt := 310000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5349, source := 1870000, kind := .article, named := 1750000, state := .inForce, anchorAt := 1750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5349, source := 1870000, kind := .bareArticle, named := 1770000, state := .inForce, anchorAt := 1770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5442, source := 1900000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5466, source := 1910000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 5499, source := 1940000, kind := .article, named := 1750000, state := .inForce, anchorAt := 1750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5499, source := 1940000, kind := .bareArticle, named := 1770000, state := .inForce, anchorAt := 1770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5502, source := 1940000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5505, source := 1940000, kind := .other, named := 0, state := .none, anchorAt := 1930000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 5505, source := 1940000, kind := .other, named := 0, state := .none, anchorAt := 1930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5511, source := 1950000, kind := .article, named := 1930000, state := .inForce, anchorAt := 1930000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5511, source := 1950000, kind := .bareArticle, named := 1940000, state := .inForce, anchorAt := 1940000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5595, source := 1980000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 5601, source := 1980000, kind := .part, named := 0, state := .none, anchorAt := 2230000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 5607, source := 1980000, kind := .part, named := 0, state := .none, anchorAt := 1970000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 5676, source := 2000000, kind := .article, named := 2060000, state := .inForce, anchorAt := 2060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5676, source := 2000000, kind := .bareArticle, named := 2070000, state := .inForce, anchorAt := 2070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5763, source := 2040000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5853, source := 2100000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 5853, source := 2100000, kind := .point, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 5853, source := 2100000, kind := .article, named := 2520000, state := .inForce, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6219, source := 2300000, kind := .part, named := 0, state := .none, anchorAt := 2270000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 6276, source := 2340000, kind := .article, named := 2300000, state := .inForce, anchorAt := 2300000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6339, source := 2400000, kind := .part, named := 0, state := .none, anchorAt := 2230000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 6465, source := 2460000, kind := .part, named := 0, state := .none, anchorAt := 2460000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 6471, source := 2460000, kind := .article, named := 2700000, state := .inForce, anchorAt := 2700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6627, source := 2500000, kind := .article, named := 2490000, state := .inForce, anchorAt := 2490000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6645, source := 2510000, kind := .article, named := 630000, state := .inForce, anchorAt := 630000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6690, source := 2520000, kind := .article, named := 870000, state := .inForce, anchorAt := 870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6720, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6720, source := 2530000, kind := .point, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6723, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6726, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6729, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6735, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6738, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6741, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6741, source := 2530000, kind := .point, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6744, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6750, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6753, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6756, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6762, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6765, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6768, source := 2530000, kind := .part, named := 0, state := .none, anchorAt := 2520000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6804, source := 2550000, kind := .part, named := 0, state := .none, anchorAt := 1860000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6804, source := 2550000, kind := .point, named := 0, state := .none, anchorAt := 1860000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6822, source := 2560000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6825, source := 2560000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 6864, source := 2570000, kind := .article, named := 1750000, state := .inForce, anchorAt := 1750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6864, source := 2570000, kind := .bareArticle, named := 1770000, state := .inForce, anchorAt := 1770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7017, source := 2600000, kind := .article, named := 4600000, state := .inForce, anchorAt := 4600000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7017, source := 2600000, kind := .bareArticle, named := 4790000, state := .inForce, anchorAt := 4790000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7017, source := 2600000, kind := .bareArticle, named := 4870000, state := .inForce, anchorAt := 4870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7083, source := 2630000, kind := .article, named := 2060000, state := .inForce, anchorAt := 2060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7113, source := 2640000, kind := .part, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 7113, source := 2640000, kind := .other, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 7230, source := 2650000, kind := .part, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 7230, source := 2650000, kind := .other, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 7248, source := 2650000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 7371, source := 2700000, kind := .article, named := 4300000, state := .inForce, anchorAt := 4300000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7488, source := 2730000, kind := .part, named := 0, state := .none, anchorAt := 40000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 7560, source := 2740000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 7599, source := 2770000, kind := .part, named := 0, state := .none, anchorAt := 2740000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 7725, source := 2820000, kind := .article, named := 2630000, state := .inForce, anchorAt := 2630000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7725, source := 2820000, kind := .bareArticle, named := 2650000, state := .inForce, anchorAt := 2650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7731, source := 2830000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7782, source := 2850000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7797, source := 2850000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 7797, source := 2850000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7938, source := 2920000, kind := .article, named := 2910000, state := .inForce, anchorAt := 2910000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7941, source := 2920000, kind := .article, named := 2910000, state := .inForce, anchorAt := 2910000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8019, source := 2930000, kind := .part, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8019, source := 2930000, kind := .point, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8019, source := 2930000, kind := .point, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8019, source := 2930000, kind := .point, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8025, source := 2930000, kind := .part, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8025, source := 2930000, kind := .point, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8025, source := 2930000, kind := .point, named := 0, state := .none, anchorAt := 2930000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 8166, source := 3000000, kind := .article, named := 2990000, state := .inForce, anchorAt := 2990000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8424, source := 3140000, kind := .part, named := 0, state := .none, anchorAt := 3130000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 8604, source := 3230000, kind := .part, named := 0, state := .none, anchorAt := 3210000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 8604, source := 3230000, kind := .point, named := 0, state := .none, anchorAt := 3210000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 8628, source := 3250000, kind := .part, named := 0, state := .none, anchorAt := 3220000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 8634, source := 3260000, kind := .part, named := 0, state := .none, anchorAt := 3240000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 8646, source := 3270000, kind := .part, named := 0, state := .none, anchorAt := 3230000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 9108, source := 3510000, kind := .part, named := 0, state := .none, anchorAt := 260000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 9123, source := 3520000, kind := .article, named := 3530000, state := .inForce, anchorAt := 3530000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9312, source := 3540000, kind := .part, named := 0, state := .none, anchorAt := 3580000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 9369, source := 3560000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9390, source := 3570000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9393, source := 3570000, kind := .article, named := 3560000, state := .inForce, anchorAt := 3560000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9393, source := 3570000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 9393, source := 3570000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9399, source := 3570000, kind := .article, named := 3540000, state := .inForce, anchorAt := 3540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9402, source := 3570000, kind := .article, named := 3580000, state := .inForce, anchorAt := 3580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9426, source := 3570000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9462, source := 3580000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9471, source := 3590000, kind := .article, named := 3570000, state := .inForce, anchorAt := 3570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9513, source := 3600000, kind := .part, named := 0, state := .none, anchorAt := 1780000, anchorBody := true, partNamed := 9, partAt := 9, counted := false },
  { line := 9564, source := 3640000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9582, source := 3640000, kind := .part, named := 0, state := .none, anchorAt := 2060000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 9669, source := 3680000, kind := .article, named := 3690000, state := .inForce, anchorAt := 3690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9699, source := 3690000, kind := .part, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9699, source := 3690000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9714, source := 3700000, kind := .article, named := 3820000, state := .inForce, anchorAt := 3820000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9747, source := 3730000, kind := .article, named := 2060000, state := .inForce, anchorAt := 2060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9747, source := 3730000, kind := .bareArticle, named := 2070000, state := .inForce, anchorAt := 2070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9843, source := 3770000, kind := .article, named := 2550000, state := .inForce, anchorAt := 2550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9843, source := 3770000, kind := .bareArticle, named := 2570000, state := .inForce, anchorAt := 2570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9846, source := 3770000, kind := .article, named := 190000, state := .inForce, anchorAt := 190000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9852, source := 3770000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 9894, source := 3810000, kind := .article, named := 350000, state := .inForce, anchorAt := 350000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9894, source := 3810000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 9894, source := 3810000, kind := .article, named := 3820000, state := .inForce, anchorAt := 3820000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9984, source := 3830000, kind := .article, named := 2680000, state := .inForce, anchorAt := 2680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9999, source := 3850000, kind := .article, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10005, source := 3860000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10038, source := 3890000, kind := .part, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10038, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10050, source := 3890000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10062, source := 3890000, kind := .part, named := 0, state := .none, anchorAt := 4110000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 10062, source := 3890000, kind := .other, named := 0, state := .none, anchorAt := 4110000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 10065, source := 3890000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10065, source := 3890000, kind := .point, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10119, source := 3900000, kind := .part, named := 0, state := .none, anchorAt := 3940000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 10152, source := 3920000, kind := .article, named := 3890000, state := .inForce, anchorAt := 3890000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10155, source := 3920000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10158, source := 3920000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10161, source := 3920000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10161, source := 3920000, kind := .point, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10185, source := 3920000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10206, source := 3930000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10209, source := 3930000, kind := .article, named := 3920000, state := .inForce, anchorAt := 3920000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10209, source := 3930000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 10209, source := 3930000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10215, source := 3930000, kind := .article, named := 3900000, state := .inForce, anchorAt := 3900000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10218, source := 3930000, kind := .part, named := 0, state := .none, anchorAt := 3940000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10248, source := 3930000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10254, source := 3940000, kind := .article, named := 3920000, state := .inForce, anchorAt := 3920000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10302, source := 3940000, kind := .part, named := 0, state := .none, anchorAt := 3940000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 10368, source := 3950000, kind := .part, named := 0, state := .none, anchorAt := 1780000, anchorBody := true, partNamed := 9, partAt := 9, counted := false },
  { line := 10395, source := 3960000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10422, source := 3980000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10437, source := 3980000, kind := .part, named := 0, state := .none, anchorAt := 2060000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 10461, source := 4000000, kind := .part, named := 0, state := .none, anchorAt := 4110000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10461, source := 4000000, kind := .point, named := 0, state := .none, anchorAt := 4110000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10461, source := 4000000, kind := .point, named := 0, state := .none, anchorAt := 4110000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10461, source := 4000000, kind := .point, named := 0, state := .none, anchorAt := 4110000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10461, source := 4000000, kind := .part, named := 0, state := .none, anchorAt := 4140000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 10494, source := 4020000, kind := .article, named := 4000000, state := .inForce, anchorAt := 4000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10572, source := 4040000, kind := .part, named := 0, state := .none, anchorAt := 4030000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10572, source := 4040000, kind := .other, named := 0, state := .none, anchorAt := 4030000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 10572, source := 4040000, kind := .other, named := 0, state := .none, anchorAt := 4030000, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 10596, source := 4050000, kind := .article, named := 4160000, state := .inForce, anchorAt := 4160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10608, source := 4060000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10608, source := 4060000, kind := .point, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10623, source := 4070000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10623, source := 4070000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10623, source := 4070000, kind := .point, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10632, source := 4080000, kind := .article, named := 2060000, state := .inForce, anchorAt := 2060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10632, source := 4080000, kind := .bareArticle, named := 2070000, state := .inForce, anchorAt := 2070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10668, source := 4100000, kind := .article, named := 4000000, state := .inForce, anchorAt := 4000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10719, source := 4110000, kind := .part, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10719, source := 4110000, kind := .point, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10719, source := 4110000, kind := .point, named := 0, state := .none, anchorAt := 3890000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10746, source := 4120000, kind := .article, named := 4000000, state := .inForce, anchorAt := 4000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10764, source := 4130000, kind := .article, named := 4000000, state := .inForce, anchorAt := 4000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10773, source := 4140000, kind := .article, named := 2550000, state := .inForce, anchorAt := 2550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10773, source := 4140000, kind := .bareArticle, named := 2570000, state := .inForce, anchorAt := 2570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10776, source := 4140000, kind := .article, named := 190000, state := .inForce, anchorAt := 190000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10782, source := 4140000, kind := .part, named := 0, state := .none, anchorAt := 2550000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10794, source := 4150000, kind := .article, named := 350000, state := .inForce, anchorAt := 350000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10794, source := 4150000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 10794, source := 4150000, kind := .article, named := 4160000, state := .inForce, anchorAt := 4160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10887, source := 4180000, kind := .article, named := 2680000, state := .inForce, anchorAt := 2680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10911, source := 4200000, kind := .article, named := 2620000, state := .inForce, anchorAt := 2620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10917, source := 4210000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10986, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10989, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10992, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 10995, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 10998, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11001, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11007, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 11010, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 11010, source := 4240000, kind := .point, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 11010, source := 4240000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11022, source := 4250000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 11022, source := 4250000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11022, source := 4250000, kind := .other, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11028, source := 4250000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11064, source := 4260000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11079, source := 4260000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11094, source := 4270000, kind := .article, named := 330000, state := .inForce, anchorAt := 330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11097, source := 4270000, kind := .article, named := 4260000, state := .inForce, anchorAt := 4260000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11100, source := 4270000, kind := .article, named := 4260000, state := .inForce, anchorAt := 4260000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11100, source := 4270000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 11100, source := 4270000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11148, source := 4290000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 11148, source := 4290000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11148, source := 4290000, kind := .other, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11160, source := 4290000, kind := .part, named := 0, state := .none, anchorAt := 4230000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11163, source := 4290000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11247, source := 4310000, kind := .part, named := 0, state := .none, anchorAt := 4310000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11256, source := 4310000, kind := .article, named := 1500000, state := .inForce, anchorAt := 1500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11325, source := 4340000, kind := .article, named := 2070000, state := .inForce, anchorAt := 2070000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11325, source := 4340000, kind := .article, named := 2060000, state := .inForce, anchorAt := 2060000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11526, source := 4420000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11700, source := 4480000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11703, source := 4480000, kind := .part, named := 0, state := .none, anchorAt := 4480000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11703, source := 4480000, kind := .other, named := 0, state := .none, anchorAt := 4480000, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 11811, source := 4530100, kind := .part, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 11826, source := 4530100, kind := .article, named := 4530300, state := .inForce, anchorAt := 4530300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11826, source := 4530100, kind := .bareArticle, named := 4530400, state := .inForce, anchorAt := 4530400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11829, source := 4530100, kind := .part, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 11832, source := 4530100, kind := .article, named := 4530300, state := .inForce, anchorAt := 4530300, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11832, source := 4530100, kind := .bareArticle, named := 4530400, state := .inForce, anchorAt := 4530400, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11841, source := 4530200, kind := .part, named := 0, state := .none, anchorAt := 4530100, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 11841, source := 4530200, kind := .article, named := 4500000, state := .inForce, anchorAt := 4500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11856, source := 4530200, kind := .part, named := 0, state := .none, anchorAt := 4530400, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 11865, source := 4530300, kind := .article, named := 4500000, state := .inForce, anchorAt := 4500000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11898, source := 4530300, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11907, source := 4530400, kind := .part, named := 0, state := .none, anchorAt := 4530200, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 11916, source := 4530400, kind := .part, named := 0, state := .none, anchorAt := 4530300, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 11916, source := 4530400, kind := .other, named := 0, state := .none, anchorAt := 4530300, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 11919, source := 4530400, kind := .part, named := 0, state := .none, anchorAt := 4530200, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11922, source := 4530400, kind := .article, named := 1480000, state := .inForce, anchorAt := 1480000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11928, source := 4530400, kind := .article, named := 4350000, state := .inForce, anchorAt := 4350000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11931, source := 4530400, kind := .part, named := 0, state := .none, anchorAt := 4530200, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11934, source := 4530400, kind := .part, named := 0, state := .none, anchorAt := 4530200, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11970, source := 4540000, kind := .part, named := 0, state := .none, anchorAt := 4540000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 11970, source := 4540000, kind := .other, named := 0, state := .none, anchorAt := 4540000, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 11976, source := 4540000, kind := .part, named := 0, state := .none, anchorAt := 1860000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 11976, source := 4540000, kind := .point, named := 0, state := .none, anchorAt := 1860000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 12042, source := 4550000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12051, source := 4550000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 12051, source := 4550000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12083, source := 4570000, kind := .article, named := 4580000, state := .inForce, anchorAt := 4580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12083, source := 4570000, kind := .article, named := 4590000, state := .inForce, anchorAt := 4590000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12110, source := 4570000, kind := .article, named := 4760000, state := .inForce, anchorAt := 4760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12110, source := 4570000, kind := .bareArticle, named := 4840000, state := .inForce, anchorAt := 4840000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12305, source := 4660000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 12341, source := 4670000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12407, source := 4720000, kind := .article, named := 4640000, state := .inForce, anchorAt := 4640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12443, source := 4730000, kind := .article, named := 4680000, state := .inForce, anchorAt := 4680000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12524, source := 4760000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12536, source := 4760000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12557, source := 4770000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12632, source := 4790000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12647, source := 4790000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12656, source := 4800000, kind := .article, named := 4740000, state := .inForce, anchorAt := 4740000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12665, source := 4800000, kind := .part, named := 0, state := .none, anchorAt := 4780000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 12677, source := 4800000, kind := .article, named := 2720000, state := .inForce, anchorAt := 2720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12686, source := 4810000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12704, source := 4820000, kind := .article, named := 4540000, state := .inForce, anchorAt := 4540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12704, source := 4820000, kind := .bareArticle, named := 4550000, state := .inForce, anchorAt := 4550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12767, source := 4840000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12776, source := 4840000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 12776, source := 4840000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12794, source := 4850000, kind := .article, named := 4860000, state := .inForce, anchorAt := 4860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12797, source := 4850000, kind := .part, named := 0, state := .none, anchorAt := 2510000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 12806, source := 4850000, kind := .article, named := 4540000, state := .inForce, anchorAt := 4540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12806, source := 4850000, kind := .bareArticle, named := 4550000, state := .inForce, anchorAt := 4550000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12935, source := 4910000, kind := .article, named := 430000, state := .inForce, anchorAt := 430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12950, source := 4920000, kind := .article, named := 4910000, state := .inForce, anchorAt := 4910000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12950, source := 4920000, kind := .part, named := 0, state := .none, anchorAt := 140000, anchorBody := true, partNamed := 6, partAt := 6, counted := false },
  { line := 12950, source := 4920000, kind := .article, named := 1850000, state := .inForce, anchorAt := 1850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12968, source := 4920000, kind := .part, named := 0, state := .none, anchorAt := 4910000, anchorBody := true, partNamed := 5, partAt := 5, counted := false },
  { line := 13139, source := 5010000, kind := .article, named := 1290000, state := .inForce, anchorAt := 1290000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13172, source := 0, kind := .article, named := 1720000, state := .inForce, anchorAt := 1720000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 13172, source := 0, kind := .part, named := 0, state := .none, anchorAt := 4310000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 13172, source := 0, kind := .other, named := 0, state := .none, anchorAt := 4310000, anchorBody := true, partNamed := 0, partAt := 7, counted := false },
  { line := 13172, source := 0, kind := .article, named := 4310000, state := .inForce, anchorAt := 4310000, anchorBody := true, partNamed := 0, partAt := 8, counted := false },
  { line := 13172, source := 0, kind := .article, named := 4700000, state := .inForce, anchorAt := 4700000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 13172, source := 0, kind := .article, named := 4790000, state := .inForce, anchorAt := 4790000, anchorBody := true, partNamed := 10, partAt := 10, counted := false },
  { line := 13172, source := 0, kind := .article, named := 4800000, state := .inForce, anchorAt := 4800000, anchorBody := true, partNamed := 9, partAt := 9, counted := false },
  { line := 13172, source := 0, kind := .article, named := 4870000, state := .inForce, anchorAt := 4870000, anchorBody := true, partNamed := 7, partAt := 7, counted := false },
  { line := 13175, source := 0, kind := .part, named := 0, state := .none, anchorAt := 2650000, anchorBody := true, partNamed := 10, partAt := 10, counted := false },
  { line := 13175, source := 0, kind := .article, named := 2650000, state := .inForce, anchorAt := 2650000, anchorBody := true, partNamed := 0, partAt := 11, counted := false },
  { line := 13175, source := 0, kind := .part, named := 0, state := .none, anchorAt := 4790000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 13175, source := 0, kind := .article, named := 4790000, state := .inForce, anchorAt := 4790000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 13286, source := 0, kind := .part, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 13286, source := 0, kind := .point, named := 0, state := .none, anchorAt := 3530000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
]

/-- Every «частиною … цієї статті», «пунктом … частини … цієї статті», «пунктом … цієї
частини», and the same about another article («… статті N цього Кодексу», `other`), where
the article spoken of numbers its parts: does the part, or the point, exist. -/
def selfReferences : List SelfRef := [
  { line := 359, article := 50000, part := 3, point := false, other := false, found := true },
  { line := 371, article := 50000, part := 5, point := false, other := false, found := true },
  { line := 461, article := 80000, part := 3, point := false, other := false, found := true },
  { line := 461, article := 80000, part := 4, point := false, other := false, found := true },
  { line := 866, article := 230000, part := 2, point := false, other := false, found := true },
  { line := 866, article := 230000, part := 4, point := false, other := false, found := true },
  { line := 1055, article := 310000, part := 1, point := false, other := false, found := true },
  { line := 1055, article := 310000, part := 1, point := true, other := false, found := true },
  { line := 1058, article := 310000, part := 1, point := false, other := false, found := true },
  { line := 1058, article := 310000, part := 1, point := true, other := false, found := true },
  { line := 1082, article := 330000, part := 2, point := false, other := true, found := true },
  { line := 1109, article := 330000, part := 1, point := false, other := false, found := true },
  { line := 1130, article := 330000, part := 1, point := false, other := false, found := true },
  { line := 1202, article := 340000, part := 3, point := false, other := true, found := true },
  { line := 1202, article := 340000, part := 3, point := false, other := true, found := true },
  { line := 1202, article := 340000, part := 3, point := true, other := true, found := true },
  { line := 1202, article := 340000, part := 3, point := true, other := true, found := true },
  { line := 1202, article := 340000, part := 3, point := true, other := true, found := true },
  { line := 1208, article := 340000, part := 2, point := false, other := true, found := true },
  { line := 1310, article := 390000, part := 1, point := false, other := true, found := true },
  { line := 1310, article := 390000, part := 1, point := true, other := true, found := true },
  { line := 1310, article := 390000, part := 1, point := true, other := true, found := true },
  { line := 1325, article := 400000, part := 1, point := false, other := true, found := true },
  { line := 1334, article := 400000, part := 3, point := false, other := false, found := true },
  { line := 1337, article := 400000, part := 3, point := false, other := false, found := true },
  { line := 1337, article := 400000, part := 4, point := false, other := false, found := true },
  { line := 1475, article := 430000, part := 6, point := false, other := true, found := true },
  { line := 1616, article := 490000, part := 3, point := false, other := false, found := true },
  { line := 1622, article := 490000, part := 3, point := false, other := false, found := true },
  { line := 1622, article := 490000, part := 4, point := false, other := false, found := true },
  { line := 1678, article := 510000, part := 1, point := false, other := false, found := true },
  { line := 1678, article := 510000, part := 2, point := false, other := false, found := true },
  { line := 1951, article := 630000, part := 2, point := false, other := true, found := true },
  { line := 2062, article := 680000, part := 1, point := false, other := false, found := true },
  { line := 2296, article := 810000, part := 2, point := false, other := true, found := true },
  { line := 2395, article := 840000, part := 2, point := false, other := true, found := true },
  { line := 2395, article := 840000, part := 3, point := false, other := true, found := true },
  { line := 2476, article := 840100, part := 1, point := true, other := false, found := true },
  { line := 2479, article := 840100, part := 1, point := false, other := false, found := true },
  { line := 2491, article := 840100, part := 1, point := false, other := false, found := true },
  { line := 2491, article := 840100, part := 2, point := false, other := false, found := true },
  { line := 2970, article := 1120000, part := 2, point := false, other := true, found := true },
  { line := 3039, article := 1160000, part := 5, point := false, other := false, found := true },
  { line := 3093, article := 1170000, part := 6, point := false, other := true, found := true },
  { line := 3381, article := 1290000, part := 1, point := false, other := false, found := true },
  { line := 3381, article := 1290000, part := 1, point := true, other := false, found := true },
  { line := 3381, article := 1290000, part := 1, point := true, other := false, found := true },
  { line := 3381, article := 1290000, part := 1, point := true, other := false, found := true },
  { line := 3441, article := 1310000, part := 1, point := false, other := false, found := true },
  { line := 3525, article := 1350000, part := 3, point := false, other := true, found := true },
  { line := 3543, article := 1360000, part := 1, point := false, other := false, found := true },
  { line := 3588, article := 1370000, part := 4, point := false, other := false, found := true },
  { line := 3750, article := 1420000, part := 3, point := false, other := false, found := true },
  { line := 3750, article := 1420000, part := 5, point := false, other := false, found := true },
  { line := 3750, article := 1420000, part := 9, point := false, other := true, found := true },
  { line := 3795, article := 1450000, part := 1, point := false, other := false, found := true },
  { line := 3864, article := 1480000, part := 9, point := false, other := true, found := true },
  { line := 4173, article := 1530000, part := 5, point := false, other := false, found := true },
  { line := 4212, article := 1530000, part := 6, point := false, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := false, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := false, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := true, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := true, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := true, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := true, other := true, found := true },
  { line := 4275, article := 1550000, part := 1, point := true, other := true, found := true },
  { line := 4278, article := 1550000, part := 1, point := false, other := false, found := true },
  { line := 4293, article := 1550000, part := 13, point := false, other := true, found := true },
  { line := 4293, article := 1550000, part := 14, point := false, other := true, found := true },
  { line := 4317, article := 1560000, part := 4, point := false, other := false, found := true },
  { line := 4353, article := 1580000, part := 4, point := false, other := true, found := true },
  { line := 4380, article := 1580000, part := 4, point := false, other := true, found := true },
  { line := 4386, article := 1580000, part := 3, point := false, other := true, found := true },
  { line := 4401, article := 1590000, part := 1, point := false, other := true, found := true },
  { line := 4404, article := 1590000, part := 1, point := false, other := false, found := true },
  { line := 4455, article := 1610000, part := 1, point := false, other := false, found := true },
  { line := 4551, article := 1650000, part := 6, point := false, other := true, found := true },
  { line := 4560, article := 1650000, part := 1, point := false, other := true, found := true },
  { line := 4569, article := 1650000, part := 1, point := false, other := false, found := true },
  { line := 4569, article := 1650000, part := 1, point := true, other := false, found := true },
  { line := 4569, article := 1650000, part := 1, point := true, other := false, found := true },
  { line := 4611, article := 1660000, part := 1, point := false, other := true, found := true },
  { line := 4611, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4611, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4611, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4611, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4611, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4617, article := 1660000, part := 1, point := false, other := true, found := true },
  { line := 4617, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4617, article := 1660000, part := 1, point := true, other := true, found := true },
  { line := 4623, article := 1670000, part := 5, point := false, other := true, found := true },
  { line := 4623, article := 1670000, part := 6, point := false, other := true, found := true },
  { line := 4671, article := 1680000, part := 1, point := false, other := false, found := true },
  { line := 4671, article := 1680000, part := 1, point := true, other := false, found := true },
  { line := 4671, article := 1680000, part := 1, point := true, other := false, found := true },
  { line := 4692, article := 1690000, part := 6, point := false, other := true, found := true },
  { line := 4701, article := 1700000, part := 1, point := false, other := true, found := true },
  { line := 4701, article := 1700000, part := 1, point := true, other := true, found := true },
  { line := 4701, article := 1700000, part := 1, point := true, other := true, found := true },
  { line := 4740, article := 1700000, part := 1, point := false, other := false, found := true },
  { line := 4746, article := 1700000, part := 1, point := false, other := true, found := true },
  { line := 4746, article := 1700000, part := 1, point := true, other := true, found := true },
  { line := 4749, article := 1700000, part := 1, point := false, other := true, found := true },
  { line := 4749, article := 1700000, part := 1, point := true, other := true, found := true },
  { line := 4749, article := 1700000, part := 1, point := true, other := true, found := true },
  { line := 4758, article := 1710000, part := 1, point := false, other := true, found := true },
  { line := 4761, article := 1710000, part := 6, point := false, other := true, found := true },
  { line := 4773, article := 1720000, part := 1, point := false, other := true, found := true },
  { line := 4773, article := 1720000, part := 1, point := true, other := true, found := true },
  { line := 4773, article := 1720000, part := 1, point := true, other := true, found := true },
  { line := 5028, article := 1780000, part := 6, point := false, other := true, found := true },
  { line := 5043, article := 1790000, part := 3, point := false, other := true, found := true },
  { line := 5043, article := 1790000, part := 5, point := false, other := true, found := true },
  { line := 5058, article := 1800000, part := 3, point := false, other := true, found := true },
  { line := 5058, article := 1800000, part := 5, point := false, other := true, found := true },
  { line := 5073, article := 1810000, part := 3, point := false, other := true, found := true },
  { line := 5073, article := 1810000, part := 6, point := false, other := true, found := true },
  { line := 5073, article := 1810000, part := 9, point := false, other := true, found := true },
  { line := 5142, article := 1830000, part := 1, point := false, other := false, found := true },
  { line := 5142, article := 1830000, part := 2, point := false, other := false, found := true },
  { line := 5145, article := 1830000, part := 6, point := false, other := true, found := true },
  { line := 5169, article := 1850000, part := 6, point := false, other := true, found := true },
  { line := 5184, article := 1850000, part := 1, point := false, other := false, found := true },
  { line := 5238, article := 1850000, part := 4, point := false, other := false, found := true },
  { line := 5238, article := 1850000, part := 4, point := true, other := false, found := true },
  { line := 5277, article := 1860000, part := 1, point := false, other := false, found := true },
  { line := 5277, article := 1860000, part := 1, point := true, other := false, found := true },
  { line := 5286, article := 1870000, part := 8, point := false, other := false, found := true },
  { line := 5331, article := 1870000, part := 5, point := false, other := true, found := true },
  { line := 5367, article := 1880000, part := 1, point := false, other := false, found := true },
  { line := 5466, article := 1910000, part := 6, point := false, other := true, found := true },
  { line := 5502, article := 1940000, part := 1, point := false, other := false, found := true },
  { line := 5505, article := 1940000, part := 1, point := false, other := true, found := true },
  { line := 5505, article := 1940000, part := 2, point := false, other := true, found := true },
  { line := 5601, article := 1980000, part := 2, point := false, other := true, found := true },
  { line := 5607, article := 1980000, part := 2, point := false, other := true, found := true },
  { line := 5760, article := 2040000, part := 1, point := false, other := false, found := true },
  { line := 5760, article := 2040000, part := 1, point := true, other := false, found := true },
  { line := 5763, article := 2040000, part := 1, point := false, other := false, found := true },
  { line := 5763, article := 2040000, part := 1, point := true, other := false, found := true },
  { line := 5763, article := 2040000, part := 1, point := true, other := false, found := true },
  { line := 5853, article := 2100000, part := 1, point := false, other := true, found := true },
  { line := 5853, article := 2100000, part := 1, point := true, other := true, found := true },
  { line := 5853, article := 2100000, part := 1, point := true, other := true, found := true },
  { line := 5916, article := 2120000, part := 3, point := false, other := false, found := true },
  { line := 5972, article := 2160000, part := 1, point := false, other := false, found := true },
  { line := 6091, article := 2230000, part := 3, point := false, other := false, found := true },
  { line := 6091, article := 2230000, part := 5, point := false, other := false, found := true },
  { line := 6219, article := 2300000, part := 5, point := false, other := true, found := true },
  { line := 6219, article := 2300000, part := 5, point := true, other := true, found := true },
  { line := 6258, article := 2320000, part := 1, point := false, other := false, found := true },
  { line := 6339, article := 2400000, part := 2, point := false, other := true, found := true },
  { line := 6432, article := 2440000, part := 2, point := false, other := false, found := true },
  { line := 6465, article := 2460000, part := 1, point := false, other := false, found := true },
  { line := 6471, article := 2460000, part := 2, point := false, other := false, found := true },
  { line := 6708, article := 2520000, part := 1, point := false, other := false, found := true },
  { line := 6708, article := 2520000, part := 1, point := true, other := false, found := true },
  { line := 6708, article := 2520000, part := 1, point := true, other := false, found := true },
  { line := 6720, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6720, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6720, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6723, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6723, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6726, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6726, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6729, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6729, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6735, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6735, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6738, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6738, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6741, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6741, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6741, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6744, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6744, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6750, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6750, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6753, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6753, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6756, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6756, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6762, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6762, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6765, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6765, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6768, article := 2530000, part := 1, point := false, other := true, found := true },
  { line := 6768, article := 2530000, part := 1, point := true, other := true, found := true },
  { line := 6804, article := 2550000, part := 1, point := false, other := true, found := true },
  { line := 6804, article := 2550000, part := 1, point := true, other := true, found := true },
  { line := 6804, article := 2550000, part := 1, point := true, other := true, found := true },
  { line := 6822, article := 2560000, part := 1, point := false, other := true, found := true },
  { line := 6822, article := 2560000, part := 1, point := true, other := true, found := true },
  { line := 6825, article := 2560000, part := 1, point := false, other := true, found := true },
  { line := 6825, article := 2560000, part := 1, point := true, other := true, found := true },
  { line := 7113, article := 2640000, part := 5, point := false, other := true, found := true },
  { line := 7113, article := 2640000, part := 6, point := false, other := true, found := true },
  { line := 7230, article := 2650000, part := 5, point := false, other := true, found := true },
  { line := 7230, article := 2650000, part := 6, point := false, other := true, found := true },
  { line := 7488, article := 2730000, part := 2, point := false, other := true, found := true },
  { line := 7515, article := 2740000, part := 4, point := false, other := false, found := true },
  { line := 7569, article := 2740000, part := 4, point := true, other := false, found := true },
  { line := 7569, article := 2740000, part := 4, point := true, other := false, found := true },
  { line := 7599, article := 2770000, part := 2, point := false, other := true, found := true },
  { line := 7626, article := 2770000, part := 2, point := false, other := false, found := true },
  { line := 7626, article := 2770000, part := 6, point := false, other := false, found := true },
  { line := 7797, article := 2850000, part := 6, point := false, other := true, found := true },
  { line := 7884, article := 2900000, part := 2, point := false, other := false, found := true },
  { line := 7887, article := 2900000, part := 2, point := false, other := false, found := true },
  { line := 7893, article := 2900000, part := 2, point := false, other := false, found := true },
  { line := 8019, article := 2930000, part := 2, point := false, other := false, found := true },
  { line := 8019, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8019, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8019, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8019, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8025, article := 2930000, part := 2, point := false, other := false, found := true },
  { line := 8025, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8025, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8025, article := 2930000, part := 2, point := true, other := false, found := true },
  { line := 8157, article := 3000000, part := 6, point := false, other := false, found := true },
  { line := 8241, article := 3010000, part := 1, point := false, other := false, found := true },
  { line := 8346, article := 3110000, part := 2, point := false, other := false, found := true },
  { line := 8349, article := 3110000, part := 2, point := false, other := false, found := true },
  { line := 8355, article := 3110000, part := 1, point := false, other := false, found := true },
  { line := 8355, article := 3110000, part := 2, point := false, other := false, found := true },
  { line := 8355, article := 3110000, part := 2, point := true, other := false, found := true },
  { line := 8424, article := 3140000, part := 5, point := false, other := true, found := true },
  { line := 8604, article := 3230000, part := 1, point := false, other := true, found := true },
  { line := 8604, article := 3230000, part := 1, point := true, other := true, found := true },
  { line := 8604, article := 3230000, part := 1, point := true, other := true, found := true },
  { line := 8628, article := 3250000, part := 2, point := false, other := true, found := true },
  { line := 8634, article := 3260000, part := 1, point := false, other := true, found := true },
  { line := 8646, article := 3270000, part := 2, point := false, other := true, found := true },
  { line := 8823, article := 3460000, part := 1, point := false, other := false, found := true },
  { line := 8964, article := 3500400, part := 1, point := false, other := true, found := true },
  { line := 8964, article := 3500400, part := 1, point := true, other := true, found := true },
  { line := 8964, article := 3500400, part := 1, point := true, other := true, found := true },
  { line := 8970, article := 3500400, part := 1, point := false, other := false, found := true },
  { line := 8970, article := 3500400, part := 1, point := true, other := false, found := true },
  { line := 9006, article := 3500700, part := 2, point := false, other := true, found := true },
  { line := 9108, article := 3510000, part := 3, point := false, other := true, found := true },
  { line := 9312, article := 3540000, part := 2, point := false, other := true, found := true },
  { line := 9393, article := 3570000, part := 6, point := false, other := true, found := true },
  { line := 9513, article := 3600000, part := 9, point := false, other := true, found := true },
  { line := 9582, article := 3640000, part := 5, point := false, other := true, found := true },
  { line := 9621, article := 3650000, part := 1, point := false, other := false, found := true },
  { line := 9621, article := 3650000, part := 1, point := true, other := false, found := true },
  { line := 9621, article := 3650000, part := 1, point := true, other := false, found := true },
  { line := 9699, article := 3690000, part := 1, point := false, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9699, article := 3690000, part := 1, point := true, other := true, found := true },
  { line := 9702, article := 3690000, part := 1, point := false, other := false, found := true },
  { line := 9702, article := 3690000, part := 2, point := false, other := false, found := true },
  { line := 9717, article := 3700000, part := 1, point := false, other := false, found := true },
  { line := 9720, article := 3700000, part := 1, point := false, other := false, found := true },
  { line := 9777, article := 3740000, part := 1, point := false, other := false, found := true },
  { line := 9777, article := 3740000, part := 1, point := true, other := false, found := true },
  { line := 9777, article := 3740000, part := 1, point := true, other := false, found := true },
  { line := 9849, article := 3770000, part := 1, point := false, other := false, found := true },
  { line := 9852, article := 3770000, part := 1, point := false, other := true, found := true },
  { line := 9852, article := 3770000, part := 1, point := true, other := true, found := true },
  { line := 10035, article := 3890000, part := 3, point := false, other := false, found := true },
  { line := 10038, article := 3890000, part := 1, point := false, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10038, article := 3890000, part := 1, point := true, other := true, found := true },
  { line := 10050, article := 3890000, part := 1, point := false, other := false, found := true },
  { line := 10050, article := 3890000, part := 1, point := true, other := false, found := true },
  { line := 10062, article := 3890000, part := 1, point := false, other := true, found := true },
  { line := 10062, article := 3890000, part := 3, point := false, other := true, found := true },
  { line := 10065, article := 3890000, part := 1, point := false, other := false, found := true },
  { line := 10065, article := 3890000, part := 1, point := true, other := false, found := true },
  { line := 10065, article := 3890000, part := 1, point := true, other := false, found := true },
  { line := 10119, article := 3900000, part := 3, point := false, other := true, found := true },
  { line := 10155, article := 3920000, part := 2, point := false, other := true, found := true },
  { line := 10155, article := 3920000, part := 2, point := true, other := true, found := true },
  { line := 10158, article := 3920000, part := 2, point := false, other := true, found := true },
  { line := 10158, article := 3920000, part := 2, point := true, other := true, found := true },
  { line := 10161, article := 3920000, part := 1, point := false, other := true, found := true },
  { line := 10161, article := 3920000, part := 1, point := true, other := true, found := true },
  { line := 10161, article := 3920000, part := 1, point := true, other := true, found := true },
  { line := 10209, article := 3930000, part := 6, point := false, other := true, found := true },
  { line := 10218, article := 3930000, part := 2, point := false, other := true, found := true },
  { line := 10218, article := 3930000, part := 2, point := true, other := true, found := true },
  { line := 10278, article := 3940000, part := 2, point := false, other := true, found := true },
  { line := 10278, article := 3940000, part := 2, point := true, other := true, found := true },
  { line := 10302, article := 3940000, part := 4, point := false, other := false, found := true },
  { line := 10368, article := 3950000, part := 9, point := false, other := true, found := true },
  { line := 10395, article := 3960000, part := 2, point := false, other := true, found := true },
  { line := 10395, article := 3960000, part := 2, point := true, other := true, found := true },
  { line := 10437, article := 3980000, part := 5, point := false, other := true, found := true },
  { line := 10461, article := 4000000, part := 2, point := false, other := true, found := true },
  { line := 10488, article := 4010000, part := 3, point := false, other := false, found := true },
  { line := 10488, article := 4010000, part := 4, point := false, other := false, found := true },
  { line := 10572, article := 4040000, part := 1, point := false, other := true, found := true },
  { line := 10572, article := 4040000, part := 4, point := false, other := true, found := true },
  { line := 10572, article := 4040000, part := 5, point := false, other := true, found := true },
  { line := 10572, article := 4040000, part := 6, point := false, other := true, found := true },
  { line := 10599, article := 4050000, part := 1, point := false, other := false, found := true },
  { line := 10602, article := 4050000, part := 1, point := false, other := false, found := true },
  { line := 10608, article := 4060000, part := 1, point := false, other := true, found := true },
  { line := 10608, article := 4060000, part := 1, point := true, other := true, found := true },
  { line := 10608, article := 4060000, part := 1, point := true, other := true, found := true },
  { line := 10623, article := 4070000, part := 1, point := false, other := true, found := true },
  { line := 10623, article := 4070000, part := 1, point := false, other := true, found := true },
  { line := 10623, article := 4070000, part := 1, point := true, other := true, found := true },
  { line := 10623, article := 4070000, part := 1, point := true, other := true, found := true },
  { line := 10623, article := 4070000, part := 1, point := true, other := true, found := true },
  { line := 10662, article := 4090000, part := 1, point := false, other := false, found := true },
  { line := 10662, article := 4090000, part := 1, point := true, other := false, found := true },
  { line := 10662, article := 4090000, part := 1, point := true, other := false, found := true },
  { line := 10719, article := 4110000, part := 2, point := false, other := true, found := true },
  { line := 10719, article := 4110000, part := 2, point := true, other := true, found := true },
  { line := 10719, article := 4110000, part := 2, point := true, other := true, found := true },
  { line := 10719, article := 4110000, part := 2, point := true, other := true, found := true },
  { line := 10779, article := 4140000, part := 1, point := false, other := false, found := true },
  { line := 10782, article := 4140000, part := 1, point := false, other := true, found := true },
  { line := 10782, article := 4140000, part := 1, point := true, other := true, found := true },
  { line := 10986, article := 4240000, part := 2, point := false, other := true, found := true },
  { line := 10986, article := 4240000, part := 2, point := true, other := true, found := true },
  { line := 10989, article := 4240000, part := 2, point := false, other := true, found := true },
  { line := 10989, article := 4240000, part := 2, point := true, other := true, found := true },
  { line := 10992, article := 4240000, part := 2, point := false, other := true, found := true },
  { line := 10992, article := 4240000, part := 2, point := true, other := true, found := true },
  { line := 10995, article := 4240000, part := 3, point := false, other := true, found := true },
  { line := 10995, article := 4240000, part := 3, point := true, other := true, found := true },
  { line := 10998, article := 4240000, part := 3, point := false, other := true, found := true },
  { line := 10998, article := 4240000, part := 3, point := true, other := true, found := true },
  { line := 11001, article := 4240000, part := 3, point := false, other := true, found := true },
  { line := 11001, article := 4240000, part := 3, point := true, other := true, found := true },
  { line := 11004, article := 4240000, part := 1, point := false, other := false, found := true },
  { line := 11007, article := 4240000, part := 2, point := false, other := true, found := true },
  { line := 11007, article := 4240000, part := 2, point := true, other := true, found := true },
  { line := 11010, article := 4240000, part := 3, point := false, other := true, found := true },
  { line := 11022, article := 4250000, part := 3, point := false, other := true, found := true },
  { line := 11022, article := 4250000, part := 3, point := true, other := true, found := true },
  { line := 11022, article := 4250000, part := 3, point := true, other := true, found := true },
  { line := 11025, article := 4250000, part := 1, point := false, other := false, found := true },
  { line := 11028, article := 4250000, part := 3, point := false, other := true, found := true },
  { line := 11028, article := 4250000, part := 3, point := true, other := true, found := true },
  { line := 11079, article := 4260000, part := 3, point := false, other := true, found := true },
  { line := 11079, article := 4260000, part := 3, point := true, other := true, found := true },
  { line := 11100, article := 4270000, part := 6, point := false, other := true, found := true },
  { line := 11148, article := 4290000, part := 3, point := false, other := true, found := true },
  { line := 11148, article := 4290000, part := 3, point := true, other := true, found := true },
  { line := 11148, article := 4290000, part := 3, point := true, other := true, found := true },
  { line := 11160, article := 4290000, part := 3, point := false, other := true, found := true },
  { line := 11160, article := 4290000, part := 3, point := true, other := true, found := true },
  { line := 11223, article := 4300000, part := 1, point := false, other := false, found := true },
  { line := 11223, article := 4300000, part := 1, point := true, other := false, found := true },
  { line := 11223, article := 4300000, part := 1, point := true, other := false, found := true },
  { line := 11247, article := 4310000, part := 3, point := false, other := false, found := true },
  { line := 11259, article := 4310000, part := 4, point := false, other := false, found := true },
  { line := 11421, article := 4390000, part := 1, point := false, other := false, found := true },
  { line := 11604, article := 4440000, part := 1, point := false, other := false, found := true },
  { line := 11604, article := 4440000, part := 3, point := false, other := false, found := true },
  { line := 11811, article := 4530100, part := 1, point := false, other := false, found := true },
  { line := 11841, article := 4530200, part := 5, point := false, other := true, found := true },
  { line := 11856, article := 4530200, part := 1, point := false, other := true, found := true },
  { line := 11907, article := 4530400, part := 5, point := false, other := true, found := true },
  { line := 11919, article := 4530400, part := 3, point := false, other := true, found := true },
  { line := 11931, article := 4530400, part := 3, point := false, other := true, found := true },
  { line := 11934, article := 4530400, part := 3, point := false, other := true, found := true },
  { line := 11970, article := 4540000, part := 5, point := false, other := false, found := true },
  { line := 11970, article := 4540000, part := 6, point := false, other := false, found := true },
  { line := 11976, article := 4540000, part := 1, point := false, other := true, found := true },
  { line := 11976, article := 4540000, part := 1, point := true, other := true, found := true },
  { line := 11976, article := 4540000, part := 1, point := true, other := true, found := true },
  { line := 11976, article := 4540000, part := 1, point := true, other := true, found := true },
  { line := 12048, article := 4550000, part := 4, point := true, other := false, found := true },
  { line := 12048, article := 4550000, part := 4, point := true, other := false, found := true },
  { line := 12051, article := 4550000, part := 6, point := false, other := true, found := true },
  { line := 12057, article := 4550000, part := 4, point := false, other := false, found := true },
  { line := 12057, article := 4550000, part := 4, point := true, other := false, found := true },
  { line := 12057, article := 4550000, part := 4, point := true, other := false, found := true },
  { line := 12083, article := 4570000, part := 2, point := false, other := true, found := true },
  { line := 12305, article := 4660000, part := 6, point := false, other := true, found := true },
  { line := 12311, article := 4660000, part := 3, point := false, other := false, found := true },
  { line := 12311, article := 4660000, part := 3, point := true, other := false, found := true },
  { line := 12311, article := 4660000, part := 3, point := true, other := false, found := true },
  { line := 12476, article := 4750000, part := 3, point := false, other := false, found := true },
  { line := 12533, article := 4760000, part := 4, point := true, other := false, found := true },
  { line := 12533, article := 4760000, part := 4, point := true, other := false, found := true },
  { line := 12533, article := 4760000, part := 4, point := true, other := false, found := true },
  { line := 12539, article := 4760000, part := 4, point := false, other := false, found := true },
  { line := 12539, article := 4760000, part := 4, point := true, other := false, found := true },
  { line := 12539, article := 4760000, part := 4, point := true, other := false, found := true },
  { line := 12665, article := 4800000, part := 1, point := false, other := true, found := true },
  { line := 12665, article := 4800000, part := 1, point := true, other := true, found := true },
  { line := 12719, article := 4830000, part := 2, point := false, other := false, found := true },
  { line := 12776, article := 4840000, part := 6, point := false, other := true, found := true },
  { line := 12782, article := 4840000, part := 3, point := false, other := false, found := true },
  { line := 12782, article := 4840000, part := 3, point := true, other := false, found := true },
  { line := 12782, article := 4840000, part := 3, point := true, other := false, found := true },
  { line := 12797, article := 4850000, part := 1, point := false, other := true, found := true },
  { line := 12797, article := 4850000, part := 1, point := true, other := true, found := true },
  { line := 12941, article := 4910000, part := 5, point := false, other := false, found := true },
  { line := 12950, article := 4920000, part := 6, point := false, other := true, found := true },
  { line := 12959, article := 4920000, part := 1, point := false, other := false, found := true },
  { line := 12959, article := 4920000, part := 2, point := false, other := false, found := true },
  { line := 12968, article := 4920000, part := 5, point := false, other := true, found := true },
  { line := 12971, article := 4920000, part := 4, point := false, other := false, found := true },
  { line := 12971, article := 4920000, part := 4, point := true, other := false, found := true },
  { line := 13022, article := 4940000, part := 3, point := false, other := false, found := true },
  { line := 13067, article := 4990000, part := 2, point := false, other := false, found := true },
  { line := 13067, article := 4990000, part := 4, point := false, other := false, found := true },
  { line := 13139, article := 5010000, part := 5, point := false, other := false, found := true },
  { line := 13139, article := 5010000, part := 6, point := false, other := false, found := true },
]

/-- Lines where a part has a second point with a number it already has. -/
def duplicatePoints : List Nat := []

/-- Line 4386: третьої / 152. -/
def claimTermPartNamed : List Nat := [3, 152]
/-- Line 4161: 3. -/
def arbitrationCourtPart : List Nat := [3]
/-- Line 4164: 4 / десяти. -/
def claimTermPart : List Nat := [4, 10]
/-- Line 3750: дев'ятої / 141. -/
def costsPartNamed : List Nat := [9, 141]
/-- Line 3702: 8. -/
def costsEvidencePart : List Nat := [8]
/-- Line 3711: 9. -/
def abusePart : List Nat := [9]
/-- Line 4545: 1. -/
def refusalPoint1 : List Nat := [1]
/-- Line 4548: 2. -/
def refusalPoint2 : List Nat := [2]
/-- Line 4551: 2 1. -/
def refusalPoint201 : List Nat := [201]
/-- Line 4557: 3. -/
def refusalPoint3 : List Nat := [3]
/-- Line 4560: 4. -/
def refusalPoint4 : List Nat := [4]
/-- Line 4563: 5. -/
def refusalPoint5 : List Nat := [5]
/-- Line 4566: 6. -/
def refusalPoint6 : List Nat := [6]
/-- Line 4569: 7. -/
def refusalPoint7 : List Nat := [7]
/-- Line 4572: 8. -/
def refusalPoint8 : List Nat := [8]
/-- Line 4575: 9. -/
def refusalPoint9 : List Nat := [9]
/-- Line 4611: 1 / 2 / 2 1 / 8 / 9. -/
def mayApplyAgain : List Nat := [1, 2, 201, 8, 9]
/-- Line 4617: 3 / 6. -/
def mayNotApplyAgain : List Nat := [3, 4, 5, 6]
/-- Line 4605: 9. -/
def refusalOutsidePartOne : List Nat := [9]
/-- Line 4602: 8 / десяти. -/
def transferPart : List Nat := [8, 10]
/-- Line 8025: 1 / 9 / 10. -/
def advocateAlways : List Nat := [1, 9, 10]
/-- Line 8001: 9. -/
def psychiatricPoint : List Nat := [9]
/-- Line 8760: адвоката чи законного представника. -/
def advocateOrRepresentative : List Nat := [341]
/-- Line 5286: восьмою. -/
def residenceInfoPartNamed : List Nat := [8]
/-- Line 5334: 6. -/
def registryRequestPart : List Nat := [6]
/-- Line 5340: 8. -/
def demographicRegisterPart : List Nat := [8]
/-- Line 4623: п'ятою / шостою. -/
def orderResidenceInfoPartsNamed : List Nat := [5, 6]
/-- Line 5916: другим / третьої. -/
def videoActsParagraphNamed : List Nat := [2, 3]
/-- Line 5907: 7. -/
def videoActsPart : List Nat := [7]
/-- Line 5853: 1 / 3 / 4 1. -/
def lrSuspensionAtMerits : List Nat := [1, 2, 3, 401]
/-- Line 6648: 4. -/
def lrReconciliationGround : List Nat := [4]
/-- Line 6360: може зупинити розгляд справи. -/
def lrReconciliationAtMerits : List Nat := [240]
/-- Line 6076: повторної неявки в судове засідання учасника справи / крім відповідача. -/
def lrAbsentHeardWithout : List Nat := [3]
/-- Line 6088: суд залишає позовну заяву без розгляду. -/
def lrAbsentClaimLeft : List Nat := [5]
/-- Line 4623: п'яти. -/
def lrOrderReviewDays : List Nat := [5]
/-- Line 4578: десяти. -/
def lrOrderRefusalDays : List Nat := [10]
/-- Line 6085: постановляє заочне рішення. -/
def lrDefaultMust : List Nat := [223]
/-- Line 7692: може ухвалити заочне рішення. -/
def lrDefaultMay : List Nat := [280]
/-- Line 5379: до початку підготовчого засідання. -/
def lrJoinderUntil : List Nat := [188]
/-- Line 5544: об'єднання справ. -/
def lrJoinderInHearing : List Nat := [197]
/-- Line 5025: суд вирішує справу. -/
def lrNoResponseDecides : List Nat := [178]
/-- Line 5463: суд має право вирішити спір. -/
def lrNoResponseMay : List Nat := [191]
/-- Line 2623: десяти / іншому учаснику справи. -/
def lrQuestionsTo : List Nat := [1]
/-- Line 2626: позивачем. -/
def lrAnswerOnlyTo : List Nat := [2]
/-- Line 7509: 3. -/
def lrChildTravelSimplified : List Nat := [3]
/-- Line 7548: що виникають з сімейних відносин. -/
def lrFamilyNotSimplified : List Nat := [1]
/-- Line 12719: залишається без розгляду. -/
def lrLateWritLeft : List Nat := [483]
/-- Line 12821: пропущено встановлений строк для звернення за видачею виконавчого листа. -/
def lrLateWritRefused : List Nat := [486]
/-- Line 10254: колегія суддів у складі трьох суддів. -/
def lrCassationOpenedByPanel : List Nat := [1]
/-- Line 10311: суддя доповідач. -/
def lrCassationOpenedByJudge : List Nat := [7]
/-- Line 13286: 6 / 9. -/
def lrTransitionalRange : List Nat := [6, 7, 8, 9]
/-- Line 12473: юрисдикція якого поширюється на місто київ. -/
def lrArbitrationToKyiv : List Nat := [475]
/-- Line 878: апеляційними загальними судами за місцезнаходженням арбітражу. -/
def lrArbitrationAtSeat : List Nat := [23]
/-- Line 13361: ухвала про видачу чи відмову у видачі дубліката виконавчого документа. -/
def lrDuplicateWritAppeal : List Nat := [1704]

theorem reference_count : references.length = 429 := rfl
theorem self_reference_count : selfReferences.length = 423 := rfl

/-- Links whose words name an article that is not in force: the line and the article. -/
theorem named_articles_not_in_force :
    (references.filter (·.namesDead)).map (fun r => (r.line, r.named)) =
      [] := by
  decide

/-- Links whose words name an article in force while the anchor stands in another article. -/
theorem anchors_in_another_article :
    (references.filter (·.anchorElsewhere)).map (fun r => (r.line, r.named, r.anchorAt)) =
      [] := by
  decide

/-- Links whose words name one part while the anchor stands in another: the line, the part
named, the part the anchor stands in. Only articles that number their parts. -/
theorem parts_elsewhere :
    ((references.filter (fun r => r.partElsewhere && !r.counted)).map (fun r => (r.line, r.partNamed, r.partAt))) =
      [] := by
  decide

/-- The same for articles that do not number their parts, where a part is a count of paragraphs. -/
theorem parts_elsewhere_by_count :
    ((references.filter (fun r => r.partElsewhere && r.counted)).length) =
      0 := by
  decide

/-- Self-references to a part or a point the article does not have: the line and the part. -/
theorem self_references_missing :
    (selfReferences.filter (fun r => !r.found)).map (fun r => (r.line, r.part)) =
      [] := by
  decide

/-- The points of part one of article 165, as the pinned lines give them. -/
def refusalPoints : List Nat :=
  refusalPoint1 ++ refusalPoint2 ++ refusalPoint201 ++ refusalPoint3 ++ refusalPoint4 ++ refusalPoint5 ++ refusalPoint6 ++ refusalPoint7 ++ refusalPoint8 ++ refusalPoint9

/-- Article 166 says what a refusal means for every ground of part one of article 165 but point 7. -/
theorem ground_without_consequence :
    refusalPoints.filter (fun p => !mayApplyAgain.contains p && !mayNotApplyAgain.contains p) = [7] := by
  decide

/-- Article 158 names part three of article 152; the term for the claim stands in part four. -/
theorem claim_term_stands_in_another_part : claimTermPartNamed.head? = some 3 ∧ claimTermPart.head? = some 4 := by
  decide

/-- A claim filed with the wrong court is refused under point 9 of part one of article 165 and
sent to the right court under part eight of the same article. -/
theorem wrong_court_is_named_twice : refusalPoint9 = [9] ∧ transferPart.head? = some 8 := by
  decide

/-- Compulsory psychiatric care is point 9 of part two of article 293, one of the points for
which part five asks for an advocate; article 341 speaks of «an advocate or a lawful representative». -/
theorem psychiatric_care_is_among_the_advocate_points :
    psychiatricPoint.all (advocateAlways.contains ·) = true ∧ advocateOrRepresentative = [341] := by
  decide

/-- Article 187 names its part eight (the register) for the information the court asks for
under part six; article 212 names part three for the acts part seven describes. -/
theorem named_parts_differ_from_where_the_rule_stands :
    residenceInfoPartNamed ≠ registryRequestPart ∧ residenceInfoPartNamed = demographicRegisterPart ∧
      videoActsParagraphNamed.getLast? ≠ videoActsPart.head? := by
  decide

/-- The closed list of grounds for suspension at the merits stage leaves out ground four,
which article 240 allows at that stage. -/
theorem reconciliation_is_outside_the_closed_list :
    lrReconciliationGround.all (fun p => !lrSuspensionAtMerits.contains p) = true ∧ lrReconciliationAtMerits = [240] := by
  decide

/-- Five days to review an application for a court order, ten to refuse it. -/
theorem refusal_has_a_longer_term :
    (lrOrderReviewDays.zip lrOrderRefusalDays).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- The transitional range «6–9» runs over point 8, which is excluded. -/
theorem transitional_range_covers_point_eight : lrTransitionalRange.contains 8 = true := by
  decide

/-- Wordings of the linear read of the whole Code. -/
theorem linear_read_wordings :
    lrAbsentHeardWithout = [3] ∧ lrAbsentClaimLeft = [5] ∧ lrDefaultMust = [223] ∧ lrDefaultMay = [280] ∧ lrJoinderUntil = [188] ∧
      lrJoinderInHearing = [197] ∧ lrNoResponseDecides = [178] ∧ lrNoResponseMay = [191] ∧ lrQuestionsTo = [1] ∧ lrAnswerOnlyTo = [2] ∧
      lrChildTravelSimplified = [3] ∧ lrFamilyNotSimplified = [1] ∧ lrLateWritLeft = [483] ∧ lrLateWritRefused = [486] ∧
      lrCassationOpenedByPanel = [1] ∧ lrCassationOpenedByJudge = [7] ∧ lrArbitrationToKyiv = [475] ∧ lrArbitrationAtSeat = [23] ∧
      lrDuplicateWritAppeal = [1704] := by
  decide

end TspkReferences.Generated
