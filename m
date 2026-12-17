Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506007;
	b=VHeBwRRG4x0dac136yyz7bafWkQcXB81NDpaweH1S4mI+F5+9gKWXG89wGp/192gLBKK
	 qOIStoh2/MdSZ0l8Rdpy7+ratKCQaVYlkSpgEYanq6T6MiXHHPp4jhkljWK+m1XiobFWl
	 nUDMgDha3rRYM3PG+UqLnbQTaewpOySkNxdCLYTnh8doSteHjKRSkv8oYHAmqrfAxp+UX
	 FUgVqrbzw1MiYcwa9u77E5Dp03PAeLF3Q3p4Ox2e7d9oashyFrgIBCIg9TRaZW8cWmjFa
	 ZToip8/mMN9ROXUe+l3uIsMo8YK4m0o2vrnfDnGhD7nFcModH19HO4aaeO+k0m0W/lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506007;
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
	bh=x1xMlnwtX51Z4wUbQmWVFPMbqp7iU4hoSc6kBe9cUUc=;
	b=Q9d21ZhG6LNapdZHs0tgh+eX7m8dPuWlds09VT0AvfcGqDtEBwIVWBKraDO3rqu+k5Bp
	 eztLYinWtyKSUcDx3nFFAq/knrWJpO39kNGjGJ/Q5YwbQYRZooGESoCqlKY4o1wBfCf7o
	 RDUjUIoXMH0dsrB7tuJ7ZUgIONhZXw5sMw68kw8xhBMrSGLLpS2E2ArTPSt5yCYnCObyt
	 BnYGzrlH6KynyjOxaqSP76nBafVZqSaCxAdf8RDbBgkN7JPAZmHpEwcKAASKl7uwpwisl
	 pSotaEyMLcLoUjWKTovQKfkqphMS/j8s+ea7o/x6PL6gsHXjrFHv24H4KuyTP+BxdPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="MbtOUI2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.15
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010015.outbound.protection.outlook.com [52.101.56.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31187606A33B;
	Thu, 17 Dec 2026 11:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31187606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MbtOUI2/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ujzRP45+9eWqJbcwk7oZarRadZtX1uA3P5wRz8DL8D38CCK+SRJT3yIh+Havvi1th4qomSnOjS6eotRfG0GKXdvD/hMbbi/cKwB7lTYe3S3PIWVld/2/rbMpcJaUCKyagZGlmizH1F2ju6zIKFI+Ni6w1enF6uWenpINyFbJsDnJVlesXo2JNUwrKRhHUlEmi117gJ/K8lYURSSNCqULEXnSgtQDL7woXmMPn0TNXSRU8SxcmK4iKAW3BptE5/1QlnjYU13HcMm9KXmojRjCWRh0vzEnYu/gOzsMlNy5SbaOQLOsC3K9Mm6Belk6907UbTyY5pABgFXhmcB+OeGSDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x1xMlnwtX51Z4wUbQmWVFPMbqp7iU4hoSc6kBe9cUUc=;
 b=EuMmFzKRkzWGtosU2x33vN04a0tM2uUjj+19nDMcxsNTZt5aCVKkHhptx4qzlrOlfh8dS9Q6lRNnp8CNncdMiHe5/9pJ0IyCfXwebtv9PBZ6MfZ1oCn4IEBHepBQACl/1VbxtqmMy7YUNIRPE7KzAKUg2hCJFhHlPxBA4cOUQgooT+uRfxmFfBXApwY07ELD32wfLSUPCv/Q7yqolroAlj4wujIW+W3oNzWWCCJ0Uk6FM4VhcrydX6F5SC8jVlxqcJh+B6pnuJDm9nE34WR+CrOro1T2+TBsa0R2w8WXBH0krymdmQxZJMdT5GumXAl0V0Q342Q29d0DEv/Tjc9AOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x1xMlnwtX51Z4wUbQmWVFPMbqp7iU4hoSc6kBe9cUUc=;
 b=MbtOUI2/6eMCDhNSBX6bpOnbiPqJwEKBuaOTHKGLaMyU9kCBu9nysl6G1UeoYjXjN4Uj//JMw8eL/PYFkFbn99c+7VriKVAIkfYu5z61e4fC9G8G/guLmeyMJX37eSM7/tQRyfFNu3AkXWSeKcW5H5w6tRww7jZTebG5m12m+PE=
Received: from BN9PR03CA0494.namprd03.prod.outlook.com (2603:10b6:408:130::19)
 by SA0PR12MB7478.namprd12.prod.outlook.com (2603:10b6:806:24b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:13:22 +0000
Received: from BN3PEPF00022BD7.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::44) by BN9PR03CA0494.outlook.office365.com
 (2603:10b6:408:130::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:13:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD7.mail.protection.outlook.com (10.167.248.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:22 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:15 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:13:15 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:12 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 02/11] soundwire: amd: allocate pdevinfo and sdw_pdata by ACP revision in probe
Date: Thu, 17 Dec 2026 16:40:13 +0530
Message-ID: <20261217111137.3576904-3-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD7:EE_|SA0PR12MB7478:EE_
X-MS-Office365-Filtering-Correlation-Id: 02669333-795f-43f2-d635-08df5c2ec34d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	9FU00it9/7DFfBMYla86nrDBUOy2rHOYH94lLYI9Y3kfeafXLLLIPnvpuPVurMm/ydMeRrWC6dwAxx9sVgiRexPxYcfHQgBZ6htLEK2m+9IW2pWgJ3LTkeVYBffx/NwyQ05eSK4U/VNLAytOdVxRk+HLVdg2j2U3zX+HX6kguammjlyMftYDam8Z7Vn9YXqdo/jTDu5qv6HXtvlD7/B9mJsjkCSmZMrTCFJ2VwJYZjWP0twrZTJb1b+d3t4YRwXcJ618nKleyrERLLxXo+6XtKUTjvG4KzFBOlduCbgMYa0cKwU76LfqvdpwK+P6koUuv2dyJB+4e4/YnRE5UllboQvLeuMVcyOFBKKsn+2VzEQ8VjQVeL1EnYLLrHu+kruE8977KVTUwafDIjjYSDexz3MsgpDTtNun78TwdMe0oLTaGoMqyc6D2zWA4Pd3PdXYwJ+u8lKoRRI4fYErnxWDjNXvU0LOqgVmEb/edAWxcg6uuDux2CAI08m+iEoJOY8NJsTuJhz52kM1gvc7hpAUa530aCoWzwTG/4/Xw/sX2l8yeDNd7Zz94kuqDWEPRXb4ZVPT0yvxZTpVorRUvWVp8aQjxcf8bUxkTJSqdvNjUuT15wDHXmBsTy9123sWhHSisOjIz4B1N+OtXe24niSl6vUBimTnqn5nfbCHtjF0JXyV4hC/cnxRIsXDxO69fHOBKCLkOFFihTng+yfHF+kBMw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KHi632pGPTFW1gFftMbU1woLQaWFdVbeg7w69sn2k9Qec6pd4hJ7pgSUF1q4/Z+xBkKu8hkc1bVPG7RVtzPf+N2XSKhCL7SzOrxWqpn17UvdMQWOLiOMudif2GCjzNxyuRp6CxlsDvRqKLAW+g34t7IcQBjaNGoYl96gQkF4wID7KidO2Bu0FfpZsC6MOeecmfNGtt9BRQV/W9sbDDae7V0a+G2EJ9fG1J9YQvskF7MnOehWUm/UuckyhrtOqbv4IDc36kw3m/IdhDffqXtbhX/v9CEL8vFGcS4NMbURl/YCEkxda2V4Oqf7K5MTiWqWo0j2FFauGAUfRF/rfFIRYLjIG9x0jRK3IXYXpAEG4VZi8L6yphp33fM/TQJT3LjMqX1XfqmDBpwg1ka/vXqTKK/eLbqujZ0mYv4Rr3yRAgMw9MfzfqQpbZQSXN2UZuA6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:22.4362
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02669333-795f-43f2-d635-08df5c2ec34d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD7.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7478

Determine the SoundWire manager count from the ACP revision and allocate
the pdevinfo and sdw_pdata arrays dynamically instead of using fixed-size
stack arrays.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_init.c | 37 ++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
index 4f1c2eaee70f..3aa948e5d92e 100644
--- a/drivers/soundwire/amd_init.c
+++ b/drivers/soundwire/amd_init.c
@@ -84,12 +84,12 @@ static int sdw_amd_cleanup(struct sdw_amd_ctx *ctx)
 
 static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 {
+	struct platform_device_info *pdevinfo;
+	struct acp_sdw_pdata *sdw_pdata;
 	struct sdw_amd_ctx *ctx;
 	struct acpi_device *adev;
-	struct acp_sdw_pdata sdw_pdata[2];
-	struct platform_device_info pdevinfo[2];
 	u32 link_mask;
-	int count, index;
+	int count, index, max_manager_count;
 	int ret;
 
 	if (!res)
@@ -104,6 +104,18 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 
 	count = res->count;
 	dev_dbg(&adev->dev, "Creating %d SDW Link devices\n", count);
+	switch (res->acp_rev) {
+	case ACP63_PCI_REV_ID:
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		max_manager_count = AMD_ACP63_SDW_MAX_MANAGER_COUNT;
+		break;
+	default:
+		dev_err(&adev->dev, "unsupported ACP revision: 0x%x\n", res->acp_rev);
+		return NULL;
+	}
+
 	ret = amd_enable_sdw_pads(res->mmio_base, res->link_mask, res->acp_rev, res->parent);
 	if (ret)
 		return NULL;
@@ -128,7 +140,20 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 	sdw_res->flags = IORESOURCE_MEM;
 	sdw_res->start = res->addr;
 	sdw_res->end = res->addr + res->reg_range;
-	memset(&pdevinfo, 0, sizeof(pdevinfo));
+
+	sdw_pdata = kcalloc(max_manager_count, sizeof(*sdw_pdata), GFP_KERNEL);
+	if (!sdw_pdata) {
+		kfree(ctx);
+		return NULL;
+	}
+
+	pdevinfo = kcalloc(max_manager_count, sizeof(*pdevinfo), GFP_KERNEL);
+	if (!pdevinfo) {
+		kfree(sdw_pdata);
+		kfree(ctx);
+		return NULL;
+	}
+
 	link_mask = ctx->link_mask;
 	for (index = 0; index < count; index++) {
 		if (!(link_mask & BIT(index)))
@@ -149,6 +174,8 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 		if (IS_ERR(ctx->pdev[index]))
 			goto err;
 	}
+	kfree(pdevinfo);
+	kfree(sdw_pdata);
 	return ctx;
 err:
 	while (index--) {
@@ -158,6 +185,8 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 		platform_device_unregister(ctx->pdev[index]);
 	}
 
+	kfree(pdevinfo);
+	kfree(sdw_pdata);
 	kfree(ctx);
 	return NULL;
 }
-- 
2.53.0

