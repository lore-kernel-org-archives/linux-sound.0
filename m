Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506006;
	b=y8V3W4dfsp5zhpN1IMHvyEIrhDvhZ9fdto3DxzVGM6f0klAVeI0atxJjp6W83FlQyJ1E
	 zz7N7CH120cPu0skY0kTiPtq9f+YJZwaSAFpZTYDdPmIFp14uv7Zf/MXPrkrE3sfho9Tg
	 AyzIT+eIFCHIUJ6rIdZiKUG44JjFMEKmU5dj220gBfV0V9nQrP2ivZ3SZSOzUF+OkUEh+
	 b1Xm84kWnm5d6gcRQTKW6u0/f3sm67U0rhD4+uIDl/XqTn55/PYQdCa6o/m3RvQavE7Co
	 mZsvizuPPvOAL2Fj2anZXZtq1JVBxMzwBrtaTcMBANWRtXFXA64IWIUBcOaSEDk+iow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506006;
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
	bh=mKzKuVcS4WhIRR1nYUHhF4KbTDpuTCU2tkR+7OD1RhA=;
	b=ZwwzQMOyHYhsdVD4m1RBbMrpVJCdwQoObofGZroXMUw5K1DzwHTZ6tRWBm7USm89Led/
	 frXwBwOdStaM2Hu7QGt4hyKJXRzCa0AsMxDsdPX9qhAZWpkeF7/G+ZQhyikXqZv6oya1C
	 tyR4gPgo5T6ad5sluluPxw8XD5t8kHVyZK3LmsMQblekzq1P8qWGv4xU6xnRUPIF8mCzJ
	 qyE1sdKxwqk2vUNqEGJjKOCkjvo2dyepbLUz6eLtduaHKQEgOvvQpLu1hVq6wY6RDZqgd
	 uXU8bGbQI4DeJwsZBA2hbjbOrRO9+8FXQwC9AkfftLBRzA+50VbN9FJUnNO9OBsRAkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qqu2qP+g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.56
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F47F606A687;
	Thu, 17 Dec 2026 11:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F47F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qqu2qP+g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yMa975VOZ4APH4a6eooRECCMQ5IxpsNTnUnPmhfblxyDOIUvYz0qI6WdNhgrUHc354o5DYkipe9FF1/GFt+6in9b+hgaIXpz/dWd/aVnVM0KgxpJWigr82oagQo8AcwvsYtLexPSQac88z3pwfkEK2/WP+DQ1/vkd+SWipEZyjOB2BSWX9508U2sidYObhMJrl4UHU96A6x+TU1tUQFEKISgkqqdA/ofNnGXUnInTL37RMi0gclZoWrd6AWgfH6Au+qs24Gd/T+XtQI/s5I5lSysgAsLEhtNfKiv69tOuBVdkgeLThOGJtpqG9XJ3xE6ttOfKy0FqIr16dMgIQyCSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mKzKuVcS4WhIRR1nYUHhF4KbTDpuTCU2tkR+7OD1RhA=;
 b=mybshKQ77EksC1nkKNG5giSWeeTsbs2n0H5np9hvmMONyAxd2EschszqxTPRVnZTEIyq2lFAZzFwaX7bSlBaaRyU5fGfxrLGD5nAanY6LYbdh/SmvxJJlPwErRLYVd2nFzYRHKfKV3lgnK0rkKil0x/JwLHU0mNMYgS4HE4QNpyJRU7cVnMkmi4V5IMLAiXbcyiMq39LRHGSFe+qx+YeGD6d3FVROEDTeocKDC/Ob4zl4DIreQSqBBI7vudON+u9SOxbCd5qOX8Vx5GagIc+T09AGZjhMbAu6bbjKE5ZuomN9qD8/+LLVkdgTwrz3QHMhicrOqHd3kmqH0FakRSh5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mKzKuVcS4WhIRR1nYUHhF4KbTDpuTCU2tkR+7OD1RhA=;
 b=qqu2qP+gS9Sv2PRpn9CghiI2kMi9cKmpFubgU2hqF2bqYCPImKa4h5302l2+CLdv1UDpJZ5fXrhGvvYG0P2HN1VFoqgqcRU6j5ZeJWvaEkDXikcrfVnmw2B9kOZaeFIL41un+TwSWMGeUyJONVPp9By+g9XDwtizE68zbXXMdeo=
Received: from BL1PR13CA0421.namprd13.prod.outlook.com (2603:10b6:208:2c3::6)
 by DM4PR12MB6664.namprd12.prod.outlook.com (2603:10b6:8:bb::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 11:13:20 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:208:2c3:cafe::61) by BL1PR13CA0421.outlook.office365.com
 (2603:10b6:208:2c3::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 11:13:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:19 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:19 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:13:19 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:15 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 03/11] soundwire: amd: allocate sdw_amd_ctx pdev array dynamically
