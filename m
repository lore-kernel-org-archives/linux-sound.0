Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747018;
	b=34kIov8LY1/kA/YFIRY4UfE8jHT8NGdbtQ2BBgevfdHKNNV0JL32qqM+5tqoRGR7Smut
	 TxnBQkXKx5xjoMR2wNQVc3YHPMZmSM33BV2TZiUO4ejLT+f2n7rlrPShv37FcaACKPXd1
	 ieufDLvn3TFq0IWXi0ECrtIQdQbMXrL98DrROEFn7wEWEYuv51NgwuN6J8uP1ClVLD+/y
	 jGRSqBsxo3akM4UrjQk8YHq24BjzJMBH7RQx+Ztg7uq37hCS92YQzkr0XGXS21b54Xyl8
	 w1uIK5IPTPJGc7AMBoaYLQvtaFQUutAI2irw3J4OWjUOj5tp0+KJaduMUD/LWyl/ASg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747018;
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
	bh=EzjUT0DqjU+44rOve1GSbcow3WLgNhHB0kJYbX5NKuA=;
	b=tsbYu3Er2VPJ4Zk6QMmQTOkYkanwlwFxEx+uY/7VHjI7XpWyjS1vDQyI7BQ4jXcgGZXE
	 Nnf1XVSuGmT6D1a7hpCtihOG3Ij6m90E95Uu9mdjjih9yLr4ICe/9QwAY1MBhc0MByhis
	 eOnTKAmMmZT6JD2XRB5WltU9GKA8dRggZ2XaAvek/v9CaDCLDE20rwfNnoBOR1IaSAi6C
	 N/vjphYvZuyofGp9onceb96TyRnoIXksGTMjnE8LtS2IsYJLWD0xg9DWeiVlnJ3SC8j4f
	 KLAw2ZIpvyOExMwyTN1q+14j6kr7un8JqrgQ1P2QaVoP1VUV0nXYmzktEJmY0p2SFGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=j8gJna7l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013025.outbound.protection.outlook.com [40.107.159.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C79606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 16:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=j8gJna7l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aETdyjKVKKhqUJh9iTJvE+zKbtJPn4N5TGJfeO79EufN2t3MdaQGqcU8p4Uy45AahNMmaWiB9rzSJUqbOPAVZ1KDQ4bGxiryxyFvhbfoq0C2Ql6COQwwLuZZhABby+/7R68M9HROGkZ3QDNozKfjaAwZr2bgR2O/eSPaa7gBcMIeVO0M3Ry3Clue1juSvbLOiUdmuVRzkPy0D+fFXh3e4QvV4e4XqpzQ/E0fO2geKS5oYZ2MRGJ1X26XaZrqApRp2pNBBfTOO0cWOoPFuPVwDBWI2nt1Y8j5AztrJ8S6cX5cm39a98bgMITRhmg/98KNYg9Ja2G+l5JqjwvCuMzSBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzjUT0DqjU+44rOve1GSbcow3WLgNhHB0kJYbX5NKuA=;
 b=ifLel2cAWTLCE8lu4vMVrJ0izuB+0w1TEDBGncvxgLEC4xpKyeFDLmbxQtuci1Kxcod1lVf6yCAlUu4x7/MOGFDEl1Wqm2bIT6GAudFyZ1ILoKQ3wqXC7sSQB47h4IDlW/hlxmdeRvwe60x66YREQQOXgb8upXfm1hRnb8Oy4BJI7fZ228yE5Ykem+EinjqVp6qrYE74o6nzujehzyRL0+BQ79VhamtAU8LvtJkfPXVCOdlQJQoxsu8xvXJV3QX2Tzdie+glMI+aotD9ftoprIkj865ceqUcPb5M5NYIRekrdwwVKQFT+uIWozkvgpQyJlXd/ADmSDLMv1IC5TtF3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzjUT0DqjU+44rOve1GSbcow3WLgNhHB0kJYbX5NKuA=;
 b=j8gJna7lLoptXk0D7W5DT5MlcG9kr2Fsnp/MxnqcNHYkYQ4ObrwU+jlAhIle+m04HGFuo6/KjodlVQ/WT3Km2VAnDccmNhux0gwVwHU/sY1yHjE1agg9CJ7XkBK80Sby1XRKlspaY1opPgZ9Sm+kztQ3xxQpcQXmyYTP88MxtHa3imHFaspdjpEvdNF7s9UQsmUpjD9lecFUhgL3YHwrRV8iOqS22/OUCniprUB7BRWm3DLpNFAw0qwJhOnheFHT9vgbW0EEsW0oU5g/kHXesckyfBt6gXmbk/nv0pD8kdaDxrGQHhyI2TJmRaos8uR1VGnZL2u9tThhNdAPmQhfHQ==
Received: from AS4PR09CA0007.eurprd09.prod.outlook.com (2603:10a6:20b:5e0::8)
 by MMZPR10MB125511.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:190:40::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:23:31 +0000
Received: from AM2PEPF00070CF5.eurprd02.prod.outlook.com
 (2603:10a6:20b:5e0:cafe::62) by AS4PR09CA0007.outlook.office365.com
 (2603:10a6:20b:5e0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:23:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF5.mail.protection.outlook.com (10.167.242.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:23:31 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:24:37 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:23:27 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Date: Tue, 8 Dec 2026 17:23:14 +0100
Subject: [PATCH v2 2/2] ASoC: stm32: spdifrx: Balance refcount on control
 sync failure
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
Message-ID: <20261208-upstream_spdifrx_patches-v2-2-a99668ea19f8@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF5:EE_|MMZPR10MB125511:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a38e4ce-5abc-4d15-26f0-08df55479957
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	o9ipOIpFCq9DpFHoXeisT0kXjnl6N98Iqcy1MBDLy39VDONnP2hU4A9HZrwwfLGbiV6nuwdNIz9Diz2gSwf/sQD5la2pYwffR2Y2ok5/4rGrvntiPhrnE6FL2YBbyTf6KDUngg4X0gX36dUyYw2fyA54rEnnWo7Q3X43xPwMZ7uIoXbHaj0c6OtVZuIHgQSXc66rpGmv6GIqE0EfICyy5jm/g+OGSKnwIIUYmNgSMOBjcXj9MY/VMW+b3etrwsBtgzzlxCPcoD4DLa2/pmQUD6He5dOHHIYpjqb9sdsT8VDg91xTE1qsQxzT7r8WSH2L8ejp+DldBckthzLbUHjCRVMGFsT6XxJi3X79/l1rlNSd3AhWAn1gjR+dgw9cQL5SEueMttAtzOueRwJSSlwcKxyn40za0N93qN7uh2jXkphTqyTnMboGTttMgpa37EgCZN9r7v7cF5i227alP+24N+yoUN83VTugqZQoxPQyZo6UMh/UKdYKDryskwHXHw/p1DgbcbHYwoCodDnevLF7QGZ9PDRtMo03VmpjBL1hzFypJQdP91FcJdnAJliS5LZpyyRyjLnNT94cJPvp+yQZ3y/YqWFAqSLy01jEajLCOC+/1AsXkRMlqnf59K+IvCiTBA1/OE4/u/jyTGsSWOeYB0hC2XaoXDwek5WYvUCiXsQ/E6p2kKgY6ozRZurxO35OfDdp7txKPi1BTF4IuCHEXw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	w6Gf77jZNdfx1lAJMfBxxqMBVmg3Vy3lwxSMg3rWT9YoT3L/hrQgnU1wbXhBYFiWTHNIASziAO3U4Abf55EZ+zKkKktP+yoR0eDxRp3drH7TWh7w3Zh13NDe/2Irn95+m9FGbmK0I2Gs/QOhwSDMORwlmEYQB6fbD6eJZK71jDAeq5wH3ojo5B8JufPaOLMEvzRRvxrJfl+162fTgjB8Tiim3bNEM2yeVhKqnGWxwzPzDUzLiPvdWSri6st00JcgyOusaWGq2gylZCKqWzi+GBHoKA8mAuh9qO6+uzSVaaNQxSg9AscdBzMZbsw2z8BtDlq3L3zaHhOxLrAvrmlZ8v9J3znzIG/ouiNlKwEThnj0PKlYN9tCn+TDwnbvvYDu9L2+d2ogCSrSM8PuZqkNUpQKxUtKju/VeWHnnnzSfZQB8yEYmMBlz7D+lSMBwigr
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:23:31.2680
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a38e4ce-5abc-4d15-26f0-08df55479957
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB125511

Take the synchronization reference under the driver lock before
enabling interrupts, so the reference is taken even if that fails.

Route synchronization errors in stm32_spdifrx_get_ctrl_data()
through stm32_spdifrx_stop() to release that reference.

Fixes: 03e4d5d56fa5 ("ASoC: stm32: Add SPDIFRX support")
Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
 sound/soc/stm/stm32_spdifrx.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index 59088e7159ff..a05febf817d5 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -322,16 +322,17 @@ static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
 {
 	int cr, cr_mask, imr, ret;
 
+	guard(spinlock_irqsave)(&spdifrx->lock);
+
+	/* Callers always balance refcount with stm32_spdifrx_stop(). */
+	spdifrx->refcount++;
+
 	/* Enable IRQs */
 	imr = SPDIFRX_IMR_IFEIE | SPDIFRX_IMR_SYNCDIE | SPDIFRX_IMR_PERRIE;
 	ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_IMR, imr, imr);
 	if (ret)
 		return ret;
 
-	guard(spinlock_irqsave)(&spdifrx->lock);
-
-	spdifrx->refcount++;
-
 	regmap_read(spdifrx->regmap, STM32_SPDIFRX_CR, &cr);
 
 	if (!(cr & SPDIFRX_CR_SPDIFEN_MASK)) {
@@ -480,7 +481,7 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 
 	ret = stm32_spdifrx_start_sync(spdifrx);
 	if (ret < 0)
-		goto end;
+		goto stop;
 
 	if (wait_for_completion_interruptible_timeout(&spdifrx->cs_completion,
 						      msecs_to_jiffies(100))
@@ -489,8 +490,8 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
 		ret = -EAGAIN;
 	}
 
+stop:
 	stm32_spdifrx_stop(spdifrx);
-
 end:
 	stm32_spdifrx_dma_ctrl_stop(spdifrx);
 clk_disable:

-- 
2.43.0

