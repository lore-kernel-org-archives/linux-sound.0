Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880770;
	b=pULFV3T/dbwT0hX0g4GTvqeqkAkPMQzKSV0ar9M5jw46uDOe+JnQuEYPRXN7q+Zn81cT
	 bkmSuzkTr75GtdsyAgdk7JhnU+Krw7BqGw0J5LUTx/wTzH8wqYoFfHefDP1+Q+ioZKBTu
	 UiMb0ZYiHV1W1e86jBQYkwaZ5pgywi0CyScI7HMAfBZbKa5sZSkjM+yM5XXPy5VIv24FI
	 M/U2IwEtI5yo+RbBdx2lcrQFFXSz3W4IoCHBn0zszv5V3qIhrweZarhY194icfoe2Mizz
	 FuMJ5HGbgzXPPyJ00sbECj9VPz9J5TU+mDkiYQPmtnX++P4Q6SfPVaK1ZOp55+pwsGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880770;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4BPggPIcWcS1p3qVgZl9MyunBw+685NkmyNZpfW5ShU=;
	b=nk7VeICXFU0tj62UNXWSzNTbWcv/ddxAO1mb5DikknI4q3YRBS0mYprrt85bF96BpKkx
	 fc5JY4DwQhDMFLUkIvSiGrxZtMY8tqofHcta4bhvdl0XYGChIwLbk81Qk3FJEzrX83yhj
	 eP0XhQF/+u3NSJSN7UXe/B3dCG4ieSXOUBEeRlRep/2K0Y1PQF1x/V4srvugwSV57l1Hf
	 7jXVTE5TewHzGgLokHJrkCt4J4lQp1rxUk8nVvyIqZsNU6C8XZE3YvAiN69J/niYDKAQP
	 s9tbjY02ySXBw8kzK7KZ9w346lkqHI/tHxoKRUXU8wXBF4vNqNfbmX69sDb2en6FJsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=LzziSOS6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.44
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010044.outbound.protection.outlook.com [52.101.229.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806BE606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=LzziSOS6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JMeVXAWn3cFH69WUOELPKFJgbkAjjsuFk/cqR2+UPoqvcr6GHxpOE2qgPQsRKYuJWqVRha/PAJa8yEYThlwpeXRzMsf2kPC6+iVXV0NGSvFsemgZn5YwEr1V/s0Hgraom5/UqbbiHpJ86V4D0i0BZHK09ZAOUrsoXg88uLwfi2eooh+pOQeTVERHm7JOEKafLZYfLGXVtXvpjmFZZkk40tL/JgVOL30Syh0O/8qE66rcR7wOhM2HsG/T5RvmUSrHrAyQlxq6mrKX9h6GoFQxx9SmQbRxZqUzyqozGxXw3aXbi6mrRoB2P0p+E5l/MsLHpIGqgOnOMSUvjYTOFOMKTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4BPggPIcWcS1p3qVgZl9MyunBw+685NkmyNZpfW5ShU=;
 b=TlK7YUZmGpQtH4Z+2m9+v8Ow1iw2IGno4JGQUW5hSMEPPzmv7rqN/W2ig8JnwN/E96n4ruL+F4VpUvWLvQDooDuEoAfuUkT8TbUkhUpYlT72xIgD7GfJ/zebU4D2bdg7bZ5fXVqV79MUASVjN20jYG1b2Tysa/og/87ls7Ho3XdFu6S95r/yesukrGj6Aw3rDhSF+JBRxUai7O/+8q5mRqTkOJClJlEIeICX8ddXyaeDNOBZnvJZL2oRPfCiyEvxrCPZ6j1CgqSmD9WI/vVjobbtLGHGfXGtoLeT4h63Wbb4Kxmk7DCb9ixo221CTXv47BOQ7tMMmiDYxfQlybOBaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4BPggPIcWcS1p3qVgZl9MyunBw+685NkmyNZpfW5ShU=;
 b=LzziSOS6K/Ng5WFYcAacu0qSqVkr6d7FOtg+nity8N5hO0Kl131Gz1dtCN9gwDAeuMOnixoySCkbLdi/4B3moQp7/6doExsEtxOYeXMJAgRHDWgRNFV3ONfg5AoYv5UVWZu32D/McOAujPK+cIkyMzAPk3a+cppcUWGH8so/BwI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:47 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:47 +0000
Message-ID: <87ik114s5c.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 10/23] ASoC: soc-card: move snd_soc_card_get_codec_dai() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:47 +0000
X-ClientProxiedBy: TYWPR01CA0002.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::7) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB15469:EE_
X-MS-Office365-Filtering-Correlation-Id: fd1cc448-ff62-4161-2f82-08df567f0624
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mUddHyflF7+hSlpvBOYjhY7VwHehCQf2KDotXPceJ7qH02iYrCdR3020UjcfpD26wEWoqdgq84nhlvZbW1dJhnn9pye+1Ug8ezgMu3gLz4lQev27NiikHTj5luKf9vmATdq1pA7o2rA1+BX4r9epNqb5kSYx5Tf2k8Qbi0sHjutGrwhHHJWJNcz8N6XUl2LuwqkBNWoEQ6aH0itspnonTbv3XNoEcSCIFay54yv+UEbjoC1oLW0iQsdvvMXv5iCLmRw6NsBc0pWDc91DL5gyqDbAIvV5+wP1v5OGpIKxq1MFmOaSquyGIIKTShfAbYPDZk0gSHqfH3gw5g9sbrNpqOkLbc69DVDTcVyEZyrBbB/p7kuNEN4DgbqKVyNTVIBdzo3KNcejWEVHpn/bHwu7z82qrOxJqkN+X/P1zpVZF1B7x5P77bbCaE4nwv/djrld4a9rguz8FbBLPAayQfQB3tYfRZaWonph1AXQshlMS1lXGSP6rqmTMurseKZg6R07HrNZhP/XR0OZzqZ2EmmEL5RzySDQHyJn6pxb0CF4WkOJyrCnQ3Vr2e+PqiOZ2WPuQO5Yp7Y59sGYyI5pAd4G0aW3Ssk268ppAJjOUX5YXr7Sf8ToaPW/9XU+Gkk1jX3Wa8AhLUwxlK/gnWjkSBqu3oWaUto1/0ZH+G6mWtketa/rEKuVYTDNpDjDXe9a7YdZ2ihvZqJTx5MIQZQGoBh9EHGU59R/UqJqppuYtIL3YnE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?B+vBiFRQ1giVZEbnMS7d3E4IwGc7Snn6iKOl0kHOr4YTKR7ZbfurZM7nDLMV?=
 =?us-ascii?Q?V/tTfuPqrLIoZLkzU7lsMObeTqn0LbtlMkWX0c5zanr4BlYGF+bFZIgUM1Hy?=
 =?us-ascii?Q?NyIZ6P8444CY9Aqtp2WS9Qof1AOYjhP5kLn9hPPWJ3aVsx8qmodqKDBrQOX2?=
 =?us-ascii?Q?tQuSUJLTQq6EcbdMzkJyw0ZVteSZYY5N+4mMfxhC/lKulaZw4mG55sQwg74l?=
 =?us-ascii?Q?9TZBkJyw4X4cFW+EHKWF+ZTqfFqgSpszJ2egJLnsO8bGtnY2XTgx7u18IWkh?=
 =?us-ascii?Q?V9Pjb+lbW1tvgRt03k66vPBqnijejVpXcJwT1Jtp3mK4iIb0ZYAKbdu5AL5f?=
 =?us-ascii?Q?0cU2WIQ1vZfHK7aoH9riDoRfLJqAW+XW/QxRjeDmtuPjAK4jFK2WgLZwqBfz?=
 =?us-ascii?Q?K386NisW8HYiG8VX20/4YiWMpJHJQPnO79450Lfg2eH7uWfKgcrDUqFLNj5g?=
 =?us-ascii?Q?KZd1Agt7y3YUs0YCVkKEvZ6LDzocNoXG4zwFYJyRmSyszcy4l8Jn3LEunslF?=
 =?us-ascii?Q?8olM6eBeCHGCAtPXmU+3Bhx/gAAmVUPvUuICpfhSiuGmCeE6a9GSgHZic8CJ?=
 =?us-ascii?Q?WenCu7eQYAleB9qpXdsACUFOUfOPvHdkNOqbpdpj6zMCMfX065B5xtMNpTpP?=
 =?us-ascii?Q?ERaufvnDAVF+EvzwQWjr6VnkZIAkPfJsfx+CAW4qzuwZYUWMUlRwjomxnb+v?=
 =?us-ascii?Q?hVGsehkWQ58l4nF/peAUjzy6a7DmDWWeE9b3JaDcghvbeOF/kTo9jsfSxNya?=
 =?us-ascii?Q?XoXuz7CoY8HH4yqNyBrMvWSpYSc0/Kembsqr8d4nWWOVnqWcPCDc4urkImdf?=
 =?us-ascii?Q?El96b/bbgsgslhJ4auekwHoJi91zc3+7u69Ed+tdG3N2PDIXKpT81R5FRhJ/?=
 =?us-ascii?Q?HcuEk9E34lEXYIVQkcHGrh1uroq/vRRmSLYpbXE/J3s+Jfiw+SuB+ezTJCl1?=
 =?us-ascii?Q?TlQcbi2Dstn8FZU36UEP/7KIbLcPgWlU/QJUvOCw9zCb0cH7ocamUPHpg/NT?=
 =?us-ascii?Q?YHcn8X5dnJTcFAdYklC1+iSIKTDN4ZPkTxlDFyt6cRf12kN0Z/qj3QQzbWJk?=
 =?us-ascii?Q?Nia3DqIyY/LvBXzc0ygaLFnV/4kao5iVT7eSMUlFyZdrv9sddiLh48pCrZlR?=
 =?us-ascii?Q?NSq/oabyGl1Ql/ACGWtCGiWphWJ5GG1x9Nr1JObZClgFEETDlmul+KtDH4Gj?=
 =?us-ascii?Q?/UlrFIaXfFVowuI+nGe+9r7mx6Cw0XrwDrkMgEjlOxFpD7DHq4Z9+D4t7dme?=
 =?us-ascii?Q?WjXjCm0SGwSJG3boZvrGgXGOX1NsECkmwVoMU6fU/dHtFeRxdO4ShnyTRJP6?=
 =?us-ascii?Q?0IFqGyF6b7YswYtLTGcb4XQBgfvCUtzhiKz5KflnagDHC+f/dRb0DICmQQa4?=
 =?us-ascii?Q?UnvtJhLcua23Slmz6HkaopOu8lJ22vFa4/0DOK3+LauWI/wJgDMZ2+fvr9Co?=
 =?us-ascii?Q?aZKY+JJuJFc+usSdXz/cFQcmAbz8wR/TNj4EbDhJJKQeamam3EfG5/FL6vvf?=
 =?us-ascii?Q?KHRs2M/MmCR9qHAri3nIc8xSMoPu38EDBoJCuTiwsyzIOCBRoeNVngrdks1M?=
 =?us-ascii?Q?H4dDp8vfgD9bgAi9zYz/IgCUgZs7LDxh+bp8ymmm1fZbU50DRDVJ91aehSXe?=
 =?us-ascii?Q?hdesuu6mr2dwXG45xWv1b5eymIwTWY6pwwtS4RFBeLPOcJlJaApEe6iPjkpQ?=
 =?us-ascii?Q?ZUA+2MXeJsqAaD29RCas7jg84DxtP66/h/fs2Kf8D0VDzNQpw18mEGCiRIoz?=
 =?us-ascii?Q?JOhZEolpdsGeS4cNIKlZCsvUO3QfRhPFEqIVIGLPD5jha2g4XOsL?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd1cc448-ff62-4161-2f82-08df567f0624
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:47.4351
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G03b2AHHhV7rQ4RTHINpW/zdv6p+YuIQERh3YZmvBcb7RQQ7mVUotNnxcVx9Gisk2NMpHIKwOLyxfsUK2RliQLSdxYfeFkO8pAXLG1KNl3JXHBPJoerosputCwAbws8s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_get_codec_dai() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 13 +------------
 sound/soc/soc-card.c     | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index b9233e5dd37b5..f5db570bd349f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -70,19 +70,8 @@ static inline int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
 }
 #endif /* CONFIG_PCI */
 
-static inline
 struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
-					       const char *dai_name)
-{
-	struct snd_soc_pcm_runtime *rtd;
-
-	for_each_card_rtds(card, rtd) {
-		if (!strcmp(snd_soc_rtd_to_codec(rtd, 0)->name, dai_name))
-			return snd_soc_rtd_to_codec(rtd, 0);
-	}
-
-	return NULL;
-}
+					       const char *dai_name);
 
 void snd_soc_card_dapm_mutex_lock_root(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index e79e8e61a60ab..bbed19f96778b 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1235,3 +1235,17 @@ int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_get_pci_ssid);
 #endif /* CONFIG_PCI */
+
+struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
+					       const char *dai_name)
+{
+	struct snd_soc_pcm_runtime *rtd;
+
+	for_each_card_rtds(card, rtd) {
+		if (!strcmp(snd_soc_rtd_to_codec(rtd, 0)->name, dai_name))
+			return snd_soc_rtd_to_codec(rtd, 0);
+	}
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_get_codec_dai);
-- 
2.53.0

