Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747016;
	b=JLC5w3WZLDC3FE0b8Ells2kMFJp7kZli8FV10RqS+CbdAgyVmMalMjsv0VDB8+9efvT4
	 L2tc+7HuSJfVRUuMs5oxwZoXWC2p+BSv3tLCIlSEQJdkFqKM9WbZlzbXFdGKTNNYDcNE2
	 r0X1fkfE0ShXY9Cjzdd56m7kGMcYRDjO8ojsaHtO/8mB2oD3c8r+u95TZc1XJqImoHYgd
	 Xa3AMKy+THLfz0j4mIBCpaua5MQRrksHLwUZ6Ep13hXRVhDI4W+OTnJdGGKgWzB0jkviF
	 V1H8byF82ZAtsNAyJSAUFASXwm8ankD57YXJUfHIO5ZldFVJPARR3WxcsCPXlOhXxfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747016;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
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
	bh=j1s0GP+j3XJQkfg0quID9s7C4zx/B0xYfy8Jz2E1IfY=;
	b=FgRNYj1BI+UARla2lii0vP+wrYCdRnjWarS4NMHgBmoAEICE0Q4BOfTo5QTVOd9ILC4z
	 1QPoGgRr9cp+wuBPqQaKTqwv2dgg3eh7ZgBHAiJ3cUO7Ohf7cDAEDf5CSja158UMgfsGu
	 Lnx3GCnE4Cifa249378zxHqNC+L9olQ8f+zCm73PJ1VOIHOK5cgQo4ZBNWjvK41LWXHdL
	 Ll4eTCKHFs6oaD0rzStupUTXj1QNqWZt0PXhoLG/vD2y5LjyhIiEvHbeX1NZ4Dq067Fwe
	 7gUKjkV0lJSEPo8ttaMDhp9kP2p8gJq2dTEJJnmwttlq3o6KFMQESzDqsZ3W6knat6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jyZXPpXE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.23
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013023.outbound.protection.outlook.com [52.101.72.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B18606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 16:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B18606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jyZXPpXE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xl0TbGYm1gAnxFIPPKZ0I7kEuSHUGTFYhiDAlxdtWnW82gXwg6efZMkhp8sMVW2jNf/Hd/YUyaUsm1FX4w0PjsZWbhfn7ABvbJcqLG7MmsdPytgycmQo8G8/X5l+kOfdz8D1ffikb2pG+428uGIRMNfl+ISUH/Db9j7wlW/xdrI55Zjc2FTe+cyp1KyyDw8nPyxFzVdvw7JNo2VShfZyxkDObafwJw82YiHnI9fE9EzZriRjdzRDouQOWiLoaFzMPRwoAqiiqjIyyx1ZcxszJGcSRPLVJ0EGblMJygSc7UqhIFNceJzrvqCnOwF+PJl+vLV93K7OZsV6hVD0KWJSEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j1s0GP+j3XJQkfg0quID9s7C4zx/B0xYfy8Jz2E1IfY=;
 b=Fcu+7BrEEpL8TqCrxAPyCMwfARqlcZnz1mZVEOwCnPCWibcBtbtiyJCrpFYxcV0Oi6FIP6S0dipE9n8ywy86DdwnAEtcRG1BcwuZLGMoeViJkkM252B7zhz7BjBa1z9qDWU5YbaB1xaA3kePEEovAaXMHulvXmO+Qb8GuvB+Q6WRf8e8pr93MkJh5jgqLNHQbEZ/r1qHJFzyzfem3Mi1a4Vp2X7PKR3B7H/3rUhB7xj1m/rDCdw3EivptABWmMc/5P4neBCxQcLmOUixB99dyyLngtgAfMYeBMc+cy3PA77bKWUwizZbMSygApDqj6W1//200DXdli32zyfmowwP8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j1s0GP+j3XJQkfg0quID9s7C4zx/B0xYfy8Jz2E1IfY=;
 b=jyZXPpXEWhDwczBTd2uXVcXpBnO+ti5R3yqag/R8djHX5OmGg2MZurFl8ATZtEq9b1MJOGxVJsvKbDNdtl5fyKuaQU+m+5IcnRh0yZpxXXGcuoBIIVzEt6X16uymKM26lyCs9AmxpapqkYfJ7mRSO8OzhoTR40hTAgzorEV8cQvIJew8lFhZYoVgG0WR0iEwpHCuY7NLRnjFptsfbZgkADmw002XUid6s6RCbllmgvN4UuvxOtK9YutoSZWIj1sJ9EPWkPAoBCWN1a5c6KmTYEC75EEYvsIBK11W17pdKctV1FJXbCqh1Kyc0VbYgTIsbfGeP+sqItudHhRXQnE4sQ==
Received: from DU7P251CA0006.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:551::7) by
 DB9PR10MB6424.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d8::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 16:23:27 +0000
