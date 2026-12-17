Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505382;
	b=cpp91Lnyi0WoNoKV3buDDEPgZ9uYCNzrmlq6w7iPtT5mEQ03ion/v8iLerF+k9ziPDzj
	 F1r6EjzsNbPY081dS+2l7CJPqVHV3OASwvm1MQoQN00ZtUgOkih6lSZ09c6DaE9f2lHLl
	 vLVaua5uiq69rh1qJR4X9N+7JoBZ8lgmFqB0C4J5RML2UznLVziDq9tR/xs5G0Ycc1qlf
	 QPE9MeLMD9m+sRcZ03iggHaoC6v8Nuz1AfvxU4ftk5bsZ/0Rx+2hTL4eCsmzlW6lUpYn3
	 KzD+/9Y5/IYpxYHAIT7TKxrFJGkJnCTsNkY8ccbkRlYePTVlhx5dOsSn/x1bLmXQ6ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505382;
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
	bh=g+QcINh5IxeolKNms94LJuy7nFIwIPsnhMQRBZxLzuo=;
	b=munnrq53/r5eaSwN318lLYRzClu6UQwHFLs2T0InTG4GcWolg30vL6boOtUCNr4azvZ4
	 +hUP8BH15WNKELkcxX1cBJzOXjxNuaM1HpLfDwoAm4d+ahTFESsdsmuA02AoNMw/F0ITh
	 qBV20gwROysa6IeLtil9KGz+2iD1tKCbEN8iQAQxrsFg5E8WCqGCQyxlsTRVnfdiDdN7w
	 Dh+M2fOGx8HiZtvAFMyWTt5p0lBzTxeER3cbKLia4EdY4lQ7Svgd7NyonuZ4qVAvUDRm/
	 7JP1vxaXMSXVOx/QLsWloX4E/uguEllfrmnYioJapxUbnU6XlAecM9Vdyxyv+Egng2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="XyRa+/qi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.0
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013000.outbound.protection.outlook.com [40.93.201.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B199E606A31D;
	Thu, 17 Dec 2026 11:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B199E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XyRa+/qi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jWSxbbsOR/DNdE1Wx0rcb05kd4pBLML+mXOsS0w78SD/Gif76ozCA3QVY56IeD2PyJyf55EraIC4eabyE4m0MFoMgQiD39oyUVGdI5Bak2+wNNjC/eHkZ2dWif9GF0b0lkRRmrwMPbozavDi8xwQEs1UHWjdyvy71I3miX1bND0VAL2olVe4f+XvIKImHzkBNIEK5f6y9SiPbcg1jiy2bdosfeJCec7RjwVKTGcCYS5xVkleeFWh8kE6TreHsWSxdKFSx3WMeGJ7ALDHsojlLJCiA8a6/UFdlddcV4BjHFZhpZ0re78J/5mJpFXul8lcptnW+nq2ZoZPAeBeLzl+Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g+QcINh5IxeolKNms94LJuy7nFIwIPsnhMQRBZxLzuo=;
 b=BN1HBqpz529YoRWdVQL63Ji5L5G7Okt7LYO1qVAIatbdGQAey1DvP2Cjety9sp2sdP9svQMKqlLW9OhygvpZw51s/24RqJklgwQbTbPr5aWHZug+h2lpdEfqtG5Qy0R+JeS2r7CJFl6uRtoEwdepA3wa+dzR4NE2mlYsiu4Ib1Fk6W/ebyL5qr9teRlDCAhwCo3TcWji6RBIYgBnE/B8ZJqgKoYdMlyY+Cu7R7wEp5FRQlZRIEqJTq8J3wc+ocQcZrZDeUA50Q2kBnfCUJySJmu2GeTnywxuQ58KgcJs3+zWFRcAHM1o0lVVRUX5V9aI/Hq/gbAfi7wWTW8jXN7gCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g+QcINh5IxeolKNms94LJuy7nFIwIPsnhMQRBZxLzuo=;
 b=XyRa+/qiXGwxURB1t3ajArVkemVxTPJLSEEd+VTi3xUTFxDh0T1tnGFAKMOzNemNscg1u4AS0/9TWGjuuuiTyB/GZr2AiuZ+lm1Sb5J2BhyQPjn2vvwqckO0vUoxRB8Zf+H9A1sSKnYoK0R3BvvkgpfgJNqKKYA1yojwgvAp6Qk=
Received: from CH2PR18CA0053.namprd18.prod.outlook.com (2603:10b6:610:55::33)
 by IA1PR12MB8585.namprd12.prod.outlook.com (2603:10b6:208:451::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Thu, 17 Dec
 2026 11:02:57 +0000
Received: from CH1PEPF0005BD5D.namprd02.prod.outlook.com
 (2603:10b6:610:55:cafe::76) by CH2PR18CA0053.outlook.office365.com
 (2603:10b6:610:55::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:02:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5D.mail.protection.outlook.com (10.167.244.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:02:57 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:02:55 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:02:51 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 04/23] soundwire: amd: track full pad teardown across suspend/resume
Date: Thu, 17 Dec 2026 16:25:46 +0530
Message-ID: <20261217110108.3531886-5-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5D:EE_|IA1PR12MB8585:EE_
X-MS-Office365-Filtering-Correlation-Id: 59fb70db-5a5b-4596-0da7-08df5c2d4e96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yQ5BR7dNcGUyak48y716cp5AXqcaI2t14C1wSYg/KZYkownBs2Xiyy1AOKQuqq40avjVy01i0DBEp+tgBwWUXhmQytLHJA5vYBaG6GYV5PxJrabgpzzh+1LZ09X4toMOITfwyPQ8n473shWBIqzXonQXW1jagkv0dguY2denpt36YhUCbjVW43cPSDUqX+ewAz9oW06bHjWqIE6nnf4nr1BxPl5U0eTsXDToZnk0aQPZ2/GnxuQFk9wJ8dR+z3I3dcnmtBXYWxC72yUIwAVXC16OyLi4OKe/2eCgGCdWb4bE8ehJi64k0DE7bDYnM8BW2wLI7MxRGyiX/dNp5nzqN1LpkY+kxts2yqAemNjvo3VgP5p2FxCZsad8U05xRh5VrilFfte3dk/eoKpBZzDF1bX8AAgpGATcdvpdLNm7iS06t9mbGtn7YXCsxO+7PnEJwsrf7x+vNrtqWKNH1V8WFaJvglGyFtZbMDZrJiZe3TWogjPoshXYy9IAeEFz8ZZIaqB++Zu000yEz7lp/AEAa8btMAHcaSlnzE58eDkXd6okRlQZWpYT0ZpYE3nRn2oET7GfC3vy0opJ2Bj1jlyTMZsTChuVbz3RF7PBWayU2HnWq1DDPu5hxVuTLdOH8snK3XJYTh38H3FhKO9OoAEHPYc1vqWcwUo/Mnq68Vx1/Zu1qNq59K/lZi5IdqYOAHDqBu4OKinTlicyYZKKQAK7vw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dZsQEROisgyeLoyIldFKWRYXqXlrarkxEdBDn1ojM23TWTyxEhf9COuTAlnVktWmQFczxM7ogzOv9OAJENrfOSJizrIqWDJOkzr5kYaPFvQn8octHHalqf6C1eN9WF0fboov/ntsXlDKEVYjgKfk1t2M5wzS4dPH77SFXNX8zdgXVq4AY4PlgiC/7UDq9XMHkT0hHTbC2lddHMPiOnpLhAH7lzY+5ljyFjC7uWZWQbCKaF246712C81/gYZp0dwIUIq+DYzb6yAZI7lck+xhHdAM5mKTTiWB9nemnk9Rm6lAkHOl5znKdvcp9MEu5qxlqJlhbr+l2utnlxRqNatgO2bSdb9dV9JtdM7R3SUV9GUzoPH+PqSd7wbpgW47dnF08/PzcVIETWpoAnfTuFlaFeqn3t7gz1C7nmR2EvRt25F3Ja54LnkF0Op/TEItOgHs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:02:57.1372
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59fb70db-5a5b-4596-0da7-08df5c2d4e96
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8585

amd_sdw_pad_ctrl() performs a full pad teardown (keeper, pulldown, schmen
and OE) for system suspend, while amd_sdw_oe_ctrl() disables only OE for
POWER_OFF_MODE runtime suspend. amd_resume_runtime() must distinguish
between these two cases to restore pads correctly: a full teardown requires
amd_sdw_pad_ctrl(true) on resume; a POWER_OFF_MODE runtime suspend in
which only OE was disabled requires only amd_sdw_oe_ctrl(true).

Introduce pad_fully_torn_down flag to track when a full pad teardown was
performed. Set the flag after amd_sdw_pad_ctrl(false) in amd_suspend()
using amd_sdw_pad_ctrl_supported() to gate the assignment to revisions
that support pad control. Clear it after the full restore in
amd_resume_runtime(). On resume, restore all pads if the flag is set,
otherwise restore OE only; both paths delegate revision gating to the
respective helpers.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c   | 12 ++++++++++--
 include/linux/soundwire/sdw_amd.h |  7 +++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index a16573ac2e59..2e07eb446a44 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1419,7 +1419,10 @@ static int __maybe_unused amd_suspend(struct device *dev)
 		if (ret)
 			return ret;
 		/* System suspend: tear down all pads */
-		amd_sdw_pad_ctrl(amd_manager, false);
+		if (amd_sdw_pad_ctrl_supported(amd_manager)) {
+			amd_sdw_pad_ctrl(amd_manager, false);
+			amd_manager->pad_fully_torn_down = true;
+		}
 	}
 	if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
 		ret = amd_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
@@ -1511,7 +1514,12 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
 				return ret;
 		}
 	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
-		amd_sdw_pad_ctrl(amd_manager, true);
+		if (amd_manager->pad_fully_torn_down) {
+			amd_sdw_pad_ctrl(amd_manager, true);
+			amd_manager->pad_fully_torn_down = false;
+		} else {
+			amd_sdw_oe_ctrl(amd_manager, true);
+		}
 		writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
 		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
 			ret = amd_sdw_host_wake_enable(amd_manager, false);
diff --git a/include/linux/soundwire/sdw_amd.h b/include/linux/soundwire/sdw_amd.h
index 470360a2723c..c8bd8e1a4771 100644
--- a/include/linux/soundwire/sdw_amd.h
+++ b/include/linux/soundwire/sdw_amd.h
@@ -75,6 +75,12 @@ struct sdw_amd_dai_runtime {
  * @wake_en_mask: wake enable mask per SoundWire manager
  * @acp_rev: acp pci device revision id
  * @clk_stopped: flag set to true when clock is stopped
+ * @pad_fully_torn_down: true when system suspend performed a full pad
+ *   teardown (keeper, schmen and OE cleared, pulldown asserted). Cleared after
+ *   all pads are restored in amd_resume_runtime(). False on initial probe
+ *   (zero-initialized) and after a POWER_OFF_MODE runtime suspend in which
+ *   only OE was disabled; in the latter case amd_resume_runtime() restores
+ *   OE only, leaving keeper and schmen untouched.
  * @power_mode_mask: flag interprets amd SoundWire manager power mode
  * @dai_runtime_array: dai runtime array
  */
@@ -106,6 +112,7 @@ struct amd_sdw_manager {
 	u32 power_mode_mask;
 	u32 acp_rev;
 	bool clk_stopped;
+	bool pad_fully_torn_down;
 
 	struct sdw_amd_dai_runtime **dai_runtime_array;
 };
-- 
2.53.0

