Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212050;
	b=2AqfUicLkxdevsACsV/s73QltTzti9QPgbmutFsvMHgfXbzwUvGnwNL9PvCtE0ioq4mP
	 X/LDFj/9O4Qbf9nbThKkmcYM7ktHueoBHp11XhY3T9mtoUbRMutHBVledTNhscfjej8zw
	 pn1ap7qetYlsxFW5X+4dbm+in/WgkYssnmOX6YmV+1BtIIdN6IPKGVcdi4IZSqnayymrZ
	 OHgSSjTNM0ABhQoCGQRU3Ew4SdAZFfXXDt2Bibp5eyBiAnKs3bb8Ip4Ga6dRCOjkuP4BY
	 eBUjR3ONZAV//VYY6aPwy3otBxEZG6OAZpu8xuP1DKmog3ZitL1C5SWgTGlR1/84+9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212050;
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
	bh=M+C63nwdtyxsLnPus8fOBZ4Tt4ozmGsQIiuWWwHRgDA=;
	b=Qbq4gDvrHOpXsM6KJGxWbjr6Je+xWKR41FclD7jFvr6G3p6Wt0Mw/YkC5l0EJ2JI2fBB
	 UCSmmAPdjcWupbpl13/kLgLIwF9TeFbH9fu9qlvLxTb+cdfecXJG6oUHRH3nL2exYUG9p
	 mC/7dK26PEaHQwrXSnW5vD4SPffmpXKCz4vHaFGXdV6hrGQmvcc3E/5nOEh3IREV7kMtv
	 i+GsDzFJurZVlXWwIfnwCpSlSnaPWkwVlr5oulh0fgkrQkcKxbuKXPpJz4P+os3ltoLIz
	 i0Ab3ITwoxTlSWBoHAddBURldcdvLaVSj9T9kWXG+ViVJ8SGTBRxjuEadpZrhxQBbRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=VyCK1Lwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.69
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011069.outbound.protection.outlook.com [52.101.125.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B3C606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=VyCK1Lwc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yUXeZPshUXj79eb45PfloxQijniSb/Og2BgZwD/2wXmCgPL8gzc3blUAv6O9oXczQ7KRijPgVLeBKCkSsLTPz6Zdxju+SXy2hziI1Ik3mVeKGTNkKtFgN8kkS6k+IV4sDUwuZWdkTaZgU3iDUW3fpAxHqNA84eI1d091UAE8R8x4tQodJZnvrIVEalrKKoXv3WtK8ESDI9APmoltVa4qU11/pTouH1py5Eh6CJovZI6Z7bSj0p+r339NIiZDd+ZwjGZJl+0tQML1iasvA4hZziAHG1Gp88doEgH5up9ZIfSGBK+qL62xYzoO6exQ/CgkFNvFP0/iurhjobCo2xaHJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M+C63nwdtyxsLnPus8fOBZ4Tt4ozmGsQIiuWWwHRgDA=;
 b=GQF2jyt74LybsVT0MVrKKY8dJ67VkzUYcD0G+7qZuwMyVce34Hem71ADsO50N1+L1ImLQETUNf0aNgLUZ6SjsiKk5iQHw1bXnmgchUkXOYKB1g63KlgsDewyazLy0SPKLmkIr8YgRmJHWpYuDKi4AKCGTBZGzZJVeqbfbXLDpSACdkBmgW6ocS7cBEUkAQYgG0Rfp+KhAhP1cNAaxJm08TsgMyb5yYgIKQDHwdhysNG66PjIpmnHLH0N04oYi2egNCxHgpuTr3wV1J9D3VOxR5ShloqOYSPaoUHjO3ttetR/zs6x/E/Ps/XU0xs4zG/QLUvP8kxB+X4rPn/cBowebA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M+C63nwdtyxsLnPus8fOBZ4Tt4ozmGsQIiuWWwHRgDA=;
 b=VyCK1LwcxUwvEBFB9DcdrKkOptaRhRqLqNRw1J6Qg9Wk8XulOWMyL7Qui3HeRhjb7wT5fVLQSJd/cCujKOlQooln8oVFA11FjzrQ8lih1D3/QdIEztljwTDRn1wI5Jj4DL6qDYDbXOKW5KlhhmbSI9bV/lXQe98otYVF/T22zIw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:07 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:07 +0000
Message-ID: <87ik0wbq7l.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 12/23] ASoC: soc-card: move snd_soc_get_pcm_runtime() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:07 +0000
X-ClientProxiedBy: OS7P301CA0016.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:26b::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9290:EE_
X-MS-Office365-Filtering-Correlation-Id: c3dbbec7-ef13-45ed-0202-08df59825842
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	rfPlEthbgcmkz5QeSL9MlHh7aY6ZCbR+K4YzZegaFiJ0NOc03OyENXXm8QYEOmtraACLAhliaGfcocI4UX8sUo9q7UUJj/tsaZ9WmblvNBrk8mgmmJAnWA/Oer5pqxnhSKeLla32l8C1fMIJch9dBJHbgo3J0kHYktwiyVXd32sdhSlL/0UzPt1vD6fBsdQuSc92uyLkscQMbvyZzKb9F0wjMuqj3cD2Zs78IK9H3BozsJsgZtXl69iTY7L/xj51tUILqJ8+AQl/5nKOoJ7pA+qz72/E6s2uKKubRoqruFRiszmRH+TEP9owAQUgpS6g2WDT0AaGHU9D0GqA9MTBy9K1xBAwKNmMcQ7LCKeqA7XaqZj1Ra0mYZTzW+nz84gIH02aP9MKWj0gCthlKDUBWl9lOqtWK+u4eTCqNV7q9+HXUUALMCx98WOZLmNabrF8YmdGYGid5hP4i0uUiwNXBN5QkkZgerJ/aA4wl1nsPmLhyMLXEttdfsNxYOrnt/u/9ApUY2I+MP3MQ2D4WmaA9D9JOM4zPtbpo+7SOHILUet+AEZ9DbdhaV8ePt9mOKiz+R2iGekhSiSgq3HNXuD3lbfG+Ic9B5YvOKI/W62Gt6U5UxyCNGqxvyNb+1Tu5ameKvr18fsBqRVneuc+tFCQiZo1YTAZx5KZ74t+plCyEUBK9iz/V+zeVNlvB+ey0wwq2r2R5KiD7wtOIQQwew0GzdkC6KWQ+dFf42KIOScNdwU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?U3igUrCnY/8jx/gTNL+n1zFDzz+t+l0Krwr+Wkd/zT88krfyCtrLgA5agIX9?=
 =?us-ascii?Q?GhoCM07TW/pMOCbz6oXy8Gb4IFSNfG7+/4MTMQZNjD/U4gChXoBbaIngCna9?=
 =?us-ascii?Q?Od+tW4h13webIc9zaiXyrnrVGDCvs3nZApYQYJCOBsFNQWY0f15cTGvTjPVZ?=
 =?us-ascii?Q?EGAhuYOEWKwq0m00z+lqdMenYNr9eSqNDKXftU+Pc2Pl0jdpPz8PLIXNz7dv?=
 =?us-ascii?Q?Yh4H5MwsLl5J+7gDcqrcrAQdTEr5kkvG0XQ/RSL1AjPO7FaqPd9arq9PAU5P?=
 =?us-ascii?Q?m4yC8tD/lYxb3gCmYp2sh9UpmW7sj9swKddRfgXouaer5FarumzaYu8ilBwO?=
 =?us-ascii?Q?3b/rfbmaIVWit1spJfMlMM80xt7nFpWe7f0AYIfGMxdQ5DZKg+b53qtMP3Lt?=
 =?us-ascii?Q?2FL1J8Xig1ZBOcWB74MTQrn7S1FOjreJ6bgnUiZKEtDmi6P8793/crNqTN9U?=
 =?us-ascii?Q?NPzkV+eWwHtL9o2AUZVLewKXDfFVFtApMPx7aWMSAECHQ4YGxZKCdE6hGOPD?=
 =?us-ascii?Q?johtvDM82UJfc7KjU8K6jknInelULLQFm0+enCzOspDRdF2qXXhpeg1Orlfy?=
 =?us-ascii?Q?HFiypmZ5863tna4q5GUAPSlQNizHjETEEClXnoIQMJaERfZJExyH2MiWEebA?=
 =?us-ascii?Q?ryH6rcqHj8t32YngHZSHWqdhfPI2M8hsf0KjNmcjVXnxctaO296wN7bGwn5p?=
 =?us-ascii?Q?sHyFcHQ/IyXVOREFL2y4Y9fbT5mkx3nmTBNmmdEZj9cF7JxjqvpkA4A5+6Qv?=
 =?us-ascii?Q?x7ZGSZpvG/F/oDEiH3qVht+geMf9he70qzQuivK2adrw2NUr6YVKYNNd6tbF?=
 =?us-ascii?Q?2fsNFgKSSquMqyrTNMztT9MHymO5mbkZkjEyN7W6QokRScE/69uEwFPo9UDa?=
 =?us-ascii?Q?+RYjREJpt/G6e8fgDLgiQXAW7UOAL5BJWs/AaYdq1kdTvfr7v297cu3pdPSm?=
 =?us-ascii?Q?x+nQ7uhQU0A06A+H1yqmYeu76rX1D0VGUsOFHK4NgDSVsCqVNDAqy5mfu3KM?=
 =?us-ascii?Q?1oaSGLmgB0F/g2FUC/teLfqLnzy2+z4LKHvc6pL7Y4bKta45jdz6I4Mos+7l?=
 =?us-ascii?Q?oBokm3w3jGHGJzwIZzJyCJlSq0ut7PVFBlam1AyBhs831mJweLQxMd2RivWf?=
 =?us-ascii?Q?y5NN8ZI4Y/7PKHKiQLgLuX/xg15dhhtD/+g15/WhK7HZ9AelRs84STsEbjm9?=
 =?us-ascii?Q?fhIx0VkgkO3vo5U6qxYMWBpN3h7/H9+OKgvbKHU8ihl8GLtvInFdSpRqZbeG?=
 =?us-ascii?Q?EwbrwVUsKPPJFaEj9A2gOFv+UVz2GaJjZ5NtPf5cv/0B/nZl9Qs57UNNHWZ6?=
 =?us-ascii?Q?aFwV8agxoQg3JpPRNCZib0jXqAPaE2qNxn47oHHIFAV0wQy2ITQxgBpVbIs1?=
 =?us-ascii?Q?4Zs8n5NFt6dSpiDTSNx/5A8VZPr+yrnW8Yt+tTmaD1HuT/qAMyWiIfhAtLRI?=
 =?us-ascii?Q?V2sJLtwFHXItFlg4RH07Mzf+whKhTpgle5yRXLS16NYnrjhUEJC+ltTKXGsR?=
 =?us-ascii?Q?HVZx7gXvyIMThfkkzCm9/60PvSJJ2px7BDoQ6uNlZN1VeL9dMeytB55ctw4W?=
 =?us-ascii?Q?ILGgjSzb4Hv31TdFWisLjznU8CXHENW9Qyegz54LOWazJwpa7xzkQrJVIY/W?=
 =?us-ascii?Q?Ul/t9wEaIPmG39FYwl3Xyp5ThEZsljsU55iEBl0A9pB+e6SRdPWpHqlA9RyP?=
 =?us-ascii?Q?r/v20mg2QmMXCSD0qoLxxIss4eautELTA8B/kYA/DgEdKJ4do2UhK4xzgnjv?=
 =?us-ascii?Q?N7nSAxEu+2dNCeyS4N1yBUx8XIpCHX+oMVBWFIJnU79uMr+pezCp?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3dbbec7-ef13-45ed-0202-08df59825842
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:07.2060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8C6fGjowQm/ddln77fIWECoam4igqf3XyX8bvC5iB6Yw7UIhn46fxYaqg5T4z9o+TPxAp7t5ugFhgFvbgw48T+jX9kiu5iQ41/JEHYj3pC+Lrnr7IH/ODWj/SxQVoZ3U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_get_pcm_runtime() to soc-card.c

