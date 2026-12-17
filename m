Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506035;
	b=LW0Iry0iZF+A1AzEjCIv/e6YmbcV3BGoeoRKvbItW4fTjkqy+YUiIeUJpsfo+digqtUZ
	 im5hlroJ9gmyjDE8uctVWhFbMDZiYSzU1r13Sk+bzROI+cQ63bHKL3cVFY0ex3QTvr7lo
	 Y3w5stPGMuuoDTuqWdHr8gE161j6fJgGPFrYS/sTeRckMNgJBmz1MCklr6oXsgu7Mcom/
	 HIz8a+il4pb+i5ikfh05QfD+wCZFW0uQaztCKWyz4qSLBaFmEOOuMYvmjxqavx1qUdwDL
	 MmC0mIJzXwjw5CIKMCuFQ8VL4wG8dZEeQ7Dw+RApi8tHIPV/M3PqvnVS49vLZep4W/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506035;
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
	bh=twRIF5YivFeHaJb1AY4lw62XMmUYnYp+z8eoAJO4gzA=;
	b=dPrF5SZWMJQpDa83a4BcK/0TCjyHHy5ZjQRXvEgwjsU9bzRT7/EhiVeyiqNo9DuqxBeQ
	 zqno3McZyLyKOlO+orWSDk3ttRU7chtYeOHYiubJN1rQLlpI3IibthxwOUHx+w38wHak2
	 2D5xOAZeY6wFfOJJsiWe2tUiiE2SlKMV8QVcsVvVRe+wpSb6mHQKfxmLJI+ujjMdfJ7fB
	 x2NtZN+9lkLcF9QDGAOf6n2GQQ9eNPb4As3da3aLWU40E4x1tLWadahi6U2kvYZw872RS
	 MFSZSq05TE6o1MncLaKdjkiAZK6myP7cyKY1PvVci4Tp2DNIGC7t70gJjoHBxfuH+3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L8IqAjWu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.30
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010030.outbound.protection.outlook.com [52.101.61.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A15606A698;
	Thu, 17 Dec 2026 11:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A15606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L8IqAjWu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YCTijjocATtHYn6MCp7t3S0dOsUVgj5g23COTui3aKPS7RuZw/SiZc43hhmX9ZetgKuk7K7h/CI7Py7O1wdYUfu8wAKWhHpwAjKpY5jylPGOeJKhgWZSk+IKng+Sz4iaUI7VfUcfi/+K2kIdCZSflXKdA4jbVTp5RhLwt1LIva28EnHwbd/rRyw8Tu5/sNOVY7GjTIlUoKzJViB69eGhDgNPlKwBHTX/gLguUjj8oRs/8jkphHZ6meM1h8BpITgGpxMCFejH6EthqfS2gPVVIOI4rimGAmlzj+VY6/IWLWBU812sV/yzsNT5GPbZryiLj4aswYbsDnh/0EMbij/Ckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=twRIF5YivFeHaJb1AY4lw62XMmUYnYp+z8eoAJO4gzA=;
 b=jK43p7Ylbjp7RxKPZJk5XuwwVn1F98bOPzs7xexpNa9+Ta8YIBN7/P/+k2SZep0tZG3xmrRZFWSTYln9ibLjoGOVkpGWs/DUW3lGTiBQ1n4YbnWLmbiwz4tr+RPUlq87Z2bVVKR2ZTnOvUd7C9lF0z7tAKOc4PMaY/vGKvwDm9xVhs0pcYlTazYB55UlTBdKmoBHW0UPgtLOZRbxCtTp+WJbsM9pmd30hD5ZPCIi9Z0SoRtcUnSl+kgCJrhhVS5wUMfChW7/3/5rWRjSmOogt+eFKB8Bl1jWam/t612Zu8OkEqglY+vDbxg/9G7jAm0vApGXLshPRXeg+2Rogjv2jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=twRIF5YivFeHaJb1AY4lw62XMmUYnYp+z8eoAJO4gzA=;
 b=L8IqAjWuEaws+03b5LC1rELyMAwKvnatMX4OjU1LlY77AjIbTUzwrJsqjDVYSnXPGucekLGkImOCKcisHSki2sKA6gGwQx5Np+GTkjRyC6ckWRG7eADb9f6WG+0D3gvWQQelRyg9sXI5dZzfbqIr8TFUzx/hTcb5mdNA/KowDLg=
Received: from BN9PR03CA0501.namprd03.prod.outlook.com (2603:10b6:408:130::26)
 by MW4PR12MB7192.namprd12.prod.outlook.com (2603:10b6:303:22a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 11:13:51 +0000
Received: from BN3PEPF00022BD7.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::a1) by BN9PR03CA0501.outlook.office365.com
 (2603:10b6:408:130::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:13:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD7.mail.protection.outlook.com (10.167.248.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:49 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:46 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 11/11] soundwire: amd: guard clock-stop register access by acp_rev
Date: Thu, 17 Dec 2026 16:40:22 +0530
Message-ID: <20261217111137.3576904-12-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD7:EE_|MW4PR12MB7192:EE_
X-MS-Office365-Filtering-Correlation-Id: f7f94b4f-2242-4255-9da2-08df5c2ed3fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|56012099006|22082099003|18002099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mHe5iz0uB6SnVkVpl6+9gFMeWh00mqiXo97tv0Mjj8WBGLJusBa9MFCDNTN23S5pA0S61RECj1hR8fm8XxzDBmW6suRnnsY3ufwAp7rxuXN8XxbWfdiD51QUELs1O0KOfC6J+UT6Kzmf6NRzMuWXjE7CzStqmmSEheUv3j8EgyGAKJgu0sYGJ6hHBR1ps0w9Q1Di4W5LbedMB8EgmIu+gWXJxvePUNBVDeS3kXAi3sRHtGxI7eWv4QvlWh1Q9XCtuDWjhGIWXn7C8DtsWTucty9j1mqKca462YSS0PodRC49vijBDWN2e/bYwqVAgjzjNnX86JlPMM14Ep3mTUckULI/dEXYkm7EjtBnbrC7QSj7iexYPT/wR0rPe8PsQRieTfIr6QDCkDx+GsTb4I3JGiOHGsSQ94SXrsU9z+e5hh7p3vxkhdPF8ZqCKXz5yosPmFFzON0TkmhwsSEi9WeT/vKBjc2n8qDENiw324m3jyQKe+5nE0+lXeuc/yF3/mRejyYGKu/iDJQ2csQtw7Wbp9CgSdBRpSO+hK1UBqcSkzobPQwsu5Khi9aDukbc3P6lL8Ev0mU+zAXvP8jKasB/bVtZH10wrfdu+rnws4nlp+KvOkLhxAPELdbRZO6izI6hSPGY9oJZW/j0o0/m6xUxH6df+Czv39YIfCqkiRYaaxocdyB7jGcUkR3Jrhum2TvDtii60EeN40b5ZcCuPhyiUA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RD8/S/CumgPO3ei7ejsuOygOcAoBft6zHFOBUMiiU2Os2jXwQgvn7AJoFxATk7ZjYgHHg5Xqh6Qzo4LfThE/+cq2Gu5xSz0ai2MHxup6V36QUNZBZdRtNWHMf5MdJ/2RENjqjvWXY3Tx31oV9aelOXt9l2Ncou2/BFQqVXFfZEH5f56QlYYk7encxTi84ygofJOqH1vKm4Di1kXkqnPmuAhK79coh2CGEgIA2nXRQIt4MburLhgX4wpPqt5QdJRqAd1vm8L5j/YW3+14ABNs38THXnOF/Wlg+FDaJCnwfiBZhjXAWaO1fAxMtkJw2/QuVLARcaoOxyBvHNzF+ts+oUy2bcGFWNDqhHKb1VQ7UyEzHgN7KJqgpJNHNIPCNZH6ujYnitlzEFtJd6J4PR999uE0yGzUhwS10S7jM1jOjvsXizMklHyIFSYo2zEOLzqC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:50.4182
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7f94b4f-2242-4255-9da2-08df5c2ed3fb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD7.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7192

Wrap the readl_poll_timeout call in amd_sdw_clock_stop() in an explicit
switch/case block on acp_rev covering ACP63, ACP70, ACP71, and ACP72,
selecting the register offset via clk_resume_ctrl.
An unrecognised revision returns -EINVAL before clk_stopped is set.

The wake-enable writel follows unconditionally under wake_en_mask since
the revision check above already guarantees a known acp_rev at that point,
avoiding a second switch that would leave clk_stopped = true on an
unexpected default branch.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager_common.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
index 987283d06cb9..7712469d6ce7 100644
--- a/drivers/soundwire/amd_manager_common.c
+++ b/drivers/soundwire/amd_manager_common.c
@@ -520,7 +520,7 @@ int amd_sdw_manager_start(struct amd_sdw_manager *amd_manager)
  */
 int amd_sdw_clock_stop(struct amd_sdw_manager *amd_manager)
 {
-	u32 val;
+	u32 clk_resume_ctrl, val;
 	int ret;
 
 	ret = sdw_bus_prep_clk_stop(&amd_manager->bus);
@@ -534,8 +534,21 @@ int amd_sdw_clock_stop(struct amd_sdw_manager *amd_manager)
 		return 0;
 	}
 
-	ret = readl_poll_timeout(amd_manager->mmio + ACP_SW_CLK_RESUME_CTRL, val,
-				 (val & AMD_SDW_CLK_STOP_DONE), ACP_DELAY_US, AMD_SDW_TIMEOUT);
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		clk_resume_ctrl = ACP_SW_CLK_RESUME_CTRL;
+		break;
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return -EINVAL;
+	}
+
+	ret = readl_poll_timeout(amd_manager->mmio + clk_resume_ctrl, val,
+				 (val & AMD_SDW_CLK_STOP_DONE),
+				 ACP_DELAY_US, AMD_SDW_TIMEOUT);
 	if (ret) {
 		dev_err(amd_manager->dev, "SDW%x clock stop failed\n", amd_manager->instance);
 		return 0;
-- 
2.53.0

