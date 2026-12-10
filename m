Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880783;
	b=yv3/40XIqh+JVLdVNTJcbkIB6hw6i0XBMMZBx3GiFs4h8wwu89/d8yY6KwtCrrExidcC
	 04xsE7phkrJ779YBe7vSiclz6kYQfrWHWggm5wvXRR0Gx6761Z0Ub3aN7S1bFZGHCnIR1
	 zeC6Wf+md7dTxZIx2hQdqBSi+xVWkU0dmEStv1amgSo5VQtbOQxgpuEJznD8GW4mNuzHy
	 Le9x7o451TsRWssUMn4Kn89MyML8qEMke4TC/nczLOiIz4x+9j9jtw6/wisrHZR9rgOWq
	 HWzum9nrbQfYkUAAZFNqWFtcgvB/RpK0T6aH4cTor2tZI5hOp+4h5UiKE4klPovMEHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880783;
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
	bh=di6ZhjcLD56TXWbw5pt/+uacDCJvwf1P3ryHjh6Fvfs=;
	b=PBZT4+3myBD48y8SP/cVbaGDmT/XpYjazYMEOwRB2khUTwXwvEOSC/DXdTlJO7kIYTun
	 +wOOnyyP6GB/IhmxXa5PBMr4YoCGsFHHl/Ovz0FG3LO/JunjhnRgTVDzK7stWh+aN+aFG
	 1MyRnk8gu4vrL+amLxpWde/G9/mZQbQAVG4GGYiQMZWATLfyP2dvqZVY3gn6OV5lnRAuL
	 FGu68HNV+ln0OuGxHIe4bkMwy3KnBLx0uYekiPEFm1sF+AVrKaA1kjD/zQyN/tvsJOCni
	 Fh/3HDnS6UFZEJJGJFkJbhU+AK3H0CYZGiI7jduJ4zC6rut+VxGD0scy+zdrp8AV74g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ee4yhCAF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.27
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010027.outbound.protection.outlook.com [52.101.228.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58576606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58576606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ee4yhCAF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tl703gMbnylEZCGa/FlagfM0huOVHdo2CHy6kdMPfu5NJcY5P1KImr4ifDNmCZph5MnTDH5tdNx/e+ElMubXfzNbQTSKMep00hnR8TdhpoSiSPCnFGlxkd4NlP/F7MDQHsBeMLku9DlP+VEJ4gH/ju/IMToMY9LKCzfURekWZ2t2o75h00k0xsVIfgH5p2Ry9KseKVZm3oXIeb2M4yNyrqLMkZahWtTyKyT1kVQsmPWX2p39qorzGq1TEzlyeMyM8EWqdox/PJbSyiGIJ+h8Nk7xYOsh+Ksu5w4nA91ODGx73iT8oeTNnGSEgFfxRKJ2doESTCq7zOiWhRwbwTnvgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=di6ZhjcLD56TXWbw5pt/+uacDCJvwf1P3ryHjh6Fvfs=;
 b=cCSzsfZZCus6pK0uoTD3SNQIMLoiZ/yVluYwR8vEAfcsAptrtlWwthZcJAOiL4uWzLHLHxPICceAq0y3R7Vo1UPLCnMT66xmVKrDRqnB3aGY5QneUa8CghA5L4ZV6fwybOi36iWXlDUOOTYksNsNdgq5ypfGtH31sT/uRlohKQ5P2c3SZrP8x0BBUM1VIlAxvBdePlf2j8jzjg0NC7JZsDA8wjb1btccr5s0SGqCtbs7NHcIF3h11AYQBHbF8hvkwWaW8PA8m2k057chDG7bMU21Ex3nlzwVjAznktpEIPjLduljmX58/57FkOlj3pRnrAr3cuWvHjVaJJxzu7P3Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=di6ZhjcLD56TXWbw5pt/+uacDCJvwf1P3ryHjh6Fvfs=;
 b=ee4yhCAFATNjfu/0Omq0GKcbjkEEXsE52sOvJ0c8yvnOrRSJrrdWGDTi/9sHjIBpND0h4ShJxSOxPr8vK/TQ5v7yqGiniiO0UOPEqcn5mlxNYfCLjEGXXW207BL1SwEtHI8VZ7GpLcnccVzdOcFxl5ls+z3ZGmM7i0YQAShxP5I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:33:01 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:01 +0000
Message-ID: <87cxr94s4z.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 14/23] ASoC: soc-card: move snd_soc_of_parse_audio_simple_widgets() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:00 +0000
X-ClientProxiedBy: TYCP286CA0360.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 60889481-74d9-4c2d-3c3a-08df567f0e43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6uiL19h15s8gMR4FpzAqx4AfZGPpuKaQ7r3pjzHWIQRUEJ4DpnEMFGGJeFnFMK8fkuVGLG9dNXrSvLCGdtXiZO0Y/hvVpaGx6DGk0VXsEA5JQ8HT0InawPIs/oU0/xPuAIZFWUm/bW5XlNPVRM37c1RK55dgKN1RDCIIgB0c+7ETgbjAIjC0Nz457OqJbX6XsdfEkuFIjlGwx+LhRERCYanSA8FLJLXK+iB7MriqE9W1JVHMtLmfzQ6O3u5P2aiR4W1gjP6gk6A4uBvCL8ms5UHlWbIgJndTw1uF08w9+/l8Id02j/Cnri5J9t9i1SSnU1pwG2/zx7FdOeQ1HXpHF6Ro8M3h7+OnXrfkSXpsZDr2U+GykXOaym6od2a/IRacDE2Q/WLycLYcvQtbxUKMI0GHlM0YnIRuzXHuuoBwSqd1iNQR2bxstq1cuo2Rt76xtI70E5mGScXi28hi5C1syN5uDOaZHH/uwwQ2rxBK7WrmAOS8ZZLX5urGnDaoFOMfIlqpWvyUrLIKzIuhgJlR3LIXYp48kGRMJP4nEbBcmqXuWwQUy49hUbnLNNd5CvzbKx7xsYPICl6O6yl3aZUibnG6RAEDI1nnzRdPX85c8dENSXPqL/+GY8unJWE1dPFK5f3vxlOUVqL0ssyHPW0jKsWZrGmTp9t7kiBuyd4hmmGLNh5h/RV25NhOWI7hCo2AGfnz0zfENluHlMmX8MbuEe/BUaNn38uUjbMeZNq50n0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ND77lqRTdRDDs6f4zQ3HwXUkrc7JdESfZCj/i380ABiZIVPJJVeddM4ebE6N?=
 =?us-ascii?Q?/8/k7k55n5w81S88WdAgy+J8WP47NBDJpLdjXZm/tzP+zKUTN4f4WTRoNCyX?=
 =?us-ascii?Q?xR5pqRptdOZadrHc2iKB4ThO04znN79EXENi4V5l2Grg1gbmArXYGpsvL7Pw?=
 =?us-ascii?Q?2550+7O9IEQMlNbQ8vqwh7XyMdCTCzgVfhc1bGX5gHU6rA+SUSIEHu6yTfm6?=
 =?us-ascii?Q?A+xldP91o9avzC3S2T3v2JwvmMQwkGui7CBBUh2Kc0I2O5+t3J9Z6OqNFWX7?=
 =?us-ascii?Q?BCfYSB7/6OcDVFcf1+bG3rhqTvG7W1GbM/NgIl/oNrBZDznx4XvTEDa0jedQ?=
 =?us-ascii?Q?VPm6H10730iAr4dJcsIm/qSnz0HwYQR/c/iOyjI/1GKI4wZDfszxZvyD1pw6?=
 =?us-ascii?Q?WPiveA8Usd43+HbnWbu+9D30MCvBa0B0IAHSl+DZisGIP8sPhZhF2rQgADAK?=
 =?us-ascii?Q?Ggj9bXSydm7z7EsCAdIthpRjQ1yVOQnn8b6rDJQriV6Ac60RPg2pPCZTAKVe?=
 =?us-ascii?Q?FGiMfR2rHCNGc+7RTWVgO1wonFMDF9S2ctheV7MJWYd9057XnOSE3us7V69L?=
 =?us-ascii?Q?vQgHFbUJ0m6cbZgsXDTZ8qkLXmejow2sMfJhVS2UboNWfNfOv8lmBSTVHEJj?=
 =?us-ascii?Q?t3as7nKx6tcOhVoB2NOaGr4lZ1ooPNUtERDUOdh1vvpq+Db2u1olDnhIQ3xq?=
 =?us-ascii?Q?ACHv7hERdc6/aF879Rb1ZnXArxXn0iGXNatz8DTMBkerP6l8s+V74Oau7lYQ?=
 =?us-ascii?Q?7u47jwJzTn70njtAoeKr8PS2jGV3lfNHMquGbwoMPuid9zVZtCT+dP7NuhoM?=
 =?us-ascii?Q?yXONuFSXOKbJEl1USacSHptEbiaDaSbJm/Cjt41ncN/TnvLhhFA1Nx/laKiW?=
 =?us-ascii?Q?5O1cSqBBpdzCxmgMDX+qKQx37wuy0wHOkjhBpnJZmrQMcS9CqODVzU8o+3on?=
 =?us-ascii?Q?LiP99JnGowsK/fdfVNP/L77s4m3uExtCa1CDDGyX7SofPF72xcM8z5MZJGrA?=
 =?us-ascii?Q?kDC2kp9FlJhjMyKdD4qSkdq4WqYIxe1R6v+LKo46lBGf+sCGaM/tqc2EknrG?=
 =?us-ascii?Q?2jjRwAbIKWJnXcWFQJ4jLLIqNHfuElw29kVyP/bYaXY27VV0W4abOEZrT6f9?=
 =?us-ascii?Q?+Q1KHyBZSrhbjtKgF4bcfRQX2Kv8L0vGv7mqmLsqHIWJHQ8XkNRCj6w5MjtZ?=
 =?us-ascii?Q?qGfb2C5/jy8bdSJNY6W9iHz4kp6Iyl9Ofans2/BqY8JzDTCVQzLU1ZIKETVo?=
 =?us-ascii?Q?3D0YzbTOdkNZCWhh4MdN+Y3E8DzzMfJmivepEsiO7jcmxEV/JN/j9KFrt3mD?=
 =?us-ascii?Q?up13vyV+Vk6XOkpEGE5i4/vb3+cXIPuFVueej9/z+AAcvBn6XOQd1aJO5P9j?=
 =?us-ascii?Q?QBl+kqlLr3APWSzB2L3A8V6sfhzFxQ4YebWfJVb3mc4uPaW1tad4bOc53W2X?=
 =?us-ascii?Q?Qy9FbKTICvtqtUqPe3EmzVsXgw4ZL5LaVS1ex5O0yVOE4dhpvHvEgrXLlCYl?=
 =?us-ascii?Q?B4SbdqTAibXrEZ90Wo1FgS7AfVdSYF9gh1P9Mw3aT0HoePfz0I9qOhoNqmYx?=
 =?us-ascii?Q?BPUyxcdzzlHkVk+WyzKBxmsKnR3yptAgxKYqEKENn64h7mBJPv+5lmWLgIC1?=
 =?us-ascii?Q?DqU5vvNuaNPCgIHeWBLdU20QD7MGJeYGuuDwduJOV23jQZ5Sx7aSUSdrg8y8?=
 =?us-ascii?Q?rugV2p5nQIhbAbdAwra5XwuFNFdxtikLsg7B/9QOb8twvZ9P6aS3BOrCqNwg?=
 =?us-ascii?Q?k68l/s53kOJv3Lq1BAzM7nnFzhHYUTC7yOoXiAbwLqUvak6HkRbM?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60889481-74d9-4c2d-3c3a-08df567f0e43
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:01.0692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bjP37iFkRz7ZDrjMVS7bWRCvCfUs4gVRex0KEcFjd2bnpD+xi59RWWO+PFpv7YblTpAL3xpSz+VtLVm/cgIh76PbQRSjQWo0sWWTgCy6E5vRuBF2LPEd44w1CFQV9AIb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_audio_simple_widgets() to soc-card.c

