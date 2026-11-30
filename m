Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022664;
	b=NwcK0yFzTzZZsl0vbRDLsCLnwmMC7QtpF93WzygKXO9wGw4TrMNZiYDHvRQScM9rFNqj
	 f6b0T4JqyFgCQSEts0B7cBbQsSUnOC86G5v+rsrPQ9btALMJtyMy86+fYxf1yjX4aOgsA
	 0praTgGNEb5+UNj2ETWnzZs+olRcxdNHIMaSaFPFt+BiPhKMIE95YISuVh01wAEhXc25l
	 TWyQpxouqfJmeN4/TZroppy8dp6bDjAX5i5fTL2jix0UvyqbKlZF37kB+OS+5tmGj6OeX
	 BNpCtNf8+6IOb5a0vAiIornO0jQPohSTAqjai0HsCt7VUxFucoEJ1XomrGB8RMlw7sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022664;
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
	bh=lZSWtXkVEZNZFooazLdcTDX9AMdzXZ/bYo244bilDrk=;
	b=aTqf0T+gwy52j5MruGwD9XMMY1jAlW3srestvncx1frX2xbAyyMmV7Ur4x4kFE9PsrHo
	 H7CzVk03VW3eHhGpxZb1vATQbqWkQxER3nQmIAl2nDEXnzZkliT6yjg+ApTWPf5Kq74xO
	 8ec7SfIm6Wd/i9HshD4yRKb1YxEnhfwrvCquNEHSfcgZTJ/d+M6zTBe4dcvueFRB/RbiP
	 2YPGun87834+KDMcG+ZlryFbiT+WSNq7slmI4/m2HJAJAE6Zw+MzIWqmylXjuusKU82XF
	 cExqnsuztOvMNfvk/5kOTR3+bzLsw8eKx5d75FaP4JBzsMJTRunNP03ivXqV8sqfR1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=He7Z5I6S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.9
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012009.outbound.protection.outlook.com [40.107.209.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F05606A69F;
	Mon, 30 Nov 2026 07:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F05606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=He7Z5I6S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DI3NSYUfO57TGOiVLw0aDGckUutVmuKf/Bl6D8WtCihJya5V2XodGuO37wAS4ZZJ7ut0b/oIW8BrEdBrjKZtrYK06rK0MTylgLqcCOyUHLCx0wRQGBFSSOqIH/rV3kIr4QQFEkzNYWmH6WSpRIEuS1CAChtMrzW2DoonfG/cRYCvRsfZZQo6dHsBnokv38OE4/Bh/QrJSlgT2xDnPdjMSz0yxHNzhzV6IJUa8VNiFjKv/2Gd5bKWwxjuc7I5xkDTOdgC/kYzmmY0NhIqDip6JbJR+3BbOveg76Zz1/LzIhG6v/CeqSJcLzbQvpl7EmiC4mUsTzgS5aWCjIMsGU+lNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lZSWtXkVEZNZFooazLdcTDX9AMdzXZ/bYo244bilDrk=;
 b=HCyuJBMIUJvcfSEwO+z2WaIvTSL4HsfaNB6p3agPqVou8UzPHpIC3SzcYDy9NgUwrJi8MpsNly7Dq17bmguOPtxvac7r9LbBzEbEkkfJQ1IH38QUr6b2Efa6nVNBhva9tyAeu4U8PS26WQl3Vv+cYsu/app8m9xem+xkdZcxn4iYlg74/2zasgXd88v7Tb52BIAD14sqs+qTlnMVuqVC31L2ZvRQD0uHXwv/91ZJ6aVUBadHyq/eR1yFiNoCfAFY8chb8FypagQBjOEAkKlYaKO3Cc1a/yn6nue+ddilc7cPA5FMpTaqEbKfes245HZZkfsAO66eUmlbXSlG4trzwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lZSWtXkVEZNZFooazLdcTDX9AMdzXZ/bYo244bilDrk=;
 b=He7Z5I6SkGke9ChWD3z7U6AZn345UDp29Ugo/Hz8YulgikKSPBKl690ZSc7qHTwEC5Hsu85NmibjursSYDra7b9KZqrlk5j7zu6KBx5PwhIi5FDKdGCHARbZljnqC0M6XI0xydcUF0Fox1/YuZwDjt9HmR5o0uHpIj/XmQ7Jz5M=
Received: from SJ0PR03CA0060.namprd03.prod.outlook.com (2603:10b6:a03:33e::35)
 by DS0PR12MB8443.namprd12.prod.outlook.com (2603:10b6:8:126::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 07:10:58 +0000
Received: from MWH0EPF000C6189.namprd02.prod.outlook.com
 (2603:10b6:a03:33e:cafe::3a) by SJ0PR03CA0060.outlook.office365.com
 (2603:10b6:a03:33e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Mon,
 30 Nov 2026 07:10:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6189.mail.protection.outlook.com (10.167.249.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:10:57 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:55 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:54 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:50 -0600
From: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Michal Simek
	<michal.simek@amd.com>
CC: <linux-sound@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<naveen.gaddipati@amd.com>, <git@amd.com>, Dhanunjanrao Katta
	<katta.dhanunjanrao@amd.com>
Subject: [PATCH v2 5/6] ASoC: xlnx: formatter: set the DMA mask from xlnx,addrwidth
Date: Mon, 30 Nov 2026 12:40:19 +0530
Message-ID: <20261130071020.2144873-6-katta.dhanunjanrao@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6189:EE_|DS0PR12MB8443:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ea51f79-5480-4d9a-8ffb-08df4eb114a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	KMA26TF2HkJEE8ItPhkoDMnGobVo2Jk/HQpaM5Fs4i0xyNx7PLo1vPrLG10Qxf2YiZpJ2yV+hfGa0Hh3CcNTqD88IPXgZ87o+lB0f90/VxPycwy3DTxYdo08ndsNwV5ubp2CvlfOl8zQ4lsdIMadYHDoG6s5dhyUzA8x7PooC46B6N8/QxIgz0Jh6wTWVvPCHxHaMjRWZ7Pw1rdOS/fRhyfUGq4/5e4D0nri+X2inRxDgJWNUybjVqushM2czmG+XIkKWB6QF0qIWepjFHe8fPnuSxrE/PB/cvLNlkyBQHRlZ8VV47R5oXtPbCdmr5LTZuKLUSi65HpeBEKqoI94gOM5uuSzX8ELOYbyQSlBqXS/COnJHmUu1suAsBphhpwWj0KwX8wm9ybcroSmb7lB71pa7uC3mJ8LAwbE4PoGcVeImgWv1n1lv1Y2JIrM+JMCwOYGGUa7t1d69JlL/7BhJbkS3BRrhbrXG8w4vFPKT0PGVZQNdOOiOAiycKdWI/eD9mKX8RU8LtJrho5t32UpCOzFZ9PMauF/wP1w/GPODcMSotJhYwykz94381GusPjrRvXZdRDV+MZ/qs7ou8N2SVGmz/TFcOFsg3IpD9rLfizwPheXnO9Hdsd2UblbgM483dTKr3RFWgSreC1FpUuseNC46XSrU+Dl8SL2OYVUrz5/5q3Ohc/x2d6IDJbLsEZ569sTqrnUUsu6DjZ4mGNdZw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rNve1NGUm+y6ei/0X1QdrmP/zN+6UzPKyXhYX4aaWkrLsJJnSH0O8wwAPS4T9m8GJGtOXBfe3KuQDz8lHDn2t/MPYbkbsE0TCETkn39DFeo4O290SPl0A/yQfgocNO23+WEKmDfW4UBcoj+6hZ8QrTae7Rzuk1zKZk8ljtxEWc+Bb339ybnM5DPltcEzzmB4nU71KI/HqmMuViiz6HtFCdFzt90xX6ttuUPX3d37O8QvAZ9oMyC7I/CudYilFtBn53d/Q9Ob0UY/ty2wxdkTUoJkogMzX6tP3N8pf8jeTqxg7fYjTvmO3KPNLPLiWAlLpjvJCyTjdIy81wQIqDJZkzzU4BZSXGZC33cU0ZcjgFx7PyO1t3SXd3L9NOb/L/1FJ55bP6blgJ3O3kc1vsGZNmRl/XZ2a8QkKxmuKRbSZjqWz3QIcJ9p9j8tRzII+DWN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:10:57.1166
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ea51f79-5480-4d9a-8ffb-08df4eb114a4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6189.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8443

hw_params splits the ring buffer address over the LSB and MSB buffer
address registers, but the device is left on the default 32 bit mask.
The coherent buffer therefore always comes from below 4G and the MSB
register is only ever written as zero.

The address bus width is a build time option of the IP, so take it
from the device tree rather than assuming it. An instance built with a
32 bit address bus keeps the mask it has today, and one built with a
64 bit bus can place the buffer in high memory as well.

Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
---
 sound/soc/xilinx/xlnx_formatter_pcm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/xilinx/xlnx_formatter_pcm.c b/sound/soc/xilinx/xlnx_formatter_pcm.c
index fa7419439ec7..c412ce49d634 100644
--- a/sound/soc/xilinx/xlnx_formatter_pcm.c
+++ b/sound/soc/xilinx/xlnx_formatter_pcm.c
@@ -8,8 +8,10 @@
 
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/dma-mapping.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/property.h>
 #include <linux/sizes.h>
 
 #include <sound/asoundef.h>
@@ -594,10 +596,18 @@ static int xlnx_formatter_pcm_probe(struct platform_device *pdev)
 {
 	int ret;
 	u32 val;
+	u32 addr_width;
 	struct xlnx_pcm_drv_data *aud_drv_data;
 	struct device *dev = &pdev->dev;
 	struct clk *axi_clk, *aud_mclk, *axis_clk;
 
+	if (device_property_read_u32(dev, "xlnx,addrwidth", &addr_width))
+		addr_width = 32;
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(addr_width));
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set the DMA mask\n");
+
 	axi_clk = devm_clk_get_enabled(dev, "s_axi_lite_aclk");
 	if (IS_ERR(axi_clk))
 		return dev_err_probe(dev, PTR_ERR(axi_clk), "failed to get s_axi_lite_aclk");
-- 
2.34.1

