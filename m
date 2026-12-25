Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190488;
	b=ua1WY4Ut4pa0oSC0fL8zMHX3uIew4QRMcHVg8bxT7AJGwOhwzbnepLhaLZ04Q4b2+tei
	 3TPWe6V91sDdEbzpDk8IEAbjhTTGqFPK1q7m1Ej1pMcrSfiZOau/k7WQjs61Rb8tDk5Mm
	 TSqS+Q2XeS6NUoz61KxqiOEG0PyTk+zjjnHpvQKwvHJqDG6gYmPAtP9ZENe2OCb4NBCUS
	 jhASlnsUv5HUsfLg/tvAvlXBowkliW7tyrOBCLi8MS846EdYmil3bfsbAGxfXcsPEDCI/
	 k5Gl65vPM6xdvTmoGbJIl63C6kjDhTUVWgV8gu8J6MmCeJEDMHAWqPEj1GUcSIejzQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190488;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=BHh6q2eJUg6Ec8e4CYTMGjB8dXAhHKkSRUi1lejLjn8=;
	b=F7EZMLy+X8zsOB8TGpy3k2YHMWN1Xjct2jCHNWR6XhWX4a50OQuk1Qk673vGX/f5v9G4
	 avUGkljczY5PuQEerdm0H5xucI0XY5+GAmTAlISr5SgxKblIV3E1iFjyKC+KR88YEARCJ
	 PNiGJCbAIc2CxkW+PExz/69YPCxTfgAV5/wdxKtQGL8/TQRa4ILM6GI3F4882noUnhZat
	 zb0LWmAdXiIVXLYUZRLqbsply1pzd8TYF9a+24rsoq5SE1pnsSKfBmX6EUjUWZCt8FRq1
	 2Kz/liD4zcdre496FYtPJxtIr7ULGQ/zEeA01syYgKk49ZoZNzm5JikiWOH8oxP4mrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gGfJMF4F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.9
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010009.outbound.protection.outlook.com [52.101.84.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B3B606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 09:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gGfJMF4F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rnJX5lW9cj+IKQS07C0sBSLq09Tupuhf6iaFReVKcT2M1vYw3Ado2bspV2fxJQJxiYP762k9bVS960a8WbpNP9ykktdH1Sf/W5WfvGc/9FFBXQ/C+PCf+gzbo3erDZIx3MPSOaI82B1oF2L0+3H4SOKHj1ONPn+/3fHGWF3Rchf3WAPinIy2g5Kn3Ong3hdYF65ZHgn33IGVRAFxslVVulqwoIvRCfm5zOUPWpbib85wlJ+vJchmp2pl/5ubRoMLBGZ+5abN9upIsplqvh5stuS+9dT+JnC5f5iksEs/C7EOdjrWRDeeuJArdmrkaoZ9HbsDgMfnyETB2/WzDx1luQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BHh6q2eJUg6Ec8e4CYTMGjB8dXAhHKkSRUi1lejLjn8=;
 b=F9UtQoRj/e4VlUXGW+jjNSA7e1olgf4tCQlLuvxM6QJxyLw/FwQhji2oBiYGuZ9puX7Zhs24zlBRJufL3T0WiJd4hoepdNJ6LU0X8lFnQIqFOY02Q4YEjeWCS0C4kpe2Z91JVZ1Y4HX1WqFZegSRqMVzRJSJOXr5b5yGbAdQriXOYZYS49zdT1yfTUkiAE9qQdhlHbcIPc8T1vaed6O3dGhu/uLKFs72TVvZ1WZq1jQo6843KJKEA425NuD++CtOd+ElCnqyGEQjtvg6GyfXPf3gtpQvZtbJGdHmnTUPrVnr7GwD8C+96jxZ1EGeiYf79h5oJYIjia0MPkvVDDs6sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BHh6q2eJUg6Ec8e4CYTMGjB8dXAhHKkSRUi1lejLjn8=;
 b=gGfJMF4F57FCmb/c4e+WPiodSHRfTjp2fEfKVWNtUBfSUve6ujPqczR8AJjUx0bEit+yBr0GaH0ZVXKopKUWDwE0TqFFtIf2OppkTz2FUCXBExTsd2bgF0l3HJD5Ik+kxO2Z5Qd5phie+tn/BjEwm4QKkzoVNKawEebr1X6nkWb4uhtNcr79MHcPSQcAJet6k82OFsJpYh5Rrgyg4Yz2af7gSr3y87CPeqq4DUAqkKTH6Ew61x+AVU0hXLFa4DnlerxaE4MCtNy83MGJ3J3mp2vivtJU+0aBW1KgDmXOGytBRBsmlWrjmdTirRazWwQN2O1vAvMuwDEHPkif20eECQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by AMBPR04MB11717.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 25 Dec
 2026 09:21:24 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 09:21:24 +0000
From: shengjiu.wang@oss.nxp.com
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: ak5558: Wait for register access on runtime resume
Date: Fri, 25 Dec 2026 17:22:33 +0800
Message-Id: <20261225092233.8994-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0060.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::17) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|AMBPR04MB11717:EE_
X-MS-PublicTrafficType: Email
client-request-id: bcafd7db-58d6-4300-9fd7-d7714307e4aa
request-id: ffb36640-efd7-48e3-2bda-08df6268721a
X-MS-Office365-Filtering-Correlation-Id: ffb36640-efd7-48e3-2bda-08df6268721a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|19092799006|366016|376014|1800799024|23010399003|56012099006|11063799006|18002099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|261026121527099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	fISHzJm1yYljK5yRFB7E9tqdy4xAtrhuI5l0xuhP6x+R2krCr7tI6bVzrbtStlZxxyiX67gNPleLMu6DSpmeFIpdypbv2hHc9Yz7SZK+fXFY2TM4+i3mMe4ZuN4c1WAoZghryLEhHKGcK1oCD/5O9SKEWxYy8qNqJlVg5JQVsAjjIV2LwEw6a6WR2Cv0+mr6uoJJeysbNv5rb+qsiBzV0DFR5/qbbwtLyhkvg30nx4QCwfwzUWCSVjHaIrAadj8lN4nBV0Nx69IY3Q80vVGf4Ewwn91z9GyNq1qZpSfzyvAEmiCmZe821QjnrBveSLHkAUtz9tEJP1CmH1MUVXpxlbwa9g98jIOUBfhK3sgAV83LWbHTsb3N7xwfbBo+HHfyCaIcTZcDEyZMCaOpL3uy+qpK/H+L06YXfL85qYHXaSC21zusiIgl/Wz1r4IoH2MK+Bj7POEmm93pBZh5AB4OZAmj/B4FklbirXBkQ1Xw5tLefWyYMfcxwEx7+0L92U2ZadS6Ywtj+bHldG02prPm8QIWTTRJbK4+cDRmK1hi6yrPzXW/bp4FrZe1wr2gzgWa/6aeTNCwi3b0HFDUonCYCgEThEfpT02YpsCys9cwRVCgLOUmYkV1C5j3a1rquxc0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(19092799006)(366016)(376014)(1800799024)(23010399003)(56012099006)(11063799006)(18002099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026121527099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?95dbsV0B7cFZF7h9hey4KBmfKqAwnRXb1fyfgKhXcZfLYFhqVfo2+du0k3Bc?=
 =?us-ascii?Q?k6nrymrojM3Xo0bhPPRIW7jorG+20t8U5k0OhreOZ3A/RTgWyf5Mvcb3BhEo?=
 =?us-ascii?Q?dwJ+UXAvhadfVW3BcQKp+Otu4spzQ226s18NhCVE+dPlIHb/5OxS+my63GgS?=
 =?us-ascii?Q?YG4xUEovqd7wws968nzu7BwJiENAscD34cV5haXFataA2vfL2u+iyQK7eeAK?=
 =?us-ascii?Q?aOX97WBta2FAtf8ecxf3vqWVNF3Pe9mVh6yk/x69wq0wDLJyTW1BgA4EjpiY?=
 =?us-ascii?Q?B/abLs0pw7pIkmQxmsf1a+HvzFr+lMg+evb2lZCYWrDoaxcHFAqGFvRzPwi9?=
 =?us-ascii?Q?N3I80ZCUYwPrUmrj4wdAAewzfOrUc08ocY5mXYYbPIyl5s9l49esMHrn0DW8?=
 =?us-ascii?Q?Nu55fJLt9dAZPZ4Tyysb2/XuSBdRb4MA7fjmmCNUZbxpNcYjsJ1fYgstfxfq?=
 =?us-ascii?Q?Him9ci2PmVMGJ+h7B8tTYdRH1Mi1DHhz7JqfIALBDOjP1RBse8nmB4u8QKmb?=
 =?us-ascii?Q?gGpJ5U0cEz+8IIrWELgic4Q92MGwFlSgV1Vh+T7IqMLrA93uNZwlOz8x2TWo?=
 =?us-ascii?Q?klh7dGIgs9nMy+8fja3PhmX2PhSW4Q7mJHMCl3p2XvBfHOF0ZsaIDNq5eIO5?=
 =?us-ascii?Q?TYDKZi8X4bdlzUDWtAbLEPN0STx8YpmYWouk02x3dVOqYH6FBP2gA//o3q+Z?=
 =?us-ascii?Q?quuyTYKj4sFMRJYQOnFNczhZM4BGnmJSKUvEKw8e2SniGEAyC9m2jy7MMtEo?=
 =?us-ascii?Q?dS+YxJOhvbACFAgtiCXYmPrskjg1xi8iODMtJFTLQ5xiHCJyvRUQlgOeB/lJ?=
 =?us-ascii?Q?9i+BY9BjJJJ7nL5jsLVnw3xaDA6q4S9WzdjhqdTAROAIC2/6979gwrmHcZ/B?=
 =?us-ascii?Q?fiO4lfO3QXesPkrr6fSryM9FbJcYmN5+d4d1DhCmDdqEWbMpUFkUXMo/QP3G?=
 =?us-ascii?Q?eaNhEnvn0MLxGF+kw43bgnKqAtyK2/gXJkw9IyyjftFcVSginZFyDjuhUEjc?=
 =?us-ascii?Q?fTUoAjxo+Vwu35R/NYVcwyWXt3CzzjEA1fTLacaysnfVcvwlBWB8xtRyUOqD?=
 =?us-ascii?Q?KJ2bV2itSGOjshOAPaotspjf5vCz9Kz6a9o1qWQUQEcqIW4z3pjKJuhfdBXA?=
 =?us-ascii?Q?T3lE35e62DiWVCINrpzdneKRuCsEsQFprQfTXNt7AAIdgy8/f/BJRFRJlsMD?=
 =?us-ascii?Q?S/FdSa58APP7JyjgKkcHH1EeZ5PFotpING2dVAW496/Xj9cNFDEtQnjAqMwy?=
 =?us-ascii?Q?EuBjOdVIf6dKcAmMCVflq7mRIbcKL2eMilE+zvh+Ia+z87EXjgu6qNXrAmSA?=
 =?us-ascii?Q?AtxwEXEeXrpc0JlaZr+/u9MWb6r6V8YymNB6/cua5d8pVJTclHSZDJw7hOKl?=
 =?us-ascii?Q?qpUsVsw4pBQar0t+KcVazwBO8bmjOLs20VOa7oIQLL3YkZw4FlZqmeuEHMC5?=
 =?us-ascii?Q?QqbnLrfP0nFS7lNeqUzQ5d3IsPqWdmRQmEoX0xTQHRu7Hj14Up5X4MDydyvK?=
 =?us-ascii?Q?p67EByIdPj9Njl7GTLezWIqxFTN1GY2RJULXN88Buhx2C+0j1KboJpxJnvTa?=
 =?us-ascii?Q?77bRw0fwZZLPwy/1D9bLLWl3XUIEi1dl/qPYrUfQnMMPRD1RQezytT5ew1fh?=
 =?us-ascii?Q?3EecQ53ckcAJp3lCT1uAd9RP0KvRpKRALxQvT1fvkeG1HIdDrVpp7vj10Q2i?=
 =?us-ascii?Q?Zy1aRgQzqzl4sCMKICqUODZ7QZohqdn0ujXpUTazWuRo5gJDz7qqwFN9l7eK?=
 =?us-ascii?Q?gpsVB729PSzxAJZ+sZzc4+fhjcrPANJpSzasFQWULzM6olXozC1D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffb36640-efd7-48e3-2bda-08df6268721a
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:21:24.2187
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L9q2Ir+weReyXG4Gz8Dkpy3++V/oE01OY+1zVwXTCM3R64iSqsw3oPMGvkROg1arwDDmaH536ikaIgD9LmGTKb0SPbjFNkc0ZqaMIF4E7+kChvxIdhiqlw4bxZ/RQ/Or
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11717

From: Shengjiu Wang <shengjiu.wang@nxp.com>

With LDOE high in register mode, AK5552 and AK5558 release internal PDN
within 10 ms of external PDN going high. Register writes become available
after internal PDN releases. The existing 1-2 ms wait can therefore let
regcache_sync() access the device before this startup interval expires.

Figure 59, note (2b), specifies the 10 ms maximum in AK5552 datasheet
015099871-E-03 (2022/02), page 53, and AK5558 datasheet 015099850-E-02
(2022/02), page 55. Figure 61, note (1), on pages 55 and 57 respectively
connects internal PDN release to register-write availability. Figure 60
shows that this serial-mode startup counter does not require MCLK.

Allow the reset helper to accept a wait interval and use 10-11 ms after
PDN release on powered runtime resume. Apply this conservative wait for
either LDOE setting, adding 9 ms to the requested minimum wait.

Fixes: 920884777480 ("ASoC: ak5558: Add support for AK5558 ADC driver")
Fixes: d8c5c82e4e5b ("ASoC: ak5558: Add support for ak5552")
Link: https://www.akm.com/content/dam/documents/products/audio/audio-adc/ak5552vn/ak5552vn-en-datasheet.pdf
Link: https://www.akm.com/content/dam/documents/products/audio/audio-adc/ak5558vn/ak5558vn-en-datasheet.pdf
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/codecs/ak5558.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/ak5558.c b/sound/soc/codecs/ak5558.c
index 9cebcaf8b74c..67e758d758d4 100644
--- a/sound/soc/codecs/ak5558.c
+++ b/sound/soc/codecs/ak5558.c
@@ -324,20 +324,21 @@ static struct snd_soc_dai_driver ak5552_dai = {
 	.ops = &ak5558_dai_ops,
 };
 
-static void ak5558_reset(struct ak5558_priv *ak5558, bool active)
+static void ak5558_reset(struct ak5558_priv *ak5558, bool active,
+			 unsigned int delay_us)
 {
 	if (!ak5558->reset_gpiod)
 		return;
 
 	gpiod_set_value_cansleep(ak5558->reset_gpiod, active);
-	usleep_range(1000, 2000);
+	usleep_range(delay_us, delay_us + 1000);
 }
 
 static int ak5558_probe(struct snd_soc_component *component)
 {
 	struct ak5558_priv *ak5558 = snd_soc_component_get_drvdata(component);
 
-	ak5558_reset(ak5558, false);
+	ak5558_reset(ak5558, false, 1000);
 	return ak5558_set_mcki(component);
 }
 
@@ -345,7 +346,7 @@ static void ak5558_remove(struct snd_soc_component *component)
 {
 	struct ak5558_priv *ak5558 = snd_soc_component_get_drvdata(component);
 
-	ak5558_reset(ak5558, true);
+	ak5558_reset(ak5558, true, 1000);
 }
 
 static int ak5558_runtime_suspend(struct device *dev)
@@ -353,7 +354,7 @@ static int ak5558_runtime_suspend(struct device *dev)
 	struct ak5558_priv *ak5558 = dev_get_drvdata(dev);
 
 	regcache_cache_only(ak5558->regmap, true);
-	ak5558_reset(ak5558, true);
+	ak5558_reset(ak5558, true, 1000);
 
 	regulator_bulk_disable(ARRAY_SIZE(ak5558->supplies),
 			       ak5558->supplies);
@@ -372,8 +373,9 @@ static int ak5558_runtime_resume(struct device *dev)
 		return ret;
 	}
 
-	ak5558_reset(ak5558, true);
-	ak5558_reset(ak5558, false);
+	ak5558_reset(ak5558, true, 1000);
+	/* Allow internal PDN release before register writes (10 ms max). */
+	ak5558_reset(ak5558, false, 10000);
 
 	regcache_cache_only(ak5558->regmap, false);
 	regcache_mark_dirty(ak5558->regmap);
-- 
2.34.1

