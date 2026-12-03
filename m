Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796268217;
	b=Lb9fpKk4h6k/aMkgWuBUWhJ92SMMuJ4+h+TE+ppZkwX6dcfREWkpRAoqidmYBp8y6w5J
	 pfieQ67Pmd3M2UfekNxTUHC9oQ3h2Fe02lc4UiGinIZ1BTRmerd5vnMFzF5Fp05SMeUBx
	 VOBa+ueK1gL4HnqHVoxipVm0C2cFSFswBqvHZAxlWm+ycQP8+pt0Kov7Sk9nAvrkyRsQ/
	 aKvNZpYCxjvQlWHfQx6ZL0gCWqa1PcN1f4RqcGnGetxfjAZ4LqYJbkqsYVMv8gNP4LHAQ
	 r4ATZDnpqx95PvuiGcPRyqIah5JFDtYmNpkxVVDKlK+jm9eMSmdN2QFBOrUw2uGmbeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268217;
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
	bh=r610QuDa0ia6Bunn3TJVtBwmov10vQ4xdeao7sWpKbA=;
	b=Dyp7HanYhcYt4WkLLolSGzQWUAPNXKp9RtJ1ww73FEo7Ipl10KqCWhTODtKr2VZXHnab
	 sE5tV2H1zsBuiz+MIwpVCVlOUzpeFiqYDayfkIabO5I8xIRF93GAJ88dQu8zodMM7OPj/
	 CIKprs7+wK6YdAMu7UfRTQKiHa9bIctWKLBphy4oZete2a/FI9LTAfVVOxfODg5JBBbEU
	 3xCCxG9j7bEZPVIrp72HfBKt26m++6tc5uOxh2izEqnQ1PXcXP6fWv1/xrvtSrbV1EOKf
	 9Ekw0r73KMlNiQruVGtm0YLwquUBT30XLbVoA8wWa/4CqGqNNk+mUMrdA47FiMM8awA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fwr4LY2n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013047.outbound.protection.outlook.com [40.107.159.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8701A606A337
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 03:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8701A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Fwr4LY2n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eTGuk5pwVx6UyT7WSzpx+sIjS85+H/TR67oNZfsRgz7wmBNdqaQzmdo6e/SpuwJarpl2AB7mPf8vymf9emtkln4hcZs262mIqdGRSJhqaqxf6UJ9ifibNjjJddZRz87nDA6vwyq1d2upsNwPUDZKa0gEpwZd3twc3v9brPviXT4RdTTADsAbE9AU2b4VedY7IGKHoAXYOWiztlWJfZ6eKzJph4/CQH+p3gV/ok7KuRNE1AfdGcU/ttl0rxZekWv/jt4ekjsqYSgnif/uhGp40LNw7ibHKZCXj+RjBjv3GMgyB7ZbeXGUdaSUH6p4AS3TBK75kSqwlsEs7vG8z+XGkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r610QuDa0ia6Bunn3TJVtBwmov10vQ4xdeao7sWpKbA=;
 b=Bx1MyWjxS3UpPcxiFw6qevIG1TYgNAByfZmD3tdnjFlfiH1R3/P7q83O3+7zqvKRt6D54yqZRSX7ZyAs1jI6uKrWJkGEBs2/BRepvxDYKD/BaV7cXl4C/uzaPwbkwowu/8US5l/PbySFTUlqfyvDbKO8TZeAlogzmZRukMEuCRToKDllg7RpEHgaQYQXAJkbB0a6E8lIRC+BQk08HPdOsThYo2r58kbpehd/e0MfLeaVQ6ErvEaoPrm6zNXgiRwkBCXOS/Yuu3decc60PlCms6ps0RYxyq2BOCxd4aSBK6Vds8cyp/zrh+uLk2rtkylk64RU/7oW6Vy3+XapvQZlnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r610QuDa0ia6Bunn3TJVtBwmov10vQ4xdeao7sWpKbA=;
 b=Fwr4LY2nKey/m5DP4vWxkuSeX/V8SnyhcwrCnzgM8Tpk6qkYnDLP6N13CqZ2bqHrO6tQvKXougIj+ISkcuMy37fLWA3CrWHiOyKjB+mnHYNVzRUoSMzPg4C8fre+opQGfmCQ40OQyy6rcTH7dHGMMP8Jwafzyn3toqLX6C/uIXKRGZlN+oPW/qnnC+ipv8CgPjncvzI6vAx3V4HiFUf3P+egRjMKdPMgytIqDx+pQeoqHyBtyUmayTtPIqeaxjGPg2pOhbC8Ph2FqwAqkr69VOgGdjq8jHMe9rTn4bQsZlMVy2gJjXppHVwoXTDg0sDww0QLxnu96rHiXDUWAYdzFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by AMBPR04MB018952.eurprd04.prod.outlook.com (2603:10a6:20b:789::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 03:23:33 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:23:33 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl_xcvr: Check the IRQ status read result
Date: Thu,  3 Dec 2026 11:25:45 +0800
Message-Id: <20261203032545.2079364-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0013.apcprd06.prod.outlook.com
 (2603:1096:4:186::18) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|AMBPR04MB018952:EE_
X-MS-Office365-Filtering-Correlation-Id: 4da719e2-f8d3-43f1-316e-08df50eccf24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|921020|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Y4t9jnLM0z1D/yEAm+wI487wNa4ei4+T8lRMic3GKEHnK58tdFA9zvxJzTYcF9Kr3BpqJF98dDp7kxQIYV1BctmeY4NHz3K+QWdA+geBFgeK8xKKz0HxDmc56IjT4Jb9BZ8cSpl8zKF6xmX2aedteTTB6cfoZTl48NsvjOUL5i4fcPe6BTS0rasNOtYCYLnTXKlbszPomLcKLrzdjfJ9RwSfTUjzkMVTIqxlL7BKgjy18RvgRoklENaxrRjI4fchl94aMIwvdw9Yt9oM7bKY3/IZsdHAt2EQDmlczzOdMXekFWtxPERIsg80WZX8fljmdycQ4e1C+oanZa9M03mMy6tZxgqT/Y984SV/gSbFg3C0lkQpzGq3gNmMqFLoL3i8INRdlmtvDEj7XBriT4nV7X0bCBRQzQ4z7PdMxyCvLzeXBwS6+Uwma491TSzRXj30bY4jkUdrovIHgRhSNxIU5hjTTQSQI3gQNQO6YTwm6WHs244AYqXujhY/5w8TBSGt2+aUsAWQZjQlk2My/vJ8172Z0w0OfS9GnWCFa2sfVzHhH7d33mKoiXFVb26LJ7p7EXDyYGgabvDLeLwcFzUFZlkxKH4+iRDczGug6zKj/585jk3DZREPBO8FXsmfESkcxQA74h/FC71r42gRBzr/4teu8a6ePp8u+MbdJeGkt7loqEFSanvCIVVvw7eW6tUhB1wX2pr2Ubpafvd+Z4mt6Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9351.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(921020)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vm75FZRMRPu7U8M/JbBLC71JtCPQnNAtq5Z4fdZxV7zXz++GfWkEEHyXhcS9?=
 =?us-ascii?Q?cYbMfRhaDorMJTQpkXSHA5Wx0qqMxQnYO+/FocD/jkh9xYEMSdFrLNUwdixg?=
 =?us-ascii?Q?YIIuUIFR8DTSYP8/gudrn094Qjfv/uNIP3nphKFF6qfrvE1KocGhX81+a4yk?=
 =?us-ascii?Q?JA7h31m5R/SN1ItxH3SpzEG7zPLmX6TMh5YRWJhZVfxvmBQiIvfhl6RsJ8mp?=
 =?us-ascii?Q?pXxDeR4D32BUP8ohYn69QPCezDzVo6hRqKwnu8YTCmEtOPH1sR7PtnIcDmP9?=
 =?us-ascii?Q?6ILQfYmuqzEzbTA1UbtiC7LoMp5TkyDledfO9gACY5iopUm2UGCYUQ8SRZM6?=
 =?us-ascii?Q?jwCHqixFoegKUyiL32z/VuHT3f4j8ZvLsuJBxl5sUfoiuT/R1JLHRcFH5HrC?=
 =?us-ascii?Q?xKRVUcht9o6pm3lDdC/8LZASWfhh7T8BmYtPngBAoEyPymEQ1cmbEVKE30Si?=
 =?us-ascii?Q?owO/QvNpIfnePGVGP6gZR0E/BBFKmXeommtjbdbPOdwzYqaOPHpUxS9LScCj?=
 =?us-ascii?Q?ZwE6Gm8ZLIQq7MbMEQw9O1TdIwz3qrg90cDN40i0oer+Khcf4HfDheFLtDZ3?=
 =?us-ascii?Q?XmsC5jXF/6DXEQ4ReavLiWIfUITzevF9gi0sjZ8l/ObPWUUoRuoiqkkrzXCW?=
 =?us-ascii?Q?R/ogWStGAqdIy6w1PVW42I9AQ1aSJaXqy+iBlw1rW+YD07UoWWxLlvRwIn0T?=
 =?us-ascii?Q?klkINo9M3tjJNgoi9GiMKBuu5TU85e02VsZtRJzVgdddgUXWVyRM4uChMhf4?=
 =?us-ascii?Q?GAFknQYwnlDA99YURC+uDQkzGfma+kG4TtQY+7t9n1h3vboqVPOSXgIhRilb?=
 =?us-ascii?Q?8YUvg6XohBsZftGIpFTVtoGj0etX2cuCRMBzcrC2E+KQrxw4OoCabw4YjHD3?=
 =?us-ascii?Q?J2F+eiLuMm7K9cQBBG7aVf+TfFe2D8VFkHpBI/r08EMWSHKw6nbUXeTy4mgZ?=
 =?us-ascii?Q?PDllcPdhqCkxlSfuQMbXCZAeqTR0553FtLozabVRe4hc/u1WID3t8XPGzjs3?=
 =?us-ascii?Q?0vK6qG6pXSXGZ8/Sw6M6KuuuQia7H55xzGhSHpam55YKxtFiLK6m0ajn9GK7?=
 =?us-ascii?Q?d9NbCkHJEZY3dSsSwFSWfIoyuVhquguBPaR1EVRjN7A3+1Yed7zDXDfPDIgh?=
 =?us-ascii?Q?yaozAAa1V+9OxdaogzUB7IhKxAHQaXxdocNF3s0ebDW3m3Z2TT9G9ZfFVLEC?=
 =?us-ascii?Q?fGTy4Uu38M8L6qI635qpvbHeGZiCQeykTXRncvBZGG1PLryhMOGi6RlRZMi4?=
 =?us-ascii?Q?dG+WP6TQ+JaAhFMBNuES0aei0Ubsn/RzReqGwHCrYc+67zO2JJFHr0QuWfIw?=
 =?us-ascii?Q?q4LXb7jCygGS7lVSM8GZkDpolKwdgGu2UGDANj7tYwpPfw3Jh6S67sRC1sgl?=
 =?us-ascii?Q?AUkpuvnStzcmeRaLf6qewbLcKKoJTxlnvk6IYU9aEQAhKy6l+9Re222TTmEk?=
 =?us-ascii?Q?Pra6nfXgLhyd3IKpXFdxlTBlROfariAJVHo7/S1Ro6NzwBfGQai8i7033k2Z?=
 =?us-ascii?Q?XeHmCUO8w12yVuJjRXRlEklfuboLEmGMIpIXno9IHODuO8pUyNGxJviS1//I?=
 =?us-ascii?Q?8MN7kRW7WSdWLWeGZ4FHzLPRs7ScOH9nQddG1zbdWuV0fIKopxvJB4c79dps?=
 =?us-ascii?Q?xS8X0nETUMb5X/BgKHcs/0gX7XRjKt5vu9+/0UG3Sch51alFUVcPGi1kl3aC?=
 =?us-ascii?Q?tcMccskRGYB3hHng0ehwDVZwKgUoemoSTIdXrcI7VY2dFAcfxrksN5YrDURy?=
 =?us-ascii?Q?55pIaH/VpL8TaIGBMCUrLZnNkzgn4h2LbrRZLOEPt3YnMo6rG67Q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4da719e2-f8d3-43f1-316e-08df50eccf24
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:23:32.9122
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sYxF19p0g/u+iM7Xxg2aBUFuxfqatqle+WFGGLgftj7gUw9OUEe7Nd/mb6V/hfBwGyk9VWZN0GAcBPxFYpp8TYV8GCQw5r9i5CNuRg+gb9lErzploAKo5qi1cut756D4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB018952

From: Shengjiu Wang <shengjiu.wang@nxp.com>

irq0_isr() ignores the result of reading FSL_XCVR_EXT_ISR and processes
an uninitialized status value if the read fails. The register is volatile,
so regmap cannot supply a cached value when the map is in cache-only mode.
This can cause interrupt conditions to be handled without valid status.

Return IRQ_NONE on a failed status read before testing any interrupt bits.

Fixes: 28564486866f ("ASoC: fsl_xcvr: Add XCVR ASoC CPU DAI driver")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_xcvr.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_xcvr.c b/sound/soc/fsl/fsl_xcvr.c
index fb996a55c753..7208d0e46e94 100644
--- a/sound/soc/fsl/fsl_xcvr.c
+++ b/sound/soc/fsl/fsl_xcvr.c
@@ -1594,8 +1594,11 @@ static irqreturn_t irq0_isr(int irq, void *devid)
 	struct regmap *regmap = xcvr->regmap;
 	void __iomem *reg_ctrl, *reg_buff;
 	u32 isr, isr_clr = 0, val, i;
+	int ret;
 
-	regmap_read(regmap, FSL_XCVR_EXT_ISR, &isr);
+	ret = regmap_read(regmap, FSL_XCVR_EXT_ISR, &isr);
+	if (ret < 0)
+		return IRQ_NONE;
 
 	if (isr & FSL_XCVR_IRQ_NEW_CS) {
 		dev_dbg(dev, "Received new CS block\n");
-- 
2.34.1