Date: Thu, 17 Dec 2026 16:40:14 +0530
Message-ID: <20261217111137.3576904-4-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|DM4PR12MB6664:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f1e7411-11ca-4eb8-29b4-08df5c2ec1c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|56012099006|11063799006|261009223027099003|6133799003|261021123027099003|22082099003|18002099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4wk3HqlqUlw+n9SFHePz9PaBpDi3mktdos0VkAouMQswGjm2yrC76rrKP1mpLvbNyY9nsgnnkwZ6qXTISwQK0JtUu2KlDK0JWOTHWY9VOKoSr2vqcOPUSgHUORu0IobUGV9T5Hsw2zCRLasaIarir3Ui4krlrBxcc5oFgDlEtkylqaOyj5v4QgbAZRBH4WmIXtfXqXPG7wapffbyduLXMqu8o0q5R/QsUYy8CginzQjAfg2Q/DAjK3cSYNH6XRAuXQoxGG2PPQ4gwQvPlb9w+tZiRaVR/MMuWf9kgsPS/flVHBzYtoGrufIKx/yhjRJKto/3HXKOVq8T0TiI+G6Ckhea19bL3LIR7W98n+PcLp5IYXXviJDDoHE7clZdH1jUEy/RB/7AG7Naj9Bi89g7tUgoZ2tUZvYo37uYnIq0MgGWV47mkPVvg84rVYj2R73Fx1KBtWCf7/cb6+nxDIRJ3E7nANBYzmpDSjqyhAmFD8dx6qhyvccy8XHvI5E0EC4ctAxJ9r1qTmxhn3B3DLJrYnKc+bkJx8JH7WE+JX9KzEvv+g3Armt0mWhzFwE72xotgbwq3HMCLaL7agBYd85foXC8ZMmerV9CniNLEp9TjVWX3xcgq/CE3Hi0aZzDy0W20ElQKyajWF70pfszCc6Kk0YPVsD5xGn6wbbySwFGB06RJVMaV57a8K2j3u2UPmj1iGBY6ePGSlhBb8mMxGWx1A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9hAQPZU8snzFy8vmgqaNOvQ1biAtGkmuAjQec4WL7vNKdvn0R1bLdoBhAtpdDtiDNfd/7gISlD5Zw49O9VqnIAKhoRVoLasCHSPc6kB6/No96CTbPSbWVrEl0jqpUAA/oZtkQuI66bF5ieF2V+dl5ted80MelV9CMKMKykqaM+Fs+/bXws+r6C3uc6WazMjgwcfJB6Kzk9en+jTLfYkqgfctoqNn6Qk/4LGOQZjC8+aKGQYIoC9toSDpula2r1zhfYD1pgqmSbtGd6FlDDLQ/FLwA2lm6o/wH09IYRcTobDfLXczf14CqqhY5C6nNypE9YoMdxuwm48Y7Iv0bAcsnhkX2sg04wGI+tluvyp0wNp1O2Ppo0g3Asah9Xbo1Ooy+f/w4iERkpI18l+4JAzGs7JN1wJgE205sAIsF9sDaQ99tb7W0TN29DlYJ4yLD6JP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:19.8772
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f1e7411-11ca-4eb8-29b4-08df5c2ec1c6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6664

Replace the fixed-size pdev[AMD_ACP63_SDW_MAX_MANAGER_COUNT] member of
struct sdw_amd_ctx with a dynamically allocated pointer array. The array
is sized by max_manager_count via kcalloc() in sdw_amd_probe_controller()
and freed on all error paths and in sdw_amd_cleanup().

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_init.c      | 12 ++++++++++++
 include/linux/soundwire/sdw_amd.h |  4 ++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
index 3aa948e5d92e..4add237269dd 100644
--- a/drivers/soundwire/amd_init.c
+++ b/drivers/soundwire/amd_init.c
@@ -78,6 +78,7 @@ static int sdw_amd_cleanup(struct sdw_amd_ctx *ctx)
 			continue;
 		platform_device_unregister(ctx->pdev[i]);
 	}
+	kfree(ctx->pdev);
 
 	return 0;
 }
@@ -132,8 +133,16 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 
 	ctx->count = count;
 	ctx->link_mask = res->link_mask;
+
+	ctx->pdev = kcalloc(max_manager_count, sizeof(*ctx->pdev), GFP_KERNEL);
+	if (!ctx->pdev) {
+		kfree(ctx);
+		return NULL;
+	}
+
 	struct resource *sdw_res __free(kfree) = kzalloc_obj(*sdw_res);
 	if (!sdw_res) {
+		kfree(ctx->pdev);
 		kfree(ctx);
 		return NULL;
 	}
@@ -143,6 +152,7 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 
 	sdw_pdata = kcalloc(max_manager_count, sizeof(*sdw_pdata), GFP_KERNEL);
 	if (!sdw_pdata) {
+		kfree(ctx->pdev);
 		kfree(ctx);
 		return NULL;
 	}
@@ -150,6 +160,7 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 	pdevinfo = kcalloc(max_manager_count, sizeof(*pdevinfo), GFP_KERNEL);
 	if (!pdevinfo) {
 		kfree(sdw_pdata);
+		kfree(ctx->pdev);
 		kfree(ctx);
 		return NULL;
 	}
@@ -187,6 +198,7 @@ static struct sdw_amd_ctx *sdw_amd_probe_controller(struct sdw_amd_res *res)
 
 	kfree(pdevinfo);
 	kfree(sdw_pdata);
+	kfree(ctx->pdev);
 	kfree(ctx);
 	return NULL;
 }
diff --git a/include/linux/soundwire/sdw_amd.h b/include/linux/soundwire/sdw_amd.h
index 14f446bed77c..26a5ae7f46e2 100644
--- a/include/linux/soundwire/sdw_amd.h
+++ b/include/linux/soundwire/sdw_amd.h
@@ -144,13 +144,13 @@ struct sdw_amd_acpi_info {
  * @count: link count
  * @link_mask: bit-wise mask listing SoundWire links reported by the
  * Controller
- * @pdev: platform device structure
+ * @pdev: dynamically allocated array of platform device pointers, freed by sdw_amd_exit()
  * @peripherals: array representing Peripherals exposed across all enabled links
  */
 struct sdw_amd_ctx {
 	int count;
 	u32 link_mask;
-	struct platform_device *pdev[AMD_ACP63_SDW_MAX_MANAGER_COUNT];
+	struct platform_device **pdev;
 	struct sdw_peripherals *peripherals;
 };
 
-- 
2.53.0

