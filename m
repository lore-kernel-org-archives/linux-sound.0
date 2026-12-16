Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394830;
	b=ejkHjNN9zzykKC12kZeae/hoIq015DzNPilQNcPkQ5vCxYjy17or91YwOJD7I2PtG8vf
	 o5ehJ8jLJFtaJzI4sDZzlYiX6H7B5QnIjuhLLjhc/T6RSNN8KwoQ6/15rcmxtp2KD891u
	 tHUvgkRUjCwMVt7dMAilEmE17IyWBe5eaS5UKs4sP4ngkvyGm7wIu/NOx7TZSphMRqllt
	 wCu3Ip85ucD3L6HR5gGDN/sPhYNF++Mt/8DuDkP1/avEVoXdHJG8t0dSPy0GnCYHQjBWo
	 0Ui4zXgcxHyyGmex7gwFM+gS0NgL3tciA6pW7Fp+hljZC9lI6u/FbGvbuF4kRfIBQZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394830;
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
	bh=OMWXrcGAnSjmb/5PZbOi0zNXIuNAz2HgtaUza4IHP4Y=;
	b=J+aUbW5spzdq+L6lc+HiVs3qfLOdV9U02lwQVocwg4AlavGd9UeU14V73vAVIlSr+GCB
	 cXTzNW8Tt3/sXfilGv44WcxQWmtnmOMwsC8PPInJ27fvS2Gy+K8a19i8yWmMK9uIYINy+
	 lZ6FoGJspuvgTBvY5g5Fv1a5HhN23musDne6/4/elDd4oVhmSSqZbuE44TBcguvCOPMOQ
	 lColH6IzZk483j6m2ShzIVmDDg9c/8Sc1hk7+bKO/LS1QeZUlQoQgR2vFurjgjWaoU7Ha
	 KC//rwkMipuxIph7S7OfF6v8OxRR0+IwCCEFovaMbkFuNkHuEJ/j1Apkiz0xh+WLL6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NYkkm50B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.17
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011017.outbound.protection.outlook.com [40.107.74.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D07606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NYkkm50B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yp8wu+tJi+0eTn/CKC6lKBBIWE5FxxNACACtJXFF+BunDisiFthf0AK0cVWfCQCHqoW9KCDWJRhIdDSrOWUaET64WY+S+Pf4tA01CnXNDD873+MeFm5RVCj/IXSeeVjX0zHT7hhkPG0KxkVK75HGyHNqrbHJIEV/j2wPvMHbNFEtZhdSvXwbsvnupyekda9wqfjefY1a269iPoiq1mqNEYvlE284jOpcF8eERbB2NjtHKjJp/njbSitnllDgK/S3Yko+XvCQH9WHchbvjyDNJJM8dM0C6Eg+6L9dKLDyy0eJVN8kNv6DxP2XgY8H5wAJrctCVZbsONbLBaJMB2fmsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OMWXrcGAnSjmb/5PZbOi0zNXIuNAz2HgtaUza4IHP4Y=;
 b=uAmp7SojkiAUS2w4Fv3ICf2j/yCORo1QLME2fOojHR1cOf9JLbFm9QC87Z7zhiuipRah1RGdHeq2WF6QIPGZg5dNDz+9V7aMoSBzqwKYa5IAWBOS3x6pofklNYxMpjf3U0zChONFQcoab7yefp15LcsixYP3+Yjirirf1wMfEY4bz20+lP72khZZRFVIYsqLG02FBIW56IfR5UyJag4x/Lwn2Qp/TS7j75BTtIaechZfNJBT2wsilywtstu1iWT58aSfpMPZaFkI5WQ3SyXEPGcFkrepbJPa27qpmwOh8PWxM9bo7hUqG1xa82o2FmpPUI7e7fiLemwbiNj8Sv/Wrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OMWXrcGAnSjmb/5PZbOi0zNXIuNAz2HgtaUza4IHP4Y=;
 b=NYkkm50Bb4VZ0xKWlAq+1aKbsKot+3G68pH+G0VZsyY23WlAJx6k4EdNx4QF2yOFgOQ+G/95EYiPbNfYgV97ty4hyoBQTNN5SdYvbuC7wF7G5LiRqHkS270r2idZEat++5N3JDz+iXAeDgM/dG8vvBfXALuEHXjslMGesJfM1No=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:27 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:27 +0000
Message-ID: <87tskdzwj9.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 01/26] ASoC: soc-card: makes snd_soc_card_bind_call() static
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:27 +0000
X-ClientProxiedBy: TY4P286CA0062.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB16925:EE_
X-MS-Office365-Filtering-Correlation-Id: 784bd081-cdc4-493b-8eaf-08df5b2be9cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	tC6vSpEaoWh7rR2FuUXbMJ9s4x3G7HHheRQ3qarr2hmqmL/8ld+sT6R4qwxKECN2beBLCT6MopZQ68pAU1P9Lho/2a6h9O+v8EKSyGc6EACHZCAe0RyvOM5M1qFl0wqutMJ/6vAgaGIn9EfF7hF6G59E1wiKq+5IR12dT6dIyLQiV/PGW+sbv+nSwxr3HyRe90fU5VTTsD4VrEP8j+m0a7NZogd/QTAWRoYJ6+Qn/SzMrKMc16D0taBvwPMXvKe8P0JShHyYTP3W2ENdZ30uChUw415ApbKsgGk1ptxeIzwO18dmSOHzV22CRN27QQ4e5+sVjC4YyCCIyu4ExcEAWUykWSlPDBCpYU/2vkAZx0SW9Yp0opcKTfdeor7hWzWR3eDopEaIX4E5kZP0PMOoOOa38yCLkGyit7FTJyI3V46IgU1zhyeZLaZum5v/Wp0sTh7HRk5vW67YZ8f9Bd/e5+ZGLAxzTVSbIwKsV65Y9PLMDAszccTgjejeTt+UPc3/lmVCRqj6sKHqv/tOFlgSbR8LYD4Nh384XZWSAka0zob/+j4Si9E5R2wWTq9t5saweNZcaP7iyK3wrtNjhFPj8mlkPBWzEgJl7RfninThYVXj97LLr50oUEEY9Pjo+jEZG4bV4xP7r3x7YDqqkIrtXmc/388gHD+5VZRqpLRM88Lwwqq/Ap9djMxYxCL3edwAjPwd4ITQJGV2JaOhorz7YN6AiA1wBW4V2Z/Z4wCmgrE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BVM2UB0IDLo+t3i5+yXlfZBlZdI21p9aIVrbmvN1LB6MMUzQ9c1afAprMZ1q?=
 =?us-ascii?Q?ksDcKUEsRt4tKRmSNR+BRoUxkXAMX4GUOI7SNeE1vYvsGkJDu9Eh5oD3bHhj?=
 =?us-ascii?Q?Xh/4AAloFJBl93suFQVQNa4XxWVFKcXFEqO1BOpHxZZ8wbHAWu1XzXGACKW0?=
 =?us-ascii?Q?JYuQf5jm8skdkaY9RcOVCtCtOPGPvPVGXGX3Sjja10m16EgoEsROG0d0fylE?=
 =?us-ascii?Q?EUfRMgyDgJwL/zQ+NcDEj3LK35PXR0RheW6Fdbg7YnmPYt1i6/0YAFoDcJkh?=
 =?us-ascii?Q?byLiX6XAzjOLAybdkWeoXyNO+sMK3kJjv2nY4NXDioXg3mh51v3tfsJzZiAF?=
 =?us-ascii?Q?M9arHd2sD6eMx23kDt1JicGFwSo58JFsgauSsa9JS5VU2j6uT1jdypJQ/ytQ?=
 =?us-ascii?Q?IG8zJXIphQ03QQhw2yxA7Ua94SVo4vq1l8/tx637tk4YiHD4T6VMLkZbOhOB?=
 =?us-ascii?Q?FbrVGwmvTBpL8r0nivaivFrJ9pVgIzUNWyqAcklF6Y9ajzlt6sY6+IC4Z0wE?=
 =?us-ascii?Q?FIRkn5gSLPrCSXXNtTfDqRKhlfEDJAjZaUoFCWF8PlhEVn2UB73NMBHRtbGe?=
 =?us-ascii?Q?Vy2Dho81CirvdBojAqwXw6dSKdiiUNw2jQNyGVY1ApS/eQkqSXacWZOPC7r0?=
 =?us-ascii?Q?NoWbf1BoIlPjIg3B4D3ABe8UDSuks77VLWocNGK9T5JbHS/mr3UeX47iR3tJ?=
 =?us-ascii?Q?Njo5gVarAB4sZ4IL3sxzu+QJFQqCFHZBE2oGhpCZj3yZBrDUA6VkS72siliV?=
 =?us-ascii?Q?nGRcGVt2iMsAljLrAryhhEVACkSp6+MQq9hSf0KgmoR8GzLMG5lDL1C8RHpw?=
 =?us-ascii?Q?OfqlO9mjmjvX0NXG9ncd1gmaU0ZWPwpSqV7fKK/uE0bfIX5IlXXZLw4V6mTa?=
 =?us-ascii?Q?cpo8cwNNF1JbWM1Bamei6qT44GLr/9T2Yz0nUze4HFc94Cj55f40wzBVbVW1?=
 =?us-ascii?Q?DQP1UB8zZipQMqyK+cxUlxNfA9W50AvSO36eP6ana5PNLsto9mgk1c086l21?=
 =?us-ascii?Q?0/MGsp0oudKAmSv7IMRf7Al1K4nmV1qunQ8AG9COWrf8CUuvSQaohihSohFM?=
 =?us-ascii?Q?ACROCh418LY3zcRHadZxibFQ6/a0aK5BG83ASSwLoNlIPw2MfrfCe4W3S7Rr?=
 =?us-ascii?Q?1ed9SYz7C/ahSyRE5mXkoO9RxsYX2+nAhmIx8qL1Rey1RVoDpccTbOYkiv6U?=
 =?us-ascii?Q?xZEZt4649sxNSezmORf3zSz3+i8kxpJHz64u+eYiGOlz5J2UKk5ghD4DBWV5?=
 =?us-ascii?Q?IfnR6E5mUdsAEHnoqw6BPs+SAmDvjx4S+h7lhWSJklbCZIeVjqZo6AQ9gq3g?=
 =?us-ascii?Q?/TnekKC/NKobqjzaBVh5WzdiwCYlvZ3ilnEhTZ6pihqxah0FDknV6YINMQ5h?=
 =?us-ascii?Q?tPqJAnqvzi9UJ8q/vNqFz7jr6xtXZmIuRl65O59DVNVOCmsvxzRxkN4Yr8mN?=
 =?us-ascii?Q?oR6WEfUM4buGsZW1Ww0HCq0XyZG7npfqstYKU3Z+uYHCfhNiEjSuThzItO2G?=
 =?us-ascii?Q?ez21EEkNemp2h7QLroVU2aw/y8PHNOEZqcXneUx2Na2cruQtzAoS+QoeryCb?=
 =?us-ascii?Q?JXIwKzxEGSCviqhNIm0qoxSWUbbq2M53QjaBCsRGiXs9x/WnQEhEXtPXnm3o?=
 =?us-ascii?Q?ssBC7VR3pU6HAKfKBg7xmJUQb/uzsuYilhacUefcTWqBBvU+Lk+/25J33Ek7?=
 =?us-ascii?Q?wUmazpnixrmBxVjGR9Iewjet5uzCOqG512Uw5VQKjzqFg95l21tPsHFxr795?=
 =?us-ascii?Q?arGA4jFd36JFD/jbYrO/tRaRwphuwIw=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 784bd081-cdc4-493b-8eaf-08df5b2be9cb
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:27.4695
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GkaDOASmVvWGrcp0teUqQStBIzNYSp7hAap35kdC55TgkHwDUB6yPzU1flijh8dAqWnA/w5bpoitFXMRNeA9h0T7RP5H7/sv+4W0i5v6vdXWftEsN2Ymzbcsh0BlhIrc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

