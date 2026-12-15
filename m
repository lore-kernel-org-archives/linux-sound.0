Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.126.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797297729;
	b=JTcWzxlA3HWB6pYvkTEZ0OW5UYKmG7VyFDnHJAtsWswTqBx1pVwA2PSBQrEBLMS76cV+
	 vF4Taz4tXb+SE+IJ8kzRkTaY3mnRUUkcIRoRd66V1P06fqHsNrGNFn7t5YY6kt6tgxnVa
	 LlyvziRYkb/85PtilTkR/4qkLJwKg8AB/euPmBxFxolYE8h3TBxt4nZ7MjqXsI/+sziat
	 BYVdmTTzeuTk4ENku4QjEoVOHDExXtVbkS4+tbyudOp7U2NSuiLvLe3oLfGI0gUppW22R
	 5m2hyz8NCnXCimDUW9y+hZuVd1ddRxNWf7POz2SMhNUBilPrObd9EtEJ5BU3n2aBF2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NotSetDelaration:X-EOPAttributedMessage:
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
	bh=1/p0JFwWWVj4eSnYTqmoHUTe3b4Lu50qtdWG3g1V1JY=;
	b=eVZ2w+0CUZXOzOp4jNdT8zda/TbTqJLYEflqF8zi9TuSYLx2jNRFyTMtGp5ScUZd3XiL
	 EruwF07U11tOivbho/Tg1wNaMKi3KFYD5tB2JdNGzMxrs9Kq5Ctn8LdlTiYuSuONhbgHY
	 j3FUNiom0DhOKzslnQWzZvbrpEAWsmrcvPrgcoFSOJwpdc0rzACwQZrqAaLAkPn3d4r+S
	 03SD5oGggPfSoUXUYkZ+WjwlMO9FA7rIffBAaKf9orbYiNp6w/QBtl5oJub9LkJH8kBD3
	 i/Q6AbOBymyUIKXOXt9gbiUzH1iJ31MbA9aWA+yUhaDPfKSJbcPsIcZokwa6bvSnzKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nuvoton.com;
	spf=pass smtp.mailfrom=nuvoton.com;
	dkim=pass header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=LzPqp8gL;
	arc=fail smtp.remote-ip=52.101.126.1
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012001.outbound.protection.outlook.com [52.101.126.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B1B606A31F;
	Tue, 15 Dec 2026 01:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nuvoton.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nuvoton.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=LzPqp8gL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pSd4q6GFfLGb4nIyc4vHJmckYD5tIkPkr3OlOlZmjYoWpQX0c1sSP2SlwTeMbBOEapQHh2BIG3HnTcvJR0ljyXR5ZK5OejYJ0LmqFGvTDKZMeFgYG3dMBVFQcrzChwWOyKmYsB6Ys54JlyecYkpCA5Ko/ng+Gn+f01TLrVvHFoDU3aa61w8gbZU1InihmFVIaqbB+Z1mifFM4D3Qo9ujZLX0KfV1SSVnoVZmUUNOtaV3Lf1icalV2ZhUCUbmOU61xvconb+migL6WCMquUVQgpDWetndJ/Ccwpcs79O/lqh7Ol1RgGCZQ1S3M/mDMdFUiE82qSIRc6QYRD+noLPMjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1/p0JFwWWVj4eSnYTqmoHUTe3b4Lu50qtdWG3g1V1JY=;
 b=magKlHUaIkmZvuf5VkSuHKPLDXwPomW/BNnfa24s/5x+wTaPLadh48evlkhDJmMq+2mtpKoyBCWZ7q/OSuMztpYagXPeyq1ji43GhOWVryMztHdO/XlBi0zLspxFJq5ml//l4TTJUgpzlCtmX46+qHkZ04v3AlHcig7/NREofXfS+OLnTv+Or9znCCuranCbSEnOInbgJ8zPQmb491blPYpdGZByBuof11R8XEP1fNZ9fwP277rqyxlOrK4UH2WKsFsFPTytieHVp08PyLqEh+AeBHJQjhsQG+L+m8n34E/iiEQ+QL7iMkv2QBYph3q7CdfCB8oRrkfYI78PaeilEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 175.98.123.7) smtp.rcpttodomain=kernel.org smtp.mailfrom=nuvoton.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=nuvoton.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1/p0JFwWWVj4eSnYTqmoHUTe3b4Lu50qtdWG3g1V1JY=;
 b=LzPqp8gLnsL0RjQ59VZsUyhPC3YHEW7RLdtVYDfMfBDvgDi975LEQS3fiSmwmcSpvPo/kfmoNzuMQN5DD2K1vFKYc5owNnP9aBPEIpf3EO2s4e689dBAER7jwS7Mihyr0LlRXBs0gM4jOkUWlLQiSRq7z7DKF0uqdCEUzykFH4kWlm/zFO2ezlhXB1ihZYnEz9pPao/DWV0d42HC1uTYkQAGrtI7E6kDESk8Cday6Qh+Zl11V1/TansdAJuJZ1DDEDey+YTDbr3+cZ8homhnCQJ9EY5RUT20+vZwarUjCPMwE3Xd4fFkG29vAjY7UFgTDNHnFA8ZZAsb1RZmmn4egw==
Received: from TYCP301CA0089.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:7b::11)
 by OSNPR03MB9962.apcprd03.prod.outlook.com (2603:1096:604:497::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 01:22:02 +0000
Received: from TY2PEPF0000AB86.apcprd03.prod.outlook.com
 (2603:1096:405:7b:cafe::6b) by TYCP301CA0089.outlook.office365.com
 (2603:1096:405:7b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:22:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 175.98.123.7) smtp.mailfrom=nuvoton.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nuvoton.com;
Received-SPF: Pass (protection.outlook.com: domain of nuvoton.com designates
 175.98.123.7 as permitted sender) receiver=protection.outlook.com;
 client-ip=175.98.123.7; helo=NTHCCAS02.nuvoton.com; pr=C
Received: from NTHCCAS02.nuvoton.com (175.98.123.7) by
 TY2PEPF0000AB86.mail.protection.outlook.com (10.167.253.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:22:02 +0000
Received: from NTHCML01A.nuvoton.com (10.1.8.177) by NTHCCAS02.nuvoton.com
 (10.1.9.121) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.61; Tue, 15 Dec
 2026 09:22:01 +0800
Received: from NTHCCAS01.nuvoton.com (10.1.8.28) by NTHCML01A.nuvoton.com
 (10.1.8.177) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.61; Tue, 15 Dec
 2026 09:22:00 +0800
Received: from localhost.localdomain (10.11.36.27) by NTHCCAS01.nuvoton.com
 (10.1.8.28) with Microsoft SMTP Server id 15.1.2507.61 via Frontend
 Transport; Tue, 15 Dec 2026 09:22:00 +0800
From: Neo Chang <YLCHANG2@nuvoton.com>
To: <broonie@kernel.org>
CC: <lgirdwood@gmail.com>, <perex@perex.cz>, <robh@kernel.org>,
	<krzk+dt@kernel.org>, <linux-sound@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <alsa-devel@alsa-project.org>,
	<neo.chang70@gmail.com>, <kchsu0@nuvoton.com>, <sjlin0@nuvoton.com>, "Neo
 Chang" <YLCHANG2@nuvoton.com>
Subject: [PATCH 2/2] ASoC: nau8310: Add support for NAU83G10VGT
Date: Tue, 15 Dec 2026 09:21:57 +0800
Message-ID: <20261215012157.3453280-3-YLCHANG2@nuvoton.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
References: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NotSetDelaration: True
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB86:EE_|OSNPR03MB9962:EE_
X-MS-Office365-Filtering-Correlation-Id: 31104b86-6a4c-4ac2-23e7-08df5a49d2bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|376014|36860700016|22082099003|18002099003|10067099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	4zIpo6QQn1ttNUH9cLitnWrIZuQgQFAQ7s38FQ77Hsyjt/QD1Dgoyo7U53TpWWPeQyVXvgLxxuizLm6y6bxJV0p6fuxy8mRUKwyup2ISg1Ma2rTGeZ32J8Aap/ZbKW2mnfwm0VsTX+KmNRlnztlAhnj9bsfLcl8uW1nZeoGjdzdIHumL4Z3XyUacC5IbM55y7LvzMbUj5hmWvLw+4oYPwlyzbDv3TjCOTaoUuDC7VuxHN2IgwnCVGvCDndMmK2+XPU192GZdO3Zztwi0d0TON6hpD2YQWCNk6FiFyp4MfCMwLkV+DtSYK1soaiYC0e09YlDDs/79+qVAk9Jn/aYfwZYXqwqz36YAd/d/8lAiw/GvgBdbmTtEmG/SCUSo8B2pzlNIr65269Tqn1YzId4/xMJ/2bimdF6YjEa64nt7b9hAYZ8oVGaTR4f7CSnugR3HVw0rvTsmuMwYVtYDj2uKrKHZrRL8Zrg0CJ38xeQ/Xdn5S9JM+kPTZCclBYgHYq5NmvGkH5anjzeefAkkGzJLm2U6HTHpEFQ3phcpNdZJF2hcRauA0+mKEL2PFfFHM3M8WWFuMyUfjSsVUAlLXL8PERk+dmTwiRZI9k5wOd9soAAnB2Wawhky+gKB2a8/mlbeoD68Sztdcb7qBVc+Gt3Rco8JCzXqq9HESoVs405ZUO7zF9plG3jKq7HgXmJxMv7+sXc34OirkCnJ6uKW16z6GQ==
X-Forefront-Antispam-Report:
	CIP:175.98.123.7;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:NTHCCAS02.nuvoton.com;PTR:175-98-123-7.static.tfn.net.tw;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(22082099003)(18002099003)(10067099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XwQ5Ztv8evlAwGiuW4ByoG64PC7YJ2/5Q1L6ozMozBTGLecutXgj3d/2uQhQmei/PS4/jUDGuUdaWLYCooM3z9wjhx+870Fs5JcABK1TuZF6tZNge2Lld2ROgJwptcolM/64tnLiWE0QMy6/xDbsD61cW7HN36sTrVAw0P7MYmBGxZqOFt45MC0QpFD8UzuqqqHecWnod90EhELy4Gx/zZgGgMWlzcZ1u7y1YlMXBzC+KFEoQbBZNzqemAslCl3cDRmq5a5YpRAcslZbiwjiY/UkXc5wD405tYEzlA8zuWCyAmdLJg4hyQ5cqQuZQZsQ52/T+1qxwlp2s/No/WSJGq5JH1ErG3kXD2J87/oXuUgV3gB6aMHptA4AKUJ5rIrG0hOYkqO0wh4HkLPMblsEDixVLG+wVPFx0jnMpGO9uoLYjEq5m1/qGoh8z+b324Lb
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:22:02.3603
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31104b86-6a4c-4ac2-23e7-08df5a49d2bb
X-MS-Exchange-CrossTenant-Id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a3f24931-d403-4b4a-94f1-7d83ac638e07;Ip=[175.98.123.7];Helo=[NTHCCAS02.nuvoton.com]
X-MS-Exchange-CrossTenant-AuthSource:
	TY2PEPF0000AB86.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9962

Add support for the NAU83G10VGT revision (0xe2) by selecting its
configuration via silicon ID during probe, and set ACPI driver_data.

Signed-off-by: Neo Chang <YLCHANG2@nuvoton.com>
---
 sound/soc/codecs/nau8310.c | 82 ++++++++++++++++++++++++++++----------
 sound/soc/codecs/nau8310.h | 11 ++++-
 2 files changed, 71 insertions(+), 22 deletions(-)

diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index acea39717fd6..e65e888184f2 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -1721,8 +1721,9 @@ static void nau8310_set_boost_ctrl(struct nau8310 *nau8310)
 
 static void nau8310_init_regs(struct nau8310 *nau8310)
 {
+	const struct nau8310_chip_cfg *cfg = nau8310->cfg;
 	struct regmap *regmap = nau8310->regmap;
-	unsigned int clk_det = 0, ana_ctrl = 0;
+	unsigned int clk_det = 0;
 
 	/* Latch IIC LSB value */
 	regmap_write(regmap, NAU8310_R02_I2C_ADDR, 0x0001);
@@ -1760,8 +1761,7 @@ static void nau8310_init_regs(struct nau8310 *nau8310)
 	 */
 	regmap_update_bits(regmap, NAU8310_R28_ADC_RATE,
 		NAU8310_I2S_MODE | NAU8310_ADC_SYNC_DOWN_MASK,
-		(nau8310->normal_iis_data << NAU8310_I2S_MODE_SFT) |
-		NAU8310_ADC_SYNC_DOWN_64);
+		(nau8310->normal_iis_data << NAU8310_I2S_MODE_SFT) | cfg->adc_osr);
 	regmap_update_bits(regmap, NAU8310_R29_DAC_CTRL1,
 		NAU8310_DAC_OVERSAMPLE_MASK, NAU8310_DAC_OVERSAMPLE_64);
 	/* Enable auto attenuation for better output signal */
@@ -1777,6 +1777,8 @@ static void nau8310_init_regs(struct nau8310 *nau8310)
 	regmap_update_bits(regmap, NAU8310_R2E_ALC_CTRL3,
 		NAU8310_LIM_MDE_MASK | NAU8310_VBAT_THLD_MASK,
 		(0x3 << NAU8310_LIM_MDE_SFT) | (0x18 << NAU8310_VBAT_THLD_SFT));
+	/* Set ALC segment threshold */
+	regmap_write(regmap, NAU8310_R2F_ALC_CTRL4, cfg->seg_thld);
 
 	if (!nau8310->clock_detection)
 		clk_det |= NAU8310_CLKPWRUP_DIS;
@@ -1791,8 +1793,8 @@ static void nau8310_init_regs(struct nau8310 *nau8310)
 		(nau8310->boost_target_limit << NAU8310_BSTLIMIT_SFT) |
 		nau8310->boost_target_margin);
 	/* Temperature compensation */
-	regmap_update_bits(regmap, NAU8310_R30_TEMP_COMP_CTRL,
-		NAU8310_TEMP_COMP_ACT2_MASK, 0);
+	regmap_write(regmap, NAU8310_R30_TEMP_COMP_CTRL, cfg->temp_comp_ctrl);
+
 	/* Low pass filter control */
 	regmap_update_bits(regmap, NAU8310_R33_LPF_CTRL,
 		NAU8310_LPF_IN1_EN | NAU8310_LPF_IN1_TC_MASK |
@@ -1830,15 +1832,8 @@ static void nau8310_init_regs(struct nau8310 *nau8310)
 		(0x2 << NAU8310_BSTSLEWPON_SFT) | (0x2 << NAU8310_BSTSLEWNON_SFT) |
 		(0x1 << NAU8310_BSTSLEWNOFF_SFT) | 0x4);
 
-	if (nau8310->silicon_id == NAU8310_REG_SI_REV_G10)
-		/* Peak Current 4A, Low Voltage 2.8V */
-		ana_ctrl = (0x11 << NAU8310_VBAT_PCL_SFT) | (0xf << NAU8310_VBAT_THD_SFT);
-	else if (nau8310->silicon_id == NAU8310_REG_SI_REV_G20)
-		/* Peak Current 1A, Low Voltage 3.6V */
-		ana_ctrl = (0x7 << NAU8310_VBAT_THD_SFT);
-
 	regmap_update_bits(regmap, NAU8310_R6B_ANALOG_CONTROL_8,
-		NAU8310_VBAT_PCL_MASK | NAU8310_VBAT_THD_MASK, ana_ctrl);
+		NAU8310_VBAT_PCL_MASK | NAU8310_VBAT_THD_MASK, cfg->vbat_ctrl);
 
 	/* current limiting for low VBAT level */
 	regmap_update_bits(regmap, NAU8310_R6C_ANALOG_CONTROL_9,
@@ -1933,7 +1928,7 @@ static int nau8310_read_device_properties(struct nau8310 *nau8310)
 		device_property_read_bool(dev, "nuvoton,clock-det-data");
 	nau8310->temp_compensation =
 		device_property_read_bool(dev, "nuvoton,temp-compensation");
-	if (nau8310->silicon_id == NAU8310_REG_SI_REV_G10) {
+	if (nau8310->cfg->boost) {
 		ret = device_property_read_u32(dev, "nuvoton,boost-delay-ms",
 			&nau8310->boost_delay_ms);
 		if (ret)
@@ -1980,11 +1975,41 @@ static int nau8310_read_device_properties(struct nau8310 *nau8310)
 	return 0;
 }
 
+/*
+ * vbat_ctrl configuration by silicon revision:
+ * G10 / G10VGT: Peak Current 4A, Low Voltage 2.8V
+ * G20: Peak Current 1A, Low Voltage 3.6V
+ */
+static const struct nau8310_chip_cfg nau8310_cfg = {
+	.boost = true,
+	.adc_osr = NAU8310_ADC_SYNC_DOWN_64,
+	.seg_thld = 0x00bf,
+	.temp_comp_ctrl = 0x7d00,
+	.vbat_ctrl = (0x11 << NAU8310_VBAT_PCL_SFT) | (0xf << NAU8310_VBAT_THD_SFT),
+};
+
+static const struct nau8310_chip_cfg nau8310vgt_cfg = {
+	.boost = true,
+	.adc_osr = NAU8310_ADC_SYNC_DOWN_128,
+	.seg_thld = 0x017f,
+	.temp_comp_ctrl = 0x7545,
+	.vbat_ctrl = (0x11 << NAU8310_VBAT_PCL_SFT) | (0xf << NAU8310_VBAT_THD_SFT),
+};
+
+static const struct nau8310_chip_cfg nau8320_cfg = {
+	.boost = false,
+	.adc_osr = NAU8310_ADC_SYNC_DOWN_64,
+	.seg_thld = 0x00bf,
+	.temp_comp_ctrl = 0x7d00,
+	.vbat_ctrl = (0x7 << NAU8310_VBAT_THD_SFT),
+};
+
 static int nau8310_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
 	struct nau8310 *nau8310;
-	int ret, value, dev_id;
+	unsigned int value, silicon_id;
+	int ret, dev_id;
 
 	nau8310 = devm_kzalloc(dev, sizeof(*nau8310), GFP_KERNEL);
 	if (!nau8310)
@@ -2010,13 +2035,28 @@ static int nau8310_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	silicon_id = value & NAU8310_REG_SI_REV_MASK;
 	dev_id = (int)(uintptr_t)i2c_get_match_data(i2c);
-	nau8310->silicon_id = value & NAU8310_REG_SI_REV_MASK;
+	if ((dev_id & 0xf0) != (silicon_id & 0xf0)) {
+		dev_warn(dev, "Expected device ID (0x%x) does not match silicon ID (0x%x)\n",
+			dev_id, silicon_id);
+	}
 
-	if (dev_id != nau8310->silicon_id) {
-		dev_warn(dev, "Device Tree ID (0x%x) does not match hardware ID (0x%x)\n",
-			 dev_id, nau8310->silicon_id);
+	switch (silicon_id) {
+	case NAU8310_REG_SI_REV_G10:
+		nau8310->cfg = &nau8310_cfg;
+		break;
+	case NAU8310_REG_SI_REV_G10VGT:
+		nau8310->cfg = &nau8310vgt_cfg;
+		break;
+	case NAU8310_REG_SI_REV_G20:
+		nau8310->cfg = &nau8320_cfg;
+		break;
+	default:
+		dev_err(dev, "Unknown NAU8310/20 silicon revision: 0x%02x\n", silicon_id);
+		return -ENODEV;
 	}
+
 	ret = nau8310_read_device_properties(nau8310);
 	if (ret)
 		return ret;
@@ -2043,8 +2083,8 @@ static const struct of_device_id nau8310_of_ids[] = {
 MODULE_DEVICE_TABLE(of, nau8310_of_ids);
 
 static const struct acpi_device_id nau8310_acpi_match[] = {
-	{ .id = "NVTN2000" },
-	{ .id = "NVTN2001" },
+	{ .id = "NVTN2000", .driver_data = (kernel_ulong_t)NAU8310_REG_SI_REV_G10 },
+	{ .id = "NVTN2001", .driver_data = (kernel_ulong_t)NAU8310_REG_SI_REV_G20 },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, nau8310_acpi_match);
diff --git a/sound/soc/codecs/nau8310.h b/sound/soc/codecs/nau8310.h
index 496b9a3c01f6..b7c11bd43218 100644
--- a/sound/soc/codecs/nau8310.h
+++ b/sound/soc/codecs/nau8310.h
@@ -415,6 +415,7 @@
 #define NAU8310_I2C_DEVICE_ID_MASK		(0x7f << NAU8310_I2C_DEVICE_ID_SFT)
 #define NAU8310_REG_SI_REV_MASK			0xff
 #define NAU8310_REG_SI_REV_G10			0xe1
+#define NAU8310_REG_SI_REV_G10VGT		0xe2
 #define NAU8310_REG_SI_REV_G20			0x61
 
 /* BIAS_ADJ (0x60) */
@@ -576,12 +577,20 @@ enum {
 	NAU8310_CLK_ID_INT,
 };
 
+struct nau8310_chip_cfg {
+	bool boost;
+	unsigned int adc_osr;
+	unsigned int seg_thld;
+	unsigned int temp_comp_ctrl;
+	unsigned int vbat_ctrl;
+};
+
 struct nau8310 {
 	struct device *dev;
 	struct regmap *regmap;
 	struct mutex lock;
 	struct snd_soc_dapm_context *dapm;
-	char silicon_id;
+	const struct nau8310_chip_cfg *cfg;
 	int mclk;
 	int vref_impedance_ohms;
 	int dac_vref_microvolt;
-- 
2.25.1

