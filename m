Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506021;
	b=QRMh/0VQHMueOWF/kSDBIaJQSe3wY4cxMGgeQesShZYmH4sDQj61OX4K2nYrje59LqVQ
	 ziJw3kFUMBOqnRg3NZF2ElrF+1ErO7z1lW0R8U5POHV0QHre1N+485S2/d9GOG7G4Ngao
	 mog8VOz+OnOACJ0V1Gj8yk90LuYsCzQW7xztpNxlq6DwYxJ2MKmCPJAymfC8kQ7ZjluFX
	 FBwLaNK8iBziVdVLk7OLudvRmDfa/QoSSI1u7XP8WgYGJPgWcNxJNuw8kuBoaYcQz6Kfz
	 pZA1/Gj2A9oN/TxFDYJMERvbQ9UoeUDBFnoJKaepaDwSuEIdKpga8XorUzNPJuAr6zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506021;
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
	bh=QtoK4XMukqh30DI3w0GK/V+5luvGyMBptZ+WWKfSEGM=;
	b=DnYE8fMnofrjB8gMMMvMluEktnv0N6ONS5WMk3soqhpe04awd2vUY5VtN87ubitH41uI
	 d4E69M841/9pNF8mBI4Joqn7/GjsHXu4fMmjCOLIo00ZkbLuZTQjP9NBfiFgVEtxhrsdz
	 oRobZ+rnSglQaG05civXy7b2roivNnOjoQBVmWY2qT0sf0jZZ1jtCV5vXkjH7DtH/I8sa
	 Wq3X/rGmv6dbeYOBP36aAj/k9/iVM1xoBvwf4gBY8EIvQ98Mvga+JymMM5U51D1Lra4RT
	 SMklpJowkY/qR5eO+Y6F5rYiGY83JmuZtJVpCQ7mRk+EOCN3YVG4EmmTO5yvsAVM+jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gBMjLBSv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012056.outbound.protection.outlook.com [52.101.43.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81492606A680;
	Thu, 17 Dec 2026 11:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81492606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gBMjLBSv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w1XkuVi0g1S6J+5o7+n2Kvjks4PqQMHJLOxgosyngP/4Vt7uhMCb7+8gvfko+Xhc5emHTAFXxPwN5ue3B31y1mV/H0ulLlg898lVeXLS1K1iiwurDkxN1KX+l6cXZ8DqGhm/usaPfjDVqUgFVmxFfECmcyE35X++LebTEUpRNW9k2TV/YUj8o8TS5/agV3B4d2LGKmflQH79R/cIO3ioTn/69KRqzEivxn2YJmXvCND1jWw2T3hGdjv2pakqt+/o2Kb7AdkUqVkCrxBsXDwNLQPZWJtBhImvGVuG2Z5FaQXluTm7bRByntkRuPtxy6U3V/TZDb9MFe1ykRzHN4VjRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QtoK4XMukqh30DI3w0GK/V+5luvGyMBptZ+WWKfSEGM=;
 b=oTzjt2W9JDQ3TbgQAUpOJ5G4ImnbtI/0e3b8AOaID2jwcLLhW7VXlXt114U+aiPec/V0/HWb3JNRHR/lLudbsVerNgJG+/5k6AHGFKFCmKYd5ffZ0xaA6maPZ28PkG61XX7TpV2ANPbqiZB9PjQWVaZlhQHwiTyxITZvfs3O0kqi+PhnGN3ZTqEckureYMtX64T06DLxZ1VcF9jj2cYyDqCEIOhQhmcvnsGwEjjuHQ7HQwkP5jpdPxKV1fdzgwN+1Vzh5Jl8GF7tyuk/Pgnvgp6NoZu49HblfX4cKGQ0VtuOP6ugiuFlePwPJNgRIeCZf74CiobJoh8zm8kc2wasTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QtoK4XMukqh30DI3w0GK/V+5luvGyMBptZ+WWKfSEGM=;
 b=gBMjLBSvVpu6UcW7PcFgO5DfWhuMEvaEwjraZApv5xof4iBRZam1pDcRz4cc01ATD+aMnbKAbD+DerAuXK16E5jsS+83DhmCW1uGtAO6r8t/NVDzCMd7MH5XYS4g/lp5E1hAflH+aBLFy2SNqvB2Q7Z6IxeUsfURPYGI1afQA2A=
Received: from BL8PEPF00000055.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::610) by MW4PR12MB8610.namprd12.prod.outlook.com
 (2603:10b6:303:1ef::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 11:13:35 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::1ab) by BL8PEPF00000055.outlook.office365.com
 (2603:10b6:20f:fc04::610) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:13:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:35 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:34 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:31 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 07/11] soundwire: amd: dispatch irq/work handlers to per-revision functions
