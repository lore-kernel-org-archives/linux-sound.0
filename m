Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506281;
	b=loTeABiHpReBFIl5uGHAian48vXhN+oOOW8+HOp2yUlrYBMbJ/JMSt8hQHPiMh50vNuT
	 qbHoEOmZ0XEWqQPn2xCROs3zitJg4dDe95cInrMO0LW3nNOLyMZsKhjIKpiiLMrGAVNL2
	 R87vMw5VE5hoeXWMWuc6jaPwb7RFBpFot+x5+evmhdKR0ZDOSEC7FJBZ4lqhINprSTwXY
	 6jFHGRKsxrrPblzrWFpvsUp/WxQ17nYEjATryxrB0dy4xTJvvrcvuXr79n182R1Pdm+I3
	 W5HGbEeQeDpAWV2eNgbjKVnQJ4Co1o1Z9pg0PDfdF4nBv0xDN12hf3dw3egXJPbseyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506281;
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
	bh=9zi7PcLX8b+bWl0Pg9a1seTC1u9S9T4F1vb180wHFHw=;
	b=3dsQw56V4/pBHj58SKvpk8w1Qg+wQaR2TWAbI0JHA2kWICv2dLZ3V8VfwLBjPD21simj
	 bCdx1bypfDnRV95TueKolgxBIeWivdGqViPVqa/IR02I7rsnFt9ybtChj711tByTF9ZU2
	 sGW1DOPe8p0l3vhKm/TicJNObgpt8JN8+ZAfJGlmlx4mA0Rmm6sQq/UQI9CUBGs0xfQQ2
	 qGTo0wltxLymyWAg5iJemj2kGKxqaCBSUMJjtQEHjZTGGl38qobZnBd6YbmmFSVkyKUG/
	 Hh+EfF02SGbGA/onkjz2AHoZtBIHZ6GsKFCh1Csa+hWOIqZsa0RGFEBcHdc0C6IVkWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BbUi5Zy7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.6
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012006.outbound.protection.outlook.com [40.107.200.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC6E606A31D;
	Thu, 17 Dec 2026 11:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BbUi5Zy7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fIcFotlRKq5Tr7H1/i80+hNIZcJyRtiEKh55YJYRmp2TnnwByfYycwvqDyIhR5Z94XefL3HkwCLfgGGVaOCYL6ANSVbVYE8Ur2aULyiRfMHSgSomQZYGnOsj047qaNkOJegWI86hgsXK7J9M77xgS0jc7pFZdxvjCWUMTb79EolnwzhUUqoF5HKSwn8lGUVTl+eClVZEplAOK+gn6lfO7hcWS51mLLBbU/xNr7eqEWNqi0z2KWIflDzm10OoI63AarwQG/hLb1d82j1dAp/tTPR1NUIa1/pAFyZrbe8hoCAsRLAEppwptR34SdH5bT0Vm9dv0OleqUArY7u4mfXrwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zi7PcLX8b+bWl0Pg9a1seTC1u9S9T4F1vb180wHFHw=;
 b=H+etfSuBUHMZe/OurbsBZqf98Dmp7g4730psgGun9+l+WY9OKxb8WkcJkBJQsaq82z5ud3WibUCj41A/LYwBgfQS31I1nduOJg8TBzDyrNHpjtJJ7fccZvWQ/xBUWU+26HL+pKofXya3w8o3mLd57WCxRvBmATwuea2omtxNbgFd9WPgv9cKGVSpyG4K4wbVddTwPDHMFgaKLoH+lfZjH3DSYWVWZl91zBSfPh6AeCSycXzJ6SlW5Kubp0qBse6AAPXsolJtKfrK3Sxkz5SaQMujT/ngnC9jqS8KfUwYBTA+wwSXAQD8aLM7m54rsxUf0JoYx2/WwIC181URp4fNFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zi7PcLX8b+bWl0Pg9a1seTC1u9S9T4F1vb180wHFHw=;
 b=BbUi5Zy7gG3YX9wIa5VxQ/zbMLty6HS3KOIt6ldCGL07H4K7Ty9Nv1CvaM266+2S9GPmF9Wsv+q7LjKIypZhEIgSFKxjO7y+LYxNSeLmEx6dRmSQ0dy+Xzecg2mKF0X/znF2lREE9r7ooO373e0V34zPnb0RVO8loTkNuP51MlU=
Received: from DM2PR05CA0011.namprd05.prod.outlook.com (2603:10b6:5:386::25)
 by SA0PR12MB4447.namprd12.prod.outlook.com (2603:10b6:806:9b::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 11:17:56 +0000
Received: from CY8PEPF00000053.namprd05.prod.outlook.com
 (2603:10b6:5:386:cafe::e) by DM2PR05CA0011.outlook.office365.com
 (2603:10b6:5:386::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 11:17:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF00000053.mail.protection.outlook.com (10.167.247.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:17:56 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:17:55 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:17:52 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 06/11] soundwire: amd: add ACP7B/7E/7F clock-stop support
Date: Thu, 17 Dec 2026 16:44:58 +0530
Message-ID: <20261217111601.3595292-7-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000053:EE_|SA0PR12MB4447:EE_
X-MS-Office365-Filtering-Correlation-Id: 71c8e3b6-422a-43d3-92a7-08df5c2f6690
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	v9cdnGebYvKWRBwh4UmmyQp2RUiD1ZAdG+vC3WlZxC+zLN3IJ8cVwE+7IkhzPP7l/kkKGkgjecVyCJCYl440DlPUvTqmGNViJI9/67CBRDFj6v+AzpbJ1M1nPwjEuKeFB81L6Ic0ymQO347gA9jAfA1rLynU5D9Lz7aJrhwsfEYimAg1Ji1h6y+vrt3WctV1doKtUc53b+SODglcczUqzvOV2t6bo/ictfS2rGZBVZ2Ib5Mfu3m7m7kjU0YWzYfi1YqYuDS8/fx4Z21VJ7IqKXW4xRpR+jb91sxaZjUgTaNUhCsuBvuvXXRJTD6ZxN3fFYpjBCqg+1D/goMDIspwzxmz5UvjVfpNzX43nAk35R3uccuGylZOtL9ggP7h7WBaR9u/HLkcSq8rIQtw7rL8ivfRJPe8EU5SJ+pkPq/JFwI3le8Zlnto/DClvwOOg9omLPQaQ/rSYM4wE+904m83tJR9lFFTGc+g5qVtDoOQNwQYQdLG4eyzI3HxFMCulm3QD7xaJlTSuhY4lfvatQqKZ68QdO8iqTzNKkDUzj5Iy+cyOI6XO1yCSmhS2kB2+a+jFy6QJQrQuc+Bz/QBbZAN8qlU9+w6enU+Cwp3sKCEDixmEjfIIyK0jgKgyMYVzkIybXS/zwZzjq3ufZyw/PQqYm2Eqo5letAyBk4jOdoxv2w91EP7OwAY4o5SOezPEeNHGoQemnWIf0gZoPpooNHdDA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ucs31yqm8UB0zgiU4O1D/rIj/9FDA3Pt8pHineoZnT5cEGAdsuYDymuWLuih33wuoDWQwYnr4Llt3F55q0MquWEYIA/XS/7ySjhlUEHVaNuXNwtFX1C8aCY9/wCTwpka2SmWh3W5Vcg3grMAVKStNfsEfPXN7LHC0krUf2g9L1IKFwqu5IPgnizewm9MY+4WtumSxnCfzNXHrXjW91H5PPWlhk549PK7ihtaJUgqlWkqLwxKQzqNbmpFS4nyRfJCknuz8Y7tf+jMeV2c08+OG0iyeBfBMHcG4Bmt9GEUk5M92a/vjRWvGuzQe0XxtnilH+NrLj35DB2gIatMESSxW1u6r5uhqiWa+eEX342tY+zZM9z4t80+DcP7AI1ZqReo0syivvFQGequ+fLtwVD5UcJG6qdyJ7NvV9jrO74jWHpKr4JahbhpJPVh9zMGXqxb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:17:56.2987
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71c8e3b6-422a-43d3-92a7-08df5c2f6690
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000053.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4447

Extend amd_sdw_clock_stop() to handle ACP7B/7E/7F revisions.

Set clk_resume_ctrl to ACP7X_SW_CLK_RESUME_CTRL for the ACP7x
clock-stop sequence. For wake enable, ACP7B/7E/7F use a single
shared ACP7X_SW_WAKE_EN register with one bit per manager instance,
unlike older revisions which have dedicated per-instance registers.
Perform a read-modify-write under acp_sdw_lock to safely set the
instance bit without racing against other manager instances.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager_common.c | 32 +++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
index 65eb17669d54..3589c4c33d4a 100644
--- a/drivers/soundwire/amd_manager_common.c
+++ b/drivers/soundwire/amd_manager_common.c
@@ -552,7 +552,7 @@ int amd_sdw_manager_start(struct amd_sdw_manager *amd_manager)
  */
 int amd_sdw_clock_stop(struct amd_sdw_manager *amd_manager)
 {
-	u32 clk_resume_ctrl, val;
+	u32 clk_resume_ctrl, val, wake_en;
 	int ret;
 
 	ret = sdw_bus_prep_clk_stop(&amd_manager->bus);
@@ -573,6 +573,11 @@ int amd_sdw_clock_stop(struct amd_sdw_manager *amd_manager)
 	case ACP72_PCI_REV_ID:
 		clk_resume_ctrl = ACP_SW_CLK_RESUME_CTRL;
 		break;
+	case ACP7B_PCI_REV_ID:
+	case ACP7E_PCI_REV_ID:
+	case ACP7F_PCI_REV_ID:
+		clk_resume_ctrl = ACP7X_SW_CLK_RESUME_CTRL;
+		break;
 	default:
 		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
 		return -EINVAL;
@@ -587,8 +592,29 @@ int amd_sdw_clock_stop(struct amd_sdw_manager *amd_manager)
 	}
 
 	amd_manager->clk_stopped = true;
-	if (amd_manager->wake_en_mask)
-		writel(0x01, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
+	if (amd_manager->wake_en_mask) {
+		switch (amd_manager->acp_rev) {
+		case ACP63_PCI_REV_ID:
+		case ACP70_PCI_REV_ID:
+		case ACP71_PCI_REV_ID:
+		case ACP72_PCI_REV_ID:
+			writel(0x01, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
+			break;
+		case ACP7B_PCI_REV_ID:
+		case ACP7E_PCI_REV_ID:
+		case ACP7F_PCI_REV_ID:
+			mutex_lock(amd_manager->acp_sdw_lock);
+			wake_en = readl(amd_manager->acp_mmio + ACP7X_SW_WAKE_EN);
+			wake_en |= BIT(amd_manager->instance);
+			writel(wake_en, amd_manager->acp_mmio + ACP7X_SW_WAKE_EN);
+			mutex_unlock(amd_manager->acp_sdw_lock);
+			break;
+		default:
+			dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n",
+				amd_manager->acp_rev);
+			return -EINVAL;
+		}
+	}
 
 	dev_dbg(amd_manager->dev, "SDW%x clock stop successful\n", amd_manager->instance);
 	return 0;
-- 
2.53.0