It renames function name
	- snd_soc_of_parse_audio_simple_widgets()
	+ snd_soc_card_of_parse_simple_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  2 +
 include/sound/soc.h      |  3 +-
 sound/soc/soc-card.c     | 85 +++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 86 ----------------------------------------
 4 files changed, 88 insertions(+), 88 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index b2ba7b6cadf47..177f7f58659b0 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -48,6 +48,8 @@ int snd_soc_card_add_dai_link(struct snd_soc_card *card,
 void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
+int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 61373e672f1fe..7bcf4ba86d520 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1276,8 +1276,6 @@ void snd_soc_util_exit(void);
 
 int snd_soc_of_parse_card_name(struct snd_soc_card *card,
 			       const char *propname);
-int snd_soc_of_parse_audio_simple_widgets(struct snd_soc_card *card,
-					  const char *propname);
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop);
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
@@ -1417,6 +1415,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_add_component_controls			snd_soc_component_add_controls
 #define snd_soc_add_card_controls			snd_soc_card_add_controls
 #define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
+#define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 365393d3e6386..d87285655dad5 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1325,3 +1325,88 @@ void snd_soc_unregister_card(struct snd_soc_card *card)
 	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
 }
 EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
+
+static const struct snd_soc_dapm_widget simple_widgets[] = {
+	SND_SOC_DAPM_MIC("Microphone", NULL),
+	SND_SOC_DAPM_LINE("Line", NULL),
+	SND_SOC_DAPM_HP("Headphone", NULL),
+	SND_SOC_DAPM_SPK("Speaker", NULL),
+};
+
+int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np = card->dev->of_node;
+	struct snd_soc_dapm_widget *widgets;
+	const char *template, *wname;
+	int i, j, num_widgets;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' does not exist\n",	propname);
+		return -EINVAL;
+	}
+	if (!num_widgets) {
+		dev_err(card->dev, "ASoC: Property '%s's length is zero\n",
+			propname);
+		return -EINVAL;
+	}
+	if (num_widgets & 1) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' length is not even\n", propname);
+		return -EINVAL;
+	}
+
+	num_widgets /= 2;
+
+	widgets = devm_kzalloc_objs(card->dev, *widgets, num_widgets);
+	if (!widgets) {
+		dev_err(card->dev,
+			"ASoC: Could not allocate memory for widgets\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_widgets; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &template);
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' index %d read error:%d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+
+		for (j = 0; j < ARRAY_SIZE(simple_widgets); j++) {
+			if (!strncmp(template, simple_widgets[j].name,
+				     strlen(simple_widgets[j].name))) {
+				widgets[i] = simple_widgets[j];
+				break;
+			}
+		}
+
+		if (j >= ARRAY_SIZE(simple_widgets)) {
+			dev_err(card->dev,
+				"ASoC: DAPM widget '%s' is not supported\n",
+				template);
+			return -EINVAL;
+		}
+
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1,
+						    &wname);
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' index %d read error:%d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+
+		widgets[i].name = wname;
+	}
+
+	card->of_dapm_widgets = widgets;
+	card->num_of_dapm_widgets = num_widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_simple_widgets);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index b2a4f46c179f1..20899cf5357f4 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1332,92 +1332,6 @@ int snd_soc_of_parse_card_name(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_card_name);
 
