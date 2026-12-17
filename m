Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506000;
	b=lzuQn4PkciBWnPI+7AS5dG03jrkQdkKHZhczOLxIbNA5zOkz/UOPbiQFhju+IbIFHfc7
	 xYUsglH9pk1tJnwrX/HOANzM5RlHIarErILp4I5cuxuy3KvslO2ldYo1R2lSEDjW2NrCq
	 61QkQ9NijEpbYQq2FbdEhgk9a3bRL2J2GMdvn9VvFJp4YTPsa8Y/QTfzmbVvVEqU+9DwF
	 JyzzxmF/qCFexYm2AzuOy4bjwv/lEh/Q+fp3w1bFBZReIjZwQenYURfaGDwaHrGYTGwfB
	 mohKm+UYI0EBWnkWLHWwnOUgiKOk5wR4okljMo1OaS/hxVv8LQmLO1XhGL/z1B9GgXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506000;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=QOLm+DZKmA+/Cfig6H3eZtC2S8vKoS3pCGIc4EhVilY=;
	b=eQRfzZnhIvYwSclabHmOJIwW17DlugNNMwZIpFOhMYGNuLyHzjD+dfvSBBkTHdhj9hej
	 kiC6411h/z6GWzkE2YP2Upv8JqYv3PldlJehLolxRoUx6fusZZ+NfjoHq/VoklnOD8Bd0
	 /dnw2fwFwlOvtgDSngUqKHqYh+324f5li7d/6ZmR2vLvwCP8DjXBKTImYL1D4tFdX7DC0
	 Jb1mRG7mohJx1zMKRP1fcnlHSDCi8em5zubNm8rl3ZoUfwSBHYYMBjSz4M1ZVYLuP2cJj
	 wwerNIl/VYC9ffEx4jI3pqqwRnw94a431ziFcvDDDZryoiL/yGyGc9qwl58vuYq/XgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zkQNVygF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.30
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A33606A337;
	Thu, 17 Dec 2026 11:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A33606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zkQNVygF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MjaIhGoXdflp6Ifx+gy0kt+MxnjsqSU8qVKdEFPInO5Cqhy9sYeQiWIasmFPE/ZaH/4NGCDoXmpQU9LJHZ8dvLZYuL0djfUlO6WiwfJvJEUyxbnlpz25YC1TFDq87LLcx7GjCK38sUhHBz58CfhXr2zOC6yxQj8E/6q2JqZAwFtjXu/324Fy2zhOTDG/YtEj4fFJXnJb1TA3jZyb5ahZ0lPJeO2vJlscmCIqlEoFUkeqmiIFkZ4IICvhJxoVIkgZ7ikmjPcDicXtA6vHh0Tc3bnopeCRy62MIsqPgvG1TaA8rmuRi5o1LnlNAG2+rR66snye7bdrBz8nuZo8+qS3vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QOLm+DZKmA+/Cfig6H3eZtC2S8vKoS3pCGIc4EhVilY=;
 b=YhQqDBcoPO4kij6tHIXMnD/t0pC6rFuXRVxrrmkMoTd0YP+pPOVnZeBt0iWs8O2GJ8YsGwxRYD7UND4oRo6Jsvfr0MOFergjP+bYnVw99pD0ac7cvG4jHmaUqHTP/12elCkJcNJMGqvp2kNDoZtxtIu9SN6uL8IP4ej1O42rFaByXa6/T5pFvO82QIsITctLnaxW88hFsMo0PCulgczZAxC02Qe8z71Pc8apAUDaZUJ9aLGAzj4q7gu69d9wBpqjeZwmIlSMrULiXahwWy2RSUAzta8q4NzSSad/WxcWTo+dls/som4gcHH9Uy5dmZniWvB+6Cy9A3f0FzvxySXy0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QOLm+DZKmA+/Cfig6H3eZtC2S8vKoS3pCGIc4EhVilY=;
 b=zkQNVygFKHWqo6SoKT67CmMbITNX1uri93E2F/EL6JJzZwSICy0lWqBwmVpLalSidbl/fOvcVFF30ddhfI3PabwYqZOeAo7c5hgmEm23DyYb8QypxanrDvOjcKs7usibC7P72dbvsbhuVn5H7sV01qd0AF17NdGJJ7hOVP0DV28=
Received: from MN2PR15CA0063.namprd15.prod.outlook.com (2603:10b6:208:237::32)
 by DS7PR12MB5720.namprd12.prod.outlook.com (2603:10b6:8:73::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 11:13:12 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:208:237:cafe::4) by MN2PR15CA0063.outlook.office365.com
 (2603:10b6:208:237::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:13:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:11 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:08 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 01/11] soundwire: amd: rename AMD_SDW_MAX_MANAGER_COUNT macro
