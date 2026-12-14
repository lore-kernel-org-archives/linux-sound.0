Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211938;
	b=T4eFSDarBMtrEZnXvwmKWJWYJ6XKn2aeiUlffywsTtLVrLgZvDo2C6YezyYwRsIDsX0U
	 CoBAQM1N9BhHfLGJZtJEA2vm0XWJw0Z6z/YNpG7BdJQEpcX/1QiMD23OOLn6lHeLuTL5q
	 FMQfyJ4t1h/CLkC4gkv2dxUFCGKl3HvW1EO0NSi/9FcxMgCwxxBvfJ1lE5Xjttem+/jVl
	 vYY2XlxEYwKrouEqTlRV2qfS8zlEABbPFNhieneaQeZRsDnrs39PrAlmJJbxF3bQK+93Z
	 myIO4vssHhhcxOScmcS1sM0ksJ0lOK7vVgT26P/Bu8Ff8wFuvZd0TasTGG2lvKbGJBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211938;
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
	bh=KPUMEbXQ1NxCMT2X/AqfTF9D2GYoCrUyuuJKhpRoVGM=;
	b=JZycLYZR66AGEvnsWyU9TmECms6OijCVGzxvUKWhMV87JYczctS2vu4SOa3IkDhJealU
	 uXXB188kJt6pPKu+xzjN2W8xDh1lVfhaL0EjeO6MReeteviAk2nGenT9e/mS/kJXlt55F
	 mFCYsDcfWtxWWPnBMa3QHshinUXHJNpmbHkvMuhThIF8MC3lZa4PKBrlknu/B40wwMT8I
	 frQuhFfizGN6Ayt8STwMfRUd394GRhH0Wi3TxTBGuFIktIJh+djrh+jXu81ix1Wrqh5l1
	 Uydj7Gsf+QScxLV3CR2gCXkGvdgv3NkKNllX9IGQSHD3QYGubUX8vqO5tGlkTPd7rOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BhdxnMc6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13927606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13927606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BhdxnMc6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RTSHfA67uMQBlLy2sCzA6UdUl13n3GjnXtVRNbcibyb8/nvhWvrrfQEvL1XaBBFMMTR6z5MAb4KR1saAu63rmqBhe1x92wBk+Emfow8VRUkdsxBYpZR2E0JiGgkt7vyz9nM2D4TVnE4RenpLHKhvvuFTcVT6HBhLDKDDvmvP3pcslSnEGTY+W7hyjA6yB9veoKBko01cJwV3/l3615K3hskgdQf8F6kuWLb0vv2zifZtRABk717qTCCgzTjovkpZBNmai8X4xpmaSu8DqOqv9EaUjhTa8+xf8xW47mOUsdmq9/Kj/VGqJE7hPSE6/O1WOthlvHd7k+jLSCftkhEbLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KPUMEbXQ1NxCMT2X/AqfTF9D2GYoCrUyuuJKhpRoVGM=;
 b=DsxTposjfTO43hwJOymmWuLP0WgNqDivgM9P4Xd7dSRxUFw+XvR1tYn9XpjKGHOyc9ND5S4lYsJjQlkNVfsqkpyO0V481N8AzpA2Co80s5X484FPCFcuUTDo/jm0YwqoMIcqMtUpzfEtHTrpPJpeIm8nXoN2t48QSN3UImu5r2oxhfqWHGbsC9c2DCfOX153YuZTQeLt23sw9i0iNLjMC3A2geIass/j78VbkxHqDAInZYty1lJ0i925RO6einyACqeOd54FjSCDlhSKtK8NdZarNaucblB2ilEPuq7S74g7XVa2BgDNVtlHWMhOKwBvSG6HXTLl5xEInbizIXlgaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KPUMEbXQ1NxCMT2X/AqfTF9D2GYoCrUyuuJKhpRoVGM=;
 b=BhdxnMc6bjL9ExGHR1meDRAjeptNIEGpJH+FDndBBsRlIoabQQOYpWiUngINP/m7JFHG20rliLc5eVhEq/WnaWgP3P1O3xL275h+7o0/pipFJhE56i5fT2aF0PKQOI+SAEpfRjF/nbNefW/0X0RR1PQLyA2pCUIJNi80sBtElJc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB8126.jpnprd01.prod.outlook.com
 (2603:1096:400:100::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:32:13 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:32:13 +0000
Message-ID: <87y09sbqaq.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 01/23] ASoC: ma5311: don't use snd_soc_dpcm_mutex_lock()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>, Hyunuk Son <hyunuk.son@irondevice.com>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:32:13 +0000
X-ClientProxiedBy: TYCP286CA0102.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB8126:EE_
X-MS-Office365-Filtering-Correlation-Id: 111497af-174b-4f3f-772a-08df59821484
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|38350700014|10067099003|56012099006|261009223027099003|261021123027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	/8Z+lfpmcXOBFiRM+cjjpL4OcSkgxvSQV1KrUfDMQCQALh+/r+99beAqn2gD82o2uE2Gp2vsWcuyzQoQ9AR6nVDfjvENkkAoteKy2yPKyjDMJlx+NZkJaBvvHijl+5coAdsaSApIDq/UBy2Mab1KDNRrcHU3iWfavBaqaBmkpiOVCDA6u3obtjlgMi4ZIor6HGyIj+/sm09tW4ass+rJQsoWSR2MbiRv4S6ezSzxBuddKhmHSsvbPnrWonXGn8td8uuOAJYt8gHvO6rfNd2GAcmPpUVt4jlTrz2UWCJNuKY255q1yadkRGG/9zD16WuFKzasI6aKAwpk8MuMRNm9bQiG0g12emLb1p9myMHAp3wPay/10hbkQORKIL/W3rUfVwdOUsc+KvH0hHLZR9z9iyrHvU4irYPkUSzBP3vDxVZD9ew78nvoiQs1hx7zRQFC+HhnKSx4sE8vXsK2hDMlTUYFmwggWt6XQyLGlCq/gubh3DACNxp5VlznSuN81fMxpem/hgJz4cdV+6ATIFFITpc+rLXtrGJPmmE7aDfO+B/Tngqa9qGDOIFPlOrHwJVrCqTj5W4SlxdgjIZqeM3CMW9SgKsdIJqQmbcoIFkU5AXbtf/AFDhM8kpTqcB1XXJfO4aWBCdd5zJdgKYDJ/4uoLU3gbgY31E4wbAAMu7z+9MQMYmCTwe1JnG+7uMm13/4bk8J8QRF3ZTjAfIxUP/gDxqD/2yT47b+ys1K4qedgmI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(38350700014)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HxjhfVTVY8MiNvcb8o4Rn3ksGY0SuDo4LMqgALfSUq00t07tg5DK3uLtPfk7?=
 =?us-ascii?Q?gCmMRmF9w1SxHeZvsdhRx7F5mqvonnqXKwV5/T2USo0EZfrEByfG7PZz43S+?=
 =?us-ascii?Q?9nmq7IYiUokfx0vsZbnTCE/JBlVPNHq7JZcQuSkmnBMxiDbvKMfDZx8HBvLL?=
 =?us-ascii?Q?yOcud/GEXFDQad4oo/CYi9KDkRi5fapUPL77jLWn2v/YDACWCge+PFlMuSRj?=
 =?us-ascii?Q?D/NQ+4wl/G0BsDTKYbWN7i5TBwY1K8aOXbHTbs73uma2Je6qdSr4gK1Ng6U7?=
 =?us-ascii?Q?bpdSaGjaN68W/j34Nu9EMKkr+j8AHpnopJVwXIumUZ7MQiKlqatbSgfZEws9?=
 =?us-ascii?Q?e/3DhKOz0YFnRLweAaiKjjvRzvp/ofg2TBz766ANNvIO2hBGJLJ89SGCGi/K?=
 =?us-ascii?Q?uIbgmUnw94l6yzBI/i/m89cXKpSg8hU9oL/r8y5pRrUGir3ruGn9PqKOvD1X?=
 =?us-ascii?Q?xoHAuZCbq0ooUEmiOtFQM1HMeTS1McxA/dFG5B8rP6EbKZraWMWuzrSTJqBU?=
 =?us-ascii?Q?EJG6L9JXpNqfEpcThuL9ReriGT//BEITDwtcInA8G80vI53EYmN2okASfLFj?=
 =?us-ascii?Q?rYLXKiZfhwRVyrPYU249Nh/7KtSvhCJgu2K7LWr1JzC+ecvW7Vw/IfJuR5Q+?=
 =?us-ascii?Q?J8EcZL5KuB3MJ2dzbvDbWVZTkMuXy/fj3ytVeG6W0fR8gN5ybd+k5I4vvDB9?=
 =?us-ascii?Q?lux6KZU45ePV9CUMMzllrNyP1qAuOp9klRRlXYNtNrJxgtuCqF/eD65Luz3A?=
 =?us-ascii?Q?1iPYXKmweohhtqZRvwQrfRlmlANEZ2OjfVKNg+MQglbKDH1fG+9iUSSklZWB?=
 =?us-ascii?Q?mSA/9YYEommHTJ+HNwMr2B3MManTboaXT7/aPGqKjIZYq96r9phuSytFPa74?=
 =?us-ascii?Q?kEUOazmkWWBt4+gXOHWqytRT2gXxfMFRlb+1E7KBy5LkUO0X4FUggQk4YkZ3?=
 =?us-ascii?Q?u6tQUF/pSDKX3F1PemGiEAv51lAfTTvCSgFFm9qrMnRU+FqICPfDSDS/JYOs?=
 =?us-ascii?Q?DyPknw8ESQJxybMxjQ0QpoEOdXBb6awLBkAeLOPBpI8wxp8PQL3rec9nArkR?=
 =?us-ascii?Q?r7kzfp2sD2gdYdblz/I57oxEdAG//83hyENwEwrLjPIhe/J+05B6EJlAuzUb?=
 =?us-ascii?Q?ij/AnnhAdHpT1f1U67iYxaryyqZQiKpz6vVxu11zAPUZuyp5FeY2RScnnXz8?=
 =?us-ascii?Q?wP1EY3SjKv7JoAIyM92Bo9GJUXFWH6tIlImcB4X9V2YDCFM2n3n9K5gA74Mb?=
 =?us-ascii?Q?vUdmgq7GwMsDdyNIhqnCbqVgsMVBfqDLqUKuyxSig13GRWwWFUaiYuRO+O8T?=
 =?us-ascii?Q?nOwOcWs7YbEx2OLMv12IJfp5BZUFypCQkpYt4G/ePeBaJ3OECABsJKMCad/X?=
 =?us-ascii?Q?ynzyyUhIWBvovAgTvjZnLFDRUD2F7tpV7o9uU/vWjq7WYYMM36331VpJ+ptj?=
 =?us-ascii?Q?22FH4/rPA8qU+Q793KhpPwdVmJ6AcviguprJjhYyZhYZ8AM6er/PZcdPhVCM?=
 =?us-ascii?Q?MaJW4uu3a8GznAE5DfhPIFryQyo144AJTXbdEwYhG1+6mg+cP8Z+AlwjCoOO?=
 =?us-ascii?Q?pDiSHqsrtL7Q4WJrng/NKJ1rZStgJE32grDAD9uhOtwOjMwkqSCBWdxFGMJi?=
 =?us-ascii?Q?J243Rqa33anKP28cRSCnTKd8quOKUIbJrnQZ3NZ8XglUncVi+VLWsMr6uHlR?=
 =?us-ascii?Q?RMYahDzPdTmF1TbySRgc7W4UXQ3HTx1SN236jIAsZ+Q3fHvYBZDuZjZp+obI?=
 =?us-ascii?Q?7zRvuTSrPeaAuRRcIRHp8NJ/b0D4PPk=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 111497af-174b-4f3f-772a-08df59821484
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:32:13.5676
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iLFoJ/xjf8ID0U1H1wGchojuJrzIh9J7JYHaaTb38vggC9jBx3PYMu/sfPv5XiH5MxZ9LD7TC39HFZEn6axPI94P9Y4YOihPAb13BpRRONzbj14PU5MWsJ3YZb4ItGel
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8126

No need to use snd_soc_dpcm_mutex_lock() here. Remove it.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/codecs/ma5311.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/codecs/ma5311.c b/sound/soc/codecs/ma5311.c
index d548fcd0267b4..0cc683177282f 100644
--- a/sound/soc/codecs/ma5311.c
+++ b/sound/soc/codecs/ma5311.c
@@ -835,7 +835,6 @@ static int ma5311_reset_control_put(struct snd_kcontrol *kcontrol,
 	if (!slot_control)
 		return -ENOENT;
 
-	snd_soc_dpcm_mutex_lock(component->card);
 	snd_soc_dapm_mutex_lock(dapm);
 
 	if (ma5311->amp_power_status || ma5311->adc_power_status) {
@@ -869,7 +868,6 @@ static int ma5311_reset_control_put(struct snd_kcontrol *kcontrol,
 
 unlock:
 	snd_soc_dapm_mutex_unlock(dapm);
-	snd_soc_dpcm_mutex_unlock(component->card);
 
 	return ret;
 }
-- 
2.53.0

