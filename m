Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505457;
	b=lFBbQNgz5Zr+RM4YXk3JjO6BbMfzos7sk4p5soQdQdIzU/ybVFk6Z06l6UZIeQKz8SCi
	 47nfWcAaAoji3bsGZ+E/i80Q+S3/i4LFjZBrCoa0TzOEgJomXfH8GAZnfOCQA4Vzb91kb
	 thPy3lIkPTzYtWx3hXpustXTfFBw3OLcS3A2MUCn/YNhU3ZgUBjYfTjc4lT1vuexg6p+N
	 OnOpwqAs5or4cVmF0rwp4XfkvZNsJOGlSScB6InrzfNvYJ5qp4NGq0xoOIIk084WUXx/C
	 6fe2y+rkWi5/+YqEWa+lTi/yrY41eXzqLPlNbdWNfvtZMzmhYhRbS/W8MbTfo20Tc2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505457;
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
	bh=xazvWXkvzihD82sNmydczRdbum1tDUCQ/jxdzebKvyg=;
	b=BBABl98V3AochPfhVkurY81nr0UYq1lwdkKuoUpgIQEoKdxKKJ5nfHqFHT73+IcOcu/6
	 SIC2ZNhakx0hhwXXAsGI2ceCfpt8HK23LEEsuHL4eZfbBIT6+pPk/sTRGcMTXtPwufd1c
	 /V06PBfJOIGQ03fiLEyQ91saTI4ebHI+Q11/dGPPryjWRLt7d/TJ7geQKSSqYWlpLIf+H
	 Kl++HitznT7Lsm8sFt/rJzqB4Aw0VCs8syeRHGhRi1KIvWTZClHlWXvhl6/JCFSpP+3Im
	 hn6OVQ1WizGib4quXUtpfBc/c/oiqPasWIqQOz4Nrf3Y2/zXDbltGC+Kz7EujR2ZEYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YgtOcYNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012028.outbound.protection.outlook.com [40.93.195.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BECF606A332;
	Thu, 17 Dec 2026 11:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BECF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YgtOcYNS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GEh7KuKf3B6b1XkJOuIoVrayk3mz7inx+n5/KC+V8fgjwNqnRjqvygqS2QlFgoadgE5xeqfrzXxJThD+1KkLFUGLZISrIKPyvCLj893dOQ5Q1fRVnkaPWOTtRnFhC/r551dwMZxz88FbQ2uAIjHPW0CPnRYiiDd/Wj3SBkrU9GBJJChWtP6o93tE9qiq7DtkNeKGEpqBP4Urb14mSNjC04e7m15TNsc6Lg3AUtVEob1RrYGBbYXAFOy8I72Gx5Mq76LhVVQKltmBRzijWwwUqGIAg1XEXyZtH5FNqRkPF2mUqqnxJZcFKWPnGyNs1jrOoCJFBTMZDbvx92hJg0+ytQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xazvWXkvzihD82sNmydczRdbum1tDUCQ/jxdzebKvyg=;
 b=NNpEqh4XzRV/496jIoNdRi6lLwL5XL+BhU6vNCpNywWMaH/SIL+dh9j/svV9kZJTPa2aeCjAVjHd/ZRlPMAtrZOnUnWmge6+ancE4vUX7DD9phlUIUMtoBMMEyVFaAXFXPaow1J/ZlLmoKKuilyb4EVbw5oecQX9Qb8m9p1jyK0aQ5PZNqKcinowR8c2Br5c8LcjK+ZWcFLRFOA1m2qPpQ9FQY0NujMAwL9PW2nfVjJ+vDkpT91FOZKeiZnaM/+azC0iYAr74DJDJ5YgU/F06RWe5iDrK2wiUwwA2+hNueoLlxVlXwcZxxLEp8Re8aL266H8RGmegq/pPFTUxbZ5gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xazvWXkvzihD82sNmydczRdbum1tDUCQ/jxdzebKvyg=;
 b=YgtOcYNS3n9NuB5Gp8ZSxTEOUf2X3gQPBuxvaV53rWF8kEhie1UBB+oBkODlzziUFGanc5151lLXIEKqDyrlIR89uVp+rd0nxDqPt15DTVfIoqSiFz8PnP6AU0M8rcxbixZ+ZIjL/24ZnMLLVDBAGzh3nmuu2ev8nz7VDWOSKB4=
Received: from CH2PR14CA0052.namprd14.prod.outlook.com (2603:10b6:610:56::32)
 by LV3PR12MB9096.namprd12.prod.outlook.com (2603:10b6:408:198::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 17 Dec
 2026 11:04:13 +0000
Received: from CH1PEPF0005BD5F.namprd02.prod.outlook.com
 (2603:10b6:610:56:cafe::96) by CH2PR14CA0052.outlook.office365.com
 (2603:10b6:610:56::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:04:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5F.mail.protection.outlook.com (10.167.244.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:04:13 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:04:10 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:04:07 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 23/23] soundwire: amd: fix shared-register RMW race in amd_sdw_host_wake_enable()
Date: Thu, 17 Dec 2026 16:26:05 +0530
Message-ID: <20261217110108.3531886-24-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5F:EE_|LV3PR12MB9096:EE_
X-MS-Office365-Filtering-Correlation-Id: 85ba02c6-dc36-4449-59f5-08df5c2d7c03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|261021123027099003|261021121427099003|261009223027099003|6133799003|22082099003|56012099006|261102123227099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FBRhk0XRyBNo5wIzw0My7F68uZQU1KGOY+g6xzfMAbp8MNKsbvXIgogOAlOFH3Ne++IpELd11IEZzhC4cNRIGEFnM7sxQfLlwq3YaN+faskH9cYbvKEHq5ST95cJno4CIgGXs8jp+3aDYbYLqzvRiJir6KiiKp2TMPLuBzLKl8jaunyayzWIroYBlRiq3KiJ1gX3vvify5AJ/7+ljuuceTGkIqfzI2i//cZBDwVVdKN2GXFfbgAsMs1tVyw5G/P/M+YyZqo0DFr3VjDvEp/AFbMlHaek3EKnoKBfIVdtLrGY4YVjTvNXMdGQG9IEAdO00wmQRwaQIMh2HzAt0aDhznmGq6cvM7T8YhHSbXgbdXJlY99WWavNOXI/kAFPI821+1NiHQF6AlZY0uo9f1Z9RQUPknMbZgC4+wDCuHLLyfqsZSMAAnzAAayo574Ne81bvb/MRzseGF5f39ICw9a+q2FZi7EYDXaRIUb5eUcVz6YzgfKk1JZyvau3H33NP6FgOQgW3z/TMQKCDqBBlUcOFn5GwjhatETWM252widXbdzjZp2nDZZUc1qmiThBpyAN5cFpxoDWK2z9R2zJaRHumZn0ab19wU2osa2AjF6BI+ssMHnqXyDDqLIdEuBCybNpNxg/FcdIKkyYa+k9kaTL2X+16X1RkLKx5sYVDmLlfT4LXB1omGJ2ZP6KWIYGs9Lrx0wCB8WoOxnqzfZGujtDww==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003)(22082099003)(56012099006)(261102123227099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bcyxhgeOZR/uQuRGCYEH3XWllGpK2mPjjyoz8kKaXtnd0CPOyda/IAZpByyHRQIMafcB4U/6Kj+xLIC8co36KVbpJgHJztW1+QTIpZDNL/wsiU5I+Jsj5Lq05e/i8jA0jqv3sP+Zhcl8IxVd5ew2/smxa4RPx96f8CZPw4Ex3VF8DTwjWRuSeWxcYENiSY+jv5nBt9chwc776c/dq4wFQPI+Sl1FZ5dd3W2imyZyXmHeBCVxLqsqJRXz9akWR1G6ql2MfNWvh+6YYjwb0eHg71ObyQl5SpgKcr/cZg6U9L81RR95oGGJNUC5mIFt/gZEE8JFjRUU71EMC+n6H1/K8a2uAPYQxNIpf7MBjaX2VKSOxbELkbGDlrQoG/11NoLFVrgpSJrAvfuzahqql46wMguMYw+mjk3os4MS3GwIlbUeh1gq/xX9klcw+MpHgqth
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:04:13.3456
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 85ba02c6-dc36-4449-59f5-08df5c2d7c03
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9096

ACP_EXTERNAL_INTR_CNTL(ACP_SDW1) holds host-wake interrupt bits for
both instances (BIT(22) for SDW0, BIT(23) for SDW1).
amd_sdw_host_wake_enable() performed a read-modify-write sequence on
this shared register without holding acp_sdw_lock, leaving it open to
a lost-update race when SDW0 and SDW1 execute concurrent PM transitions.

Acquire acp_sdw_lock around the read-modify-write sequence.

Fixes: 3df75289ddc2 ("soundwire: amd: add soundwire host wake interrupt enable/disable sequence")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 89e629fe9293..35323dc4b3f7 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -337,12 +337,14 @@ static int amd_sdw_host_wake_enable(struct amd_sdw_manager *amd_manager, bool en
 		return -EINVAL;
 	}
 
+	mutex_lock(amd_manager->acp_sdw_lock);
 	intr_cntl1 = readl(amd_manager->acp_mmio + ACP_EXTERNAL_INTR_CNTL(ACP_SDW1));
 	if (enable)
 		intr_cntl1 |= sdw_host_wake_irq_mask;
 	else
 		intr_cntl1 &= ~sdw_host_wake_irq_mask;
 	writel(intr_cntl1, amd_manager->acp_mmio + ACP_EXTERNAL_INTR_CNTL(ACP_SDW1));
+	mutex_unlock(amd_manager->acp_sdw_lock);
 	return 0;
 }
 
-- 
2.53.0

