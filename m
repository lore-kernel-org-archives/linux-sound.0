Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810033;
	b=o7iQ59U3HTNu55BWZCKvk0P2Ft0Y5YgfAS1Pb2bXNXTVO2pUAW1F4l2/veYvpIGnif5C
	 8PJivKfAHL1E8i4z4w8Fawl7HCiuPJOgLBmJUTIShnP96VUfNfTBv8Vi7aqlKuFD9jHon
	 VB6YEKHBWb+meD2z/16xA6hJW1F7s6AZwEJBsFNES9jkC+N1yeAq1M6GcsG6Li7hoC8LE
	 2hSZ0NdigxfjS5zru/KHUuyXA3twJRaqMQM0XIDkZdaC67lFGs1Mh4iL09eJX1O3OXVDb
	 iUeao5HO1P6YVammFfZ+fia//6d7toLCaP1DDep0svlRHTOthBHnN/kuShn5v8wBTow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810033;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=g6GQoEShrClQF16FYcl8/lqPiq69WcU6zKhyaom0/CU=;
	b=HfpYDjSxK6lPC00H2Jj/lcvmmh6p6ReoVHCl1qJfMnNuDzSLHFzB0xQLjS9/pRePRpYl
	 iw58aH03gj6REw4dOx4Mn2cyoqSGIjiq8yknOrq2v/uvUZ+fuPeMjhCZU7NWssyqq2u5J
	 bu76gPxz+YA6EQohtU6g+4+eL5iUsLjk04Aw5zYNv0W2Ju+1MLc8lFKNknvlVH87Q9Md7
	 PWxLd2YpONgZ5ahZF/u//DZYtwm7zUZ0zgq27Z6jv57taCum8BYelTabNylhFL7iqVvt0
	 LtgnEOP5ITA7aAMdx3lUSb2IYVjXHuMV9o7OoyBptQEwdGfMgOIB9TCWGO8XIyKR+Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Yc41pUIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.6
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013006.outbound.protection.outlook.com [52.101.83.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86FF606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 09:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Yc41pUIk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OW2PwYxAwW3e0gqn9Lu/aQBidaaRhNKIYlESBofIyjqGfcxLmSDx8MUobeMStKYVWFfqcnQPzXZjCtuq4FvVpYYJXiUtn/C3DyeWVcYK7pPVhLH1xN/yNgqy6a18ts7SUwJf6CY+X3BTVfaMN5zY2qrzMJyVDXE3HsT0KgV82IzdSFSsdmK3CiaPQ7K4SkuuAjny3dvEBVqZDVx/qjgaRUpK5dKMPzXrb3kNILbN0Ngk+ViFC5m9OwwjI4GOmfYKtcnRiamBjfQGqnpijdOXApj7TtO+upOLH8D4DeO/DB5GdsnIiS4ezPq8Cycyca/0bkzKlQTPuCisApqchNsc0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6GQoEShrClQF16FYcl8/lqPiq69WcU6zKhyaom0/CU=;
 b=lSEfAcFv7IklNb6juqVqRvLiUVdo6HZqiRHfe1Av96GLJnP6uduXkzIHNSxEMmC1PqkVCCkq/z0dL+Z5KgjgRLctAK10fQ9UM8CwdiWMJYapuI2Cym/YgD3WJoFkksjcSmYvnURxTLawaDpL0KBdHYAUSwDspm92sF9+7zK2R/V1HyBFEJ1aiHBeuucrkZHU58/+Pco6yV+84wwf8HZhsBGj3XZyyvIDTLxbChegQYW2SU+wNT+J1i+1Suk3S24vqIP51zInPuiqPhJZceYE8LZ6mvX1nR/Ma6dw80E/XpQXKjt5SQlDx3T3ioAicO1JNcOfeckiY5cxsBtRLDj4JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g6GQoEShrClQF16FYcl8/lqPiq69WcU6zKhyaom0/CU=;
 b=Yc41pUIkgjSkHJ3bzSIx8QU5W9kxFai+rhIPSu1JzvXVEYnv0uRBh8f9F3pyotzMAdbVlnIE2V7g9TXjsBYxMoBifrfclON9mAOOcjGypVsPXr2F8cnFMXa0ae9LlD7mgKxwfadVi3gy3l8dVeD/oosvAwlXdBBcf7fcuGspDt0ZHiE6zFyBIy63zmVivxuoDitSHZLAhmkCwZ5YPfQmEGheOALpreuelgXTRLujv69dyZmsQkTgKHsIrI11o3e7Ex4SiUidHwIrFsbygVFi6a5I9voUAh8v4VobljCAvvu0v4Zg5qKNRjqpAiFUHyM6AGKMjOzumaD77ZSajlFB5g==
Received: from PA7P264CA0016.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2df::11)
 by AS8PR10MB7757.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:630::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Wed, 9 Dec 2026
 09:53:44 +0000