Now snd_soc_card_bind_call() user is only soc-card.c.
makes snd_soc_card_bind_call() static.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c     | 18 +++++++++---------
 sound/soc/soc-internal.h |  1 -
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca..0cffef9c1c7b1 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1122,14 +1122,6 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 	return ret;
 }
 
-void snd_soc_card_rebind(void)
-{
-	struct snd_soc_card *card, *c;
-
-	list_for_each_entry_safe(card, c, &unbound_list_head, unbound_list)
-		snd_soc_card_bind_call(card);
-}
-
 static void devm_snd_soc_card_bind_release(struct device *dev, void *res)
 {
 	snd_soc_unregister_card(*(struct snd_soc_card **)res);
@@ -1158,13 +1150,21 @@ static int devm_snd_soc_card_bind(struct device *dev, struct snd_soc_card *card)
 	return ret;
 }
 
-int snd_soc_card_bind_call(struct snd_soc_card *card)
+static int snd_soc_card_bind_call(struct snd_soc_card *card)
 {
 	if (card->devres_dev)
 		return devm_snd_soc_card_bind(card->devres_dev, card);
 	return snd_soc_card_bind(card);
 }
 
+void snd_soc_card_rebind(void)
+{
+	struct snd_soc_card *card, *c;
+
+	list_for_each_entry_safe(card, c, &unbound_list_head, unbound_list)
+		snd_soc_card_bind_call(card);
+}
+
 void snd_soc_card_mutex_lock_root(struct snd_soc_card *card)
 {
 	mutex_lock_nested(&card->mutex, SND_SOC_CARD_CLASS_ROOT);
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 3bfa4273d704f..57d2e900d008c 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -34,7 +34,6 @@ void snd_soc_dapm_suspend_resume(struct snd_soc_card *card, int event);
  */
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse);
 void snd_soc_card_rebind(void);
-int snd_soc_card_bind_call(struct snd_soc_card *card);
 
 void snd_soc_card_mutex_lock_root(struct snd_soc_card *card);
 void snd_soc_card_mutex_lock(struct snd_soc_card *card);
-- 
2.53.0

