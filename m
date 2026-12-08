Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724806;
	b=JtPb6uLnh21/8RDISczX1/S1e0G3I46KBb3DRzsEv3v6DvdyTmmtzXddvNNkxGZYkcv4
	 qSH4P+OhJ/evXenH3rrJnNDomg2wTlfJ7KO1N64V9NpV8xX8GL+vBBM4wnWSMxLtt/LWw
	 5wFk/Xfcb8yNjFtix0/2pWlVrazGcEbhWtHvF0CMx8qCdKBRpUby4EeBca+NtPVxP9EHq
	 323r7ns3Pq01AYQaKw+vIlUNoj+AAB1fcwcFsIbHoGkbdlLiJvWIQQaGKghecLrqgG6kT
	 nsv+bWG+f28gRuWpUyo64bhkwEImtJgl4wpGaH98uw6Y21VrEktmeqIq3QKDPndsaJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724806;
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
	bh=iDy+EcY+w6L++Nmu/bkmccSgoWSrVYStklr13Tpryls=;
	b=zyxAkELHucDwBIxEG2sWYuHBxMQeMbbmqvyMVdNiZcqXcXKkrXijIav6ogWU7vmmZFC9
	 1sZyGshwVKj/rNqrRrici6TXjtUwb7ngTLyhws2O2IJEBJZ3CKIg222QzpEOD0BnXy3FU
	 TO3+bufPJdxVrUO4SdSog4uSw1ecXRY8XMjBxqYQGjc00MzqH6VBDD8zKBw675rxstgAH
	 SrPgXQqYyjQNAHWaIORKPuWJKFoynCW3SE9qBgBehMfB5FhBXLU7y2Kik6LlJLLqpGEm1
	 v+r0LKHImAMYlyWXw8T1BCZotYgvE/HDw7aRGjIKjUKL02M1gHjRdxVbWg42D9JY2Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jyO62VDl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013049.outbound.protection.outlook.com [40.107.162.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52685606A339
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 10:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52685606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jyO62VDl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=viafOgw0D6HiWniMXiqC815L300mw5+dKOgz8rCd/Q85QqDT81aWTeg+U+1K3HaP2gLuer3dQ7LD04j5qki3juyQF65M1GKbMYCIDkzzIVpSvDr71bo8upbR2dtJSi4uQcyCeMZhZx2u8OKgxiycnyFzGov+LyWP1e7lggvRjvb17EyQ+6Kc8we4kVF9HJ31BSLhX4COT63OpnKtg/n2nZcroOh5Th2ZcIu6rnaw0SC5BwVUI6P3fWbe3ZqfZE08huWXPj+0lb6eBhgj88JhZ26lIi0tHD+veiVXnxoBpsX2w4sRvcd3OLqPODe6exAwopwY5z6PTRIyusagccuFsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iDy+EcY+w6L++Nmu/bkmccSgoWSrVYStklr13Tpryls=;
 b=jw7kqub5TAQpQhRMP5KlySburRcaCuBz2RkaSoiMB7cpCSJuLVGRTHAL/j+U0JXARvmAOQ//q6EpAO8CJ9ZAiMlLH8cQ3DjcxWogZvmpaJYV3qv4P5rGmtdAu+BOFTzPuPhSlhZHM2Ur099hnc8YRt8xadew17AgL+mRke7VnYB0rudWQv/Sz9PMSjPvk6loSKhaz4joEgITUrDQ/WCszM+sUPnJNiT7hNNBpZOve0VAwdSQIpdh30CTkQLmbplScX2niCrPdsiuIu4uipBIWtsikVDwUQVlrtBDKblCvXBtG7v9x7c6G7MwpTu3N1NFjTD0sBqD04qMDzuQDxtcOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iDy+EcY+w6L++Nmu/bkmccSgoWSrVYStklr13Tpryls=;
 b=jyO62VDlitny7ux7ewdQ4VhSg3c5e0iIWwpyFJheBnhYhiEaVVlA3STxj9E4scPkjaM1/HSkM094ADw0pKPJVwUaJ7gWN5tvDtWlkXf9YlafLMfiImMtoWbWXzqJ/OtkJn25YlNitLQYRtdRrAgMCTzhjfwXhLSxHM6cYucdSxV2T7H/R48Y5vMQ9jdgdIuchXkTWgJ2ySXg9v4xs5gvhCyQcnRfBicS9bUEVsqbawifcAroSayGjEb3ZcrVRpe85UNAusvUf9erTxEY0bOS5TxVXbq6wm0U7k2InQbFN9zQSoqZc/7fGol5Q4SYu7cn2WZrs4swSBhDEEq35YYIDg==
Received: from DB8P191CA0017.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:130::27)
 by MA9PR10MB922269.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:250:119::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 10:13:19 +0000