Received: from MI3PEPF00008498.eurprd03.prod.outlook.com
 (2603:10a6:102:2df:cafe::48) by PA7P264CA0016.outlook.office365.com
 (2603:10a6:102:2df::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 09:53:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008498.mail.protection.outlook.com (10.167.240.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 09:53:44 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 10:55:06 +0100
Received: from localhost (10.252.23.233) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 10:53:43 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Wed, 9 Dec 2026 10:53:33 +0100
Subject: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before disabling
 kclk
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
X-B4-Tracking: v=1; b=H4sIABwlGWsC/yXMSwqAIBSF4a3IHSeo9MC2Eg163Oo20NAKQdx7V
 sMP/nMieHSEHloWweFNnqzJkAWDaRvMipzmbFBC1VIJzRfruMFw8kpLLcpG1LqSkPPD4ULhu+r
 63/4ad5zOdw8pPbD4Rf9sAAAA
X-Change-ID: 20261209-for-next-591904706951
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>
CC: <linux-sound@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Olivier Moysan
	<olivier.moysan@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008498:EE_|AS8PR10MB7757:EE_
X-MS-Office365-Filtering-Correlation-Id: 0900a41d-6c1a-4eb3-8aa0-08df55da4ff8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|261028144727099003|11063799006|18002099003|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	W/kGlgdk2qmx/RXcJqDYa79vywGscmqSYyle0zGLMhdCg2rrSiY48RmfVIMWG78ChTGiqf7XgcMPWOq9LtWEce+xmOmAvwh4xTCSxUyZZx90a3g9fu5zmzAj4Mvlo96QhH9Yk//JCBWdBd9hGk3wqGeBpt1jiBNmWXakx8A3jSgVYmR/RBJcLMrMSbqDRuua6TjiSQF0b6lzVFjOsZHtjXxv0qs9TTxcpikrY8ZZKkTNvxs3kDe7goYkt70NcKXPU3QyHoqWluQyCRHLTP8t7L7yvkUFz0miJk0NiOcuyA/Z+EV2tdACpcyhYD0Nb//Rr0MyI+sXTkCsH1orEBa11jbDAn+9d2Oq+pPUnSbbSDP4UKJEBPhBdX/6NXzNf57pxehevw2wna0OeCUr1PxoerTC9/0M8jlVfOdeXW7IzmIfZ3otMYV0N3460uaobuF+hn9J6iBHBME0AFcYU10JQ1byUl1Hl0/d3ra4V5NDGIKfTmoDMwdi6Nt0BBW8zEM6MO3ixcNIc/q5HX55gN25oxKgPAxHFxYJB5rgSBL6lX8F5zlAWf19tXEBMC74nQ6vZyLZDGqGlJuHmJdgKVRFLi8jPKte1R82O8/VFKN9v9VSdUBpFz4m1nwz4fRLdEyp+GMCMGNfNXlCSmoyv5EunTxOdAxrfwp7GKYBzOe1wdRonQZDwsf61yEaFsiOb1hktAtevYXDpt0fu2Gmm+Aq8Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(261028144727099003)(11063799006)(18002099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	y8xzmbhGhJ6Tgnk1C1E8Swg+XvzPCXVE/OAzVflU9+djvNz3/q1GzScZKxcZoABJnPB8d+C2YexWo9Vr6qVgKwhTcT8l0DFR/PgdcfIbpBz7HolW2AEMQ299eT9qK4dWG6f+1u+9/Pl/YitO4zIpcV+COP3LDJjuhqYaqxGn+MFI5/HhlSILhGyxl2n5WAUn8NjlcY72SHtvdNzAe9gVEo9MlnMW7vR+2v9PVvc8SxNiYqsbhmsrvRvFc4LsRwq3crdWLmNVc9Ced7whAE7oIOrlECxI5ta8XwbQ3JxXjvnvjmcCtSJDLuVOvUhyvl3C90bmAUiAqdl1DyaFSDjVlsa7sqYXp09djv38Kz4v8HJrW6MS15e9Kjo0vhxNccAcdBz7TOVj/SoiGzcUoDwXJfxamPC0sR7m3KcDk2LTIpboEdI4P9SKD2648M/qNNUF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:53:44.2458
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0900a41d-6c1a-4eb3-8aa0-08df55da4ff8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008498.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7757

The control capture path can start DMA before kclk is enabled and
release kclk before the transfer has stopped.

Enable kclk before starting control DMA. Once control DMA has started,
terminate it synchronously on exit path. This ensures that no transfer or
completion callback is still running when the driver releases kclk.

Fixes: 02849f1501d3 ("ASoC: stm32: spdifrx: Stop control DMA on setup errors")
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 sound/soc/stm/stm32_spdifrx.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index c54e910cb734..a05febf817d5 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -315,7 +315,7 @@ static int stm32_spdifrx_dma_ctrl_start(struct stm32_spdifrx_data *spdifrx)
 
 static void stm32_spdifrx_dma_ctrl_stop(struct stm32_spdifrx_data *spdifrx)
 {
-	dmaengine_terminate_async(spdifrx->ctrl_chan);
+	dmaengine_terminate_sync(spdifrx->ctrl_chan);
 }
 
 static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
@@ -464,16 +464,16 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	memset(spdifrx->cs, 0, SPDIFRX_CS_BYTES_NB);
 	memset(spdifrx->ub, 0, SPDIFRX_UB_BYTES_NB);
 
-	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
-	if (ret < 0)
-		return ret;
-
 	ret = clk_prepare_enable(spdifrx->kclk);
 	if (ret) {
 		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
-		goto dma_stop;
+		return ret;
 	}
 
+	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
+	if (ret < 0)
+		goto clk_disable;
+
 	ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_CR,
 				 SPDIFRX_CR_CBDMAEN, SPDIFRX_CR_CBDMAEN);
 	if (ret < 0)
@@ -493,9 +493,9 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 stop:
 	stm32_spdifrx_stop(spdifrx);
 end:
-	clk_disable_unprepare(spdifrx->kclk);
-dma_stop:
 	stm32_spdifrx_dma_ctrl_stop(spdifrx);
+clk_disable:
+	clk_disable_unprepare(spdifrx->kclk);
 
 	return ret;
 }

---
base-commit: 3bed354c95bdb036446215560504c56761656486
change-id: 20261209-for-next-591904706951

Best regards,
--  
Olivier Moysan <olivier.moysan@foss.st.com>

