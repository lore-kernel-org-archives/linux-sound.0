Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212100;
	b=HG6XC81oIxmR7OUia8t42hUZmRM8d3LSSIqrmPWbBTtYiZUV3dnt1BfpNE0TS+3i2XYq
	 hj2jFwwi2p2snUF5AlcLFdqGjkbQGcSIdhYMF8A11ezVsX1Kw7hbajetmOPzcq1Nd6Kp7
	 Wm7IKgAIhZnT/1numxL1Zv10QybbL9lpgAfq47jy0oJ3MO9gQssm49E2WgNxeuDy08A9N
	 H7eLSh5ErgOF+h2xVqFoGCJslaRHyPwu4sMIHbrdCf3elRiXAzJD8VhqSZSkyuHIImILM
	 qEqecHddx52S+Ay/qWkTuOAf0aslgTVENX/+AckMnmrWQuYnJiqN3THOXs51kU3mamg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212100;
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
	bh=Lehlz6jKDHDYCdxj+dspBJwWNzpuVSXpaEBB5Lrfqls=;
	b=CERmOMyT8Ayf18CGzecLqzMT5rTAx6yY2BNimAXYqKWnlocdrE8y+AW+nQVmDRlkC0Dd
	 I+gqgYS0KAyaFcbg9sRIxB3DPizZtyRnmZTN1VS2JbKbVDICek5XnmKX0rkS1uNLo7Z9h
	 juXjmpX6mZPNZcGUg3xyTgkCsSjpXuQKScfm+BQEcMgn61F25rWYY3rGG+KOOpq/ktcYa
	 uU5Ohy+vL5ZX/qHLMmPou9UvWVrXAFsg57Jvy2NMo0onJHlqAxD/dsQz7hHtiSVodmz3q
	 gtDE7PP/k37KqiGJYpSVo1ArNkvAxKusHw9sb5KT4oR5jGuZM5L/7WGSFp0G9zZCxmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Lytehc3L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.55
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010055.outbound.protection.outlook.com [52.101.229.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9C8606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Lytehc3L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tIBZegH2urZgm2mPwaBQdtLs3WzONnThw5cW7mX39pC4e/xqh0B2sAarHweOw3OvlpeJT+x0ClmABJj9OFKsg047d9G9/kOUY81CyoKsbqX0Z/yOkhbt9axnffpVCliviYBpAt8ShrIklp2kOlU18aDHe12hoTs7Nhd/M2XI8JwOCIr7KA9zifStCHIXq5lERkyrQ7y2S7XbLNE8NFl9pn3ZyZM+UImwTw19eIVGj7LGv8uw/cyC1ADCS3YmP13sLvELcHIByhi/QkYce/4YXWJqmDZtK4rTVyYudmFjO7UsL4VfixNTye1uYddGmjTPh5XYxChptJOCUzQ43FIn9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lehlz6jKDHDYCdxj+dspBJwWNzpuVSXpaEBB5Lrfqls=;
 b=I8JQb5Fxs8R4V3Y9YcNAokuoT/hq31XrmjzHaV1rs2P3xXVmaHxPblcdPntYaj+f+KKRgKBb7qb8d3O5mhE/Q2dYYviw1BDoK26Ce5A5MleOfVIB0fswH1Dm0x+pG5h8G7s2/9pmDgwhBfTE29HJwn1+nWWrjzaST9iJcjX/DQTrXxFMLu1hrIE42MzhFRuwBQnR0sVRFqrP9Jk9sgd8sy9va9LM1ID6i6gTO7ED3cBNbRVWj/xBTRPN/BcmrtBfsVCKOR+TFEMDupOyV2KGkXGE4uFRFhOQk+MAX1EQu9BBkkXA5wKNXsRsM43Haa4ikyLYzBxVECVNhDjXSGE0OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lehlz6jKDHDYCdxj+dspBJwWNzpuVSXpaEBB5Lrfqls=;
 b=Lytehc3LcI79YQ/khalS2X2+rZfv3aRZ5wZvwsSzokmnXSEeiD+fDKhXPCAX26r+UtY82AO9xE7vBzLjmIfYs/dTgUy2R5Wa3ZGvXx460JMIncE+c2oRGnRBECfAwDJ6h18HJ0dY6HTv9r2aPSvAiazbaMCALzHkIiZFXsGSEpw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:58 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:58 +0000
Message-ID: <874icgbq66.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 22/23] ASoC: soc-card: move for_each_card_xxx() to soc-card.h
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:57 +0000
X-ClientProxiedBy: TYCP286CA0180.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bda44192-10cd-494f-6ead-08df5982769e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	2DvuhOuWY6n1JkbnNmmWjvv/Nxf6uDqIHM6QGvG9CPMX9Muxkb4dMyGQd1cbsYJC41+7GpwQRe2v6AFlV8henkMWEmxdgo9YDDzyEs8Z6Zt6uGxXOO+CzKaMbchXfg9TQZXWy12AESzuwxXCLWuA1Ok+4XsHeo4Kc9Xkwvoaw3yg7JWmEvpRJme1sXDKw4ltQylneTMG2S62g7OD68nCeQ1Ue40T//JzxMYdELvQ8xZtGQ7vFDIRgHqwZd2xRrarghuhTWgk0mh3ReO/aFtkXG4aMrJusSX1nLSA2nG1ZNqBU+OPONQD47gHSvDBGq42WAq4g5Kk+eqauYkAncuOgi/psJqOd+bgaVCGs1XoyDg8cwF6kgiBb4EBTZiDaGxkX1+/3Br/ggVDRzuB6j3XuM25AXwqCAKvcKg+bFiz2Dd56kyw4T1WVv7hSQzm9KLC6ALluAUiDRZuGUgCvFNktTV/NunCTPR+JPI9H9Z8jrJT0Ni8WhiLb20a0jmHHzMjroopW0L0d0KUQGqbq42Wi+EXZzJEprzVe84afjX7sEYgY8XFDddpoTeMt797zBFFboVz+zF3iJhjPCOo0A1+uVga7z8EQQ3q+OQAfNaKXVXjlwS1N3bq7RvKqX+SnDTvpEMiFC1EYKz+Vtnagfo+pPvSaSyRNjpQf+Awnn9Pef7r47tf1tcy2BAbd3yUNEB2Y7tyfCn3enbIy2XCTc/S8l0yuEZPtQcur2rt2yM0ucc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Lz1RaYjmMujNdCn8FGTX0zduGNdY2oR1lyxQP20q2pRsS8aSJvBv7ixZnSU1?=
 =?us-ascii?Q?RV2eb96x+emKHOksAxX1S6xrwoM2MJ4XabiNwuLic+sTZUCuHrMzl6xS2wR5?=
 =?us-ascii?Q?cLZTvKtm+hGv4NzYLd+woTOtvA3Ex8AJqiHtRRRWe7idJNyLksOM9F6yeozw?=
 =?us-ascii?Q?nlyF6wb8jjzEsx8Ynyv+Sy3zVDS21HLQrzKokXfGDrlub+EcTiXSn/JHRRZA?=
 =?us-ascii?Q?MZgYSl6CM2K1Bck0EyvTFF/dTBla9iUZvT7FYWvk7bXmNFqlhx1qgVMdrdFy?=
 =?us-ascii?Q?MydMQlH95/yjHm+P1HlSZg4tuG/DPXVVQRFDuLzj9Xcg4QXmfN12bI0HWrVT?=
 =?us-ascii?Q?lvowZw3nnd7FHFKJyxWaqOW2oFyD93BgiQjxMI+pu2rPbjzvbCBWhjIsdkyq?=
 =?us-ascii?Q?d6vfarQ8e431TbdaxKalsgqt9GiV5S/dbDqTE4QmzonAI19Pd0vhGqu9RumZ?=
 =?us-ascii?Q?kGCAgD7otyN89YgQpHq7vba+SBwRL9jOsCsXHoa1dcXB3uVaxhRd/DBal6/e?=
 =?us-ascii?Q?eKmrAsSq+klkefpuzuXiFkV1CkPPXzK34/+0EnpmGltYnTiBW+0MJ7KQlGdd?=
 =?us-ascii?Q?HdJwtps1dCM2CVVvU6IiX8Y4hWSFDJK9Xst1+w4lkum2BzbVzz64JaPDdVgw?=
 =?us-ascii?Q?Whr5kwhQU4ycvOjQjJwYV4dJB1UircB4X2j3FZugVYIT6sk1Qm41p3Z+ynWT?=
 =?us-ascii?Q?DEn4nM7YSVqGSDUKU7+Mvu2GyT/LhCplzvzQcTJ92mRMKTiSajzmx2OtdxIE?=
 =?us-ascii?Q?AJqgyCKEcSw6RbwexZmqOOL6KO3vp56rR4mzMpF1eWz22ryHfLrn6nV7Ww+R?=
 =?us-ascii?Q?vceiUqkTkHSYgnB2a4CLT5mUwz3NiBrM+pOX/yiLXIpChC8qjrARA6upbhTx?=
 =?us-ascii?Q?Ilcp6BqNvk50oB6wmW8/pUwOhXHGGKSrKNGPwWYVS05vurXDKUf97KwRFkCj?=
 =?us-ascii?Q?HhitQwSQy7zf0piSt7AAzOj1CzVBXHbMIPk/gA+wMxmQSOqb/0oBKtVTiFVZ?=
 =?us-ascii?Q?sjDuSrfzp8NTXMjDg8q6gFOvrRggDe/SRpsHZ1rwX5048E76us9H5nrK0rG0?=
 =?us-ascii?Q?dNaaBM/m10NgyArG8EpEkSs/XUPblXNtns3c8vvFAKL8mefmo+Hj1l4De+FD?=
 =?us-ascii?Q?9N/dIS+clRo0FvX3X+mCCa/YUhxihKktwwn4lkygtA/MoQPs0nTH5uUZFhOy?=
 =?us-ascii?Q?nl5B91kJWhW3wx30SRSLE1XX83jesQEG05RwjHqh+UOONqgharWyW1sVCgJV?=
 =?us-ascii?Q?R0DmYf3DmHid4Zmk2spLAeqagNe2JhYKNDKmmOrwsIdJw4epWyWmTZIMlU+H?=
 =?us-ascii?Q?Dkap0JSYfgVmRitOwpINse9HC8qbp5XngjhXyTllmGSLH6wqDFQKuNxPYhMP?=
 =?us-ascii?Q?1PmUjFRE4av+sUVV4ollI7D8h3RGcV4BYE0NEw7PCUybVz9W5BCh2ReVoZlM?=
 =?us-ascii?Q?8syKCc31nPAmJpbDCUg9VzlT9VfS3nDN9bkWwhZEJHchMOLrgqcOBKYihLnD?=
 =?us-ascii?Q?40N8NBRXWc4IouewZ/HyigqgjDtlLbMMzMFUM2KfRNy8HElzqaVQknvlnhKk?=
 =?us-ascii?Q?VC/GK0bLxv40Onbg/C30rJlfEQQzZAmXQ58fllEcaGmrPTSDDmsiMDRuaQjK?=
 =?us-ascii?Q?YrI3ZKGxE5NqPYAFQhkMaxs5NBkjVHHHSHAhqoLahILBG630l+18JzHs/qj6?=
 =?us-ascii?Q?/Fguu34GlS7OPV5ntgkjUYzDSFLKZVrLEuIbzgAgsuhHK94ZCF+YgGHPawUq?=
 =?us-ascii?Q?sDv8FcfkhEyctnfGvdlm7u/yE1kYkTKPjwJbJIUgFXdSclwBLYM8?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bda44192-10cd-494f-6ead-08df5982769e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:58.1416
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3jNz6YksNKkMFVXRM5IfNt3vrXaoNkAh9wAZeEFVgRFtyKWWTXPMNR6PIDRDtnF0NfMXiuwb6Fz/W7m7tfLV2pli3pRm/PXuBpZlN8CeMB29APgqc48w9LCynW7yi/0M
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move for_each_card_xxx() to soc-card.h

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 31 +++++++++++++++++++++++++++++++
 include/sound/soc.h      | 31 -------------------------------
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index be1ae37336d77..711495ada8b64 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -95,6 +95,37 @@ void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						 struct snd_soc_dai_link *dai_link);
 
