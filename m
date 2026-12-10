Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796890118;
	b=vZ542k+hNa72VvOAoI3JWJw8qJ+jx2uDnoWBoJiqQ6hv3AzaZiiGcmcQh6TzxOuUMz8G
	 TTCJB5zpYJelzgirePvUKKjhuKe7oWsFZURbhHT/XFq0Cgqg4I3TrPhtXijcNijokzJwU
	 WDJBY94Ro+QVy8XVbQK2Y2m+HX3DLrWmjAA6E2JLIs14gGRVxl2O/F37kDuWbkg3s0wLu
	 S2WEOUAfcV/yIgDOwnkG9QXdWKfPyIRe26xQTSnOX4/6+L2zCF5n72zzQ18dFxi+AEMj4
	 O61p/G0OfswR06x0+DvXtS5dCYK9ljzOakjBT2vkDfxKeiYmyubdHsoksAnjmpKdgSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890118;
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
	bh=Fu7pQ4vVjqG0biIgrHp9bbx6xjavKGDLxsrqg+fMPas=;
	b=POR7jRt4chU5By2hYSbpou3cwR1Yln8qsUniJOczVJ4CW0RXUt11J0nNIKkkpa62nPEL
	 jLT+x/UJCpsiIJrHdj2eM/VSIsTRGgE60THVEi2D1c3cfuQd2DHTz27ZjB+xWJi4XocWl
	 DNKLwALtj8G6/hF+9v2V1bLalDfHrtO9V66LG1vHSaFJGwFMHNpsGgHlYity10U9ryqbc
	 cCYPwI0mdOqMI7vmHjrv4qfMzbvZoE50XSMjD0LihBiy8priV8WQDkIah512Avwp9lReB
	 jAtodpVZzQ0weIueDulTMCqzr0Ea9DwMatgFxhjiqyQmJzdbQH4J9iGK7K48i9w7U3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2oa9emne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.28
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013028.outbound.protection.outlook.com [40.93.196.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D4A606A31D;
	Thu, 10 Dec 2026 08:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2oa9emne
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fypr8yrsUWUmLUBxXQ3+GX9k2sztQfMgDKmElbs+w8slMls1QcL9yeyALlzmm6jEmZfMsp1wXUPExjodlMbMYcrcsVss+9hwzc0YQ6nA0nxqadliPyejUaz+bBgbeu93p1rwm4joaHU7DQmbN/rx/ONjUXPE3nmhi4RWzD/ZFYFzdPkRt4qbuxNm+PDLt158plC4594cuhQqKvi3PfoaaIdszimlS75MWVP/2SggWN0sACnTd84xKVYQhptKriLPv7yFq8pKCD32iAje3hQdAg18mG61+LfG2x0foczPZAqDRvRU+eq8myBJk47ojVoSO5Liehv6SV8pQ9lLpQOMDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fu7pQ4vVjqG0biIgrHp9bbx6xjavKGDLxsrqg+fMPas=;
 b=GFH/pU7T8llLui6N5ZulLw5P0TCdeaO1fQu1Qu3au/fWkHoxza3dWVWVX5TUOdZRcI0WQ8cCdplOV66E5Fg7gN2Sp7WaKwyV4pxBV9ySrzNnMR8PORftt/iq/j+4OhZ0mlwoFStfL70D0h8260H8uIL4/Zxb4V6naqHCjXFUKQrISzrvxik6LBIwkkpezkxc4h10wbsatxdoZV3ZEVNdEPtp9y9YbOa3UqX4iCE7oOCytBBJSEeUzg0xb98FDv9KEkA3hKqrCUAugEmiJcA1w2x4CsCMxCwTo9ltYR6OfMzQZKeGxYJ76Rd2POqtI0Nxq46Wte9vX6G8UKOoUlV7zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fu7pQ4vVjqG0biIgrHp9bbx6xjavKGDLxsrqg+fMPas=;
 b=2oa9emne32fnFglfWWwEuAZS7XvmJBBFAc9fOYBIzGTjzz1b9RWHo+Kkt5d24L7onlgVw9I79OO52nxNTic1ImVcOafPswiHXY9XUztcWLBz9JL61qjwnkwKqB3Yr2fTz/qou8KhXbeGkBvykHRlb62o6Es44x0Az2B5VPUdanc=
Received: from BN9PR03CA0908.namprd03.prod.outlook.com (2603:10b6:408:107::13)
 by MW4PR12MB7191.namprd12.prod.outlook.com (2603:10b6:303:22d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 08:08:29 +0000
Received: from BN2PEPF0000A802.namprd02.prod.outlook.com
 (2603:10b6:408:107:cafe::89) by BN9PR03CA0908.outlook.office365.com
 (2603:10b6:408:107::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 08:08:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN2PEPF0000A802.mail.protection.outlook.com (10.167.245.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 08:08:28 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 02:08:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 02:08:26 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 10 Dec 2026 02:08:23 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <broonie@kernel.org>, <yung-chuan.liao@linux.intel.com>,
	<pierre-louis.bossart@linux.dev>, <Basavaraj.Hiregoudar@amd.com>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<Richard.Gong@amd.com>, <linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()
Date: Thu, 10 Dec 2026 13:32:05 +0530
Message-ID: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A802:EE_|MW4PR12MB7191:EE_
X-MS-Office365-Filtering-Correlation-Id: c12a4257-2f29-41b9-0659-08df5694c61d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|5023799004|18002099003|56012099006|261021121427099003|261021123027099003|261022075727099003|10067099003|261022113327099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261021135927099003|261009223027099003|261009221227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	UV09V8yEn8APUtzI7dQuKf4zb5murH8p3cI4+cIsi/BLSLvXKALyB2sofYd7+wY0lwlGQ0WblPK9Q+ORWefIAP22QjRoDoYE6yD+P8ATLHAxno3quUuBcxbc8lNV7TDAVi8WY7U/QPYrD/Mdzw4RQuNllBF9fp17AfU9wxfwesiSFsrMHJ/0XCu/xxabVXqJy+/rYqIXGmvYOq61jsQRHXD7mkBLioBkmxOtkqTP+YiGuavJeoR044im7X2bRNNv5x2qaMhru8j36jRuzcdzZMQuhNo0jbXQRGxIRmIzDXLSDa8oValpQ9pTjKu6FX5RDSVNwd9aJ0ph55wFGYiLngGqJsN+CBacMnVV2aUgrx42txSSvcL6112Ji20LALhC+DSHgdW1WzddFr9CTYbZFlqZ21FOFY0Je+c0b311Ehqy/QFWjwD9rwQS2f24Xg1apgPllZzr4i9FhYzVv8B1DFV2z4na32d2r7LClYPIVMfE04Y42Sg1g/x/snU1kNRwRKSUj65395NFFAdVfUn1wEZBg/0fhTaoscU9YdUoIAQ2JmuhhX38HaB4Fo8qzVKjQQkwmbkoP7J+wOtC+dGEgBdzt0vUW4bFRrXbBNqvnDRgrB0XPJU9ZJzkbflDqg6MtyDRQuT23kyUyNvY0L7bRAEGS0N+bDD2K23bUPEXtAs72jt1+bnd1mp1BKDByeeZDCZRXG7Zw8NPrpzk3E2gVA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(18002099003)(56012099006)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003)(261022113327099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021135927099003)(261009223027099003)(261009221227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	puL+RGykTb38Hll9cVPN4WUWJhcGmzaSP5UeziAZ+nAjqXlYsAzDnVxSkwREkUp1c7BtcbR7GabM++CuAsSmi/dHu/tBz2Cn2UfzPKy2q85NqX33IBS7btWKevHh8Gd0gy321YkTXJlpEEBx/tHUxbBBzbgM9VRV7CxWmmk1seFiu4og9Gkj/ngLzGa7sHti4ocSkv8f66digBTKqTAx402OLS2xHFkXOQl83DRDSwgWLb900r6/esc9gCOWxYgWaclTc0d5e3CkoXAYml+YyO3k2UUqRGwQEyIURzh8/V2H4mfAdBpz4w2arSDLCC1yd6HzOLdoU0itxRtYOA0tdTCkpxITGeIbxMaXZfNgZPsRhUNJBzuknrILiZQdEnWQu+BXbGddpimRFZuBJ8BloAIL/7rzEkc6Ux9+EJ3m7/vFByJuEn8DAF1DJeKs42Ql
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:08:28.8432
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c12a4257-2f29-41b9-0659-08df5694c61d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A802.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7191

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

- If the manager reference cannot be taken (ret == 0, manager is not
  RPM_ACTIVE): request an async resume via pm_request_resume(mgr_dev)
  and return -EAGAIN without doing any I/O. slave->status is left
  unchanged and sdw_handle_slave_status() skips the update_status()
  notification for that Slave, since no alert was processed. -EAGAIN
  is consumed in sdw_handle_slave_status() and not propagated to its
  callers. This covers RPM_SUSPENDING (the primary deadlock case) and
  also RPM_RESUMING and RPM_SUSPENDED. Even if the manager is in
  RPM_RESUMING or RPM_SUSPENDED at the point of the check, there is no
  atomic guarantee it stays there: it can transition to RPM_SUSPENDING
  before pm_runtime_resume_and_get() is called, reintroducing the same
  circular dependency through a narrow race. Deferring for all ret == 0
  cases closes this window. A peripheral keeps its alert status pending
  until the interrupt registers are read and cleared, so it is reported
  again by the first PING once the manager is active.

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

The Slave status is set to SDW_SLAVE_ALERT only after the Slave has been
resumed, so a failed resume leaves slave->status unchanged.

Fixes: aa79293517b3 ("soundwire: bus: fix io error when processing alert event")
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
Changes since v2:
- Return -EAGAIN from the early return path (was return 0) and add a
  -EAGAIN handler in sdw_handle_slave_status() that consumes it and
  continues to the next Slave. This makes the deferral explicit rather
  than silently returning success with no I/O performed.
- Move sdw_modify_slave_status(slave, SDW_SLAVE_ALERT) to after the
  slave PM resume succeeds. A failed resume now leaves slave->status
  unchanged; previously a failed resume would leave the Slave stuck in
  SDW_SLAVE_ALERT with no alert having been read or cleared.
- Change dev_warn to dev_warn_ratelimited for the deferred alert
  message to prevent log flooding if the deferral fires repeatedly
  during a suspend-resume cycle.
- Condense the in-code comment: remove the "Paranoia check" framing,
  per-state breakdown (RPM_RESUMING/RPM_SUSPENDED harmless note), and
  CLK_STOP_MODE / best-effort recovery paragraph; replace with the
  deadlock scenario, TOCTOU rationale (state can change after the check
  to RPM_SUSPENDING before pm_runtime_resume_and_get() is called), and
  the deferral-for-all-non-active-states conclusion.
- Update the ret == -EACCES comment: replace "consistent with the
  original -EACCES exemption" with "pm_runtime_resume_and_get() already
  dropped its count" to state the mechanical reason directly.
- Update commit message: replace CLK_STOP_MODE / best-effort wording
  with -EAGAIN return, slave->status left unchanged, -EAGAIN consumed
  in sdw_handle_slave_status(); add TOCTOU race explanation for
  RPM_RESUMING/RPM_SUSPENDED; add peripheral re-dispatch via PING after
  manager resume; add paragraph noting slave->status is set only after
  resume succeeds.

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

 drivers/soundwire/bus.c | 52 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 46 insertions(+), 6 deletions(-)

diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
index 15c66effbf4f..2f7be5e286c2 100644
--- a/drivers/soundwire/bus.c
+++ b/drivers/soundwire/bus.c
@@ -1667,15 +1667,46 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
 	u8 buf, buf2[2];
 	bool parity_check;
 	bool parity_quirk;
+	bool have_pm_ref = false;
+	bool have_mgr_ref = false;
+	struct device *mgr_dev = slave->bus->dev->parent;
 
-	sdw_modify_slave_status(slave, SDW_SLAVE_ALERT);
+	ret = pm_runtime_get_if_active(mgr_dev);
+	if (ret == 0) {
+		/*
+		 * Manager is not RPM_ACTIVE. If it is RPM_SUSPENDING, its
+		 * runtime_suspend() may be blocked in cancel_work_sync() waiting
+		 * for this work, while this work would block in
+		 * pm_runtime_resume_and_get() waiting for the suspend to finish.
+		 * The state can also change after the check, so defer for every
+		 * non-active state and request an async resume so the alert is
+		 * re-serviced once the manager is active.
+		 */
+		pm_request_resume(mgr_dev);
+		dev_warn_ratelimited(&slave->dev,
+				     "Alert deferred: manager not RPM_ACTIVE\n");
+		return -EAGAIN;
+	}
+	if (ret > 0)
+		have_mgr_ref = true;
+	/*
+	 * ret < 0 (-EINVAL): PM is disabled (CONFIG_PM=n or disable_depth > 0).
+	 * Proceed without a manager reference.
+	 */
 
-	ret = pm_runtime_get_sync(&slave->dev);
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
+	 * ret == -EACCES: PM is disabled on slave; proceed without a slave
+	 * reference. pm_runtime_resume_and_get() already dropped its count.
+	 */
+
+	sdw_modify_slave_status(slave, SDW_SLAVE_ALERT);
 
 	/* Read Intstat 1, Intstat 2 and Intstat 3 registers */
 	ret = sdw_read_no_pm(slave, SDW_SCP_INT1);
@@ -1861,8 +1892,13 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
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
@@ -1979,6 +2015,10 @@ int sdw_handle_slave_status(struct sdw_bus *bus,
 				continue;
 
 			ret = sdw_handle_slave_alerts(slave);
+			if (ret == -EAGAIN) {
+				ret = 0;
+				continue;
+			}
 			if (ret < 0)
 				dev_err(&slave->dev,
 					"Slave %d alert handling failed: %d\n",
-- 
2.53.0