-static const struct snd_soc_dapm_widget simple_widgets[] = {
-	SND_SOC_DAPM_MIC("Microphone", NULL),
-	SND_SOC_DAPM_LINE("Line", NULL),
-	SND_SOC_DAPM_HP("Headphone", NULL),
-	SND_SOC_DAPM_SPK("Speaker", NULL),
-};
-
-int snd_soc_of_parse_audio_simple_widgets(struct snd_soc_card *card,
-					  const char *propname)
-{
-	struct device_node *np = card->dev->of_node;
-	struct snd_soc_dapm_widget *widgets;
-	const char *template, *wname;
-	int i, j, num_widgets;
-
-	num_widgets = of_property_count_strings(np, propname);
-	if (num_widgets < 0) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' does not exist\n",	propname);
-		return -EINVAL;
-	}
-	if (!num_widgets) {
-		dev_err(card->dev, "ASoC: Property '%s's length is zero\n",
-			propname);
-		return -EINVAL;
-	}
-	if (num_widgets & 1) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' length is not even\n", propname);
-		return -EINVAL;
-	}
-
-	num_widgets /= 2;
-
-	widgets = devm_kzalloc_objs(card->dev, *widgets, num_widgets);
-	if (!widgets) {
-		dev_err(card->dev,
-			"ASoC: Could not allocate memory for widgets\n");
-		return -ENOMEM;
-	}
-
-	for (i = 0; i < num_widgets; i++) {
-		int ret = of_property_read_string_index(np, propname,
-							2 * i, &template);
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' index %d read error:%d\n",
-				propname, 2 * i, ret);
-			return -EINVAL;
-		}
-
-		for (j = 0; j < ARRAY_SIZE(simple_widgets); j++) {
-			if (!strncmp(template, simple_widgets[j].name,
-				     strlen(simple_widgets[j].name))) {
-				widgets[i] = simple_widgets[j];
-				break;
-			}
-		}
-
-		if (j >= ARRAY_SIZE(simple_widgets)) {
-			dev_err(card->dev,
-				"ASoC: DAPM widget '%s' is not supported\n",
-				template);
-			return -EINVAL;
-		}
-
-		ret = of_property_read_string_index(np, propname,
-						    (2 * i) + 1,
-						    &wname);
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' index %d read error:%d\n",
-				propname, (2 * i) + 1, ret);
-			return -EINVAL;
-		}
-
-		widgets[i].name = wname;
-	}
-
-	card->of_dapm_widgets = widgets;
-	card->num_of_dapm_widgets = num_widgets;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_audio_simple_widgets);
-
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
 {
 	const unsigned int nb_controls_max = 16;
-- 
2.53.0

