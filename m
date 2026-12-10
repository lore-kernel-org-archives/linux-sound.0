Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880773;
	b=uIBWsf+UBl3UhYoXKkJPny6sV6nB/mmiyMfqckuMcdV6Zska1EE58tttKcvehdLeAMKT
	 m/NIWB3/nSEAg+3mkRoNhaix9r6msN3Em0PpQ1CWrQURwrizTcPrkBNgsjZ871Qt9YAYj
	 K1K89jZC2u/DCpfXAF0IX7cc7c3sfbKzzX+4VC/fzswZ1QzmdBbca0yhmktgrNFtwAyNy
	 EhqVotkfYhVUAXUPNucoxiVu225Ijemc2J3+PdTnrrFw+GwHZjYoxng+0zebkyQwvD+14
	 Mm/Uf74X7SAQmMS+8Qy51Y5JB6y5sUA4jlg2nwBdED3Wg2Pj4hXl0FnLmbS88cji8MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880773;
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
	b=TKi44yQ6R+hlWhCV+6JD9KgbqNa0EJvNg1n40BxSxZ+umk2Ng2T7YeZNt+r4mhyPQ6ik
	 dYGbtR4gNJavi48vptyERGDWiOxUZ820B/l59TutXbHtL1l9CyUbBxv6CABme6vxVswHL
	 y/Du4/kVwKXktE4hqx+TNLFj7ZIOROwry0BaH2t3bBe/3/mT0uy2MCScXqIqq3Eyb//pt
	 mAdqPO59PWDcoKO3/8oM8DWq6sDJRa6dT2Yv6g75QWhVsg0HA0X7xjENpN6G+xBEZM0fl
	 TYWWT2kHG0/R6AIDBSLU703UPB42BIAwOViyfIxeFahcoosGO6a0PRUzuF3Fyf81DJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eN7cHzc2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.67
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011067.outbound.protection.outlook.com [52.101.125.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0379606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eN7cHzc2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SOPUXlCHtTDiD1arGVylDDmZV8b1hmpPuwJ/GcTbsY1Hvm92gLE9bho2Gd3Ufm/mSdtow6oTLE6N4vDGbKmvgNk9V1/fIOJdvq9YmJerla7InUpiUm5i6Dx2ahdvELaNRwD1nr0NSonPH6zMyPuQa5yCrut4iVyHD/q473+2ONDCIVdKVY8i5utrPeYZNuAjp+Rc/kY19lqo9Fh/L4zCvmqdqVHRzVXpb6YFXRQnTEZZrHPkc5Cx+MVxeHJBrsFEkceXhSeO91QAFeozhhoNJwLtilaBpDQw/pCeZNOOXqU8tFSowDWMHO/jQukba4YD8RraWiG+bpv6UN7Ola3Qfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M+C63nwdtyxsLnPus8fOBZ4Tt4ozmGsQIiuWWwHRgDA=;
 b=IwillAj8gbObjC9q/O3ZekOsCU51RbVt2S9BUK0c32vFj4cZN0DYeGcKM7SRzKEe39RENOXtewJspGwAagxma0HifDXuApamCEdJSivHVqA9CmSqfAFJvJ4Sg8hfunwyNr0WoIIXDNkkCVw2H1pnqY6RdXGnfPL99GfRWiPZ+HqwIJLnbsUv71Rl0YqDrAwyAhylAEPDydZYfpN9/5cGsoN+OQCgl8Ptt3rVCWaRPrMSvYIgwUleQUz7ivs8D/Lit0GISG06k1O5C4ZewuyJ382iA6dmcWDz0JktS1wpmWFKYYqKvYEPRvTuRu4iBPssDto1H2XryWXCxQ1Gh9musQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M+C63nwdtyxsLnPus8fOBZ4Tt4ozmGsQIiuWWwHRgDA=;
 b=eN7cHzc2fR/Yr2l2Pk3GLbBCmZcN4roCcvI3kTDQHCz1VQf7o2wD3JB39Dqvm7pAgPSuRaf0f9fJ3eN9p8mPdxa6jrxvx4BF3kPIf71Iwxz3RO3G9mLJebGzWSfrTMqH5nl7HbYTYN6C1OyO+cRTdsg2lf6XCBj4znw4VfeijMY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:50 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:50 +0000
Message-ID: <87h5gl4s59.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 11/23] ASoC: soc-card: move snd_soc_get_pcm_runtime() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:50 +0000
X-ClientProxiedBy: TY4P286CA0066.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::10) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b2e969b9-84e1-4f99-1a73-08df567f0815
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EQB3AeqV0WVnOOM4bMC0vUl1KHbKC1jQ0U/ERu6ZGLHl+6QlhOSitn5OV6BpaeMWIUFGtrNwg9R6kqB/PoPozFyxWk681z7nAYfBHQ0XICPRGXksLjD1Oc87HLmW5javGrGVcYFDbsBEDNNDiEKzm/eZl3/HEdztKpkEMkPO2rT6be/9yzm+ep/ImXO07BzJB3svvkS2aPNdfGxvuYmd9LL9L1HpLznY0Z7tUvvUrgUCTO5jReFvzexApYS+pEuy3o71LoOEErNMzmq4ObjkH384nesuTQj+Ri97N812odFTY37RRC7rb8DhRo9gQ1geiGi/EfkELMOu+18kwpIWGq6vvjjgK1w2t7uXezQibvRfmZvGSCJzSSyDvVZNw31302qczDQT5mYTGG8d/12xB0g4WL6JLula09hjGT8k1Ndh9bBHGbI10VTtmlTIaHAzJmlFOxwWdlxe88VpuHmrMt8Fn/tEnr3KL/sW2W7Gi1di9TQBVuAmVRxpJKDeaouCNIP/aWhNkd90bF/tJpENqhFCjgb309xde2FCnRi6bKXjlrdHrwugWLxaCyY3mvmP7Gir4IJd20EzLV+0QU6d35DiSv2NA7/XGAShyluKaReifsbjPMgsefY1Gd9EyjaOaGZhsOQCKiBQ/zea+6tM/x8hlEE4DvdCxooy15cpluRnr2mPPJ42uV3CWDhIHPtBcrpBoIqSn0UAHDu0lraDIrDfgukAyf+U64w+RAjoaAo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jk0RTpqn1RGo57+Mo4sSpVGOgf6/+wHA/+/FfxmQGlUhBMMG3VadTJIsGqxz?=
 =?us-ascii?Q?uWmBiqdxyuTRxWq1yM9TvvHIrEv0J+jHcIL+3q4NBrj/zVzmQ/WI8i5Tubb5?=
 =?us-ascii?Q?MtUmgd2FwkAyzplCCksFlrDZxLa3AtSCvPbzHPY7aCeOrONSX6tu4J99HciT?=
 =?us-ascii?Q?yaK3hRVrqkVJt876GQQgwQER8fO6XthnbfDAHS1q4eP5VEaP++FmBFSpc3Ke?=
 =?us-ascii?Q?gsqoXyuO3AE3vaM32hLQ7JKEP/yY6J6DbIqGvS9AXk3kfsGfzaft7GNBcNHT?=
 =?us-ascii?Q?n1x7lWvGQltoKsokwcWnAwpgJ+CP2zDEXRb0diQG1q6aBRLwP/6OxGXryj0W?=
 =?us-ascii?Q?EAev/ZGH1LcTtZBId2pula6exDk6PckP/HhUsXxr+Ij/Gfdp132pw5qHKXpc?=
 =?us-ascii?Q?c7TejhHmvV2KjJTNEst6bW6IrzwKt5R+sD9InKDLGzMtKxHeKlk+jYFBUPyG?=
 =?us-ascii?Q?GbmNu/DXwmjE7kzOXozpLh5neiY4tPgLl3xlgnbV1/qFYlv3Cl/sQrqgnOy6?=
 =?us-ascii?Q?e60Tre880CtmsEkRSVnEB2yHxUmUuQRZvspweoDYohx8Pn4ZIp0Xv8yseg5p?=
 =?us-ascii?Q?/jNc0L4XSdRTcnnzptZfDnBJIJPqsLzt0T1HFbTSe2QaeX+wIN3F7WljWu5A?=
 =?us-ascii?Q?a3wLoQm+OP6REDTOgqLvl7K7jgOmRPvEAaHygTQFvgeeaUbNajjoTPV/+B+B?=
 =?us-ascii?Q?ytWMNR9HpCF+6+ocsGWuEwosdUs6DlggIzvhaq3K3GhC3QJIuvuGqEolf9Ob?=
 =?us-ascii?Q?TQbI9TmnXd8Oayq89VXaZAwewHv4jcIDUUUCqro5Iixr8Pjj02zH+VmbIEs5?=
 =?us-ascii?Q?mjSyurD0aYlYzy+11oemm8kgpi1PNYovo2989Z7CR3a662cvaT/+DS0qIThv?=
 =?us-ascii?Q?4XhQuI6VN21VEu09L2QiHZxkAlTOh60yJ2aT+WU7rHPrnzzawFhTDX0N6u3i?=
 =?us-ascii?Q?WHDqkDBngL0gsv3bmKkTwdGcRD0fty8GuaW50ft5AQu04QrSmQAZWrXw4L/z?=
 =?us-ascii?Q?pI4SwXnoJODOySQGUVbDzUNwTVAjz46WlzNVGAEbZ/kKhGwR/FBv/DhRX8vT?=
 =?us-ascii?Q?PM2bpVjVQWSODt7i7e/VC8pX0/ZXycKKinyIQIpiRJPg7ztdFNI05EUTPlKg?=
 =?us-ascii?Q?CRjzndJzosdCmECT7xekQ87PYyGkL+qt2lyugIFradt7XW9LmIQi4rjUehfj?=
 =?us-ascii?Q?q7/M9C20Hs8XNRVfL7+gjBv6dDVFrdGucfNEfFkFG9WkX1jxGVnrsF4Fo3lX?=
 =?us-ascii?Q?8F7JhUUc5zPzHmS/jaef1hpf6INun4Z0umcRG97hJ0hfUZYiSx0WoSG24haO?=
 =?us-ascii?Q?8x0EJ0Zpug9amSuwmwfUpig2sRSkbbrQsPItc8Zzotgt2bG18kQOiqlfnKU7?=
 =?us-ascii?Q?yPSt4iuNVFgD/YHM7VXKf8vQ9SGCp+ERMHafWPN75p+5tQmSvpyD5jcbARPS?=
 =?us-ascii?Q?8z0WnZQOPG2RePj2RM5XPw1Ga8o6mh9mwNL0tMV9xrKTg5vTQtn7JlMHtpMF?=
 =?us-ascii?Q?iPm9YU0wYy+O2QJfbf34RlhyGo73nHi1kYpYPET0ZG1+VIGufiwnKCycEOem?=
 =?us-ascii?Q?acLjIHV1boMt3ugMsAcnaUomLYBOhHcbgr4O+BjLbEw7vSztd5Xa6/U8zxGM?=
 =?us-ascii?Q?nIEJFVZQrUOJPwQLdcZtjC6r/FupqaZSwe1cm/S/us2rcyTNNfPF7UW/4Fy5?=
 =?us-ascii?Q?my3RvQPiFhi2FqfkdsgSiyL5uMeX4M04byNKO8pMHFHD1bixeD5E/u3MZl1w?=
 =?us-ascii?Q?J4m7qH9nFil4i00nHH8Kgsxdbu7s/DWwKPJljUZcYpjeXC0qvocG?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2e969b9-84e1-4f99-1a73-08df567f0815
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:50.7283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UFIN09I53nV/y20PEHibSWbYuWXO0yb4SvL+6RqQvjOTXWDF9KhY2WNj1HeQhEtm+a4El/cOJYHmQNJjiRhh5fOc0yRraXmth9h80ttkLPQRXVa0EPpoV+U+Cl9IVR1h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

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

