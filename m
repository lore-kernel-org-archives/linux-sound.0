Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913219;
	b=aB/pOmN5SkBCOOnuiAeyi3XBjbJuw/fvze4IBr/aC/OIpJGpYKVVfYMvaZPfUG6ysg2S
	 I2BYCYHOCzX6NjXGSdgYh5bEkR2NBJtbtipYwA7KFhiEKXw5BPDtINbSP9qPKUbNZGIQK
	 crPSIPwHEkF5MNorGqf9vlE1KhYE/ut/o3XfQTYU+I13o6qOqnzDTA37gAWFDpGQbfX02
	 k1gzgQS3ugTlqARQU4n41IgIF2B0i+hHHmO1IERYbgMUlcAHV/3E4uOLkHuRInEPsSOeH
	 uOtXY3aA34i0wEHUw5wiPqtQtJM8aHyrBwiAkAXUk68V0mYMiJJcd8frd3ptNzQF7Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913219;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lUNm0sWG0krB8jK9LUwmQA3O4M+eSojvKyX2zp1NgZc=;
	b=KI0zwX/Z4ba7KThq1kIQ7al4dsJdOjLXC92l22L0rNOuhs28bltjfVClOI9Jo+x3qYh9
	 axb0jg+7e4tySEK0ViFiCa3tcWwjWqaBmOakxtSuzx6OGeyf3poK6qYYxFIdzB0plLl4w
	 Cxi96C0juCu/MmDAGJZp46381srFDqj2E9gctX3PD2U4eBUMO4l17Wt6w6//9euFEj24K
	 XQlMThxqmdbyaX/rmJ316qe3Gm3dYqIpurrq9B3JMDZdO+wIma20z9hioq1Bm/DPmwpn/
	 EBbwh37H3YUuGG97w/h0j2HtmugbKZpNP2+ralyYU+O49Oybo/zxISYWSqvgCJBwunA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=k6sBZrXL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.76
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013076.outbound.protection.outlook.com [52.103.7.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C192606A327
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C192606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=k6sBZrXL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=txAj7HyQzN6Joq5J1duHi0UVL2sZp+LvyMFPmB//GlWnTt/KnNd2U6GpRj5fZGeIYNyQWkB3Bhfu9IHMUFs6vwi/yw4sV5MG2KueEyvXPkbn21Y7HmPWLPbhXZbsFT/As84NNLjVZwvesxnRdgXzEt0iWr0yq5hoYxeosEi3XFz98koRCG5goAF748XtTW+qfUlhfNrdc5K+S5RwQ9pGVu8oSjJqWBD9MgTeNN41DozJ9BbG2OBm7rOcjGL8yB+wtKWCs8Al6UxsidtUTKPNUznSJeebNena56+TYPQtcidFz5cotsg8LSeKX2qhvYqR2drph36chOhVj0louEQ8FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lUNm0sWG0krB8jK9LUwmQA3O4M+eSojvKyX2zp1NgZc=;
 b=chryZ3/fBywPp8auVxaPvlonvf1K/0iJuQvK56A/jQosKM1MmJnxBcPWEkSs/y2dRhlyxsLk+9xo+hFxR1pgS8T+VBjJBOPclYrfoZURsm+OjnBpsnMRaFn3wMcZ4Hv62ZpSXyM+ao0Iny4nD34NOEhoz9yIvXdXUuesdie9lb/ME+A23fdKaNdYfmgHqX2CkXpiErfU6Amu+rV7mCmtzDAKL1HHZhXYdgdHG2qCAgzlgmAkbyOTOnovOU/EhqpTsIihEnlCPpIRRkanfyHrCc8Ml+08BpWHDpOjF51vEMQ8Jk5uzTVELZSK4b2wQIykEy32OVFUzw1QrH/9XM6ySQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lUNm0sWG0krB8jK9LUwmQA3O4M+eSojvKyX2zp1NgZc=;
 b=k6sBZrXLYofceJVSa1098ZYkbdslUeACzjsfWVJS7YMxt4sQRPtJQCTNrvererdp1aEhEutUsp/ZWyaFf6BpVMauhDo+RIgzEkzQ3Dv0Sjw7IMzGEkwwJgI4YLNlSwDtvOnHOdvygNlpzk/McBlhpFJHHGO/8jW8ivCoVCO8VkQFG9Y32I76oviPNus3hP9YvsbNvGnoYsLP7IIGTsksj3S7wKhgHmFRCe/zJOZwHE6H64mwliwM2X/0Z7prt7YbapPyeNK+pVAKeG0fZed1LxQn2YKgwFKnrqKMaFUpdGqWiSL6u6xvYRo+TUYO2c5ntmjuR7Yi6dkivmLXSHlGlg==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by MN2PR19MB3887.namprd19.prod.outlook.com (2603:10b6:208:1ee::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:33:38 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:33:37 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Marco Giunta <marco_giunta@outlook.it>
Subject: [PATCH RESEND 2/6] ASoC: aw88399: fix error checks in aw_dev_fw_crc_check()
Date: Thu, 10 Dec 2026 15:33:17 +0100
Message-ID:
 <SN6PR19MB2303191AB581732D46827A6CFC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::9) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210143321.36412-2-marco_giunta@outlook.it>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|MN2PR19MB3887:EE_
X-MS-Office365-Filtering-Correlation-Id: 58a2e0e2-763a-45e2-80fd-08df56ca93ec
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|12121999013|15080799012|23021999003|41001999006|8060799015|19110799012|25010399006|51005399006|260925184616899003|24021099003|55001999006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?UfMyYGv0JhO/TlHRcJiEodKFokSpYSva74mYmEATzUPwJLxPBJhqdWQOjXII?=
 =?us-ascii?Q?VJqZIv1VX/zAoLEvEEW2aO8tMtsRLN9JOSTwfAZXZIk/8vBLyInmLKU5oO8P?=
 =?us-ascii?Q?H200CaHN8Qdz/EO8EW3Isw0D2tZ69DMs5ur9pIWIbgdmLRVaPd3AJJngijqu?=
 =?us-ascii?Q?0RKnWWW0IEbW1H53FbNEiZCn4ibVfBRwSndNeM/Tqoa3zGwKdtp2j3oM437C?=
 =?us-ascii?Q?0H7IPVMoZcH+eqkM9tIKtahOAjp6uByMHQqU3zd8iT4qHbwzt76JWDvjuW9w?=
 =?us-ascii?Q?yIOeZDKzsldsHYQ/qb9m0GM5dp316x542ILYgDqtjpky1SyzdGuU3eVB/CYE?=
 =?us-ascii?Q?sh2z4Znr3CJv+ta82oolxfvoo6Ex+K6w8TBaFKomc87lteuU91En2rbeWMFI?=
 =?us-ascii?Q?c+1bFOAhC5GGq6/JSlhFGbZlreTC9oORld/DoUij6Bsn18GyjwVi2op+Oxl/?=
 =?us-ascii?Q?nuhMkF1u82AHe7vvKjpm6H+RsOk6oJ53s7Yj5iCNCYILDjozi8iShu/6vZOG?=
 =?us-ascii?Q?NLNOFqVH78h65WZodH0XcVhM1QaM6CMX3JWdBjwPlC0YVTTdADDJytlGqPPN?=
 =?us-ascii?Q?fjsbHZeg2Znp0c9A/BAQBa5Oa7kFzL4UtS4d4aTy/+z2cD+FWOQGzv4Vd3fl?=
 =?us-ascii?Q?sVOq0NH2v1buH4s2kt2FfEG1cPvSlSoRK7/V9TBIUV39EcJfMY94KMmTpGEQ?=
 =?us-ascii?Q?m9aBwdPoJxHOYXCJ+Af78OndKzqoIPcYUSF6eHJ+Wch7z0sBTD8AP121+zHJ?=
 =?us-ascii?Q?F3LCpxh0I5tT/ZDiFN+T338CHLMogj5svI4W6mBSAbUSQ0IxUQHGju1RTXjr?=
 =?us-ascii?Q?YGJuD/jMIyhuOaDXtkqH8f5ck7b/Z5htlkHDdXmihs2baeXo+XlmSs1qDXZf?=
 =?us-ascii?Q?+QmqrXlOiwMcW4hGVSz1Ao1UK2MdLsODUAzctkLGPFA20+mAwoF1pZRQ+etz?=
 =?us-ascii?Q?J262/1b1A8KEemT2der4rYbON9sXuxyBnb9iAG2Vt2LR6Y7vlCRuMNEWVYTa?=
 =?us-ascii?Q?frHO8yUSHs99hFGRuHCpYdCmCJPdxbH4ApU4LzthLL4oZMkC2aQDMSb8+uum?=
 =?us-ascii?Q?A6ttcQBw?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0DEVsRT0D0pTcKtUTEEjuJM6DVSuXyRmyjshUKZf11RQxDzv9S95lvfY0iSB?=
 =?us-ascii?Q?7MvGqUNjNYu32gBjJiHSedjmEP8mYgdR1NYxKlUS7KiWHoJjoRgNIHw3TfFq?=
 =?us-ascii?Q?jFpna02/DMJ+UVftHlxzvvanRADcZhAx79rAGeZQmWHCfA5knGvyXmva3jlH?=
 =?us-ascii?Q?f+qMR4h2YQsSuTFgu92cOl0CwwUMtKSJrd5Rh3mFlvKxD+pqznIz46coQCXh?=
 =?us-ascii?Q?Oa9psLPCNlSvdDpkyBIPnZLnSKGhlOrLhu7cPMxuSfgKkRN1njszGHkgCYVa?=
 =?us-ascii?Q?fyL+AalGz+l+2HSSOrQTvDcsgKnVTb4jjwuCeGHcp6/nrNVtVUEqZbB9v+98?=
 =?us-ascii?Q?vweLKtZ/V2KaiQhi+kYl0G5UfINbPQx2GnNgobnWsLQXhye0FbPVuc0YDFru?=
 =?us-ascii?Q?FhgTRcr9LE/+nWDsV9p/y1PFyjsCxNh9v64vlUgCZU2/4rVCZQ4nkOxvKR//?=
 =?us-ascii?Q?Y0XaVyXneDQ7hQ2t1K9HnQlT2txCbONwR11AXtBf/BGi+qHECHOkcOtJca/K?=
 =?us-ascii?Q?g/iU2X9NSjgDFrebVZ9UIvRnDLqEf+/A4rokZjt3lsShx64cmfNAYeIrFB5v?=
 =?us-ascii?Q?psY+TSdyq2Z/Dojiw6Za7SZ8gUD+h32T2MQhmL4uS+PFugP0ov3fj92T4eiP?=
 =?us-ascii?Q?Nnf74/EE2uAM38f5VQYlPph9OV0yjWew7JF5DVhhKEaus+xRhMxVo0SCprRD?=
 =?us-ascii?Q?tl/8ytPucHogTd8i8j+ygt6hLHbdj89WBIRYmEtLYAxtdjMrq8qMj7jQWtYx?=
 =?us-ascii?Q?HtF0eycNGvTZAawAfP+os2zVscMTpL8qT5ZhxDKeAMpyRyYkXHNKjnRaoC34?=
 =?us-ascii?Q?voBQv6JgwCzd0z3beKoLnHfJfANAyc6q03mY9m4rAgU1kgHuh3uI17lAPgtt?=
 =?us-ascii?Q?jr7IqFkZVhFRvB06BTArwIEy75kn+NMZgk9co19U4TUaiF3t2JlKNhzULSz1?=
 =?us-ascii?Q?WsxZhpbcSdxdvP9kYaB4knl63k8OnMY+Zvk8L8xZPc2pXfmRYW2Gy8SU2AoB?=
 =?us-ascii?Q?SnPACmDKtC59UTBAkWP/X4xEKbgcrmquL/hX7B20qGMj/+g4C6se7wdNMLcf?=
 =?us-ascii?Q?FEc+AZEKbAwX3zaT8yK14TWCvVqGpEYWhkAOf/r/csVSfUJdYukBH9zpL9Yc?=
 =?us-ascii?Q?wDPFrq4842iULiRM8w6mvs5tR3+Jg8qrvdHXn4PHxtk+da12pFw3uGqgj9e6?=
 =?us-ascii?Q?0YqZhlhQrGZHTTXFEHQHP+u/1Q/y1Lh8fkK2RyZs690qwhwqpKKTNNHVVQQP?=
 =?us-ascii?Q?ROOdq2OjUZ5QL9ZrDX3J1CC4zzTEJsOUz2m/0xuu5Dm9boz4Uh9XZ84rYod7?=
 =?us-ascii?Q?U2e9SAtQu77PgYfSkSosRJhIktboWz5LweHbh0aLHO8xcf1F+l4PIvGOWJr+?=
 =?us-ascii?Q?zNLEcv1mRDoZGKez/Ozx44njmqWL?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 58a2e0e2-763a-45e2-80fd-08df56ca93ec
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:33:37.8649
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3887

aw_dev_fw_crc_check() does not store the return value of the regmap_read()
of the CRC result, so the error check after it tests the earlier
regmap_update_bits() call instead. A failed read therefore goes unnoticed,
and the CRC result is taken from an uninitialized variable.

Store the return value of the read, and check the regmap_update_bits()
call immediately, before sleeping and reading the result, as the aw883xx
vendor driver does.

Fixes: 8ade6cc7e261 ("ASoC: codecs: Add aw88399 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
---
 sound/soc/codecs/aw88399-lib.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88399-lib.c b/sound/soc/codecs/aw88399-lib.c
index f2e2c88f5ec0..20e809035107 100644
--- a/sound/soc/codecs/aw88399-lib.c
+++ b/sound/soc/codecs/aw88399-lib.c
@@ -437,11 +437,13 @@ static int aw_dev_fw_crc_check(struct aw_device *aw_dev)
 	/* enable fw crc check */
 	ret = regmap_update_bits(aw_dev->regmap, AW88399_CRCCTRL_REG,
 		~AW88399_CRC_CODE_EN_MASK, AW88399_CRC_CODE_EN_ENABLE_VALUE);
+	if (ret)
+		return ret;
 
 	usleep_range(AW88399_2000_US, AW88399_2000_US + 10);
 
 	/* read crc check result */
-	regmap_read(aw_dev->regmap, AW88399_HAGCST_REG, &reg_val);
+	ret = regmap_read(aw_dev->regmap, AW88399_HAGCST_REG, &reg_val);
 	if (ret)
 		return ret;
 
-- 
2.56.1

