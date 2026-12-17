Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505428;
	b=koC7fBYhluIQOAtqPtdH5mZosjcL5znQ3MLEDtpHs/Wboa33f4NwfZFMu1n2rrBouIwV
	 k5zgdRBaw6hBi/EFUT9inLKdXuk1pmg8a0ehmv/I0+/h0kPiP68g9deC+zt811ssD5Ddl
	 QLRdM8YY2cwrLSt3b4CgDNSFXNhbpM36L7UfLYwyhlj8Q1g5YfFDEs5estbW4kag13r0c
	 smOUAbqzKmQI+o/W8gTJiv0MnwA/B8ASsGcimmz9R0aR0v7RgSkr+RjDAwMEz/6hcaIDZ
	 1yGTDHtWVGDot7KKCy3Fa0l7+ImslxDpZb4v7UHYAZoxVvPOlF5qRO9dhehj9rkN1Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505428;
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
	bh=o7AbMR1argF4MqRf11EiSCUuKUbuVAVHERMkOFrhJ5k=;
	b=3y2y91RD73mv7WyCvkvjUoL9c5+gsOldW2Bn/LmtTLLw+nVU3jCsIXTsStYVV5eTRjxz
	 8tKkun7DtXvEBNiHzM5czRh2kgZcJJdI8jb2zm+SBdSXUFIs0yr5MTvBuMf4zn57Y+yMI
	 337JWAIoFnvcSXGvkairVoh/bmMVjd+6Ii+Wgxywq7A4qr/BiejUKW/nqb/bRbL0u4n4N
	 Gh8CARabxU0DRxOFssYDg4MRGSvppQM5AotCZZK3ZY4hp73zfkzyEPj+0K283FRoE6xef
	 6PL47AUxdW7nvCqQvXrFsIiDTPOqvMSPmrWXmIMAuytNyGzFexMG7Y4QCzJtbFm4Hwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QGCqy2GP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.31
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011031.outbound.protection.outlook.com [52.101.57.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4FC606A31D;
	Thu, 17 Dec 2026 11:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QGCqy2GP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DEwQutFMKLp2bF+sUeGjDa4qASB+8EBV1sc07XVR0tmU4WGOMonpcDI/l1ngWpNZY6VY8goohohRnWaDUXrov4R5jkohR03vGbYEtRTYxmWz60UN9IIhJd6erXLriO3UnM7nshNWBU3zNZnanBxOdHzeivIXEbm+xAhwHK1x73Dbc8vC3bjNyaQjdBO+VBmVFosbHDYevjM3DXes3gIoLRGhPA0gw3KNke3rYuLiO59+aCeO6RW1Yv3xDJ0rfN5yWbYwaD6fRBfUo65ywAltYF3RsuJdb524gFNu/L7dlGSY2ebiiDuHIKeH1dbqghDwYsvzlL7UXQqt7IPz9OI/ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o7AbMR1argF4MqRf11EiSCUuKUbuVAVHERMkOFrhJ5k=;
 b=vN4G7hI5rMm31G2wrkOdFYaSqYUcxcH+yy8w8GkPOXZZTKeGH/FgD9p9SWNViPi6hStlp0GO8nYA119HKHMoCWitfLQIK4OgdiOX5OQq4haZefF8oWj3gi69raQZNYB80M4QL2v5KCuc44J1r3q9Nnx/b6QTdyCWI333YMlNIpzYymVv94ImQEP/07QHT6Rp3ojhUJ3/Lqlfndwev1XSGlfhyCSBPrnvhWRbcHIB16ntOf+4cX/HwjUJoNBD/nbad9B+rxlRUx/06R4s4CwknfYOcIjHz3rkLsHah6s/9zLrwAzCIekBNknqjVqjLKik+Yhgq5rD1EuHtBuYb46OPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o7AbMR1argF4MqRf11EiSCUuKUbuVAVHERMkOFrhJ5k=;
 b=QGCqy2GPqAn2qxrCmVM2MjzN0ht5AcYNjkC/I8z+yCFru1UbF2UYdH/2sMAG7mYuwHO9MgNTe8nEj+9OIBws0r1w7IzgO49czw+W+qoN+1YeVRNfnAM28P5jTk76jKh3Xe+c01pZ3smnMDjgch6xGth5GpRms3b0MM1GduoI0Aw=
Received: from CH2PR18CA0030.namprd18.prod.outlook.com (2603:10b6:610:4f::40)
 by DS7PR12MB5933.namprd12.prod.outlook.com (2603:10b6:8:7c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:03:39 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:4f:cafe::47) by CH2PR18CA0030.outlook.office365.com
 (2603:10b6:610:4f::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 17 Dec 2026 11:03:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:39 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:38 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:35 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 15/23] soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
Date: Thu, 17 Dec 2026 16:25:57 +0530
Message-ID: <20261217110108.3531886-16-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|DS7PR12MB5933:EE_
X-MS-Office365-Filtering-Correlation-Id: 308bccf9-26da-4fb1-cafa-08df5c2d680c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|13003099007|18002099003|22082099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7vcVgNOLbfASU0W00cO5fsnym6Q+oSyBy/Zg17kABjEmw3GgzFSNHiTHdenvbnLh7+IR74Fpy3Cv+XNYO4084VWgSlYj7fdBPJsKOEBuNH9ImnhT5oBLkUudNsM8UkNyUZwoCDxLvycd5q8UsI5iZeqcUlqQRBGQitCoKphWQcQELyZxLV8XzhckHDiWX+2FIyhW3PSAgaQD6BvZMny5OMyiXNlp9eTupyPBS9XvtuhNmxD/rVzrzCxLn9wWR+acL7cuzloxC30grfg+qmpsqxhYSPuLmray8gowycpgNJRAQoJAG6OwKRQY1Ov/kSDkDfmTk05JP0VHF8fpC6Gh/nVi0sq2zQLT9qqocNMWpvBFSjdqkNfv+1oz+qNKH7+wZap8FllOWgDJp8Hdx2YMaCa2XBDEGEmNj8xixdOmAoH65TdMLPoSxnLREZ2ADKf998OZWidTgQ7Er/VvgCzxy3GqgRGQ6ZzuPkBaPuFZl5DUaz+J0kzHXbokB4GmQTKhmsPcodg6XS3kgObYgzUj59BhVRMBRGSu+kSSIiRXCg1P9TdP06abJz1EGJKvL3JeKalAaSVMly8xE9r/YZIqSZsdWb3P4ZVY4ZA9OfLP9m6kU5Hnfgmk0vjpPeVISExLphFYSQuv3+X+3N6vmiG0kA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(13003099007)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Qt4JUFPDg6j6Yg9NKWx/Z4zRNrl9ELjufh1Gv6opdkMdxtKzL0iTnyAIHd+jSGEa6C+UEiJYkOcGSlajyaVTRH0b/4rUCdoFaNnQc2XYGwyt8JpaCQ1DrRRVC5JdQ041YdNTVf1cNeKAmMWar5TowfbGbjCGnPDpFc52UFZ2hMRdFYVuigQgZQO4AgGmNznKsCSQgMbJbS2VQn8nxOXBLLPiyy84yT9lEgwNg2KR/zcmR0rvEmBp5rhbkta3eHRB/Ll3I2Fe6VjTz76viHPxTvzUXKip+LOgN8wsKiQGuJdHzH4pkqKU2z+JY9KdAa+L7EsDtriBFrjHoxsJ/5GWq11cPLJZm0ARA8xGfwIME8znkWP0pSYIrQo5mX8kYAEzO9mfOopXk4mCxdPLzwtc59b6I1ug96L5crnco89IC0lLwO0wdjk2N8ZNqQY4fmgy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:39.8300
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 308bccf9-26da-4fb1-cafa-08df5c2d680c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5933

Add an interrupt_enabled boolean to struct amd_sdw_manager to prevent
already-queued work from executing during the window between starting to
disable interrupts and the hardware masks taking effect.

- Add interrupt_enabled to struct amd_sdw_manager.
- Clear ACP_SW_STATE_CHANGE_STATUS_8TO11 and _0TO7 at the start of
  amd_enable_sdw_interrupts(), before setting interrupt_enabled, so that
  stale pre-suspend STATUS bits do not trigger spurious processing on
  POWER_OFF_MODE resume. After amd_sdw_clock_stop() completes, hardware
  cannot assert new STATUS bits, so the clear loses no real events.
- Set interrupt_enabled to true in amd_enable_sdw_interrupts(), after
  clearing stale STATUS and before unmasking any hardware registers, so
  no IRQ can fire with the flag false.
- Clear interrupt_enabled to false at the start of
  amd_disable_sdw_interrupts(), before touching any hardware registers,
  so that queued work items that start executing after the flag is cleared
  will return early.
- Guard execution of amd_sdw_irq_thread() with an early-return flag check.
- Restore interrupt_enabled inside the ACP6.3-specific wake-re-enable
  block in amd_suspend_runtime() POWER_OFF_MODE, so that wake events are
  processed after hardware wake delivery is re-armed.
- Clear STATUS registers in the ACP6.3 POWER_OFF_MODE wake-re-enable
  block before restoring interrupt_enabled, so that a wake interrupt does
  not cause amd_sdw_irq_thread() to process pre-suspend state-change or
  PREQ bits while the manager is disabled.
- Use WRITE_ONCE() for all stores to interrupt_enabled and READ_ONCE()
  for the load in amd_sdw_irq_thread() to annotate the intended
  single-writer/single-reader cross-context access and prevent compiler
  caching under LKMM.

Reported-by: Lee Jones <lee@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ab458b2e-f505-4a41-8238-a93ceb5d9c77
Fixes: 65f93e4096a0 ("soundwire: amd: add SoundWire manager interrupt handling")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c   | 42 +++++++++++++++++++++++++++++++
 include/linux/soundwire/sdw_amd.h |  4 +++
 2 files changed, 46 insertions(+)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 0a9e988dcb55..b07ea3811ca7 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -119,6 +119,9 @@ static void amd_enable_sdw_interrupts(struct amd_sdw_manager *amd_manager)
 {
 	u32 val;
 
+	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
+	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
+	WRITE_ONCE(amd_manager->interrupt_enabled, true);
 	mutex_lock(amd_manager->acp_sdw_lock);
 	val = sdw_manager_reg_mask_array[amd_manager->instance];
 	amd_updatel(amd_manager->acp_mmio, ACP_EXTERNAL_INTR_CNTL(amd_manager->instance), val, val);
@@ -135,6 +138,30 @@ static void amd_disable_sdw_interrupts(struct amd_sdw_manager *amd_manager)
 {
 	u32 irq_mask;
 
+	/*
+	 * Clear the flag before updating hardware masks. Work items already
+	 * queued but not yet started will see the flag false at entry and
+	 * return early; work items already running will complete their current
+	 * invocation. Callers that need to ensure no instance of
+	 * amd_sdw_irq_thread() is executing on return must follow this call
+	 * with cancel_work_sync(&amd_manager->amd_sdw_irq_thread). Once the
+	 * mask registers are written, the ACP hardware will not assert any new
+	 * SDW interrupt.
+	 *
+	 * ACP_EXTERNAL_INTR_CNTL is the top-level gate: clearing it here
+	 * stops interrupt delivery to the CPU. An in-flight
+	 * amd_sdw_update_slave_status_work() on the SDW_SLAVE_ATTACHED path
+	 * may re-write ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and _MASK_8TO11
+	 * after this function returns, but that work never touches
+	 * ACP_EXTERNAL_INTR_CNTL. On paths where the gate is not reopened,
+	 * no interrupt can reach the CPU. On the ACP6.3 POWER_OFF_MODE path
+	 * the gate is reopened, but STATUS_8TO11 and STATUS_0TO7 are cleared
+	 * and the SoundWire clock is stopped before that point, so STATUS = 0
+	 * at gate-open time and no interrupt fires regardless of the MASK
+	 * register values.
+	 */
+	WRITE_ONCE(amd_manager->interrupt_enabled, false);
+
 	mutex_lock(amd_manager->acp_sdw_lock);
 	irq_mask = sdw_manager_reg_mask_array[amd_manager->instance];
 	amd_updatel(amd_manager->acp_mmio, ACP_EXTERNAL_INTR_CNTL(amd_manager->instance),
@@ -1113,6 +1140,18 @@ static void amd_sdw_irq_thread(struct work_struct *work)
 	u32 status_change_8to11;
 	u32 status_change_0to7;
 
+	/*
+	 * Interrupts are being disabled (PM suspend or driver remove).
+	 * Stale ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 bits are
+	 * expected to be cleared before interrupt delivery is re-enabled:
+	 * amd_enable_sdw_interrupts() clears them on POWER_OFF_MODE resume,
+	 * and the ACP6.3 POWER_OFF_MODE wake-re-enable block in
+	 * amd_suspend_runtime() clears them before restoring
+	 * interrupt_enabled for wake delivery.
+	 */
+	if (!READ_ONCE(amd_manager->interrupt_enabled))
+		return;
+
 	status_change_8to11 = readl(amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
 	status_change_0to7 = readl(amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
 	if (!status_change_0to7 && !status_change_8to11)
@@ -1483,6 +1522,9 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 				return ret;
 		} else if ((amd_manager->acp_rev == ACP63_PCI_REV_ID) &&
 			   amd_manager->wake_en_mask) {
+			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
+			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
+			WRITE_ONCE(amd_manager->interrupt_enabled, true);
 			mutex_lock(amd_manager->acp_sdw_lock);
 			val = sdw_manager_reg_mask_array[amd_manager->instance];
 			amd_updatel(amd_manager->acp_mmio,
diff --git a/include/linux/soundwire/sdw_amd.h b/include/linux/soundwire/sdw_amd.h
index bf97c790c669..2213eea4afe1 100644
--- a/include/linux/soundwire/sdw_amd.h
+++ b/include/linux/soundwire/sdw_amd.h
@@ -85,6 +85,9 @@ struct sdw_amd_dai_runtime {
  * @ping_slave_stat: cached slave status from the last ping
  *		     transaction that returned a response;
  *		     initialised to U32_MAX ("no valid reading yet")
+ * @interrupt_enabled: set when hardware interrupts are enabled; cleared
+ *		     before disabling to prevent queued work from executing
+ *		     interrupt events during teardown
  * @dai_runtime_array: dai runtime array
  */
 struct amd_sdw_manager {
@@ -117,6 +120,7 @@ struct amd_sdw_manager {
 	u32 ping_slave_stat;
 	bool clk_stopped;
 	bool pad_fully_torn_down;
+	bool interrupt_enabled;
 
 	struct sdw_amd_dai_runtime **dai_runtime_array;
 };
-- 
2.53.0

