Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505398;
	b=t1QJZqTMND1NRGSeqZtrBM5KxlA5lHPMx0nkrvPHXAn4ib3xBkDbXDow+m08THrWLeAL
	 wKgHS5tfkv7UGHZ+Ino5mY40NWwatSTcmUONkzwkGbu7nByBJkyuu8m8UxTtPJbhf9qrI
	 NTCOaKtzLXFpG9Af/fMcLP2XTZUtTdGa5DwR6XEMcF8s2x8IAiCVJH4wRxf3OZId53nPZ
	 xfUoX34pFNqXEdkARzya281OvncO/epA39IF2hztCEGmkjEJMzIbY2E8kuRM3vzkngH7S
	 Op7jde734nvOIh2HYy8SJyPGnhpmqCX7bSBPYGSIwxKhBPrT2J6NB8juMWdFspYYUmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505398;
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
	bh=qo4nY+l4ll+4pC9RewrBkenoPxKLvP3I3akHIhh4LMo=;
	b=LjbnViF0wYSQbzERAhihAYpSsfirMvg0AyJm4fXJbgpgeiaYR8BgnkKJ1VivwZffpUvS
	 Jh2BjhsWizYkOayqPXXAg7knrafWMHjHmipPGOGVAm8AmKUTHRa5fudXhxJBltx4zCPV9
	 dRdxaLzItuL3HzHHshBWdtZhp4Xne55qt1FrIAiJLbyAntor0/tML8+ut5lpNDf7uL9+z
	 KKkFktXQTrr4xI4CAqd9aELRiy9hcquGPBz3Mz++Yd77eUCiUI/xGzhI2L+eMoIe6F8rD
	 aN6mDh0zZrYnZswYq418B0ouC1ZFjyVQhCsU7Y1z+pINyaZJSVBtaf0HGPY8OdyOl8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ncVqlduh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.60
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010060.outbound.protection.outlook.com [52.101.46.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756C4606A32C;
	Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756C4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ncVqlduh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gZR6MHPpuiXPaZxT/fF/Lkc3fBRG+w0bZaxaNW3TNprQtNxL9kK88lolspkt7MRQHhKtuKxlbxaFat3gAWOUFxLisLj8uLkYycutrcZdLy+8F94qFqfHx/a+0yftFaiSPZw/wwcGP8x8K34X7G1bJzvyijfJVWAMTsWmSDJt6PBbB7DSMi5FsmMg9typ1es5Z75+JjF8hPGnVhF+CnafBdMWrWhnAQq68FDk8BZu+ddMPrjxJxuPSh8dOGbB1vpz0BiBDMW7rLi68d4ntMDplA49L6mr9Aedk70RMZu2IRHtp/pH8P5LMc5JNimWTwMQooXQEfsHiIkPlU9FvUNNqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qo4nY+l4ll+4pC9RewrBkenoPxKLvP3I3akHIhh4LMo=;
 b=BtvCMEX4mhBp7oo+vcl0BC5azOMhBrvgh998TwACEeLF10tOeL/j0wnWwmJEfNeykTFXP9o3l2/pcptFMPJfe0Yg+maA0Z3xOihgAvuzSUUYz8/Nt96M+9Bw1N/K3Qa6Lsmpw/oh8xwPprVSmt9LdENE3OfRuTJCbsnBGmfs6URq8cn9vsLGsRDoqvxlH9gXX4MKH9S3FLXG6SFEReCO2QlZxROQpltAPge3N7Ol5/SIqicd7DAOjIDab0Mx2APAq7NLrOInEG313H/7DbmSjdTQD3NimEyYSDzg/0TA5/ip/IA+1czedgPPuafK0jWQDLuIaSEjD/joPZomhwE87g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qo4nY+l4ll+4pC9RewrBkenoPxKLvP3I3akHIhh4LMo=;
 b=ncVqlduh5qulGd2Hvttyq8qyipL/SRpIYbqNrImRsl+EPAg/ipRDugnw9oBn09ScuuQPkLxg0QLaA7khlwWDGK1p7a7XKZIN2uGpfbITOXYjq8wFVR9HUg7o1ivqqbTqX6RVwf0sTSFGcyPA4EtfvXKQ8DWUIyatbO+JS0BqkdM=
Received: from CH0PR03CA0342.namprd03.prod.outlook.com (2603:10b6:610:11a::16)
 by IA0PR12MB9012.namprd12.prod.outlook.com (2603:10b6:208:485::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 11:03:14 +0000
Received: from CH1PEPF0005BD5F.namprd02.prod.outlook.com
 (2603:10b6:610:11a:cafe::82) by CH0PR03CA0342.outlook.office365.com
 (2603:10b6:610:11a::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5F.mail.protection.outlook.com (10.167.244.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:07 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:03 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 07/23] soundwire: amd: remove STATUS_8TO11 clear from amd_sdw_process_wake_event()
Date: Thu, 17 Dec 2026 16:25:49 +0530
Message-ID: <20261217110108.3531886-8-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5F:EE_|IA0PR12MB9012:EE_
X-MS-Office365-Filtering-Correlation-Id: b6654446-5bee-4724-2abc-08df5c2d5906
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|11063799006|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lbxyLCfliwHzjAEl3Hb8SAnxiomIGvO3XcI/MxpAX0kqySFk0QpYCqNNjSUTx88BZnIZGA8ZRF9piZ5BDFsoGwJjyTJ4YbnLFP7bPbRZ7lMJFy582t4imcnCTeuPQydHnlI0rZqDezeKgRcGOHGHCX0DnuToQ8D2dCSKmaksulg6YqjIclFrCHFyVRrpzLWHsQHRmlAN2044XKt1diedKHCjNiWJLXusxUwIShHeARjfr29mhXjCpapq90bb/ugKZd1avU+8bhRE23EZq8O+V5TbYNvercZgo6VCpf53ady/3ieAoWINokKpCfKp9iP5oGd3skJoA2fbDOk2qZYFtU1Ms21XrQho4sGZLOdgjuhRsBc54WD2cUztJ+d7twMjrQRWwHGxEvdCycYa9V3iYHtcfcXhTkiLONCmo+5JHzB2YV8X+9AsWY66w+JU+nHz8sOoC/hUQzQ+StWJAnyBb4KBM9G/qynd9yxeBwxrEtrb92hfG6WiJfWqwuLaUdQu26Tu8nCAWTw8fjmStBYhs0R8C60aMrsxuzhoG80jAhql6d+gUJqR9m4J802Jj4vtvdL8g155U1Axcinmb7hsNkrArIKVi3RdTlQ1h26p7Mo9yLxIQN7RcUDfxQ+tEBx/NSUqWPLNcyAI0LiYpsLPHJzlYm1DXKquS+UpHsgZwmC7da+iI/+bID3qChoV6qnW81aKcFonI9v3OSJYhOq96A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ChZ92Z3t/xiw3+t/Bih/DQHrwoJNg8szz0mYeKyOIMCbKQ3aqvbIoZbGF3nqMyhsvKWcvNdDjYcZ41TuSdm35Q97uoVTsAxiNw9d+tW0Y+Uo21aaYaULoPxLaBocanGdVLNGrNsVYVqt7+Y/ui4RKs/0+3vwvAcB8vTJaevjmuMy86XYoXeQ+jH/wzznrz3PZQ0jJvKV0p/Wgd4Ojp6q8s4wO+KuwmK0BTpYm6D7E3mtDXsUW6YyfRfCPlI1WXXGnshCcHlFWKel8XVVqepKD0dYaJ/FngBESHh6bjbzmTVlvoX9K9sRIGmZodFABpnr3dPL+VMNNLox7iYlkAKP3ftJ+qrvAY2XOCM7Xo05oKxgdPy5b+GLA/Vr7OA2wX7yMGbfL0+eF+XV6cXTR/QCKGDgpEd1K6lJ/soq8Y5m6wk0x12X82RnEtXky+a5vDq+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:14.6440
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b6654446-5bee-4724-2abc-08df5c2d5906
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9012

amd_sdw_irq_thread() falls through after handling a wake event to
process any coalesced PREQ or peripheral status events, rather than
returning early. With the fall-through in place, both
amd_sdw_process_wake_event() and the tail of amd_sdw_irq_thread() write
0x00 to ACP_SW_STATE_CHANGE_STATUS_8TO11 in the same invocation.
Any status bit asserted by hardware between those two writes would be
lost before the next invocation reads the register.

Remove the writel() from amd_sdw_process_wake_event() so that
ACP_SW_STATE_CHANGE_STATUS_8TO11 is cleared exactly once per invocation
by the tail of amd_sdw_irq_thread().

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 94ad728ad555..6bac8ea3387b 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1094,7 +1094,6 @@ static void amd_sdw_process_wake_event(struct amd_sdw_manager *amd_manager)
 	dev_dbg(amd_manager->dev, "SoundWire Wake event reported\n");
 	pm_request_resume(amd_manager->dev);
 	writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
-	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
 }
 
 static void amd_sdw_irq_thread(struct work_struct *work)
-- 
2.53.0