Date: Thu, 17 Dec 2026 16:40:12 +0530
Message-ID: <20261217111137.3576904-2-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
References: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|DS7PR12MB5720:EE_
X-MS-Office365-Filtering-Correlation-Id: 6034d389-2ed7-4a1e-652a-08df5c2ebd29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|22082099003|18002099003|10067099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|6133799003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	sgx0/RXdXY3cLMfwz47mIhW8G9qnBrDZezuPpYi5C/4N6AYBTfSRlO4tpFupJ7DpOxG1RkIj8UtydYG2oGb4F83E0tbzJtDo0nW58sUaPcSIGs+emwNiy1Yikh6izr7KUwFy6WDQ6dgWZphx1EOJqr2S02GZXesALC2aMNsEAIkXAyjuv5+evYHHky5+1LRogww7YlA0l3T+eOjpj/TMDD+w+ZEP3AUhU0G3viMH7GMxcSbVSh+BZ+SfMwXFYQYSxvZtWVEhlAIW565jJwCNSL1HXOMYUd1ycd84NaOs4mZp3N727PS89W+FN95Lyjq9Uel2XFUs2Aclb39265BD6hD9jgJ08iwUCnysX8KBwduRCwBv/aVNVCzMOxd2EijpxIp0CNeBIdE+D3BiaR3oa1/07nVLSF/QMsRMQwrA5p8Uy4RuNqRq2ZCX45fGCir3pfWeA0ahLXe4oPSRlocgjpacTdkcpP+mOIaQRzMPX249H4kpuUzSEAEZRxzp4Upr5k5yt9qpNX0tFKsQLc2fAYh+kpMa9DCWbPi5lHGfqnGio2Lq5r810ZS7NGwLNi90H3fWWUmm1w0BUlnXjF3ztAC3gD9U/OqG47gbOU4xLGxb6+0OteoKWaILcz1oiFbdqSLbYeV9h8n2qH+491nhtknn9yYaZJGUc6E4FuRIqJ/dNEg7lbGkzx+G06MGLgJD4KjTIosWalgD5vAejnM0CA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aAOMfLxPnr3vngQY+p3ItMI8vWKxosGYWvOa9Sk0tUadNFRpNGqLHPsQUUMDkV1fLg6RpTTVmr6CjNIo4UVbu3n+cCfPW//ITcqheI86NiTcssJzRO03Bj6gFs5aIvWdamxJ3ntQtwO13MRrafHzkQHsOaoto1RHiQzA7FXol7wVSuGhi8ovGlQ5u87RuP1b4+4FChYr0Tc6CI12x6XW7Uu9FmoQ0Ka9B9sUVprB5p7E6tDMyoVprrJmU07xiPzIzhhRAp3aq0G+6H5Qpb9gNfWdN8YWV24ukHq/0of7s7ixQTSeKLxEk8vrXUilkaqLNetCfdjJK2T8c/UUqrvU8pDWNDwPr2+ec0Ou/uX0Q6XrhFaPw6vl164Xse1XX/rKqAOBxdIEKD/BTOmCWzTn5ywd1Gcta7QXP6FHadAo3AcKJBK7Mup7Kp307qHokvvH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:12.1310
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6034d389-2ed7-4a1e-652a-08df5c2ebd29
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5720

Rename AMD_SDW_MAX_MANAGER_COUNT to AMD_ACP63_SDW_MAX_MANAGER_COUNT and
add a comment clarifying that ACP6.3/7.0/7.1/7.2 all expose two
SoundWire manager instances. The rename makes the platform scope
explicit and matches the acp63 prefix convention used for the shared
ACP6.3-base hardware throughout the driver.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c   | 2 +-
 drivers/soundwire/amd_manager.h   | 2 +-
 include/linux/soundwire/sdw_amd.h | 5 +++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 35323dc4b3f7..dc4e67e195f0 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -610,7 +610,7 @@ static int amd_sdw_compute_params(struct sdw_bus *bus, struct sdw_stream_runtime
 	int port_bo, hstart, hstop, sample_int;
 	unsigned int rate, bps, channels;
 	unsigned int stream_slot_size, max_slots;
-	static unsigned int next_offset[AMD_SDW_MAX_MANAGER_COUNT] = {1};
+	static unsigned int next_offset[AMD_ACP63_SDW_MAX_MANAGER_COUNT] = {1};
 	unsigned int inst_id = amd_manager->instance;
 
 	port_bo = 0;
diff --git a/drivers/soundwire/amd_manager.h b/drivers/soundwire/amd_manager.h
index 98c814d5d7cd..ff49e5d08f68 100644
--- a/drivers/soundwire/amd_manager.h
+++ b/drivers/soundwire/amd_manager.h
@@ -256,7 +256,7 @@ static struct sdw_manager_dp_reg acp70_sdw_dp_reg[AMD_ACP70_SDW_MAX_DAI] =  {
 	 ACP_SW_AUDIO2_RX_OFFSET, ACP_SW_AUDIO2_RX_CHANNEL_ENABLE_DP0},
 };
 
-static u32 sdw_manager_reg_mask_array[AMD_SDW_MAX_MANAGER_COUNT] =  {
+static u32 sdw_manager_reg_mask_array[AMD_ACP63_SDW_MAX_MANAGER_COUNT] =  {
 		AMD_SDW0_EXT_INTR_MASK,
 		AMD_SDW1_EXT_INTR_MASK
 };
diff --git a/include/linux/soundwire/sdw_amd.h b/include/linux/soundwire/sdw_amd.h
index 2213eea4afe1..14f446bed77c 100644
--- a/include/linux/soundwire/sdw_amd.h
+++ b/include/linux/soundwire/sdw_amd.h
@@ -26,7 +26,8 @@
 #define AMD_SDW_POWER_OFF_MODE		2
 #define ACP_SDW0	0
 #define ACP_SDW1	1
-#define AMD_SDW_MAX_MANAGER_COUNT	2
+/* ACP6.3/7.0/7.1/7.2 all expose two SoundWire manager instances */
+#define AMD_ACP63_SDW_MAX_MANAGER_COUNT	2
 #define ACP63_PCI_REV_ID		0x63
 #define ACP70_PCI_REV_ID		0x70
 #define ACP71_PCI_REV_ID		0x71
@@ -149,7 +150,7 @@ struct sdw_amd_acpi_info {
 struct sdw_amd_ctx {
 	int count;
 	u32 link_mask;
-	struct platform_device *pdev[AMD_SDW_MAX_MANAGER_COUNT];
+	struct platform_device *pdev[AMD_ACP63_SDW_MAX_MANAGER_COUNT];
 	struct sdw_peripherals *peripherals;
 };
 
-- 
2.53.0