+#define for_each_card_prelinks(card, i, link)				\
+	for ((i) = 0;							\
+	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
+	     (i)++)
+#define for_each_card_pre_auxs(card, i, aux)				\
+	for ((i) = 0;							\
+	     ((i) < (card)->num_aux_devs) && ((aux) = &(card)->aux_dev[i]); \
+	     (i)++)
+
+#define for_each_card_rtds(card, rtd)					\
+	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
+#define for_each_card_rtds_safe(card, rtd, _rtd)			\
+	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
+
+#define for_each_card_auxs(card, component)				\
+	list_for_each_entry(component, &card->aux_list_head, aux_list)
+#define for_each_card_auxs_safe(card, component, _comp)			\
+	list_for_each_entry_safe(component, _comp,			\
+				 &card->aux_list_head, aux_list)
+
+#define for_each_card_components(card, component)			\
+	list_for_each_entry(component, &(card)->component_list_head, component_list)
+
+#define for_each_card_dapms(card, dapm)					\
+	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
+
+#define for_each_card_widgets(card, w)					\
+	list_for_each_entry(w, &card->widget_list_head, widget_list)
+#define for_each_card_widgets_safe(card, w, _w)				\
+	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
+
 /* REMOVE ME */
 #define snd_soc_card_set_drvdata	snd_soc_card_set_priv
 #define snd_soc_card_get_drvdata	snd_soc_card_to_priv
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b747da7da0bca..7bc117d3fbbde 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1059,37 +1059,6 @@ struct snd_soc_card {
 
 	void *priv;
 };
