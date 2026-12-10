Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880749;
	b=D7nPcZw6oJQyuuaiLjxO8JUUdarJRHGVcMq5BvLnf0I8c8ort0GkrLa362pVRmBhKo9V
	 3rsWmn4riF0nTSo4TGMKf7VHHNd96l98qiHcDzGQNeL5m5Z09Cg9LNKDiPYG3QAh7fNHA
	 021nDT2JUbfQwUPenxm7DNNOeBFgGZzn/n07/I42l4DvBRCFgXhuCL3tQxAPzSpZUy+ie
	 krPbXYsK/hFXPRGBO+TR8GGiPAKsyjV3cJUIixMlSgiZnz4Dpi+IpoJe8K8fTs/3OdiNR
	 lhOPGUQQOZ7iv45PFz29ffboQbOaX8vNUwCU1w15nzLid5nMlui5q9AgXqvNnJ8fNJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880749;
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
	bh=YRc+gzUtT1PIfm0dh+BvNhYDP35h1DIl+xPIPrSMJZk=;
	b=pTfO3p9TMczSiYvo1P89JD/nnzToy25be0NJDeMQ1cB+ZixZto9upz9658so3zGnwrmp
	 ZZFElnoPKgzfZrv0Lt/Xf6KVDCUwYjnEWlVNS5OMlpP9+T8olXFuokaA7VMVxD3vecWsA
	 metkM7qBLFPp5hRMovm8L0WCThNMrunJ7xrdhit3qfzsgG595QCsxjclFjFvo3nYeJ2IK
	 LEaLwLEt8YNLK7oaf6+pxFYTkDBa1D+xnR5lSKXvpaXBNa3fYUNSb4dkg7c36cXzWc/iO
	 ll5Ub5dZBGlslDyhOoi1sFcY7J7hRrasFDE9thkA41c+DMAAnTWmjQIJaBPPIQOh0hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FAx0awI5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.66
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010066.outbound.protection.outlook.com [52.101.229.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B51606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FAx0awI5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1/mJmr4qgEwG4gEuKDTQJq60Rv9mCTNG+EoAvBqjPIKRrijmQTP8/xA1DNmgz6yw8d7zBiCKTcFCFjoC88Ja0/SkR/3nb0IXau+sRwk2vHJq3ugPhyWDylJRdPaOBrhn52fquJ5sHXuziqrHuT+CojzsoKj8URaTmdTK4lsBsqJ0at2rjs5t16srWC0BNfnwLflcGv02MDNAykCOXBBeJmENhCuu8VWulJs857B1LLDfSezrsvzn+Sktv5ERprMMnS7W9QtbDuq0MzuypnITtDRa8wvteMuRra82dZvVqwBW5BRRo6oo5uDSTzOGJMGX8btxq3drcZiaIM4E++ADg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YRc+gzUtT1PIfm0dh+BvNhYDP35h1DIl+xPIPrSMJZk=;
 b=fLZlG5oanLzSd5KT+OdnchRFr1pypMTYjvJRESOW2ur61kGMea6nJF3PcwPE1DAnjkWC6vOh7i2dYmiYzyjADhCNgRn4oMQtN362un+kmSqwNouYcupQWiPGuyrdbPOmUuSrJqdOkMuCo+5gJpzhVwei4pgS1USJcIZGQJHN8LlY+SngE2VdmBhMwYEA9AF9ZoWbBI989AI6ROGskzl8I8YRz3nH68MhKzwTZo52F2Zx0H5DIuoSWDg+HzKXmm0JlYUAHlEoLf6zeKQ7U4xcrs3KKQu6r6au8q8a0RX+YfUhbArsckJnpWbWq3Zc9RWXnWLw9xHHFAXEvCOAOxb4uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YRc+gzUtT1PIfm0dh+BvNhYDP35h1DIl+xPIPrSMJZk=;
 b=FAx0awI52rS5uK4/dk5euMZYISadb0o3gk5gsxdRcO+mSyI3nZ1uGCxK+0S6wr0TLL7h7Gv9vFdoYKljgIRdfQWR3q20q3Ag6xgnJ7T/WH4YJAfmxIW+7cLkO8p0m7nx8HakCnPNFlcR3o+RJDbZvyj2ptC2XTQuS5XallDbGUg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB11743.jpnprd01.prod.outlook.com
 (2603:1096:604:23d::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 05:32:27 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:27 +0000
Message-ID: <87qzfp4s5x.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 04/23] ASoC: soc-card: move snd_soc_card_dapm_mutex_xxx() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:26 +0000
X-ClientProxiedBy: TYCP286CA0354.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB11743:EE_
X-MS-Office365-Filtering-Correlation-Id: a928717f-9e3d-4b1b-5e51-08df567ef9e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|38350700014|56012099006|261028144727099003|261102123227099003|261102130727099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	v1letAsX2UceU7AsC6crF3p7NgSF0CD1xbStvH45++O0S46ysn4d4NQJEZXxqVmywu1QGUihs+nOGwdgEDapyr33XDt+ioJItY4NOVcjpHUmplc5kzwhn/sqPfjAGjDT0z5wqND26faK0aqk3XqQ0e6DkrIhlP4LukKTu3uhDFNPLXve3kNDC0dDH3l9WKW2UBkTP+2P88F8bXa+0ccH9isVAHN5i9wN1ygMFqef5weyA0ZoSD8kW5GxkCbZqfppOykb3/G91aOTATbSDGZzuQPA3/YyJdwWQQOZwahIgs2L1wZ4e9B1abcllkFSUxABHYAd0YlhOCsowZhxOKEcK/ofOOqMSzIxeeDd89og+nv8h45IY5TfI9ANI5C38BvFjuu4je9XCpodNdD+N1iykzDb6n98mLjmhchTStNqhVMxlUKEc9uDNJBipf+miWA10/awsWjsetdPDLZfyyibW8gSRkZ3kQ6e3qeQQMRZhfi6y0dUPUmQmbOEQ4CQXfH8phNrQuVIOwX6mG3CNHszVELe+/KhM3HwXJx84/GH2osqRYky9gtyeAJw3aPcZchOwC2igfX2ceY3xdqgf7m8F8sJFhinMhiWoJLI6pqG7v1XNWTKIKF5RrbRcDqKZqyXsD7/CR2qXM3UjK4ht7KjovXpHpoTYregDfufLnSLIUxexAzQ+3laZcXpVlpWtTMJ07CRPlx1O+4/rT55QfDBAsRyfpuayWW2DcLZIq+jMeE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(38350700014)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(11063799006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+YbgYoPFmqLuM2GZy1DgXrYmfvxGtGr9Eg0vMkM31DCd+Ur0iUYLnEESfBMS?=
 =?us-ascii?Q?FwPAYf++DhZVEjM08SO0DV3MC0xzUqtOyqaTId6Mak2SdvdONdn5/W1fUnst?=
 =?us-ascii?Q?uV8CNFw0pffFQvALzaO+z71sUHpQKD3o9BMssimDDWK8RQEc+wO8wPVIkV9M?=
 =?us-ascii?Q?/ZeGlCD1dmELajQF1gme4pfT/O7Q2NTo3sXpfSoKGa0zQjFFqlAis0CUpHkc?=
 =?us-ascii?Q?BEE2914Q08uQ/vXCuSzmnk1I7fwFgGcbT/AnOwT83QLhxdYaYM5XkIM3mCg/?=
 =?us-ascii?Q?iFKu7pEd3xJJ5aRkF8uh2HD4TlHreafum+9JWlaXZJq0SjJcdEjoEdFhL5wv?=
 =?us-ascii?Q?tuqW9P3vJtrHIbCyCPH/xbcZ9PSKNjpcjXIJzS+Tj+39NCLbL/RZzaLItGLt?=
 =?us-ascii?Q?13fVNniyua+xmu0mmQ4GRxE+x6te9YbXbbaTaDx5L9oPS/tFXMpMiwl7KCdW?=
 =?us-ascii?Q?aEB3I58Nzaldf6Cj4Qs3Vq24fOd+H8d87zEOjYIu2SLexfJPgqV9LGJw7g66?=
 =?us-ascii?Q?73qx+ZvjNd6MskLz/FW6E45IiG5ASVdvFk7sKWkGUDmlK51hlmqf+CZ6WZe8?=
 =?us-ascii?Q?mJAZJkvv1I+NXXzTGfVNXcZqzXYJSN82GfE4PbCe719Fnl0c5Ebhr8kuUdmr?=
 =?us-ascii?Q?6GJ430OPh9TcTIhR3JWVHwUCSzi/8YLLJp3+q6Uk7TuIgXh68bN8lTeaciqF?=
 =?us-ascii?Q?vbfbppbsW3lBX+LOU/+1ECE9lJnoYhZqT82z/5IspmE6oFrRW02gy0REupw7?=
 =?us-ascii?Q?eZ5OCuzxwF3KyH2cd7QpwCNoFllhWu4oYJA4X4Doev4Y1W0Ixhlbm06ODq6S?=
 =?us-ascii?Q?JR3EOo3KTegaDsV3bwFEmBKSYWcv81P+5LKyWcW+96N+XdPkuS32GUiPNp1k?=
 =?us-ascii?Q?DnPuirFM5cNYOOE8CHHeuDMoKI5DW7B92LGV8mThi7Exv8uGeJKm9Vyc3P93?=
 =?us-ascii?Q?wiLklWGxvDZC2BFq2h4jKuaQr5cNZU+pwm4MYzA1+UShr3z8hdNu9jKBr3uW?=
 =?us-ascii?Q?wqTGWLXebt6Uot2NwGhkfGilEPtcyGSGBWisU3F2UuszvVsy2B/VT8zm8tK8?=
 =?us-ascii?Q?IkCjunwDnY/9Oor/htaEVoiMCNv0NdMusH31sEV/px4IUa6cMkXV23wyOogq?=
 =?us-ascii?Q?ve/qtsuAu1u5Jl7ZabAjDdphRDho2ajsqcQo99oqaD3BYvPqjuNDcpvGDo7g?=
 =?us-ascii?Q?BAtwyGpVt78T/TkjZteCHyBCxmx99kBbLP8OJMyaLR2yJrPPzz1uoeACW0vG?=
 =?us-ascii?Q?fDkra3Fqt0g0UfOCHKauTzByv64uod3TaJTX04O3amqOgpEAzNoIMDAuTq0n?=
 =?us-ascii?Q?dVZsc7pRaMm/5p7ZqyYFjRGkO7a3tmmxzQy+1JME6zRVNyqSxSEUdJnQBQyJ?=
 =?us-ascii?Q?zrSmE2DEwJvtz/v8Mq5b2bUVWYAHnTOS2/gCYMaWbPRK3/Un0e7RQEixglvH?=
 =?us-ascii?Q?KDFc4qMiOoK/yiElyVhY57QDW1rdvYsnuXBycm5CDC9UrslmpJrwYhCT8rx6?=
 =?us-ascii?Q?uRjgwFf+Y+W3RvhzZSwBhZ4gPhe0FL9OLu8S4epBZzo7sTHWtyR/esrQVkXb?=
 =?us-ascii?Q?kWpR5gYSW0/2r5IBvvd4bsxLo1yn0VHW1AHgaz3aBDbyHBT4qMnqX7i8Ye8+?=
 =?us-ascii?Q?a5/8VUDyUNFqux686tippxx+6DlPTajk2MBsGyRVNHi5MDJVDCOx5dgPkvdO?=
 =?us-ascii?Q?l+rYY6H63on8NBhjMlGYeN+/M35Cbk4U9Pza2bM1zyGKaOlPO5Gujybo7XLg?=
 =?us-ascii?Q?fb2cu0ul6AXImLrkf9Mppm5pnV+itPaY1Eeqp2AplOtn2bpKR5lR?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a928717f-9e3d-4b1b-5e51-08df567ef9e9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:26.9188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HHgHbO4hAKivJUpHbW8K4FJzdB2iHZjpVriQcCt96g5fz7gsLiNqHRqEhaeS0qLjnUeTYCMQWiXSOVOL773WSXp4x2vNtiVJuCzIBhZzFeRpGTjcloky07LsafEygLKd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11743

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_dapm_mutex_xxx() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 +++++
 include/sound/soc.h      | 37 +++++++++----------------------------
 sound/soc/soc-card.c     | 24 ++++++++++++++++++++++++
 3 files changed, 38 insertions(+), 28 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 8dd1abcca8016..ed65663b274a7 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -111,4 +111,9 @@ struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
 	return NULL;
 }
 
+void snd_soc_card_dapm_mutex_lock_root(struct snd_soc_card *card);
+void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
+void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
+void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
+
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 21c14df1dad7c..d33c19bc404c5 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1386,57 +1386,39 @@ enum snd_soc_dapm_subclass {
 	SND_SOC_DAPM_CLASS_RUNTIME	= 1,
 };
 
-static inline void _snd_soc_dapm_mutex_lock_root_c(struct snd_soc_card *card)
-{
-	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_ROOT);
-}
-
-static inline void _snd_soc_dapm_mutex_lock_c(struct snd_soc_card *card)
-{
-	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_RUNTIME);
-}
-
-static inline void _snd_soc_dapm_mutex_unlock_c(struct snd_soc_card *card)
-{
-	mutex_unlock(&card->dapm_mutex);
-}
-
-static inline void _snd_soc_dapm_mutex_assert_held_c(struct snd_soc_card *card)
-{
-	lockdep_assert_held(&card->dapm_mutex);
-}
+#include <sound/soc-card.h>
 
 static inline void _snd_soc_dapm_mutex_lock_root_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_lock_root_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_lock_root(snd_soc_dapm_to_card(dapm));
 }
 
 static inline void _snd_soc_dapm_mutex_lock_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_lock_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_lock(snd_soc_dapm_to_card(dapm));
 }
 
 static inline void _snd_soc_dapm_mutex_unlock_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_unlock_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_unlock(snd_soc_dapm_to_card(dapm));
 }
 
 static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context *dapm)
 {
-	_snd_soc_dapm_mutex_assert_held_c(snd_soc_dapm_to_card(dapm));
+	snd_soc_card_dapm_mutex_assert_held(snd_soc_dapm_to_card(dapm));
 }
 
 #define snd_soc_dapm_mutex_lock_root(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_lock_root_c, \
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_lock_root, \
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_lock_root_d)(x)
 #define snd_soc_dapm_mutex_lock(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_lock_c,	\
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_lock,	\
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_lock_d)(x)
 #define snd_soc_dapm_mutex_unlock(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_unlock_c,	\
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_unlock,	\
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_unlock_d)(x)
 #define snd_soc_dapm_mutex_assert_held(x) _Generic((x),			\
