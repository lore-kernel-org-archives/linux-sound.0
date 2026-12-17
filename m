Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505377;
	b=a7tjhXlqtm2mnd3JsyzvzHThEedJWoGmCVdVjIMRGEorM1p5cfGxpV7uKDVuXhI8yq/4
	 h9u0t1degwz88Qw5LuMOeBkkmSx8IRIxZHF93MYIDPQ2o8Gxy1hyPnvprf9ZRtMmIKo1O
	 qpGzHyAtoL1hofWfJwWOlquSa4q3og2VZFv20x4rbFXEuBLbT9j3BgoBi1cUBgh+QCm9B
	 h/CkKgWepAWSb96EQik3KmtwAeWjVLWhim5bfWCDYewpr4twkGU4i+rlf6LofoqlCPZ29
	 gp/c3AzBXXZFdkKXMoZTdbbo2ON1sjC1xCKYvM+cA9THVoBEVMgBNjRarkVcpRRyXLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505377;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UnxOOlGMO6LwfA4Tc/AVJB6i5xt79LGPHCqTknmCSMU=;
	b=bh4EtRgRzW7jAoesaA8S5odOoJiPUXWb9DpuJ2lgtdT6pO1cs7JdRZF1B/EYpDjugTBZ
	 4lXYRmxAZQFIG5zKJvq/gj53QE1yrnFOACCTVm24XHyc03yvUUW5eFyhTWIoUtwProF8V
	 TEm+K6q/7d1FAnLJn4kRj0XpdDGz5sYFBqw3xa/7KUGwu3vKXEeZfSom+lNcCfhjQbp50
	 RhqllV0jgrFNRQIn+4hJNttT84CfsouzLeXotq0OL3aSLXC2X+fWgM58+ADMSYJimwbCy
	 8vXbUW9A5EnxM01r01KOqIBYrEHMU1GeqZtaTPLAoF9LyhIUt6TyaVuuYkKTmeFmWEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U+XoFycK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30BF606A337;
	Thu, 17 Dec 2026 11:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30BF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U+XoFycK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=toQiw29Qo7+0tI372xm63V4UuVtMFjlkfNrVO3+1hRRW9t9wCN+fp2sdQErHpF/Y/MkLTBgE0j/wLwxg03BfOpSttnDT8LrzADgTfrc6valN2DCuQqOzTmeQYd98xZ61yZ78zMghMZurxJ6BI47yGRj8ED2O1T7mKGCLSrGP8sWIL3CLV5+/cySehiDlXnUKHPvONCkiXbuH20yNbCnJ+4zlksGwhS/iZwnmUM0y2s0vU+XrfHClRCd4E0Ee5Zk0ReYTKIMoUcEDoMtHTGLna6eQQthar97B5jfFmJao9n+DpXYVKj/cOeafrO6xcKpRr6IoF61v0LslSfMSLmnBuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UnxOOlGMO6LwfA4Tc/AVJB6i5xt79LGPHCqTknmCSMU=;
 b=bKIvo8TiI9/RrcuGYDyalXMRGLcwgB21HVQ4OaCgr//lX5FXD3IeORNKpGGcIqgvDL5okCov6nnZvc3/EgbxWxu9wnKfwJOP7KOuX1fpUBj/GdEkRbuZEgcP/1L1kLiGbigYjZ9YVrAq0U9M6qSN8aUgPmcCcX5YiEIF3SN92/PGMdi3tsF+yjFR80dU0fcL9t4iVAAox4yrzX+llVDGVo1t0sA9mh80WGG4w2eQ2QTcm5q9doSUmeREf2IaZWlTZa3UYMBOtsq5HZnqjmMS/rBVayusl/5cTIcMu21icypEDGxgSjso3w2YMbepLdZ2OWlIawNnOdJieDK+MYdAkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UnxOOlGMO6LwfA4Tc/AVJB6i5xt79LGPHCqTknmCSMU=;
 b=U+XoFycKrh0cbszmfCUFFYe9v34pNghklEu8DztD4RSjw0X29FJIHm48CiW+RCUyPdPWAug+k4kK+Oa76VWKhOnQipZDsQkzrw+/Pb0oeSxRVNt+V5kByxH74xCfPVwV7J0rVfBwZ2SMKkkoNSl+XoYafjWZI2k4JDga/tFENI0=