-#define for_each_card_prelinks(card, i, link)				\
-	for ((i) = 0;							\
-	     ((i) < (card)->num_links) && ((link) = &(card)->dai_link[i]); \
-	     (i)++)
-#define for_each_card_pre_auxs(card, i, aux)				\
-	for ((i) = 0;							\
-	     ((i) < (card)->num_aux_devs) && ((aux) = &(card)->aux_dev[i]); \
-	     (i)++)
-
-#define for_each_card_rtds(card, rtd)			\
-	list_for_each_entry(rtd, &(card)->rtd_list_head, rtd_list)
-#define for_each_card_rtds_safe(card, rtd, _rtd)	\
-	list_for_each_entry_safe(rtd, _rtd, &(card)->rtd_list_head, rtd_list)
-
-#define for_each_card_auxs(card, component)			\
-	list_for_each_entry(component, &card->aux_list_head, aux_list)
-#define for_each_card_auxs_safe(card, component, _comp)	\
-	list_for_each_entry_safe(component, _comp,	\
-				 &card->aux_list_head, aux_list)
-
-#define for_each_card_components(card, component)			\
-	list_for_each_entry(component, &(card)->component_list_head, component_list)
-
-#define for_each_card_dapms(card, dapm)					\
-	list_for_each_entry(dapm, &card->dapm_list_head, dapm_list)
-
-#define for_each_card_widgets(card, w)\
-	list_for_each_entry(w, &card->widget_list_head, widget_list)
-#define for_each_card_widgets_safe(card, w, _w)	\
-	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
-
 
 /* SoC machine DAI configuration, glues a codec and cpu DAI together */
 struct snd_soc_pcm_runtime {
-- 
2.53.0