Received: from MAD0EPF000008B9.eurprd04.prod.outlook.com
 (2603:10a6:10:551:cafe::66) by DU7P251CA0006.outlook.office365.com
 (2603:10a6:10:551::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:23:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008B9.mail.protection.outlook.com (10.167.241.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 8 Dec 2026 16:23:27 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:24:49 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:23:26 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 8 Dec 2026 17:23:13 +0100
Subject: [PATCH v2 1/2] ASoC: stm32: spdifrx: Stop control DMA on setup
 errors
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
Message-ID: <20261208-upstream_spdifrx_patches-v2-1-a99668ea19f8@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
In-Reply-To: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>
CC: olivier moysan <olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Olivier Moysan
	<olivier.moysan@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B9:EE_|DB9PR10MB6424:EE_
X-MS-Office365-Filtering-Correlation-Id: 1263b451-1104-4d80-f44c-08df554796f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uY/ynfpIA4pWgOhssnas97ZY9Vp6WdaMBVShoxz3+/Us7sHEFKtVoKbdhatJ8ouuGFgw+wWvJT6q8PICupPYjltFxbLJ1Tm5gFQ8FPsLK4+bAWR6S64mJShpA/6mDTiSCLyee7ceof+6w2eE0SDuUZKhSXg5Qa6tL18/grQ0981lcOcf1RHbIHL4SZtxpx7CvnZEVErG1pAQTtT8UweFKqCOV354XFmRokNlHccErMk4c3Ci07a/K+KGAbG4GRx1ALxmtL6dpratZrlzPfYFG+O0xPoM/dP6taCP2ph78uL0yL5Rw/20wYMYzZBQU6NwJIGEFQO9zQmQz5FuYPUKFZOlHvw8Ao07wRL4IGs7QuOlj/3KovGtDi1LB9VeRvH8NY2h9gGCd6XuKSZ3Df59ydcOe19z8A7XtsDXZgKHGzHZKL9kld3QmM/i/3Zgb6U5Sfmzr5Glt5Ds1d6R+PCDbgvIp+vMaOOUY9dZjXXaae6NqUtQRw/6MNyj6q1thYCvXHRdCqPhfXLqGL6X9kgNk/mRMLX6QR1T4FD5kp4DERxjOfZAVGIciRT8iVdaCrcPi322G3RDhwio99Zx2HrN/JQPvcIcmxzNa4xD0K8SGsNQS/kr+fsQyRvvBuGevIG5rfcFv+E//aab+hvMfZqme+3yxYDF/IAzIBcDsgscfmN+i8rMfPAyXwgmOo6cMc4pxkIE35RoCTu3DJP0ilSVZg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mH6Ib5oWew4xE54kzAElnk68P4ArH/80v3y7n4Ci6mJYKhAHI+KaQXR8ccY5/SAIXCTYgXnXe5+K2ohERSGowOjru6XZ17FQ0fhNRGfCxzXgRemo6BxKEWFIw0vDdmeeEOVg+T3ACXZeMKDFYkaOJalIixf3xuVORb/3AUQEjtdwMhEyw7pOH+0HwLHqbawHuOopBs0+1sxzjAGQIqoz+N9fUcfmJ9evJXDcw6HhqZFHK0lK7phq9to50s5m3KsOWn2jaNzSgtdPVZO2nkcYznO+4AHCPJLAwHB7NwhcYmjo452fdz6lxANiB5v+9uWZ3sSRl/4q9yyoPSLrAGDgMwiWsFGGt98ts3ymyLWjAvghx0B+dxfKz+qxW1ejeO5F3FECPQAg5/3zDOeMzn5OuO/Q+FJSseXUwbMO2ECCGmZRMJijshWpDq1FZ165v4UF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:23:27.2717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1263b451-1104-4d80-f44c-08df554796f7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B9.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6424

Starting the control DMA before enabling kclk leaves a transfer pending
if clock enable fails.

Enable kclk before starting control DMA. On exit, stop the DMA before
releasing kclk.

Once control DMA has started, terminate it synchronously on every exit path.
This ensures that no transfer or completion callback is still running when the
driver releases kclk.

Fixes: 03e4d5d56fa5 ("ASoC: stm32: Add SPDIFRX support")
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 sound/soc/stm/stm32_spdifrx.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index f594634c07c4..59088e7159ff 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -315,7 +315,7 @@ static int stm32_spdifrx_dma_ctrl_start(struct stm32_spdifrx_data *spdifrx)
 
 static void stm32_spdifrx_dma_ctrl_stop(struct stm32_spdifrx_data *spdifrx)
 {
-	dmaengine_terminate_async(spdifrx->ctrl_chan);
+	dmaengine_terminate_sync(spdifrx->ctrl_chan);
 }
 
 static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
@@ -463,16 +463,16 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	memset(spdifrx->cs, 0, SPDIFRX_CS_BYTES_NB);
 	memset(spdifrx->ub, 0, SPDIFRX_UB_BYTES_NB);
 
-	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
-	if (ret < 0)
-		return ret;
-
 	ret = clk_prepare_enable(spdifrx->kclk);
 	if (ret) {
 		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
 		return ret;
 	}
 
+	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
+	if (ret < 0)
+		goto clk_disable;
+
 	ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_CR,
 				 SPDIFRX_CR_CBDMAEN, SPDIFRX_CR_CBDMAEN);
 	if (ret < 0)
@@ -490,9 +490,10 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	}
 
 	stm32_spdifrx_stop(spdifrx);
-	stm32_spdifrx_dma_ctrl_stop(spdifrx);
 
 end:
+	stm32_spdifrx_dma_ctrl_stop(spdifrx);
+clk_disable:
 	clk_disable_unprepare(spdifrx->kclk);
 
 	return ret;

-- 
2.43.0

