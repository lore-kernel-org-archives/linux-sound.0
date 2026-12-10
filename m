Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913218;
	b=07uhlcJ3YvagAK/O+UZUA0up4mbo2uDVWAJj7OurZUWby1cvpfG/okUXDoVa8jPZenId
	 3DaNecLjbqz+Y+I+OBmbqevcqsLVRo5A66f/IStdHMEtF3YRKCKlqUW+tiALxodWR/rCe
	 RxfycwKbRVlF/OskjcSpmfeAWPjtHVF02/rhcFBLeJ1GFattyTlbUZQ8HTxLiWBMftpre
	 Sk4K3ATi59AlPwVl2fExQtij4AitMvQ36ZpOvj7Tzam3fwgS4Y8fGa5PQIgFZZtxWo5VD
	 Ow7XYPcQEuEVhVxMBUfFOFkXJ0y31rvDyTtP5sQGyUquCtg/tlf2+xfU06K/lzIkT6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913218;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=tAUzfmFJTJFa4L7oeGkY8kNFK0Pel5JZyq+oX1nVxkc=;
	b=mXSYUT53LB/CeunR7LjPIz5lnk5QuG/ZAajBRwTZnOc8LHQ61xYBIMqit54iclM4b6Yp
	 DUrgmRTO9byng6gz6SThjz8a0LTGVh2kuQMNUA4c67B1jZtopPSR5fACASSCLgVN2qxq9
	 aRho5wRs9IYMQaRvDXU1zazUHTQvetQpefREeEdf4EurpIBAROi8I3jGZzluawu065Mka
	 Ws5A0606uOzzWEa0AWenSsUEdLnzABYcQ19cVOsqOuRq2GMzLx66I/LQpACEu9Tyayw+L
	 UX7HKt0bwXvL2fQbAXhAtMIH5SHOgLT6LWBOikD+DaF/UbIKJgvur0WSD3A05XZZpSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b="S/FZO/jS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.76
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013076.outbound.protection.outlook.com [52.103.7.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F56606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F56606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=S/FZO/jS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FIe0+QzJEDCQ6cqQ/ilnbPt0UDsdyPzFZ7zudYqBpuHS7hb40kD5FAsd3CdA0yEmQoa4g45iTVvJK671y/FNJ31l06j4yurHTQn8PpajLtz0asPFAoju+KZzZVjP8bMPxz09Cr+Ddgrh9ga3FrPbiTsYDjpn5LtZcsvPlWTWwcX/7K9YMn18EA+dE2QWENAEdnBiTcM/0h8S/Wg1yYYmdhoV+7Vs0ttfY/iM73YkovaaAP2x2wFRlIvcoF/pBpf4lidSzSGg61oQe1JKp8a+opRxVMvlsg2LP1h9iqn104PFxvyewdwxcK2jt40fT86qyRxtPi+9DPiiZp/tweDR1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tAUzfmFJTJFa4L7oeGkY8kNFK0Pel5JZyq+oX1nVxkc=;
 b=bPoysTid2AQbQoJcMwul5JLjSvqwfWL557qQonM/gGF5N3FjWLemeWL95JYyrIIcfZd98nHFLPa1CAGQBSuvNxmhVEnGUsELvmas/G5Y4uUl4giPy2zGhX2SJlVTueA9Jxbt2TySAF/+lorIpPcEVuLQ1kpXml3BFAaJkG4yHg3S6qK/Z4XM75ut8Z9emEFUOCmU5No2EOKWnCi6DNEa5X8sg8GNeYAzTA/w4TQpNxrda6sFIsyn9RsVfdsEZuXz6lSnU6yv7+IaARYL6JILMChGFdOvqkW8r40+WPx6+E079wJuEzyIkKThoDH94UAPkuTrvLXL1rTVeA7NYWUafQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tAUzfmFJTJFa4L7oeGkY8kNFK0Pel5JZyq+oX1nVxkc=;
 b=S/FZO/jSJIo3xJGhXc3lj6VdH7hEuDjE+hbAALquk3SDx4UbEwv57BqRxAGT0oIPAxcvCQTkCPNWyruj+Jnkp0LrysKNhvlTgeIaHiSMJuTYDic4s2TbUda6nqwBBut9oFP1KukOqsjPT2Bb4zfsZHhx6ryGOhja4TT8oGdUdnJ0gc6tjie0KohAlCG32kmZC3TgM8EydToXJM++UZp7dNXFUCQJ1kDcwPjAI+8Eija9xkYbtTrwOTb8qJ5NbvYTaCMpunIA5/UzgM2WeeF316FokHHTjbzfCGMz8utN15iWiBvn/LPDKNK/Uf0P1OgplQiXqD69TZgI7R1IgWiKbA==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by MN2PR19MB3887.namprd19.prod.outlook.com (2603:10b6:208:1ee::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:33:36 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:33:36 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Marco Giunta <marco_giunta@outlook.it>
Subject: [PATCH RESEND 1/6] ASoC: aw88166: fix RE value accumulating bits across profile updates
Date: Thu, 10 Dec 2026 15:33:16 +0100
Message-ID:
 <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::9) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210143321.36412-1-marco_giunta@outlook.it>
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
X-MS-Office365-Filtering-Correlation-Id: f25b44ab-efbb-4854-dd32-08df56ca9232
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|15080799012|5062599005|23021999003|8060799015|19110799012|25010399006|51005399006|260925184616899003|24021099003|55001999006|4302099013|3412199025|440099028|1602099012|40105399003|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?nrSNnwTLk4uK9BGW7PslaWw3rgqso2p22fXsSpbH1O6nSRoaUJ4TglhAhQv7?=
 =?us-ascii?Q?n2V1RK/o3PHfNKyEMk4oJtSQLqOinC1KpjNE5mRwpByzq/M1Td3YX0861QQl?=
 =?us-ascii?Q?u3842CFYk8P8JmlakOFQWwLfPOc4yqTiKzqMneA+xNTIbMbzlHwcOiTuuGhh?=
 =?us-ascii?Q?wWYGFMU2FynwpN7zSuX5W8mgQVKVbg2kvMM/5np1w/JSm8gQizFY4507UTmd?=
 =?us-ascii?Q?U7OKu5rkHqmoXRl++pQktrez9lONhaNbazF36SRxYEkvp7eh58C116yb8CI8?=
 =?us-ascii?Q?TGU8es9w3qJTIdqM1HWapkfsquQsfIHqxnxeZOnifZvtXTk6EOjanKrn5nP/?=
 =?us-ascii?Q?8zgRYdFCbGYE7pIH3E/fuHVp+QdHhGUyj5AFbsKEuQI+NvdNbrp4OKKu8TNV?=
 =?us-ascii?Q?5jkKWV/rXhVwXuDE/e9r3zIYA1Jo2b+EH4sAn5t3BaySZIeR3K7oY08MAyIM?=
 =?us-ascii?Q?NSv7yiu2GtJnBqs+PQYbtdhiSl63SmFthMPn1WaPpyI5x8KF8S7t6cQJ4BD6?=
 =?us-ascii?Q?cq7Rht0rRaviuIO0VoSDE40b1iFQhO8GvCIs7e/i2QvNsdSxQLYDy7w0Ho83?=
 =?us-ascii?Q?OqkFrN1uKjzVR8/RkN7JJXCADW1OOTLfOTaXab9Z2g/BqhqSj2shR0xBuI4V?=
 =?us-ascii?Q?LfYVTvXaTDd5EcdhOS/tT6LZu+4HMiNWZcx48nh6NU9l4Mg5oqDQElHjYXxw?=
 =?us-ascii?Q?LwaUUdFJFFcQQPjqt33woiugLykHV0mx7nHxXaLIPE4hPkS2Nms5JrSJvltC?=
 =?us-ascii?Q?iL/f1OetX73/93R46W/gfKPq5pZoROEwxSkyAL7Sdr4vMTAqZ8I40EBlTdM/?=
 =?us-ascii?Q?wLQGcsiyAJiHtFZLnAsSbKtL1p//LXVxnnEL4NMUzAdlbSS0nOht9VEEOeac?=
 =?us-ascii?Q?qrWZBOAH9plxdKfTRcYqVv5HjpSCE75rdVGcvsHJ9ZL6opracUtL3yOf9zy9?=
 =?us-ascii?Q?HIyC4tQjP/Lbf/I/3ilLyEdNM9V3NH1KCvQl+wWwZk7ZGMDGtMKrXLzZ7OsU?=
 =?us-ascii?Q?LQ1aqPB3HZAk9GlMT/sP3k5bC2gnS9k6Bc8DwZ2sW3p0mqfTJmJ1pc7cv6ST?=
 =?us-ascii?Q?G0zGaIPZ?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u3RbXrJex4TESIgHt10cXSzpDCnVtqmIo5yv+qDw1EEqCqU/B4ZJglBn4grU?=
 =?us-ascii?Q?DQXjQ3oyKdQZfx6DR6KKnyiXDh73RN4K7dkgCeVywGU6p4AIho2OsstGE6MZ?=
 =?us-ascii?Q?6mMk+rY9IZyJtf6tn4gnTfOOQ0TVUwCQLQ/BujvxsQZAwu/pdWNUQZDJCxoT?=
 =?us-ascii?Q?K7Wc9+KdXEjTyDoUmdOa799jhtWL25UQoVVWEa2xZaca1/bu+FyXMCrodpqC?=
 =?us-ascii?Q?qCrcj99oN4ONeJGLoEtr0Rx3BvTrEXpIrT/LtP0HBM0drB4DW1QwW0z7lMeK?=
 =?us-ascii?Q?6A9VZ4gyluFVPH+SpUtGs2d9vESsoLr9TlSdS6PwOEF61AsnFPVNzqtbSYPI?=
 =?us-ascii?Q?yDK8Vz1C2c8xJgJ/7FvDyqBcstvV1XavZ41jEkk3m3pbetjC13Ae0XQjLbO5?=
 =?us-ascii?Q?lHMD/w6XFP4E/pbpNw7ZJxQe6UP4BqNNjmlB/Id8R72k+nEvO5PGJFafUOAi?=
 =?us-ascii?Q?mBhVPx/uPBN4ulAfCM9tbgy7KAXOEIw6Oll7s6+agAM6ENJOr0KKXz0yfGA9?=
 =?us-ascii?Q?aEMNRUpGeP8Q2DRlxCr3DvXz6mmcK886j0gudQ7hl29P7OUxmu6vHWyYONZO?=
 =?us-ascii?Q?cuBGKSYXNde2BsXu86WL7Fe8wtABO3URVBMHhF+qikUwS1laGKqtLSjKZJ7t?=
 =?us-ascii?Q?8YryjJUo7u5Nm2j3RM1YIrOEZ8iXITqlYrEce7YhwErdgA7mqCrSnNfyWktW?=
 =?us-ascii?Q?GOty3almMXd+/usjqTyRT6EWmndpR8ijuOjlLPPuqUWwkxWlVu0kRRg84bPy?=
 =?us-ascii?Q?i9Y5qISkvwiLDOiI8RPuuc8jmQEyPob5YcUzsZQOMN8Yo9Ed7vaJ3Zs4y4SE?=
 =?us-ascii?Q?kut9fYNuGcs0B85j3oOUfZF1JpFdE+fV2OTdmzYrBMbnZ9snufESF7moLdgx?=
 =?us-ascii?Q?D8Jaeei0vKT9nWVkQLYjanMUVWI0uiFNRj9zJMfDJ239Eyn8CdLBr2m93+OZ?=
 =?us-ascii?Q?47pBjL0Ahl/GQ3WULAVybtG3+8526unLM9cjXfLH5kyh0Jdqnzb0L+AufLLg?=
 =?us-ascii?Q?2bXT36Nais642viGHlJzjhBsE7X60HmqajZiV6gEJkbYESTZYSWNEwx7lF6W?=
 =?us-ascii?Q?Yro6Iegn170d0zJP4rpe7r8Hc//bXHDAa4G40ieHx8R/pknitBo1pehh/ksB?=
 =?us-ascii?Q?97ri8l/6GoVpca4noxsbxn15M4/CT4eny5b6yfZYVqemPFP2RC4oU7Gj1EUF?=
 =?us-ascii?Q?uNCJc5ogOi45L47IlFrzY4rR5ZcMdAcr9yKUtOkkesSVK0l/vpKDHFwaNUVC?=
 =?us-ascii?Q?Tn9/CF0/rjqyk4uNnPatVncmqjxAyFs63KFm12wzt+qvyO9TZl/YTpgc0/Lf?=
 =?us-ascii?Q?lxCwYWn6WYmdI1Sgabrht5ZU32kJktRr2DZvrJLg78EGM+R2YW7mpswqQrq7?=
 =?us-ascii?Q?xfgNOwDkFkLz73wuqIpTSnhlwHof?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f25b44ab-efbb-4854-dd32-08df56ca9232
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:33:36.0319
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3887

The RE value is 32 bits wide and split across two registers: ACR1 holds
the upper 16 bits and ACR2 the lower 16 bits. aw_dev_update_reg_container()
assembles re_init_val from the profile's ACR1 and ACR2 entries with |=,
without clearing the previous value first. Since the function runs on
every firmware update, e.g. on profile switches and start retries, bits
from earlier values are carried over into the new one.

Clear each half of re_init_val before inserting the new value, so that
the profile's ACR1/ACR2 entries replace the stored halves instead of
being merged into them.

Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
---
Resending since this series doesn't seem to have been picked up; no
changes since the original posting:
https://lore.kernel.org/linux-sound/SN6PR19MB2303BE99A9E0E7C4F64B516CFC422@SN6PR19MB2303.namprd19.prod.outlook.com/

It's the last batch of small bugfixes before I submit more substantial
changes to the Awinic codebase.

The series still applies cleanly to broonie/for-next as of today.

Best regards,
Marco

 sound/soc/codecs/aw88166.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 19436c001a80..b3d11e1b5d67 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -988,12 +988,14 @@ static int aw_dev_update_reg_container(struct aw88166 *aw88166,
 		}
 
 		if (reg_addr == AW88166_ACR1_REG) {
-			aw88166->re_init_val |= (uint32_t)reg_val << 16;
+			aw88166->re_init_val = (aw88166->re_init_val & AW88166_CALI_RE_HBITS_MASK) |
+						(uint32_t)reg_val << AW88166_CALI_RE_HBITS_SHIFT;
 			continue;
 		}
 
 		if (reg_addr == AW88166_ACR2_REG) {
-			aw88166->re_init_val |= (uint32_t)reg_val;
+			aw88166->re_init_val = (aw88166->re_init_val & AW88166_CALI_RE_LBITS_MASK) |
+						(uint32_t)reg_val << AW88166_CALI_RE_LBITS_SHIFT;
 			continue;
 		}
 

base-commit: de56305f9c90fbc5d78cbf094e6d1efc252bf835
-- 
2.56.1

