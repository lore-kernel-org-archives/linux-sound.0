Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298598;
	b=o5XF1YDpb5cjTB10bjvX5wRI9/sVFMpoEBgcE+lxIXyIJ9mjBw6XuFPDi88Cgu9H/MbA
	 3q1ULPcWiL4PXgT9j/0jVGHbHB5pzLs2tyKQkUp52WuxbgJYV6oioyTJ7gUR9/CKduTwr
	 BtPU5iVG6KyoOa9wfQvFFoz2jLTftpNlTkypWi4jZoLdXW36Q/ozjFaruDnKiRvpAzuwI
	 HDBl/yjhS3D3ka6L/TzkCRNFyrf999I0DkbzwE+jduvJ6CJIqTgA/TE4OP3//PGnZY1Nu
	 6w3IopmzCHXtKSjGRqLg73ktFCIwrMM/Gbm7nM6f33iwOifXt3SFTrDwFm76dAzlgFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298598;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=a07INVTl4W8zBkueId/nKfdkgqLo/AntbDuQ81lrDeA=;
	b=Gn3KQZ4khxCaWHGv4qSLAykRIaVE5IsONpzig6cS88rx9mfKo+oWvGJ6nWcFrHoKYakc
	 6afHdZ/kLDGa/9OwTCp1KxdF4z/fcByrODeHAK9DqIZ4920MN/DYPJFbuLnw+75CScC1+
	 inw5xwa4eqxfA2r0cuTHccWZ5OhLhLqywN6ZVqnGPifA0pY3QasTY5SJrJTV47oRmKREs
	 yRbKOwTa9wKqcS6igeoErza9ayrQgOFGGZZS6Mvie4FX8VSfv2rLxfUL+CYAqACtSFVCf
	 RuS8SHw40QAIRitF9f2+Vh1Emg6e8/UcI0PbedrTWx7iridSOt2yS4sGPnCnaxjOO/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XntORyaI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.67
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011067.outbound.protection.outlook.com [40.93.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307BD606A32D;
	Thu,  3 Dec 2026 11:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XntORyaI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pi7Sz3jL1pUAHV0sARQky54HLQCIa8x6L4HG5bt8uYyAdLCai/kXObdWhLNdomGpldqjqrmjlVzQmIhFFPVHMZehr9Tt+4VWZeNOv1rLogXtdabOifwXh+32Ye00KA/0mBv8efc86nBb3Td57cF7On/lw61pMFjtwQ0g6TN3qdLdciQiNpx3fqFNdtLfkauW0Sx8hVj57eqUZUlzNdR34pQbiVcF0nqRcDpAlowXT1dIr9Nu5njHgm9PBw5CCrWuhdhvFXl99AipuVP7ySjk/Nd2F8PiiAtL/NKiTeqq7hHGJomU843D4km4APZbG24FcyWdqUuUF/DPiaTqkxbwhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a07INVTl4W8zBkueId/nKfdkgqLo/AntbDuQ81lrDeA=;
 b=v0SUdDqnAgJ54gCpnW3b2q/9u4pIxeHjb9akBhXTod9a6HKCHHXmvQpVe+2L+xXjjxMdh2UM1o76lJzQjyvleXASoIiERELWB+2qMJ5XxF4HamYO2VNQ+uUgI3b86Kbb52UCkXX9IFqb5eluxXlIuvpJ9HNiOsh5Xishr21V9xlO3M/feKW2Nh6Z3LCC5x+b6lxwZPEbS7Wo4CFEXIOBOPz0/leMdN6rktzIhcFwN2msBmTcELAty0gD2n3cTsGtI43oCQr3d0Xwfj349Jps7OznhDlByFgJqvUNVnEU2oAyE0R1EflZzzQSG7YcCeKiuhgPSK7yQJTHctO54vcObQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a07INVTl4W8zBkueId/nKfdkgqLo/AntbDuQ81lrDeA=;
 b=XntORyaIpQjlDF7kpIMB9SbQcXCz9O4vV6B4VrffVULJGIKLiE8j51pP03dNRhMCnrV7h7UvCjYgvOMdK6e6XlLaBcSR/HkTEPyxC8WT9Lwi03VtdcasUrbzCUZknP60/41gKncFb3/Cs91SfqWFwvUMQkiVrjDOI4p2YC71QRk=
Received: from PH7PR10CA0021.namprd10.prod.outlook.com (2603:10b6:510:23d::20)
 by SA3PR12MB7830.namprd12.prod.outlook.com (2603:10b6:806:315::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 11:49:53 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:510:23d:cafe::a1) by PH7PR10CA0021.outlook.office365.com
 (2603:10b6:510:23d::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:49:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60F.mail.protection.outlook.com (10.167.243.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Thu, 3 Dec 2026 11:49:52 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:49:52 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:49:51 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 3 Dec 2026 05:49:48 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <broonie@kernel.org>, <yung-chuan.liao@linux.intel.com>,
	<pierre-louis.bossart@linux.dev>, <Basavaraj.Hiregoudar@amd.com>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<Richard.Gong@amd.com>, <linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Subject: [PATCH v2] soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()
Date: Thu, 3 Dec 2026 17:18:20 +0530
Message-ID: <20261203114833.3096517-1-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|SA3PR12MB7830:EE_
X-MS-Office365-Filtering-Correlation-Id: 0eb926b7-4538-4370-8ed4-08df51338b23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|5023799004|261009221227099003|261009223027099003|18002099003|10067099003|56012099006|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	bTtep7gKCcxCcbOaJtuIEXZ1eWOoQ2BV5r74/LOauQeXKKAl67DnfE/keYk1JqKQC+sjeR3hxCw6d9anEIj7elHmKr7LbZrko4RtxZqqmX61Vrh9GH0RvOJmx4fhnv4gqc2helbwU5yWdB0cZICXLaJVOKL+fxEOCmUzZ3vnvdYLuXPM8OG8zlVRuRdnxcY8MLHCAosBv6kZx14LeT5ig5zCXcqn69VwRPP3QNxzRl9N/kuxnqeI4TjjW9CNO19gWMbtrc+wHO7ilXbcxYpQpyqwIr5WeFC9zSrh38gPFVWQnlEeNBwj0OF66khtq4bGjX6fHUvGTmYrhjhgzNpVF1Sisdi24qFSFa5l7gKiGwJf8PLRIRvFUteb2eoFl+6Yd5Fb8ief5tPgO2/gSCxPJ9INDxsfuEsls+Renj8WZcy8tSjBnVhuloK/FN68LFc7HdiK6pQ3VEmSF00lu9ptpmrcwxQ4JQwCPq7vQn3FP+DND7XgGyF8cLRjOq17thhzfIypU5dFrsFM7yc1mz298N3Wa8Cc99thN5ZqhsbNK/PPTw9wy6FS3Af0DyB5HzyA3kJxFAbpSq/kfPETtiramWYYtJo1bCP8ADy5+VJc49rDaQpCRatWtYgzWCJNB20y44VKi+OxM+FzDAc1ex6s0slSTAMooa3+lm0/Muy8UpLwiUKSZ7Cs65cnaBICc1z2COUzmZHWnRswedQomBbH2w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(5023799004)(261009221227099003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fNfAHQbNqRIWdAX9juPWxjOLM/7XeTfhFwfZJhJbsu8N4urIsXcoF8tH/RqIsKtMmMg5qMcrcpO70ciuEqJRj+pSs+fHjNqZbr2scuYgqBdzmlX+r1wYt0S+QVAod1mnjOFABO8RL0BPqumwjPHinrMxOvzR6bBpncs4RhIeDZUst9iEIpZQO96NLWh2WNAYQ+q/tf0e31Edg3nh6vhlKDKXWZYwBm+OqgdnMsLwkHcbC03PsuSJ/fBcLC/I+4Mc9CvP8yihcln+Z5l4TGGP2KEI1QmhA5NRoQZHFIgqM/63iAHt7tb6mJ+kPXgmEZcFn1b2hFO+j59OBXps+cWIXIIm11Kx6BqPTCtboxDp11vSmSvaxmu26tSg0C31XQXNazSuR7blUMs7wMVrMZNr6hg1CxU8oKpd41aBJVezjjNA9uR7bdXBDpMUCHsbvWlT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:49:52.8669
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eb926b7-4538-4370-8ed4-08df51338b23
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7830

This is a paranoia check based on code analysis. The issue has not been
observed in practice on any platform.

sdw_handle_slave_alerts() calls pm_runtime_get_sync(&slave->dev) which,
when slave->dev is not in RPM_ACTIVE, calls rpm_resume() on the slave.
rpm_resume() propagates synchronously up the parent chain: slave->dev ->
bus->dev -> manager->dev. If manager->dev is in RPM_SUSPENDING at that
point, rpm_resume() blocks on dev->power.wait_queue waiting for the
suspend to complete.

This creates a circular dependency: the manager's runtime_suspend callback
is blocked in cancel_work_sync() waiting for the alert work to finish,
while the alert work is blocked in pm_runtime_get_sync() waiting for the
manager's runtime_suspend to complete.

Fix this by first checking the manager device state using
pm_runtime_get_if_active() on slave->bus->dev->parent (the physical
manager device). This is an atomic check: if it returns 1 the usage
counter is incremented in the same operation and the manager cannot
transition to RPM_SUSPENDING while the reference is held.

- If the manager reference cannot be taken (ret == 0, manager not
  RPM_ACTIVE): request an async resume via pm_request_resume(mgr_dev)
  as a best-effort recovery and return early. For wake-capable
  CLK_STOP_MODE peripherals the clock-stop wake mechanism re-asserts
  the alert after the manager resumes. For other peripherals,
  pm_request_resume() ensures the manager does not remain suspended
  after completing the ongoing suspend. This breaks the deadlock for
  the RPM_SUSPENDING case; the early return is harmless in RPM_RESUMING
  and RPM_SUSPENDED states.

- If the manager reference is taken (ret > 0, manager is RPM_ACTIVE):
  proceed with pm_runtime_resume_and_get(&slave->dev) to resume the
  slave. Holding the manager reference prevents the manager from
  entering RPM_SUSPENDING while the slave resumes, closing the deadlock
  window for all slave PM states.

- If ret < 0 (-EINVAL, PM disabled on manager): fall through without a
  manager reference. PM being disabled means no suspend/resume callbacks
  run, so no deadlock risk. This is consistent with the original -EACCES
  exemption for the slave.

pm_runtime_resume_and_get() is used for the slave (instead of
pm_runtime_get_sync()) because it does not increment the usage counter
on error, simplifying the error-path accounting. Introduce have_pm_ref
and have_mgr_ref booleans to guard the pm_runtime_put calls at io_err:
so they are only reached when a reference was actually taken. The
manager reference is released at the new mgr_put: label after io_err:.

Fixes: aa79293517b3 ("soundwire: bus: fix io error when processing alert event")
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
Changes since v1:
- Add opening paragraph to commit message framing this as a paranoia check
  based on code analysis; not observed in practice on any platform.
- Use "circular dependency" instead of "deadlock" in commit message.
- Update pm_request_resume() description in commit message: distinguish
  wake-capable CLK_STOP_MODE peripherals (clock-stop wake mechanism
  re-asserts alert) from others (pm_request_resume() prevents manager
  staying indefinitely suspended); clarify early return is harmless in
  RPM_RESUMING and RPM_SUSPENDED states.
- Reword in-code comment: lead with "Paranoia check based on code
  analysis," identify RPM_SUSPENDING as the only functionally significant
  case, remove per-state breakdown, correct inaccurate statement about
  peripheral losing power (replaced with clock-stop wake mechanism
  description).
- Change dev_dbg to dev_warn; update message text to include "RPM_ACTIVE".

 drivers/soundwire/bus.c | 55 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 5 deletions(-)

diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
index 15c66effbf4f..f156ecb80c3b 100644
--- a/drivers/soundwire/bus.c
+++ b/drivers/soundwire/bus.c
@@ -1667,15 +1667,55 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
 	u8 buf, buf2[2];
 	bool parity_check;
 	bool parity_quirk;
+	bool have_pm_ref = false;
+	bool have_mgr_ref = false;
+	struct device *mgr_dev = slave->bus->dev->parent;
 
 	sdw_modify_slave_status(slave, SDW_SLAVE_ALERT);
 
-	ret = pm_runtime_get_sync(&slave->dev);
+	ret = pm_runtime_get_if_active(mgr_dev);
+	if (ret == 0) {
+		/*
+		 * Paranoia check based on code analysis: this path is only
+		 * functionally significant when the manager is in RPM_SUSPENDING.
+		 * In that state, runtime_suspend() may be blocked in
+		 * cancel_work_sync() waiting for this work to finish, while this
+		 * work would block in pm_runtime_resume_and_get() waiting for the
+		 * manager to complete its suspend - a circular dependency that
+		 * neither side can break. Returning early breaks the deadlock.
+		 *
+		 * In RPM_RESUMING or RPM_SUSPENDED the early return is harmless.
+		 * This issue has not been observed in practice; it is identified
+		 * through code analysis.
+		 *
+		 * Request an async resume as a best-effort recovery: for
+		 * wake-capable CLK_STOP_MODE peripherals the clock-stop wake
+		 * mechanism re-asserts the alert after manager resumes; for other
+		 * peripherals pm_request_resume() ensures the manager does not
+		 * remain suspended after completing the ongoing suspend.
+		 */
+		pm_request_resume(mgr_dev);
+		dev_warn(&slave->dev, "Alert deferred: manager not RPM_ACTIVE\n");
+		return 0;
+	}
+	if (ret > 0)
+		have_mgr_ref = true;
+	/*
+	 * ret < 0 (-EINVAL): PM is disabled (CONFIG_PM=n or disable_depth > 0).
+	 * Proceed without a manager reference.
+	 */
+
+	ret = pm_runtime_resume_and_get(&slave->dev);
 	if (ret < 0 && ret != -EACCES) {
 		dev_err(&slave->dev, "Failed to resume device: %d\n", ret);
-		pm_runtime_put_noidle(&slave->dev);
-		return ret;
+		goto mgr_put;
 	}
+	if (ret >= 0)
+		have_pm_ref = true;
+	/*
+	 * ret == -EACCES: PM is disabled on slave; proceed without a
+	 * slave reference, consistent with the original -EACCES exemption.
+	 */
 
 	/* Read Intstat 1, Intstat 2 and Intstat 3 registers */
 	ret = sdw_read_no_pm(slave, SDW_SCP_INT1);
@@ -1861,8 +1901,13 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
 		dev_warn(&slave->dev, "Reached MAX_RETRY on alert read\n");
 
 io_err:
-	pm_runtime_mark_last_busy(&slave->dev);
-	pm_runtime_put_autosuspend(&slave->dev);
+	if (have_pm_ref) {
+		pm_runtime_mark_last_busy(&slave->dev);
+		pm_runtime_put_autosuspend(&slave->dev);
+	}
+mgr_put:
+	if (have_mgr_ref)
+		pm_runtime_put(mgr_dev);
 
 	return ret;
 }
-- 
2.53.0

