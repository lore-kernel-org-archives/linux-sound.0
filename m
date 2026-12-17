Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504255;
	b=hpjLGZoygLIdGRKAE0IsQpjE7hWKwb/5n8mYDFe66+c+kU7Z+FPeCs3KeFa0ucsMLTf4
	 SHiy807oLhAk68MCYhzJ9uPUpYSpWKjFp/nzCoj+/ssVPTer1vv1Q9TMTLgl4kHOfQFpU
	 YkT9ActtMuSCKsiDBhiox2jQpDvN6pnW5Jr0IcSkOwTKq884CRtCND+q0CFKPaHrzCsG3
	 mNOTjLrRv6hhWtzMFGiHjcKe0bbCz6VOTTK4EcX3ngiA1MmmVC+4S7X9ijOzt9wF3Rx77
	 q8mp87Qi9zBBgEuOlX7tLGtdQ0mn2Pe/3vuMjnSVHxYvxBLNaLBjzlwD2SGvTt/OEXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504255;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JkABW8YwVb19LLV/8i83PVpJNGaroluXzQt9ey+1G3o=;
	b=Mnt2X6Qq66zzYwKI5P7h+hS2fmLDCrEnnZUmRzwqvG4J9q+BCVZzOmPwdkvbHR2MQuUt
	 fsmSJBpKcqHZ3nHeBFw3fzn6thU+1ZqwxPeiVogp0xzEhx8difiAc5xesmWUG4iLyY7w7
	 QElp0p1KJu35KJkCbDC/dk8sSg6DQDWDk9kzCRGKxX2oy5/SoiSd3IGi+zfBGiIWckjcU
	 Q2YkuNc5G4dIjLGuvMwWZpIWxVXWoMqGdhczd+j6F2skF2atWpjYqbDc07/Xf9Bw87ZDC
	 XkNXFPAdYkPJweH1bV5kIELb410a7TIMiGol2BY4GywVFZ9FQY6dZiR81uPF9DZf2PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CMyAbSQ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.62
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013062.outbound.protection.outlook.com [40.93.201.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC6B606A32C;
	Thu, 17 Dec 2026 10:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC6B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CMyAbSQ+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CvZUCUK+MJhQa2CZ8ekBGKV5R5LYvBIbV0gYuqrRhUCHw+aw+3ejf/219dKUYThXLuzngdGiDJRslMz2rcOPNoDSQbWxH+XFMJb7g4v5Ycub+HJJVbdKJ+Ubm4dBe39pLd3PY06qVv+EvEP4CFwOmyzWBGe/m2oTKFvSnATYbbrZxXRElpXK2QnuizLncgAWdcOl9w7U5HtN3pE8L5QOhc9lOLqIXFu48neSfHERshDy4ny6p7JFqHz+52iRS7ET6Rmw04UveUyinYKcbwVTRD4DXEjE8VIXBl7cMkE+4XFaHxD/DVcsvyTup9t5uOXHBIwegRGjJAHaMxvXm5LB+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JkABW8YwVb19LLV/8i83PVpJNGaroluXzQt9ey+1G3o=;
 b=Z2JHwL+nTbINdkEI+NPJ2+CPh9GyPdbgCDbl2c5WdHNTAK3rVbLsMtkVlEh8gBXpMj0SXtQ5HurIjafkfXK8X58BJ9fx6UrQTZXZ1w3cUfA7N7yHfpr10L7++SVQiz2P1s/ILbKu9paLXmUuwUXY83N+REObToev7UEXI3tDcAqbyvFw/hzzaUg60kjaLtAJaPrVk2IDUM6g17tLCLd9j3sljTRvW1AR9SikkaiS4dkpkwbM2+DCKXAR56FifsUBsfKPI73qLH2qS6iNeLuQSe0klC65oXq9Z889gTWXNzmw+6WC5s4OV5aKw/cxGveytOCdsaaPBjCILPocVZC/Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JkABW8YwVb19LLV/8i83PVpJNGaroluXzQt9ey+1G3o=;
 b=CMyAbSQ+VPaET+vbYqHdf9iqw9+kJC353IJ/5w0SgjDsIlQME4wnqCMVV+SmGLKmphA8GQSMu+OEZzj5o4sNY8kHCfFUueK/w5KVAtI8WP/Lbs6V18GwePesjcYL9RhEXT+ZrRelOP2uvOIYDH88V4DHwxS20gZaQCuJHLI5akg=
Received: from LV3P220CA0061.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c1::14)
 by SA3PR12MB7859.namprd12.prod.outlook.com (2603:10b6:806:305::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 10:44:07 +0000
Received: from LV8PEPF0000005C.namprd02.prod.outlook.com
 (2603:10b6:408:2c1:cafe::2a) by LV3P220CA0061.outlook.office365.com
 (2603:10b6:408:2c1::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 10:44:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005C.mail.protection.outlook.com (10.167.245.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 10:44:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 04:44:07 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 04:44:03 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v4] soundwire: bus: use pm_runtime_get_if_active() in sdw_handle_slave_alerts()
Date: Thu, 17 Dec 2026 16:11:26 +0530
Message-ID: <20261217104236.3493427-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005C:EE_|SA3PR12MB7859:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ca1ea2a-8f6a-4cab-3ec1-08df5c2aad4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|376014|1800799024|18002099003|10067099003|261022113327099003|261028144727099003|261009221227099003|261021135927099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261009223027099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	gy51z7RMFoqbiRWX0gZ7GjQYQ2cCJynZ9TR0yN8c+pln9UlIAMExhUky21bg4sLJF/u0sXBll11ZYSa441IXkOlhFgq1vj56o3KgDxFq+6pnSSfxNjvfOOGUIL0r18thX7yUP8aBgKgeP6kIoyxYDDZFQoW5IgW62rRY0LNilW/v1K7E3XKPYnHAIcvhFfQIS8lf5eACHiD3SwavBlZBiQ3VNdR2RwxtFfobAaJNlVcrPAdqnU67fGfULJEEh3D0iiPTRZLdRr2II4acMVmqm7+pjPm7P/G5zvLSg/yh2IQAIDc0esV06URjNw71rqP3E6rtcxIjKnh2BJdcCn5YJfkZQV3RkJUfm9AqOubiazaFIxMVfTrNnOtWFeDw+QA0oBbMEBrkoxmJlqF9jLiDJGRdErPxRKJ7uZoHhqFTn3nOLOKYmgfw192SP7kl7SNYPrqk2yeXBBVruOvjiFLQqGALdt8l+3NqETd0aClL4X/osR/StHkf/nzbNzflcVfxvjNPqET/44scaQdPyqXIJxUg5/+sKidv+wFq97i37WX3gCLkf/V2uJbgM5nGTghdy3dweL6aZl1S8SVtvcA7ScM4El+RTiSq0W0OCXC/0eIwyUBxZuMAjbqnNQOc4tn5376xy9oOv5Yzw8VWom3Qhuj58miKlGMCNMw0o4DqqRcS/4zeZuRdGQe0p1Y3zz7mL3GmNEGj/AQMzcla9LDUxg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(1800799024)(18002099003)(10067099003)(261022113327099003)(261028144727099003)(261009221227099003)(261021135927099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261009223027099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xUJdX3gE79Ibw3nGRgEe9z/sUleSWFcmOS6FTF7Jq2PYwb1QbgiLVyqASY0I7J/HJe+32ftnoRwMWTY2UZ1t/mEYup3OJuJWOvmAiqwKmUv04MnsEli6GUNZrX6S5hLss5SGQpLsQOq6V+d1ubLxIPkEPS2GCHTnxxReHORi6SfYHp+AYPqyL9e+T7v6L0ooVsCDfPjz8c7nb9IJ5uK58N8FFYoNLv7gBn5sMOHuzfdq6d56PzyiGxFPqt9vcgZlL9K7U6lS1NdQ6YpH9+AIfU+aQR+ef7ciin8WrZfV4Yx5v+Z8gWs+ftiXRSbT1bjsuv/mVanCkDI577ncUQunBbG37c3Qjz43Vk5FFm1tbWSVDTiM3rJMo+TWYstijzNsGDaY324fh4NQ2M8HOqkQ6nxENdBeRoLWL9uHhRYoTTKesGrSmjrfnLXca+jry6PF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:44:07.5271
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ca1ea2a-8f6a-4cab-3ec1-08df5c2aad4b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7859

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
  cases closes this window. The alert remains pending on the peripheral
  until the interrupt registers are read and cleared; it is re-serviced
  on resume by the manager driver.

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
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
Changes since v3:
- Reword the last sentence of the first bullet in the commit message:
  replace the inaccurate claim that the peripheral re-reports the alert
  via the first PING with an accurate statement that the alert remains
  pending on the peripheral until the interrupt registers are read and
  cleared, and is re-serviced on resume by the manager driver.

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

