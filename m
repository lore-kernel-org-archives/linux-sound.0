Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426005;
	b=sTQF3+TNYC5vo5+6pZ1Azn64+2BRxqznHsFkIqaY+NhZc0kHHPlAxpvN1im0V1x4Ekld
	 hdHE0GQonh5j7XhujgAmMXSLyS5083GdlhAOsKBR7OIs+5muiKOHXjSsBcXAHlIamjDr8
	 pnBWtuqu2wliQ0ZF7zjVUPoK6IWMN3cmmeHqVGrzdihBDtU4bcnEVPuWOAd4CM0ILVyNR
	 13erYW7trOLy/Y9aTiGMWGb4mD2Iog7toXbdFLVqF85vygCZo1IlWgHPBsTpsHOXYPSxm
	 fnEWxcTrsKJXNqvwo/xdAAr5H9RHsr4OeSBgZqgzWYBA5Cml/WjKTTXgJEvnpALURhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426005;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=T48PLKzKTWmydprKFzCFkpg3XFtdMMFeJ3GEOPBpuOM=;
	b=o0iasHpU2moIGtDRFZQKrGNEQhGHw/Gr7+UFQNmdSnSnGe/wFUlb+heA66uoE5z9TRzW
	 WUrVPM4LOQHJNoym8uxc63U5iGwqfEIvMmZ5fF9VAvVqzcKDd2c7nkAb6nx3b5YS60GaF
	 IGf1bLKyoxlZoPn7UrUk4sYFCuwF3AkSGCib9tMkfc80UHGzp+Zp5sxfvylOpKZopdAhw
	 y6UPE/0g1edBM1nuy0P+k3Qs93BbPlUXTUYyUsYxVIOiEr0XQeOXtawmla8Cr7M9Tnw8r
	 tKkZXLcRe/YywWmdu9mdevQ99xXuKeETG6pxTsmMdmpTkzAL+NWcjJeH8P3MYQsrqHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RjHaa6BQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.28
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013028.outbound.protection.outlook.com [52.101.72.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182A7606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182A7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RjHaa6BQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G7oYCHQy1Ie+fCyAjzs7FSai1S4mmGRMzYk/HD2WPozHMc0A7EPzneNfraeceD3HFDFEWVLEj9jT3A9xg49MRKNK+hrJWYKVg8xZLmaWzfuHfn6/wkMgWPaLbovHTQ8reCT0fvfFtPatG76Iu5BUGc8dmQh0wQdZ7cV45mb8wgstbqHH6W7TVgRh/4dyQkDMTl1eyRnx7KIIVvGonlehVZAobHQPFCk5crypSrKR5+lGpuOFlhogFIgJhh+6Xu1ZKcpJrluBTraDavrHRMD1pMHcKYACyCOjGoJtIuT14ACaIloEJ5yj9tZbZeJy9xY931E8/9R3nSXCpZd1Hb5JuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T48PLKzKTWmydprKFzCFkpg3XFtdMMFeJ3GEOPBpuOM=;
 b=OLnBiMalTNyzQFdtQba38sKfdOIEXUhE8bSqFGMuMtYi9A+T6VZjLSVCBoa8hSbZ1WsnGNKFSqWqgOMjHvxFT3lcI10gs8u+E7Ntq9JY6IGeShP2z5rC5yK9BHbG3wF0tD3JdlVKaHVnGgWCTIytLSZi80zYCfKBW8ot5/EvVnBdedmxrfemTM/12unWfRJTh2xWDAnJ0nBjzIprPMgswGW8vh2+qG7l5YoEBInnCr7AsGpKuLyW4w6c4aJ2YTWZV0LsXlvlSC12kTw6lD7AhSTzKA5hNLSWYaxy++BRlP9aTGL4YbEYaYiE0tbhdJ7o+vTYeYNYb1SpxkCF75S5hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T48PLKzKTWmydprKFzCFkpg3XFtdMMFeJ3GEOPBpuOM=;
 b=RjHaa6BQ+grzQpEmz7/ug3e/KdIUF3E5RA4rTNQZgaJQlRUM7sL6U4EofAowarE24OgbYVRY+i4DKd+512RLCYLFicqlRb3UeD4u+IivW9OBxJdSpTrDwaVH7YgCS1g+1n/anjxhCu2MUiLhczv7LQEfa6CYrNSWxa1Xn/z/E77krzDGFCc3GyMgUonnseemkfmGBAMGoG++kgkDQPDTTR+Lvw4pmjN5E4vRxEceooJJcVb/I+fHArI/W1oa+hrFhmxuEGHfkzr9PYYU30mGm269Ao/77VT0RRNGOm3F2WGx05KiP+AoXWKMMZ+rF29vCCyqsbEzyUarWXbwXrTkRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by VI1PR04MB7005.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 13:00:00 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:00:00 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl_easrc: Restore cache-only mode on resume failure
Date: Wed, 16 Dec 2026 21:01:30 +0800
Message-Id: <20261216130130.3155711-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0128.apcprd02.prod.outlook.com
 (2603:1096:4:188::20) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|VI1PR04MB7005:EE_
X-MS-PublicTrafficType: Email
client-request-id: a75df925-2559-405e-93ad-f4a6f95052a6
request-id: d0a3fd0a-6c13-4dce-302c-08df5b747df3
X-MS-Office365-Filtering-Correlation-Id: d0a3fd0a-6c13-4dce-302c-08df5b747df3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|921020|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	q5pybr0C8QGHHFdQA1Kfs33xcZ/FWnn42UXGbWPG+gR63DNNEOqU67g6Y6y0THP/0ZIdbEXJeb5l4HofM/moWzPmngLJ6v3GIp62IioJe8HD8237cQVvtbUBQxKUq4XZZIdR6oeuTZBaZnu9LzeOButmuVOfbVlvKCa8iGzIJss40+CaY5sNhxL7EdnKmLpFX91qpobJ+Hr7Euor3loeRK9FQX7N/9q5J7VDZakg80CCbQ2VhMBrZkYkuktq9YCUCQz99rxhylhdOyVU2jmKYClKM8ZKpfhDU4NlEEGC+nwi6WHbPB/MlfdvZjnF6OdUK8POxTG42ym8UbRykwbhtF7vvSFmPrQqEZYdyV6E+Wjq7oBGY0XZuqfONn0PFFi/FFg1s2Q3nZfsKBm9gQIKuCzX/gnVu+ef0OYC7AH/XlDAxs8efCyDXDyYfnmetJBOG/KOX+CX6wHnE8xJ9v9Cr35pBHFRYOKmlTl0vlYM1nNy1jMUetj+YnJBQk1eDebLiM7PqRsBz3LN83Aag67ULuqOe6TSVuPbjzqanyAo8pAh/e5YiW2KRHRvvZY6ffzk9meY/PDfwed8vUBu7I1NRRGGCoqpgKmcq2kyw/Cu7DV1snO91lifYmxGyM1YzNuU+rdkCdWsYoXWybWfVMb9stYgN5keW6Ze2FnviyfQKLo101UTh4bodnfYyLgZAnIenv8av5SmQfpfRV2Ip3BZKQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(921020)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/QW2/H01KYtoSO1yfin+InT5s5XtGv5YV5tdB4dKeoYYeRp8eM1TeMIE42Hz?=
 =?us-ascii?Q?g6MffxmG3O+bglPoM8JHdiUfQZu7YXeTrgQCF4blYSNky35naw5sSbpU8Aat?=
 =?us-ascii?Q?EirwQGQGM3Xw2loRnTeR8FyhUEGSMazSKh5WYLi3tjsR4csUz0FgeTU8tAY7?=
 =?us-ascii?Q?jkGO3e10yOAOTOTRh7VGuPR7KlgkBuSc23qjXmL0d5j44SIgzOkw8A6g2Pp6?=
 =?us-ascii?Q?3ntUe7lNvKNDIVL3lzmmRYK/WGa4JQImOs9Y5X7HCN53/io+t2uFl5HMRuOZ?=
 =?us-ascii?Q?Ti6ChDZAsaZ5Zcuylc5T8/Y1P+B2H9nUhIlzpv/Odih7EMb5X+xnvFH3swcH?=
 =?us-ascii?Q?9PD0IxkPpLsLPuiPxlv3E7p3166L+gbt8eXXpuPQ4MbNfVk9qFTeItmDKHJT?=
 =?us-ascii?Q?nvRwqFwWJy3d1PSQgGrMLLzOMoehHELwcMYsSiRWD86vEd4DcSUR6pmWKtzp?=
 =?us-ascii?Q?AaW9x3cQ2FYnZYQg+dmTR7E8yJ1ywn1gfmUIpuh6l65uz3moeIFbGsiW9XsI?=
 =?us-ascii?Q?DjXOJyhr4afJdxka/CxaRkTMSFDCFuPbTNt8AvBzgymj2nQmwEBJzELquLxl?=
 =?us-ascii?Q?PEGXGT1sCBEDhuhzIDit+tYQUaECHApiekhcTBthsYxRpZIxsPMVGYjeQemr?=
 =?us-ascii?Q?HfugKcb37nt6AxfImwnsPDL0MxS+zkP8i3Gj8WE6cXoS5MswGlXmeiCUqPce?=
 =?us-ascii?Q?MSiPM0WTRu7ZWBPJq4LyelZznbuZJSfrchiT7fnjmX95cvWNKTOZM8yAjaIX?=
 =?us-ascii?Q?ktjW2zAqn4s41TR7xEBQg5icB2CM6XSYKgcw8OPC6hq9J3iV4j+4GPHPyq+a?=
 =?us-ascii?Q?PBqO0zv6bmlHqP/qPSC9NO653DBcSVqzTN3kPWA4gDvW8AR7Vq7Q1sHwcBjY?=
 =?us-ascii?Q?+1PHmFCI2p4+cAdAJh5B32L6VCRQwUOJbhoHClxGmoNYB6wycltCxtxXJw0y?=
 =?us-ascii?Q?LaKQ4z3xcGO4eoHXe0Y6NVpc3UjAFNOUf2rLsNFmgR0jeurVBBiMnsJ7Sbq/?=
 =?us-ascii?Q?ofwXabaWPJ9uN9tRK2HPpFF7zYWsF6fWDcbs/+5qzNGFmvVzIxXBcJb/a1BH?=
 =?us-ascii?Q?aOBxVefLfu0PLP4qO9jD3UVCFxqjROGCB1j1UPYJSp7uwNMTjkHOudKqJrkJ?=
 =?us-ascii?Q?pT6nikVtFYQ+Qzm0Tr9EWiVK4ymkFlEuzy7HrDE4IkskVFxsThRydeduMRSK?=
 =?us-ascii?Q?6MtbX1mL8pnj7JZxca877Vm/ZC9Ci1LPuctoKz7OTNI59t8p6RzWndJQP6c5?=
 =?us-ascii?Q?JDQjKVnziwXlp1Mdzd+MmBzO0jqUaI2KPV9IqR13R2txaEw98KcxyQcajnyQ?=
 =?us-ascii?Q?pwHT3/dEBP/x6jDZy87YGP4EdRmgdeJ8aafuOsveSXWZrrZ30OVqW/WlmNlt?=
 =?us-ascii?Q?bK7Ve7NyAsb9/8Kdx7f2FePiS5kDKII4TJppL06t5jIAWTl4/sXWiL6yuh1f?=
 =?us-ascii?Q?iQ9LPaS+I9yHSZDIvi626xqSh2Uutqvne1xjq+FR1/6JgKp8MTVrtTfuyr0L?=
 =?us-ascii?Q?B2qqdAFYF3SPojjHrldKz4a3dd6l7mJm+4Wj65iJoce/aOpkubkcYUbIvDf/?=
 =?us-ascii?Q?p0o3BFx430YIhKnXQTTHAQnwsJdVuNOU/2D/jRXBv/gWNmGySPAl5iH/gTQt?=
 =?us-ascii?Q?YukjnuIUzCf9yeQ86MVtfxYcHsq/qhZkrZonitbVCzz8Q5VyyMUSCcwZGJmv?=
 =?us-ascii?Q?tuYzmpvjXh5y+vaJZPbS3ER7xfHVBZkIOOe0Qixh2E5ublTIBw7jpdX5RP4j?=
 =?us-ascii?Q?v4ECOUqhYyhCqIt6w4kEdGCMbUUiuJl51IGos1zFmNSaB+rvx4l5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0a3fd0a-6c13-4dce-302c-08df5b747df3
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:00:00.0635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dUORZL6TW2goCpVMXAbmdF4Fukn588rwPAQHnVlkm07jIJv9JUOow80EIUXhl2kP3p7LC3peWSPqPS4hFoU9hORMX19Pp82VWziEOCgBcwPHQcECtYXvZtqpftiMI77i
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7005

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Runtime resume switches regmap out of cache-only mode before
restoring registers and coefficients. If restoration fails, the
error path disables the memory clock but leaves hardware access
enabled through regmap.

Check regcache_sync() and restore cache-only mode on the common
error path before disabling the memory clock.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_easrc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 3da3355d963e..2c02df91315e 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -2405,7 +2405,9 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 
 	regcache_cache_only(easrc->regmap, false);
 	regcache_mark_dirty(easrc->regmap);
-	regcache_sync(easrc->regmap);
+	ret = regcache_sync(easrc->regmap);
+	if (ret)
+		goto disable_mem_clk;
 
 	scoped_guard(spinlock_irqsave, &easrc->lock) {
 		if (easrc_priv->firmware_loaded)
@@ -2477,6 +2479,7 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 
 	return 0;
 disable_mem_clk:
+	regcache_cache_only(easrc->regmap, true);
 	clk_disable_unprepare(easrc->mem_clk);
 	return ret;
 }
-- 
2.34.1