It renames function name
	- snd_soc_get_pcm_runtime()
	+ snd_soc_card_to_rtd()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  3 +++
 include/sound/soc.h      |  3 ---
 sound/soc/soc-card.c     | 15 +++++++++++++++
 sound/soc/soc-core.c     | 15 ---------------
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index f5db570bd349f..b2ba7b6cadf47 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -82,9 +82,12 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
+struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
+						 struct snd_soc_dai_link *dai_link);
 
 /* REMOVE ME */
 #define snd_soc_card_set_drvdata	snd_soc_card_set_priv
 #define snd_soc_card_get_drvdata	snd_soc_card_to_priv
+#define snd_soc_get_pcm_runtime		snd_soc_card_to_rtd
 
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index bdd9085b213a3..0c70f48117516 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -457,9 +457,6 @@ static inline int snd_soc_new_compress(struct snd_soc_pcm_runtime *rtd)
 }
 #endif
 
-struct snd_soc_pcm_runtime *snd_soc_get_pcm_runtime(struct snd_soc_card *card,
-				struct snd_soc_dai_link *dai_link);
-
 bool snd_soc_runtime_ignore_pmdown_time(struct snd_soc_pcm_runtime *rtd);
 
 void snd_soc_runtime_action(struct snd_soc_pcm_runtime *rtd,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index bbed19f96778b..b2beaca39bf51 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -45,6 +45,21 @@ void *snd_soc_card_to_priv(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
 
+struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
+						struct snd_soc_dai_link *dai_link)
+{
+	struct snd_soc_pcm_runtime *rtd;
+
+	for_each_card_rtds(card, rtd) {
+		if (rtd->dai_link == dai_link)
+			return rtd;
+	}
+	dev_dbg(card->dev, "ASoC: failed to find rtd %s\n", dai_link->name);
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_rtd);
+
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 976cdf4777826..d81723de80135 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -241,21 +241,6 @@ struct snd_soc_component *snd_soc_rtdcom_lookup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(snd_soc_rtdcom_lookup);
 
-struct snd_soc_pcm_runtime
-*snd_soc_get_pcm_runtime(struct snd_soc_card *card,
-			 struct snd_soc_dai_link *dai_link)
-{
-	struct snd_soc_pcm_runtime *rtd;
-
-	for_each_card_rtds(card, rtd) {
-		if (rtd->dai_link == dai_link)
-			return rtd;
-	}
-	dev_dbg(card->dev, "ASoC: failed to find rtd %s\n", dai_link->name);
-	return NULL;
-}
-EXPORT_SYMBOL_GPL(snd_soc_get_pcm_runtime);
-
 /*
  * Power down the audio subsystem pmdown_time msecs after close is called.
  * This is to ensure there are no pops or clicks in between any music tracks
-- 
2.53.0