Received: from CH2PR12CA0020.namprd12.prod.outlook.com (2603:10b6:610:57::30)
 by MW4PR12MB6779.namprd12.prod.outlook.com (2603:10b6:303:20f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:02:51 +0000
Received: from CH1PEPF0005BD5B.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::64) by CH2PR12CA0020.outlook.office365.com
 (2603:10b6:610:57::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:02:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5B.mail.protection.outlook.com (10.167.244.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:02:50 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:02:47 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:02:47 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:02:43 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 02/23] soundwire: amd: program pad SCHMEN and OE control for ACP 7.0/7.1/7.2
Date: Thu, 17 Dec 2026 16:25:44 +0530
Message-ID: <20261217110108.3531886-3-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5B:EE_|MW4PR12MB6779:EE_
X-MS-Office365-Filtering-Correlation-Id: b9b7f45d-4701-435f-34d4-08df5c2d4aac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|56012099006|11063799006|261009223027099003|3023799007|22082099003|18002099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yglPt4W3ZHPx0MZt8yJ6OeEOEDTAzdoqDJnHVbESl42bBy9cqx2mRXtElITg+j5jKtvhOEBjiPB3iIQ3rXvS+pUNdZFeyraOaxaHMmWQjFfT9l9j0diGf1H8ci6jvyfU5KHRW1hz1+Kw4PRZGAupLNK0EKZamLF6XYHdJV6/BZkhXQiK6u3LekPEcXlsDQX1JDrI3Vey1E65X1OlBrDfljqo7ywY1TljLEAlqagOEvXs+gOGrxNdNb8AOwki8cRjFW/y61PVPtyFM1/KMXoA7cZ3j1wc3m+cWxdepSI18qrfRaUwsqjNOeetp4rE0xpogsICs/FCeuAF7p02OA4HmBGILrydttdzXYllJTWjrfuOcIoIAzfA/TfpnB+3irIeKwaWjGsk1hRxMN+ms8d5YLZ9YoGP0iP8VjWfKZvum8wzhrEG99zG3dQUGxJu4Mrq1NSSjkg8AJjK4vftVkvfIHFaZaqKRTkR1Bry7j+wrsHWWCS+MBH/PtymgyWl1b60jnbq2fHgdVyc0KhuX9pDuqdoHdIjiYQPznDfmAj9HqSj57kaqMaQkukJBOiKqWdOKuRhPTZ2XfbVrl6R0WosuKi5JcDbyioRLZvC5J0iWdJ5rulU4yU7wecOsvKn459u8HL+xbS+fl0UIJxUyHQhpGNQUshlQBjBWPJMZei/+VeDWQQfIk7a//y074eNco0fkzlsJvi2gtHBcasAbtIQ/w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JLASLFgrTTc5KPDIxVEPx6qNa8ReWOHjVVLlfFnGoCTTk9tMUUEPWiyVmoBKSEjhliiWJnhB7Ysweft7NI+s04FtcRwBrpHgWaWIbx5WBD4/MO6OO2S5O7DRW+RsO3HcofLDDK+pyfdBPPGg6hzFF5H+5T04YvfFeLwLWck/LCUf6fEgbK5uq8TeRadoN56zOoKhwmw/uSSteLQeyb4ritIWikQGjYd6XYRndO/LAk9VLa93YGHoXTC1jMnu/JdmA3hMZwtFdr8BSGtxNIcj7ZptPVSFUdSDtfqklktLKh3W9V0UqU/Q+b5EgRwLvzihcZU/Fr+Uzfs1oM64NwOK645ia9UOrGQs6cJNnk2+des+IAheSd96Z21YDDD34REJUzVKk9L9/Rncb7jsrIW/poVZ+WemXM58YIWFnC37GBtkJhLEbRtyNgXrdPHDRjAH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:02:50.5690
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b9b7f45d-4701-435f-34d4-08df5c2d4aac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6779

ACP 7.0/7.1/7.2 hardware requires SCHMEN control and
output-enable (OE) registers to be programmed as part of the pad enable
sequence, in addition to the existing keeper and pulldown writes.

Update amd_enable_sdw_pads() to program ACP_PAD_SCHMEN_CTRL and
ACP_PAD_DISABLE_OE_CTRL for active pads. Pass acp_rev to
amd_enable_sdw_pads() and restrict these writes to ACP 7.0/7.1/7.2;
ACP 6.3 is unaffected.

Define per-register masks in amd_init.h replacing generic local defines
in amd_init.c.

amd_enable_sdw_pads() targets ACP6.3/7.0/7.1/7.2 only. The default
-EINVAL prevents applying this pad sequence to unsupported ACP revisions.

Fixes: 2c0ae8ef1e5e ("soundwire: amd: add support for ACP7.0 & ACP7.1 platforms")
Fixes: 34b1cb4ec286 ("soundwire: amd: Add support for acp7.2 platform")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_init.c | 54 ++++++++++++++++++++++++------------
 drivers/soundwire/amd_init.h | 15 ++++++++++
 2 files changed, 51 insertions(+), 18 deletions(-)

diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
index b4f45bdf3c17..8019a4faeae5 100644
--- a/drivers/soundwire/amd_init.c
+++ b/drivers/soundwire/amd_init.c
@@ -16,37 +16,55 @@
 
 #include "amd_init.h"
 
-#define AMD_SDW0_PAD_CTRL_MASK				0x60
-#define AMD_SDW1_PAD_CTRL_MASK				5
-#define AMD_SDW_PAD_CTRL_MASK		(AMD_SDW0_PAD_CTRL_MASK | AMD_SDW1_PAD_CTRL_MASK)
-#define AMD_SDW0_PAD_EN					1
-#define AMD_SDW1_PAD_EN					0x10
-#define AMD_SDW_PAD_EN			(AMD_SDW0_PAD_EN | AMD_SDW1_PAD_EN)
-
-static int amd_enable_sdw_pads(void __iomem *mmio, u32 link_mask, struct device *dev)
+static int amd_enable_sdw_pads(void __iomem *mmio, u32 link_mask, u32 acp_rev, struct device *dev)
 {
-	u32 pad_keeper_en, pad_pulldown_ctrl_mask;
+	u32 pad_keeper_mask, pad_pulldown_mask, pad_schmen_mask, pad_oe_mask;
+	bool needs_schmen_oe;
+
+	switch (acp_rev) {
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		needs_schmen_oe = true;
+		break;
+	case ACP63_PCI_REV_ID:
+		needs_schmen_oe = false;
+		break;
+	default:
+		dev_err(dev, "unsupported ACP revision 0x%x\n", acp_rev);
+		return -EINVAL;
+	}
 
 	switch (link_mask) {
 	case 1:
-		pad_keeper_en = AMD_SDW0_PAD_EN;
-		pad_pulldown_ctrl_mask = AMD_SDW0_PAD_CTRL_MASK;
+		pad_keeper_mask = AMD_SDW0_PAD_KEEPER_EN_MASK;
+		pad_pulldown_mask = AMD_SDW0_PAD_PULLDOWN_MASK;
+		pad_schmen_mask = AMD_SDW0_PAD_SCHMEN_MASK;
+		pad_oe_mask = AMD_SDW0_PAD_OE_CTRL_MASK;
 		break;
 	case 2:
-		pad_keeper_en = AMD_SDW1_PAD_EN;
-		pad_pulldown_ctrl_mask = AMD_SDW1_PAD_CTRL_MASK;
+		pad_keeper_mask = AMD_SDW1_PAD_KEEPER_EN_MASK;
+		pad_pulldown_mask = AMD_SDW1_PAD_PULLDOWN_MASK;
+		pad_schmen_mask = AMD_SDW1_PAD_SCHMEN_MASK;
+		pad_oe_mask = AMD_SDW1_PAD_OE_CTRL_MASK;
 		break;
 	case 3:
-		pad_keeper_en = AMD_SDW_PAD_EN;
-		pad_pulldown_ctrl_mask = AMD_SDW_PAD_CTRL_MASK;
+		pad_keeper_mask = AMD_SDW_PAD_KEEPER_EN_MASK;
+		pad_pulldown_mask = AMD_SDW_PAD_PULLDOWN_MASK;
+		pad_schmen_mask = AMD_SDW_PAD_SCHMEN_MASK;
+		pad_oe_mask = AMD_SDW_PAD_OE_CTRL_MASK;
 		break;
 	default:
 		dev_err(dev, "No SDW Links are enabled\n");
 		return -ENODEV;
 	}
 
-	amd_updatel(mmio, ACP_SW_PAD_KEEPER_EN, pad_keeper_en, pad_keeper_en);
-	amd_updatel(mmio, ACP_PAD_PULLDOWN_CTRL, pad_pulldown_ctrl_mask, 0);
+	amd_updatel(mmio, ACP_SW_PAD_KEEPER_EN, pad_keeper_mask, pad_keeper_mask);
+	amd_updatel(mmio, ACP_PAD_PULLDOWN_CTRL, pad_pulldown_mask, 0);
+	if (needs_schmen_oe) {
+		amd_updatel(mmio, ACP_PAD_SCHMEN_CTRL, pad_schmen_mask, pad_schmen_mask);
+		amd_updatel(mmio, ACP_PAD_DISABLE_OE_CTRL, pad_oe_mask, 0);
+	}
 
 	return 0;
 }
@@ -86,7 +104,7 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 
 	count = res->count;
 	dev_dbg(&adev->dev, "Creating %d SDW Link devices\n", count);
-	ret = amd_enable_sdw_pads(res->mmio_base, res->link_mask, res->parent);
+	ret = amd_enable_sdw_pads(res->mmio_base, res->link_mask, res->acp_rev, res->parent);
 	if (ret)
 		return NULL;
 
diff --git a/drivers/soundwire/amd_init.h b/drivers/soundwire/amd_init.h
index 106852464dc7..8324bc7a147f 100644
--- a/drivers/soundwire/amd_init.h
+++ b/drivers/soundwire/amd_init.h
@@ -9,7 +9,22 @@
 #include <linux/soundwire/sdw_amd.h>
 
 #define ACP_PAD_PULLDOWN_CTRL				0x0001448
+#define ACP_PAD_SCHMEN_CTRL				0x0001450
 #define ACP_SW_PAD_KEEPER_EN				0x0001454
+#define ACP_PAD_DISABLE_OE_CTRL				0x0001468
+
+#define AMD_SDW0_PAD_PULLDOWN_MASK			(BIT(5) | BIT(6))
+#define AMD_SDW1_PAD_PULLDOWN_MASK			(BIT(0) | BIT(2))
+#define AMD_SDW_PAD_PULLDOWN_MASK	(AMD_SDW0_PAD_PULLDOWN_MASK | AMD_SDW1_PAD_PULLDOWN_MASK)
+#define AMD_SDW0_PAD_KEEPER_EN_MASK			BIT(0)
+#define AMD_SDW1_PAD_KEEPER_EN_MASK			BIT(4)
+#define AMD_SDW_PAD_KEEPER_EN_MASK	(AMD_SDW0_PAD_KEEPER_EN_MASK | AMD_SDW1_PAD_KEEPER_EN_MASK)
+#define AMD_SDW0_PAD_OE_CTRL_MASK			(BIT(5) | BIT(6))
+#define AMD_SDW1_PAD_OE_CTRL_MASK			(BIT(0) | BIT(2))
+#define AMD_SDW_PAD_OE_CTRL_MASK	(AMD_SDW0_PAD_OE_CTRL_MASK | AMD_SDW1_PAD_OE_CTRL_MASK)
+#define AMD_SDW0_PAD_SCHMEN_MASK			(BIT(5) | BIT(6))
+#define AMD_SDW1_PAD_SCHMEN_MASK			(BIT(0) | BIT(2))
+#define AMD_SDW_PAD_SCHMEN_MASK		(AMD_SDW0_PAD_SCHMEN_MASK | AMD_SDW1_PAD_SCHMEN_MASK)
 
 int amd_sdw_manager_start(struct amd_sdw_manager *amd_manager);
 
-- 
2.53.0