-	struct snd_soc_card * :		_snd_soc_dapm_mutex_assert_held_c, \
+	struct snd_soc_card * :		snd_soc_card_dapm_mutex_assert_held, \
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_assert_held_d)(x)
 
 /*
@@ -1485,7 +1467,6 @@ static inline void _snd_soc_dpcm_mutex_assert_held_r(struct snd_soc_pcm_runtime
 	struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_assert_held_r)(x)
 
 #include <sound/soc-component.h>
-#include <sound/soc-card.h>
 #include <sound/soc-jack.h>
 
 /*
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 80e70823383cf..3c9b9e652e62d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1146,3 +1146,27 @@ void snd_soc_card_mutex_unlock(struct snd_soc_card *card)
 {
 	mutex_unlock(&card->mutex);
 }
+
+void snd_soc_card_dapm_mutex_lock_root(struct snd_soc_card *card)
+{
+	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_ROOT);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_lock_root);
+
+void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card)
+{
+	mutex_lock_nested(&card->dapm_mutex, SND_SOC_DAPM_CLASS_RUNTIME);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_lock);
+
+void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card)
+{
+	mutex_unlock(&card->dapm_mutex);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_unlock);
+
+void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card)
+{
+	lockdep_assert_held(&card->dapm_mutex);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_assert_held);
-- 
2.53.0