Received: from MAD0EPF000008A9.eurprd04.prod.outlook.com
 (2603:10a6:10:130:cafe::49) by DB8P191CA0017.outlook.office365.com
 (2603:10a6:10:130::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 10:13:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008A9.mail.protection.outlook.com (10.167.241.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 8 Dec 2026 10:13:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:14:25 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:13:15 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 8 Dec 2026 11:13:04 +0100
Subject: [PATCH 1/2] ASoC: stm32: spdifrx: Stop control DMA on setup errors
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
Message-ID: <20261208-upstream_spdifrx_patches-v1-1-0bcf1d1b1e8b@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
In-Reply-To: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008A9:EE_|MA9PR10MB922269:EE_
X-MS-Office365-Filtering-Correlation-Id: 2aad4484-c778-4463-b321-08df5513e07d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Pld8ZVEzYqdoYwsqPubkqfrrtPgX7eK/ypCB4sPte/+zH4LiNc/3r0fcsPGgRTe4Zg/jOSKN5rXDf8Nj2bMcJCKuf2GblSXGvi6Nui/f0QaoAiRkjoYUFyS/ElDHovs4tcaccvdbXsvSep49xcPhnh/f/2vJY8/nia1kNac1oVcwUrX+MueMBI8o8hhz7vvEN4SfUH51Ao0dg3kqWaGgLRXIwXvdlLu5hcPwOScP4uKX4j0CbOn1ikY3QsKCQBuVytSukuU0hgKS01JKr2xyIYOmVUsOLns5YRO+jvuEb+XK29SnqbgZl0XhilmHakhLNPVuyOmc7tfkqmwdJZwJOydjYfpxWDlRueYbYRxmDxxknbyHyEJbi49YQKv7eWtFwy/D3Jf3cXJ16NnBJtqANr3hfYcTVOEcTzc2sJNwROLFR6gonOFuh/1RShkuMQNFQEup90Dh/LqC3HRzxMRJpf1OMbdQHLHbTN8dJLdWb9uZpEnuOtXAfXH94so1rVO40AX+l541dD9PUZ40YgtJKmHiquDL68VrxMqz1mq3FwOX1btAv/QhVxkbRN95SmUTzJbCAJx19r8wZEHTNob62I+crEuNC2CT+yMToJyN38ylXuQWuTUbwTKt8zYwWIbB9qNjKQ0uNq4k+lp85ahwmvGJc8EVzCmJHaBUdgl+tV+C2hYINzz6uEZvCWD8Px3pTIRFv6w+CodwY4SHDd6yFQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MqAXikrsDkXI1mKseUA9NK4zaVYIDjDUEIO0p7ySiroxc+ZT4p7R6I0t65VQcqh86GIhK8EjMFEDtHSJLd5AbuT4CF1MREmUziIcqhbHFpL4WsHERJgMO9mB0gQGE+Baf/QykQFsZbjenv75akA8jPb0zjM72sXDMIz8vDLlk9FcRB+83YVbBnjf95Yiru+ZC7yvF50TO5w7j8xe3DRKtEgUHlt/bwkroWmVATzurRSZGCa1ahnvnt1BxeolFdnVtZmrFz755I69lUyovMm78FuSQmbQbPXkafibFOXAUbI+J/vOhiPhY44IlpUKgy7O3CGaim13tAS31ZbfET+BGUs1X+WLqtXuggi6uWQ1fYbkKeZXTXE9iVLgNSOmdZcrZCQYL1JiDOAjmj4eAqnyqVrcYTZGo5fo+YB0mDUpBfe1G+llaYD3ZQZLAysJI5tT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:13:16.7886
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2aad4484-c778-4463-b321-08df5513e07d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008A9.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR10MB922269

The control DMA transfer is started before enabling kclk. Errors
while enabling kclk can leave the DMA transfer pending.

Stop the control DMA on every exit after it is started, and only
disable kclk if it was successfully enabled.

Fixes: 03e4d5d56fa5 ("ASoC: stm32: Add SPDIFRX support")
Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 sound/soc/stm/stm32_spdifrx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index f594634c07c4..ff296c25e6b8 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -470,7 +470,7 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	ret = clk_prepare_enable(spdifrx->kclk);
 	if (ret) {
 		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
-		return ret;
+		goto dma_stop;
 	}
 
 	ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_CR,
@@ -490,10 +490,10 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 	}
 
 	stm32_spdifrx_stop(spdifrx);
-	stm32_spdifrx_dma_ctrl_stop(spdifrx);
-
 end:
 	clk_disable_unprepare(spdifrx->kclk);
+dma_stop:
+	stm32_spdifrx_dma_ctrl_stop(spdifrx);
 
 	return ret;
 }

-- 
2.43.0

