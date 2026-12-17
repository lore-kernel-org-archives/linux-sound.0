Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506300;
	b=oKQVvS0pFic68Gz6/40uj+ARGkspqbZm1k7tiutC1xBaKnS0zissiTOthd9e20dio1FN
	 YCIxA8yUVjI71TZO1CbOcRF5HwiNowzN8HfMa+gUnNOhxHA6SGTUaah0UkHmWROoqhjNR
	 PRI19to9jKAIGXDjJtf2/lcEYU7fUd4wynB9PfFeXutZJQ571RPNEgyCaCHDFH9uyfkwZ
	 tvX7TbsgG3xnlzUvUDo+tjQ9ZxGq+BWu0Mk1gkLcMj+BFLs1cMV5thfEeehn/fwqkAqqt
	 1Kws0HRT9GhhFYoKHVOXVEubC3zkgKUbcnsEVuEbO+HmRclfckEmfqZUkS7y7h/hQDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506300;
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
	bh=SnBezoijURurD4kQ2/hasbhA1VAFlhKyVIkQWvKSIp8=;
	b=tjSu5St8I4wL0wmYDzQMfJX6Tzb+wnjvveK3rcsyzjmvEljg+WJr/subYTZf24vzYl/M
	 bS+XmuQv84Bro71vROs4x52QnPfWxYZM3i4dbxWzBL0KrC6iZLTcxzj5RReihLShunD2f
	 THFkHM1jDrkzGZdNzRLfHuLxcceffI/c/jk9X5nGrH5dbBJY9/o82tDKr3zNeh2GMoHXg
	 SmaxOU4+RbkiURaeVex0gwqHXsZyU7Pq4hTegdZRm+iXwZTEEHySB+w1/SfTiiao+8DhZ
	 SZs1gXm8SLLhaL+vZz9TvXncu4TnocyKUcfjaGvJVWEsFTmJhCg01+I8CRIlR9L4s/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kHUMV66l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.1
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010001.outbound.protection.outlook.com [52.101.61.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449ED606A33E;
	Thu, 17 Dec 2026 11:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449ED606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kHUMV66l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFu55FX2rhlTggD6jw9x1zsHcopM24SreOEk6iErEjcZaZG58hqnFuIZBKMHV5JcAx/ozQQrtRUtN91FBhEgO/2MTQHAZArCKm8gQ7wDqGPIPgl4SR6wRuzExz+S2kUljwQKyST4xqHBdD1+e2ZZ6Ctc7FXRZrVYTTjaJM1xs8gH5Kr+HRmIH/17Kc8WdhTghN9Jgzzqh4D3L7YeOztCFNbiTU7TLXOkjEZS17VvNaLYintRmu2NAUMWeRZ8TCOOFWyjem7FHHyoIAGfi5EJAjVcySuhsp068TZi5g6SDcVOJFS02UfigBe9d/vj1zcKCgU2zfrRc/s87SPSZX5IAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SnBezoijURurD4kQ2/hasbhA1VAFlhKyVIkQWvKSIp8=;
 b=yC7wDRdKraPRg7YljKfKoTU+sy56Iw+TuWSg3Hqew2c7PRLwme8pQHCSfZ8ZvFeqUbgwRgvKE3lD5ngojKSP2ILn1dlwaVdTwDDper8Q1eitKQk+TbH4qGDZaRloXrkvxhmG2SPV1zbdfRGApJEI6/K0MzrtxWIxWXsNxPOmO+zYoxYlDWtN5ZIGUseiWCI7/nQjKw3DfoUxzCCRjXmCNrBzeankmvejDK6cYXstEQ0muVoiKptrvDWkOHdAICSdGYL2mqBFHs1Uoo0JVNOgsJlI+1Vu0z7KBQwktMUxkHv2CuGB5LuliWpSGxkl2+sPwY1R4yHjqlD8hs3MFIKmyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SnBezoijURurD4kQ2/hasbhA1VAFlhKyVIkQWvKSIp8=;
 b=kHUMV66lM18MhlQXPnMBIpf2mxtn6HHl3bA9dFuKYm6Gafl6hQGlMOVVvT2DMcuzrc79yO+AlZ7yvfhOdqAV3rPrQUo/mAAZd7iu/NnYACuuYdk7+cKMaf94KHe+hTec3rJ7/klF7cc5dvvHXvovz591acY+CG7ddberXj4qJts=
Received: from CH0PR04CA0041.namprd04.prod.outlook.com (2603:10b6:610:77::16)
 by DS7PR12MB5863.namprd12.prod.outlook.com (2603:10b6:8:7a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 11:18:15 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:77:cafe::7e) by CH0PR04CA0041.outlook.office365.com
 (2603:10b6:610:77::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:18:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:18:14 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:18:14 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:18:14 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:18:11 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 11/11] soundwire: amd: add interrupt_enabled synchronization for ACP7B/7E/7F
Date: Thu, 17 Dec 2026 16:45:03 +0530
Message-ID: <20261217111601.3595292-12-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DS7PR12MB5863:EE_
X-MS-Office365-Filtering-Correlation-Id: 25497234-2353-48da-3ee9-08df5c2f719c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|82310400026|376014|36860700016|56012099006|11063799006|22082099003|18002099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	khapnzmq2whdmiPBBXoeCsviN+Iz7FQU//dEho161aufa/COqAjWoTonxNnH0/jTNJIpcKksLHts1BzBjo8IAFVtREP6a5N3dNejnG9SOLuCwB4bF5D/y7s42xBp/GBug606zOb3cdRtcCSjaFJ9DpQfKyqZNvC6FK2be5HcnUcD/C9LyVFUkKeBLGJsmjWgAq2bZtsThLSnL7W/2I8ptHeN559jnSC+034+OjSRwThERz/rXajH+zeVnPCcIcfZ3XEU1UE99TpR//XqamTtNS2XR0k0/lqwH2dDvNlgyAIf4Ws1FEJ03avcJC7FVaFKqnwu+oq9XyuKsr8nmYM+o7AHO3387mpfyQoeyk4Hlar9XkfqVUShFGGAX25AnB6Uue9Vpc1sihgXwX3YxKirT7RznMGNaJaRyYZIAqUMgc4pfH71OqBYGL647S1hMJJOoj4BDOuscBt8PykSRw3Ge9fAUc9l+roo6gNXe+xZhn0y08/C7M+hXE9ynzE7vZzB1t3Vsd2SxbMTqYR6K08its3DH230+2F46myEYrw0wl72MV3Vv+3u6azqZ07zN9J8nAVGe/2w2xJ0ZFxHsj8t3+OtVfn8bLdcOL1kPKO5hE8F62GLRdiplMZ0lDFaQajm1IbAU3UDO1DwHROayld2EEImVsMvB93jEsytlD/Af1hpAiVqh6lej7TGGhnJohfg7uWOTgusq+7Bc9bOfTJfjg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(82310400026)(376014)(36860700016)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FM7bhvkjiDDChvhpbuo2vTEdEWJ4B53e2EZ+jd0taqJGX71JAK6AO59BgvRBQofapMDzmv8ocJa/wFX+BEIksirpV3xwh8Qe+7ArNspgOTOFgPL4tBZM4DvOnqL0BYt1l6hRxIFhiMZ5pVzLMRlg3SfHDQ61tZiPfxSWylhKkV9FsSQAM6gkr+JcQJRjzb+deqDWu9Tc89ooe5e4W/a1LGOeqhLqqMkA7YhUndfHa9RgjVrl/J8JlIBvLVCx0nbu7ifIQNRobIjnr1Pi9O8SfyLHPkgSDpbAs0OBxa8r9N+FS2TUtf5sVK0oEHoSovbtT4xTS0/kC2GYzDnSs6YX4JXhYV8disgpAU6gjLpXaxBXXQ1aL3CvSO98HjMjzWxDHonIzyEKF1PVcboW7CkIy2m2JjAuKhh0P3Sd69jyK4zV5EeeXMcAeGpXw42oMIAd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:18:14.8788
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25497234-2353-48da-3ee9-08df5c2f719c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5863

Mirror the interrupt_enabled guard already used by the ACP6.3/7.0/7.1/7.2
manager to prevent new work from being queued during teardown.

- amd_acp7x_enable_sdw_interrupts(): set interrupt_enabled to true before
  unmasking any hardware registers, so no IRQ can fire with the flag false
  and lose an event by skipping schedule_work() while clearing status regs.
- amd_acp7x_disable_sdw_interrupts(): clear interrupt_enabled before
  writing the hardware mask registers so any in-flight IRQ that arrives
  during the mask writes sees the flag as false and skips scheduling.
- amd_acp7x_sdw_irq_thread(): guard schedule_work() with the
  interrupt_enabled flag to avoid queueing new work once the driver
  has begun teardown.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_acp7x_manager.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/soundwire/amd_acp7x_manager.c b/drivers/soundwire/amd_acp7x_manager.c
index 841c2b8e4877..848c9296102d 100644
--- a/drivers/soundwire/amd_acp7x_manager.c
+++ b/drivers/soundwire/amd_acp7x_manager.c
@@ -343,6 +343,7 @@ static void amd_acp7x_enable_sdw_interrupts(struct amd_sdw_manager *amd_manager)
 {
 	u32 val, acp_ext_intr_cntl, sdw_intr_cntl;
 
+	WRITE_ONCE(amd_manager->interrupt_enabled, true);
 	mutex_lock(amd_manager->acp_sdw_lock);
 	val = acp7x_sdw_manager_reg_mask_array[amd_manager->instance];
 	acp_ext_intr_cntl = readl(amd_manager->acp_mmio + ACP7X_EXTERNAL_INTR_CNTL);
@@ -365,6 +366,13 @@ static void amd_acp7x_disable_sdw_interrupts(struct amd_sdw_manager *amd_manager
 {
 	u32 val, acp_ext_intr_cntl, sdw_intr_cntl;
 
+	/*
+	 * Clear the flag before updating hardware masks so that any IRQ
+	 * that fires during the mask-register writes sees the flag as false
+	 * and does not queue new work.
+	 */
+	WRITE_ONCE(amd_manager->interrupt_enabled, false);
+
 	mutex_lock(amd_manager->acp_sdw_lock);
 	val = acp7x_sdw_manager_reg_mask_array[amd_manager->instance];
 	acp_ext_intr_cntl = readl(amd_manager->acp_mmio + ACP7X_EXTERNAL_INTR_CNTL);
@@ -539,6 +547,9 @@ void amd_acp7x_sdw_irq_thread(struct amd_sdw_manager *amd_manager)
 	u32 status_change_8to11;
 	u32 status_change_0to7;
 
+	if (!READ_ONCE(amd_manager->interrupt_enabled))
+		return;
+
 	status_change_8to11 = readl(amd_manager->mmio + ACP7X_SW_STATE_CHANGE_STATUS_8TO11);
 	status_change_0to7 = readl(amd_manager->mmio + ACP7X_SW_STATE_CHANGE_STATUS_0TO7);
 	if (!status_change_0to7 && !status_change_8to11)
-- 
2.53.0

