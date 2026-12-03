Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267312;
	b=Kpmifj0QQsyE3nXdN0RdzuvrfpTlZUXnwf5H55l+4+VOclXeDR+QUQD3T1/HO9j2fp4l
	 w8TSpzHyCPYekfB3aH9gF2/zizUc76lunNyEZ9tqTNFpMpa/MMpHI3P2tY4RFhMjX0EkD
	 qYvc70zuRBDQceIb9/2Di3HUMVa48yfu/uxAXQZGhT4oEYWqDaqNmcWyyL+HUnPj1AzsZ
	 lG9jDkXJIKZdjAQ038sMx56lea5rP2lwVQ/iGsAFlZBrVAfv+qyxeUeIyRO/6HC/0SdWT
	 +fRr/U0OzCZfao9W77WRF5lts34C4bLHas5icNioxj2FPkcLeIsTgtxu0+k0Qov2BfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267312;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=MDrgMu/JS/ka9ieQ/Xn+7ZiRdDRXiOCmUUhzZlO21nA=;
	b=Js8fJ+im3mkw0GsPY967NeUj+vkKnqkJEL11pQmEBxhhmPtlRiO4GwSbGaUbpNtnUOyr
	 Je+VLmeE+RDR9ULGkvcUbusK4ZDn6rZX9oLep62fYScJv++DHBMFZoAfLDQB4YGxcUain
	 kMPSIR3MSpEtGcLAFc2IWMBAADtGcA/dzJE/XP3yTUvzTmmQMi/CUyUD0KHsOGHuTCBO+
	 Sao7cagM5RXUgyNThrk4rXcMNO/IyArFCCslHuPOMoKJgGqjjeGxr+yV/Jm35KioiS+qC
	 FuH/uO4rWmT640IlL4fFdtrGtPkKIuiJcfgFfPSvMLH95hratHgjY5s29vgN0jRxwRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gm9SU3ZJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.63
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012063.outbound.protection.outlook.com [52.101.66.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE53060A2615
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 03:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE53060A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gm9SU3ZJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tztLa5TpOVVrIA41kynIlMOoahOl0ZlL5kTUZAJy9ddq/RyPv2BiRCNfzKdIM7ok3drFmYKe/cg3+sxJsbvrXAY7B5hTaVNYJRm1qmqCSVtAALIo+wCV9lxtM9m5hKrY1JsFxO8MXNL3kWzljnpDAcDrisWdGMcx9GT1GGbmoVFu0DTbKA6vkPIsSyCiHC42+mJ6n/eeghkaZbF0QbHBpbZA7tSDu0gaxRA0ElF3M4Z7pIa35JMLBKQ9KIT/x75u4STlU4h4hsrkQnBUPCYIbW7jzFhe/yF2/xJJ1fNQkh2sJJlHgNcPjFhKDx3+Nv3s/irzt/nsoZiWFXpNujmr1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MDrgMu/JS/ka9ieQ/Xn+7ZiRdDRXiOCmUUhzZlO21nA=;
 b=T+qS8HFqwvjMSwlNRk+2ft4SDjMz9Z/5gUKy57zTC4iQkkN00nFPeCO/eiaV9XB1YNaEba7CYTc5c6QGHNnOcSKpJPy7BZNQzAWTKIXsZ3xObK5RoLNURSp9fIMaRK0wRwXbrmxIEBNBi30CtyvwCxQB87y9pO6rOze2cIgSLYyZbRnUAR50A9YxfYsJQdK6CR8FR7/68u1RrcIvIeFkdDzdmKmwParMxBVMXnCT8d0dpEY26pTnrmKyAOzD214UJpWtNUgF8ThaUeSJIAk1BUChEMEv9nBITSzCpbS5IXtDbLzRvQxcexPqeyqIf5DqH9Hq7PApVeHnkMqAw7ynxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MDrgMu/JS/ka9ieQ/Xn+7ZiRdDRXiOCmUUhzZlO21nA=;
 b=gm9SU3ZJI7TnJaHe0VA/W/jeJvmFUA54nYiEOBs3MKS7iwAwnUTROJ8RnMy0dhTtXi1bq6VA2CB4eoVuTXxyfXA3AX6NTO08MX1AMfVZ2rcuWmDhc4NTQNI1GkaubzHej9T+ZwugLU7ZSZihB2mS1Udy+IvqkGh79MupmTvPq6K6LnM2zh02ZH7JjFJy79Iry10rVDUDn55P624pbFelTg2jtJmcoBnM8JMi5eQYjD55651gLeea9ehSka9NGheeNijs/+jlUvTvoEfpXdzqYF8/hUQRFqyWaFwyoUBz9KxFg3EmL4tX/9pX9Zei1CnZELidaOagKlIz3pyztXh/oA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by DB9PR04MB8268.eurprd04.prod.outlook.com (2603:10a6:10:240::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:08:28 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:08:28 +0000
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
Subject: [PATCH] ASoC: fsl_easrc: check interrupt status read errors
Date: Thu,  3 Dec 2026 11:10:44 +0800
Message-Id: <20261203031044.2079126-1-shengjiu.wang@oss.nxp.com>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|DB9PR04MB8268:EE_
X-MS-Office365-Filtering-Correlation-Id: d6f0ae02-6afb-428d-c4a6-08df50eab37a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|366016|1800799024|11063799006|261009223027099003|3023799007|921020|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Bcc/Y6fZsgnGMTQ79HuC3I8wscpXqjhmq7A1r2Xtwo5FT/l6DEhDmk+BGeTEWhyptGA/FVmOWRBkB3ag0oc9cgXzoONTUqrqOat0nPq6TtH+LRbFs65r17QSqj3a9ibWxjWqlubU4ebTHF1SSc2Teu0YW799nPhEEw+IF04wAZVyqvDFtYyLEOofaR+wneSdvCXmsrIrJOfQxNJvWbdlxdpYuurH0+Tz89tN0Uy+9P1yuUg6frWUtTZtAOCr8ruHVcJFUN+ZuTyJb7pn2+SR71Ho23+N6TTgVkXYYsgI9poVIxNJdl0vOGDNxhJ8T71GmFGzB7cuA8NBC3NFtZ7qRI8qdvoCqGXb+qoI27n4LHLdVicaAxmP1AWPVCsfYaPPRR+iUtGMIq2BsdVY7/EQ3jos3DXEgKYoq7Yek8vxGLGlUbpkPXW7h5kUXsyL7bu9xqetwsDoBSs3o+JwGNAlfSjnA2iJ69rnSMhYC4q/Ha+uY591QmE8V+Ed31MCbQ/0daSgxV4uVRZ893o3px+HPtaLH5ul0dMpcwxK9Zh5utzNZXOMY9SpSNKHxLBtCaskB40Q/Xkukql7seYySeWtjNYDXYe0U7GAdli3l9Vzb97vjJd0aoXS2PRzqy75gtc+zfN35uaZiuLS6CnndFCLLXevUFN2SFwM2zZ4dPK2Nzzl8iwgHp7RzpW7nnar7CjPpJAuZLq2Z0/+R89jwSEAxA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9351.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(3023799007)(921020)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yYqNrfM6T/vY5OPXgZKu6kmBIgbT91JwnH3vZY4D3nC++a/EkbplGYbb5XAB?=
 =?us-ascii?Q?z04AQj8ohU4+SRc70f3jvxNTaz+zH7Vg/qC2ztSC73h73UBeWhh/QXIOKZUd?=
 =?us-ascii?Q?op+PjA7ju3b4LsrC0TwNWyLngO9avHjZ8nJ+JvZKfT0RDL87DEwAd+Tfj2nE?=
 =?us-ascii?Q?OSXQUluD1jRNhRVIEqhktwOd9jU2Gdq1SCxZ5VqrhkXs1yzfhFmy3lZ6Co44?=
 =?us-ascii?Q?IwgvcSgPs7IptYRJUTTvXTPzccYzI9dGPrQQ4+WpVxQV/ldDThaEz/pmJpbh?=
 =?us-ascii?Q?6g+OTmlRTah0KBVPfci8iDtYrxPQZ/GMLacQNq5k1oWRPL3Hqf/9XhA7jpy8?=
 =?us-ascii?Q?D9n9EX72fYm1WvTBVd/kqNRGxL/mf88xuuBFpkGFbjuVqUQ9kBqWx+uTSnJQ?=
 =?us-ascii?Q?LlTbAMsM9+3z59026S5T2T5ISJF4FSCUjkd3qfNm3uPjOLGRb237P1qU/7oq?=
 =?us-ascii?Q?rYL3IYdlzzAavzbBzaNHdS4hW0VBfL+XtdVIgiproLpCCxJkeUnTHXfZbsZN?=
 =?us-ascii?Q?xQR7uHDR/AxkFrcl4CiTOFWWj891heTjQ85AAYDyZbxGEp7W1CGrIuRW9s5I?=
 =?us-ascii?Q?SZPgBme9knr6DbdyN82tXmLAPq2Kn2UjXIvtpukgicGF/9zEOWlPZMAuI9Th?=
 =?us-ascii?Q?eTayqR8THiLykJ1jXzrxcMSDD2aLCIN0PUENv140IofJJ1riZhtO43qTKuhJ?=
 =?us-ascii?Q?unXlxzclvwhCS0k4ILK3gfgAJ2HOT4q3BkgzyB3eDUaPyG/52ByXp9MN09b8?=
 =?us-ascii?Q?/sBcetGOO/0fzZHrpft4F7MK8XJq3lAq/vBiLKTKGE/SExji8L3zRZigsR+s?=
 =?us-ascii?Q?AQAq3H7yoXs/aZ+tTMwu6bhMXvA6qIrgvD8phn8tMK72H60RJerk+MXOX2EG?=
 =?us-ascii?Q?6v4eALYD/plMjNHSnrHcqZux9JkV6lPIrOUPaNu2hVi/Nfde8yfzqhBER/+J?=
 =?us-ascii?Q?iwuBB9qi1UW3aZ/YmutmRn5vtATj/2X650yaFzni7m7P291raMpBjAxHD33f?=
 =?us-ascii?Q?PjryPjvU8hlE8Lf3TkRyNFWGQARhA9GgriNTlAv4lQITSY8U/xc/dMxBlpiN?=
 =?us-ascii?Q?VjEpOlChklx9fj28S4NcVUvNVm6LAXo2daUQob1+NNOy8j3eKwfDmsI0Xn3d?=
 =?us-ascii?Q?tcBZPNvyB2YT/wHLqxBVQKB9+IycltxSFCbd+zIGcdH2ZeWw3Nftexpqeqq1?=
 =?us-ascii?Q?u08bxNreySLvpDs5HMZwbYpQqPM4I2Uy1ZcguBOMPK/mtWN9TP0OfOV3vp+h?=
 =?us-ascii?Q?+ZyTwCE6ukaVKpeunPns+zJOcaAewV75bEuPvWJZYX/CGrQ/zB2mPUpX/IDB?=
 =?us-ascii?Q?IH8vzKJWHUN6XKAchniX1t2rw8Y3Fqtg9Ei3hQU3DFBKepyBdC/rdflvs4jv?=
 =?us-ascii?Q?qwovc3P74oiCWfJ5qgq9D7U5BHuJQh8r64c7mI29Kpv7QKXGgDLDKMa+BVZT?=
 =?us-ascii?Q?GP5IVLmqkMGUAHCkDklRO2dMY6vTZjQouHEZhhXpgYzJwS3uOOmCuP61sLBD?=
 =?us-ascii?Q?u4Cm4YcF3l0XD6cJkEgtlR6SVvlmDpGCveOqAD4G9NU3h47/lrivsnRrsPqN?=
 =?us-ascii?Q?/X+8/Gd0EnISRGa6HNCLhhA3qpJsGprS9rtGwevGwYZt5GuEmehmxYFXJuTY?=
 =?us-ascii?Q?A3YdMYp3dHg2OZbS5QYBA7i59OQAvqJFJ8CtyQeHyNcO6oU2fKS79IQKV52j?=
 =?us-ascii?Q?+TrJ8qfH+8W39NW/HlCLt1Eze/U//yG/5YB0emkE8gyJULkJnC/g7bE/pEyE?=
 =?us-ascii?Q?2JVa0h6MMPtFzIOCsINB+BEORAi2qrdswkcJ6K8Q5ZAypm0jRjO6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6f0ae02-6afb-428d-c4a6-08df50eab37a
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:08:27.8507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u0gK2QUGUSd5/pzKHDw5Xr5yQmCIsx/aKNM8cFq3dYqn6ZvcM1LQr9ZKPPnlyd1bM9QS1onYaGYfLmYghMuEAQcM/KG41cGY+7342zfHa0rvqFfTUMbQUhpueNbwK4W1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8268

From: Shengjiu Wang <shengjiu.wang@nxp.com>

fsl_easrc_isr() ignores the return value of regmap_read() and evaluates
the interrupt flags even if the read fails, leaving val uninitialized.

The interrupt status register is volatile. If an interrupt arrives while
the regmap is in cache-only mode, for example during runtime suspend,
regmap_read() returns -EBUSY without setting the output value. Testing
the uninitialized value can then produce bogus FIFO error messages when
debug logging is enabled.

Return IRQ_NONE when the status read fails instead of evaluating an
invalid value. Also use an unsigned int for the status to match the
regmap_read() interface.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_easrc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index b7a429170794..a4f98bcb8e22 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1968,9 +1968,12 @@ static irqreturn_t fsl_easrc_isr(int irq, void *dev_id)
 {
 	struct fsl_asrc *easrc = (struct fsl_asrc *)dev_id;
 	struct device *dev = &easrc->pdev->dev;
-	int val;
+	unsigned int val;
+	int ret;
 
-	regmap_read(easrc->regmap, REG_EASRC_IRQF, &val);
+	ret = regmap_read(easrc->regmap, REG_EASRC_IRQF, &val);
+	if (ret)
+		return IRQ_NONE;
 
 	if (val & EASRC_IRQF_OER_MASK)
 		dev_dbg(dev, "output FIFO underflow\n");
-- 
2.34.1