Date: Thu, 17 Dec 2026 16:40:18 +0530
Message-ID: <20261217111137.3576904-8-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|MW4PR12MB8610:EE_
X-MS-Office365-Filtering-Correlation-Id: 7eb49574-acde-48d5-47df-08df5c2ecace
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|376014|23010399003|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	v9DbvgEp+EkGD6Dqe6YfaLza1ZJtb5HD8YNAhCRHr4J1NvcQHlTcA7y0mNGom0wntvs0LaCEMAD1VrmJIZ84N9no7y+NhE3RJfX19BdML+NzoCZJ7KXbLexhSksn5KRxfZkRarpxGR0n0AXJ5eMIvQeSh+gWBLI0IBuaHPgoVz7xefLpGYrHCbqjUvQkucXLn2gSJ7OAfB/qNmgNEpumLEvh8hR6O3SvZZJg5cFtwv0lbo1zbcNlwK/9RtYM+IfXYUri3rPc3UvQvtvZ7EAJjrtNFXnXCcCAXvkBXiXmbubeQJYP4s/t1Iwa1ZYMQmWtObqy2QL5BhTXVKj9W89bo0bM7WRCr1D5wxvZEuZz+bfm+C3Y9vlVjKuG2NA24yHvi+NVgj5qmHETgur2Gx2m263dqyL+xrMgEwFGgadAgUg55LvxtXfbiA+vxqr2+BnOFpr/ta7ERt41sVu5pdrpHccp9XTsqzEGxzkJTXRRRympj+96MctHToMLksCR8T5I55jJJusduYt4IsUEzzGk7dI+naoh3v7MtRUxfFOmdp2QNE/EPIaIoxWpEzDkEnK0AKnAZpJLBwMpCijy4Db5ALEJjJWuy2JE+xrzdTnPHTxgvE7+VKPcJMol0Dd/BjuIw4TCp8ks/6Lv0lPYArfWpkdNTlNmWOtJhZXkilAydiA1A19o60xViz78MCptIwejPnt2aUE6x1nYsqrvCD1/PA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(23010399003)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WH8UMPOS0Uh4J45zOpu7Qus+KRuT7ZC9Y7rxJ+gbo2NCngQ8OKEQIBL4m6j2keB+6MEHjBMtqCWVLoe12dn0XQmEhrSqMIfMFRjiSR818DeMQkoTz8Ox0zNLvqN1X3nsHHB+mkDdvRJ3swOnXRCCoBMv8cC7F0Rx+QyR9SfbMWEyUaij+ooK7tL8tnKeE39s1VhQemXo/JuPqNRgElB6RVHy7PK2PG7aCU+npCs08j7P9elKt2wK4DKzPWDqhJvEFdHCumDEwKD+xs4gWPX4rRnkIY7PfEzDJAPCv4mb8LQydUB0YchgWTE4FK0UxC9y5Q2/6dI9u2bh99hjGh8CebUb+RP5ws7TNsZPpqBD2uPf4Nb1uktxtyqcKgErpO3yyelfpK2bs+IuT0eU0LxFSTj0gFyXhkxz0yJ4OHVRubcM0reb4fO2sWRv3sdo11bd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:35.0199
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eb49574-acde-48d5-47df-08df5c2ecace
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB8610

Split the top-level interrupt and status-update work handlers into a
revision-specific implementation and a generic work_struct entry point.

amd_acp63_sdw_irq_thread() and amd_acp63_sdw_update_slave_status_work()
now hold the ACP6.3-family handler logic and take struct amd_sdw_manager *.

amd_sdw_irq_thread() and amd_sdw_update_slave_status_work() remain the
work_struct handlers registered with INIT_WORK(); each recovers the
manager via container_of() and switches on acp_rev, invoking the
corresponding amd_acp63_*() implementation for ACP6.3, ACP7.0, ACP7.1
and ACP7.2 and emitting dev_err() + return on an unexpected revision.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 44 ++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index caea2ffa7d09..a5efea63e4aa 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1073,10 +1073,8 @@ static int amd_sdw_register_dais(struct amd_sdw_manager *amd_manager)
 					       dais, num_dais);
 }
 
-static void amd_sdw_update_slave_status_work(struct work_struct *work)
+static void amd_acp63_sdw_update_slave_status_work(struct amd_sdw_manager *amd_manager)
 {
-	struct amd_sdw_manager *amd_manager =
-		container_of(work, struct amd_sdw_manager, amd_sdw_work);
 	int retry_count = 0;
 
 	if (amd_manager->status[0] == SDW_SLAVE_ATTACHED) {
@@ -1109,6 +1107,24 @@ static void amd_sdw_update_slave_status_work(struct work_struct *work)
 	}
 }
 
+static void amd_sdw_update_slave_status_work(struct work_struct *work)
+{
+	struct amd_sdw_manager *amd_manager =
+		container_of(work, struct amd_sdw_manager, amd_sdw_work);
+
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		amd_acp63_sdw_update_slave_status_work(amd_manager);
+		break;
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return;
+	}
+}
+
 static void amd_sdw_update_slave_status(u32 status_change_0to7, u32 status_change_8to11,
 					struct amd_sdw_manager *amd_manager)
 {
@@ -1140,10 +1156,8 @@ static void amd_acp63_sdw_process_wake_event(struct amd_sdw_manager *amd_manager
 	writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
 }
 
-static void amd_sdw_irq_thread(struct work_struct *work)
+static void amd_acp63_sdw_irq_thread(struct amd_sdw_manager *amd_manager)
 {
-	struct amd_sdw_manager *amd_manager =
-			container_of(work, struct amd_sdw_manager, amd_sdw_irq_thread);
 	u32 status_change_8to11;
 	u32 status_change_0to7;
 
@@ -1184,6 +1198,24 @@ static void amd_sdw_irq_thread(struct work_struct *work)
 	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
 }
 
+static void amd_sdw_irq_thread(struct work_struct *work)
+{
+	struct amd_sdw_manager *amd_manager =
+			container_of(work, struct amd_sdw_manager, amd_sdw_irq_thread);
+
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		amd_acp63_sdw_irq_thread(amd_manager);
+		break;
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return;
+	}
+}
+
 int amd_sdw_manager_start(struct amd_sdw_manager *amd_manager)
 {
 	struct sdw_master_prop *prop;
-- 
2.53.0

