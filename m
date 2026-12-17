Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505367;
	b=Ik71nBBu4MgxsILUCm4jpl6I/cAOr6vUsJus5mCuGEfsCg7j0deLcf/s2Sgjn5stm3CE
	 2g4xgefsMNDxRt0u7jBUsQOBNUzFEJYhA7pk3exrEXzzJAD5xJUf1Iru/rCyeJNF8hLDy
	 6SA6411PcgNe4RThDFZqwRUV4D1PHqcKhkvcMXr1q/CiRGv40/yB9muhYBfXvx78rBSVX
	 ocNJwwJ87kU+toifleDRDiEOJaLTpgldkwLXIpuAftONqML4JQPoTskno9sQi6Gw/dA02
	 SqFH3EmgEnuRHRJ8vyle25tJJeXO+uFX5iItEkKgJ+LuhoeZlLZJzNRjY28abn62aKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505367;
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
	bh=hyg59n3TEOkpKe8FiW51KHOBQVxw8OlK5gZyqEG0fSA=;
	b=SeQM5AveqDpfPkedrL0WyyGJ0YF2WhpCfx5r6Ln6XHr+yZzhnh49fCUCtGRf1TLVULX5
	 pzrdvXfGu3oFo09IrkTJKgftZYtG7bbMvHK96IQTc+rPOD8epj22NUCv3cQEi6qSgVNhP
	 m2fAnzCmR+Bp/levxMNR9kyykOxiZd+yk0Y42o4O1oj1XUfVf4e52MMTAMm4OomsB+26B
	 IvRQ97/l08OeZRtcyse8WHoilInT5gz2aj5U9RyaMSARWBsSrAiSnAGEESkoTUcgbUn5+
	 GxDF04R4q+MRxOAoN0li/AXuwCG2ikhbWLHph5A6EEV+9u9zxhVcMTOm/GMMHxvSkYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pAPtk1T+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011035.outbound.protection.outlook.com [40.93.194.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991B2606A31D;
	Thu, 17 Dec 2026 11:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pAPtk1T+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o/9HRbaZxLO/6tjbuvuyswr9vpvilQ9Gbo08utxNYtbEz3M2Pem41fvL5f2+1OpEaUPkR5/9PpNh+5xcIKAEQpKOQ7vVX52UI3vyG3yoX4VXmMa+8JaWNT/AyoJZfJw4URsjm0GA+mzvtmJjxT/I9KI3FL4+VWxjO2RrB5pnpFwsT8S6vPhm5g/jfXd9bGgqnK0dbdwOv/kBT+mXN1g08fVMHxkiO1Rv3RfMzoxG7Wp0JJGa2QrF23BPwoAUgvOIrVfsk/1Gp5HmgVpOENwrzcoxlzxz/aqpwqiA1F8Wu1KnCIOE+XjR99gSrLcD/hESnC0iSp2Mq+VwFE7C5Zc+YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hyg59n3TEOkpKe8FiW51KHOBQVxw8OlK5gZyqEG0fSA=;
 b=edJT0RBkLgN3n5RfHKo2pIpk21vMKBv2PjqFPjRRw0z6Lhtl3AyVSPBVm57M+xiktPQ+wld9/Ls09Lz5GbPuECCd8f2Q+g7La7JV+BQl/1AnqCiI/63c+bgd0FEKTlMn5cLF73pMgComw8taILgxlsZX/Pj/QZ/bIAIrxUSzX0P6y6glrvt3ilpavTBKYEXHN6iVz2wNcC+jIYErEnvfIFP61ETHWQSbOahGJrERIvcAvlUCJXBV2PHe1HLn/JsmXZBCn/0pp7a4bmuEtduesuiXLD5MRGKDYLspEDysgI9qbTk3PxM3X7MZrzsfZ3UwaBCiJ82IDnwq/ANTDEVOLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hyg59n3TEOkpKe8FiW51KHOBQVxw8OlK5gZyqEG0fSA=;
 b=pAPtk1T+Zm60S8cPJm/UHADJ2Lg13gYD6jkm0L6f2EH5Lbvqhsg04QGtnfWibJqKTwfFU6CPuucuJyzG4jv4W4UOZdeRFWp7VkZ7goy+OtVegyh32rxT9qvVKYBfEhcS3akufTowlwqSAINsqsUIoC7zKSUdd4DPTjlF6DBg6I8=
Received: from CH2PR03CA0017.namprd03.prod.outlook.com (2603:10b6:610:59::27)
 by SN7PR12MB8104.namprd12.prod.outlook.com (2603:10b6:806:35a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:02:40 +0000
Received: from CH1PEPF0005BD61.namprd02.prod.outlook.com
 (2603:10b6:610:59:cafe::3e) by CH2PR03CA0017.outlook.office365.com
 (2603:10b6:610:59::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:02:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD61.mail.protection.outlook.com (10.167.244.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:02:39 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:02:39 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:02:35 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 00/23] soundwire: amd: SoundWire manager driver bug fixes
Date: Thu, 17 Dec 2026 16:25:42 +0530
Message-ID: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD61:EE_|SN7PR12MB8104:EE_
X-MS-Office365-Filtering-Correlation-Id: dee05232-46cf-4e08-e800-08df5c2d4453
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|261021123027099003|261021121427099003|261022075727099003|10067099003|261009223027099003|261102123227099003|261026121527099003|261022113327099003|261028144727099003|261026140227099003|261022105027099003|6133799003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	kUsIKEDpHmUetjECaXgLbVEc741uCX9qkXoEgWVb8xQX0KOgda/Jj1hnNQkfh57EorZk3jpHgAFOw44CGHzHIyU3jD8uqaKwYFF2DkwpgQMJWozVOFzeTgEk4YcAxvLN1+DlSersepaBTg2HagDb7+R8TrXQeMIjJ7LRe6V8Sg9TPJVBCrr2qz/D3W6VTWp1MM9c6W0YZ/SWOgR1A9Q9BIcxvs2m1I6IZfMvuWMFyn1R4JAG8aQJQ1FjY0c2+zZreOKNgCzPOLebYGH5Z3CoEuMBzW+sjFQsHdKlRCpgE+pZRpBMY6qNsUQmy0HQlMdHnpr+FtZyXoGZM7HxdX446gTujBgABan/aBTm3ZXd4IxI1VdLi2Ku0kctkHRkcM7aFq2gncgA6RLGmtGOhxxRXP+JcCBCPXLRWuWHHbAf/0Nmd0YPfi04pBQ4C1XfMWtx2HznkHMXH5MaqT19vYEeKVb8SVDMr+7cqTZ+8XBU4nLU7PjNWD6bi2oAHEFD/GHTALfix5kEEHG2T2YDJQUFLCKJkw406zVSglAis6pTzD59UhCyeXCoCOpzlk/7EDLsqVVPPi1GVPAWOJZVb8XcCBVwBKHobegmzvCsgCrHZVyAeXxUF3Pi0ErJ03SiKy2++aPIsARawNPgknn9w9s3HA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022113327099003)(261028144727099003)(261026140227099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hIs6SiXn/OodjRHc1zpFOPJXs0OLCJD1a04uoZRjy4rUiXtgFDVWH+TDFS8wmzx8To50RQjWGJzGu+Pf6ewEj/zrJh5+InSG6CKOWhkNcINex13QjO7CIueO2gRB2GG5SRNgubSL/VmWZFD/PXHgpg8/xt/6P6SnDSA/+4t6Y50GIjsPv1UJYmkgRVqH5KUw29sopBsh2rC9q5fe7DCxxttrp8Tt8WdgXcT77Rc3sgN8Op4DVrdgvtcCtrYu0uOrTomscYX4nCJA7wNEsdc6If2eFU2GBe7CugvUnX6EnlqYHicGglKA2HzlW6T3DVjqzHDK+4NxKT914el4mdi7uje2+k9qx1mEV+nxu7LyQ+Iovmrd7jnAvt7FBgAm+bdal1UVIy8ff1oXFoRqffqLl798vSASUv/TycJSYb7Zg7jcifBYJToBJdKeuW8qsdRn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:02:39.8997
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dee05232-46cf-4e08-e800-08df5c2d4453
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD61.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8104

This series collects bug fixes for the AMD SoundWire manager driver
(ACP6.3/7.0/7.1/7.2). The patches address correctness issues across
six areas. Patches 9, 12, 13, 15, 20, and 21 fix issues reported by
Lee Jones <lee@kernel.org>.

Wake interrupt handling (patches 1-8): fixes reported on OEM platforms
running ACP6.3/7.0/7.1/7.2. Consolidate pad register macros into
amd_init.h, add correct SCHMEN/OE programming for ACP 7.0/7.1/7.2,
introduce D0/D3 PM pad helpers, track full pad teardown across
suspend/resume, fix missing wake interrupt and group wake-arming calls
in runtime suspend, fix the IRQ thread dropping STATUS_0TO7 on
simultaneous wake and state-change events, remove the spurious
STATUS_8TO11 clear in amd_sdw_process_wake_event(), and fix a missing
wake interrupt for ACP6.3 in POWER_OFF suspend.

Command response handling (patches 9-11): fix silent widening of
-ETIMEDOUT to u64 (reported by Lee Jones), cache the last successful
PING result to avoid spurious disconnect warnings on transient timeouts,
and add lockdep_assert_held() to enforce the msg_lock contract.

Work-queue and driver lifecycle (patches 12-16): fix drain ordering in
the remove path and defer dev_set_drvdata() until after INIT_WORK() to
close a concurrent-remove window (both reported by Lee Jones), guard
pm_runtime_disable() against unpaired calls, guard IRQ work execution
with the interrupt_enabled flag using WRITE_ONCE/READ_ONCE, clear stale
ACP_SW_STATE_CHANGE_STATUS registers before re-enabling interrupt
delivery, and add explanatory comments in amd_disable_sdw_interrupts()
and amd_sdw_irq_thread() (reported by Lee Jones), and fix *sdw_ctx leak
when sdw_amd_startup() fails. Companion NULL-check patches are already
merged in Mark Brown's ASoC tree:
  commit 34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences
                        with NULL check in IRQ handler")
  commit 41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences
                        with NULL check in IRQ handler")

Power management (patches 17-20): propagate amd_init_sdw_manager()
errors on POWER_OFF resume, drop amd_deinit_sdw_manager() in POWER_OFF
suspend, replace the open-coded >= ACP70 comparison with an explicit
switch/case, and fix interrupt-gate and work-drain ordering in PM ops
(reported by Lee Jones).

Drvdata and register safety (patches 21-23): add a NULL drvdata guard
in sdw_amd_startup() (reported by Lee Jones), and fix shared-register
read-modify-write races in amd_sdw_set_device_state() and
amd_sdw_host_wake_enable() by holding acp_sdw_lock.

Changes since v9:
- Rebase on latest next branch.
- Drop patch 24 (soundwire: bus: use pm_runtime_get_if_active() in
  sdw_handle_slave_alerts()): posted as a standalone fix independent
  of this series at:
https://lore.kernel.org/linux-sound/20261217104236.3493427-1-Vijendar.Mukunda@amd.com
- Patch 10: drop Fixes tag (the caching behaviour is an improvement,
  not a fix for a specific regression); add commit message paragraph
  explaining the CLK_STOP_MODE scenario where PING timeouts are
  expected and the cached value accurately represents the topology.
- Patch 15: expand in-code comment in amd_disable_sdw_interrupts() to
  explain the ACP6.3 POWER_OFF_MODE gate-open path: STATUS_8TO11 and
  STATUS_0TO7 are cleared and the SoundWire clock is stopped before
  the gate is reopened, so STATUS = 0 at gate-open time and no
  interrupt fires regardless of the MASK register values.
- Link to v9:
https://lore.kernel.org/linux-sound/20261124085033.682755-1-Vijendar.Mukunda@amd.com/

Changes since v8:
- Patch 24: correct Fixes tag to commit aa79293517b3 ("soundwire: bus:
  fix io error when processing alert event"), which introduced
  pm_runtime_get_sync() into sdw_handle_slave_alerts(); rework deadlock
  condition to check manager PM state via
  pm_runtime_get_if_active(slave->bus->dev->parent) instead of slave
  state: if manager is not RPM_ACTIVE return early to defer the alert,
  avoiding dropped alerts when slave is RPM_SUSPENDED but manager is
  active; replace pm_runtime_get_sync() with pm_runtime_resume_and_get()
  for correct error-path PM reference accounting; add have_mgr_ref
  boolean and mgr_put: label to track and release the manager reference.
- Link to v8:
https://lore.kernel.org/linux-sound/20261123170520.1380924-1-Vijendar.Mukunda@amd.com

Changes since v7:
- Patch 15: expand beyond the interrupt_enabled guard to also clear
  stale ACP_SW_STATE_CHANGE_STATUS_0TO7 and _8TO11 registers in
  amd_enable_sdw_interrupts() before re-enabling interrupt delivery,
  add STATUS clears in the ACP6.3 POWER_OFF_MODE wake-re-enable block
  in amd_suspend_runtime(), and add explanatory comments in
  amd_disable_sdw_interrupts() and amd_sdw_irq_thread(). Rename to
  "guard IRQ work with interrupt_enabled and clear STATUS".
- Add patch 24: fix deadlock in sdw_handle_slave_alerts() caused by
  pm_runtime_get_sync() blocking when the parent manager is in
  RPM_SUSPENDING; replace with pm_runtime_get_if_active() conditioned
  on pm_runtime_status_suspended().
- Link to v7:
https://lore.kernel.org/linux-sound/20261118104353.331556-1-Vijendar.Mukunda@amd.com

Changes since v6:
- Patch 7: drop Fixes tag; the STATUS_8TO11 double-clear is an
  irq-thread logic bug not attributable to a single introducing commit.
- Patch 16: change approach to publish *sdw_ctx = ctx before
  sdw_amd_startup() and reset *sdw_ctx = NULL on startup failure before
  calling sdw_amd_exit(); update commit description to match. With this
  ordering *sdw_ctx is visible before amd_enable_sdw_interrupts() so the
  IRQ handler window between interrupt enable and ctx publication is
  closed.
- Link to v6:
https://lore.kernel.org/linux-sound/20261117070906.803139-1-Vijendar.Mukunda@amd.com

Changes since v5:
- Drop patch 10 (return response on IMM status cleanup timeout) and
  patch 11 (clarify bad-state guard poll omission in IMM_RES_VALID
  path): dropped after review feedback.
- Patch 2: rename disable_oe to needs_schmen_oe for clarity; update
  Fixes tags to cite ACP 7.x introduction commits instead of the
  ACP 6.3-only refactor commit:
  commit 2c0ae8ef1e5e ("soundwire: amd: add support for
                        ACP7.0 & ACP7.1 platforms")
  commit 34b1cb4ec286 ("soundwire: amd: Add support for acp7.2 platform")
- Patch 4: use "POWER_OFF_MODE runtime suspend" instead of
  "wake-armed runtime suspend" for precision.
- Patch 5: add commit description explaining why the early return
  before wake-arming is correct when amd_deinit_sdw_manager() fails;
  update Fixes tag to commit dcc48a73eae7 ("soundwire: amd: change the
  soundwire wake enable/disable sequence").
- Patch 8: update Fixes tag to correct commit SHA.
- Patch 9: drop dev_err_ratelimited() calls for ping status timeout;
  the error is already tracked via the cache introduced in patch 10.
- Patch 14: update Fixes tag to commit ed5e8741b8db ("soundwire: amd:
  refactor amd soundwire manager device node creation"), which introduced
  the partial-init startup sequence that makes the unconditional
  pm_runtime_disable() incorrect.
- Patch 15: add WRITE_ONCE() for all stores to interrupt_enabled and
  READ_ONCE() for the load in amd_sdw_irq_thread(); restore
  interrupt_enabled in the ACP6.3-specific wake-re-enable block in
  amd_suspend_runtime() POWER_OFF_MODE; guard IRQ work execution
  instead of scheduling.
- Patch 16: simplify to single-problem description (ctx leak on
  startup failure); remove the concurrent IRQ handler race rationale.
  Two ASoC companion patches addressing the IRQ handler NULL dereference
  window (adata->sdw dereferenced without NULL check between
  amd_enable_sdw_interrupts() and *sdw_ctx assignment) have been posted
  and merged in Mark Brown's ASoC tree:
    commit 34ea81a7f284 ("ASoC: SOF: amd: guard adata->sdw dereferences
                          with NULL check in IRQ handler")
    commit 41e06aaef9c0 ("ASoC: amd: ps: guard adata->sdw dereferences
                          with NULL check in IRQ handler")
- Patch 19: add WRITE_ONCE(interrupt_enabled, true) in the ACP6.3
  wake-re-enable block in amd_suspend_runtime() POWER_OFF_MODE.
- Patch 20: expand description to explain the redundant
  amd_sdw_wake_enable(false) calls and clarify CLK_STOP_MODE
  interrupt handling through D3.
- Link to v5:
https://lore.kernel.org/linux-sound/20261107154659.3358223-1-Vijendar.Mukunda@amd.com/

Changes since v4:
- Add patches 1-8 (OEM-reported wake interrupt fixes for
  ACP6.3/7.0/7.1/7.2): pad register macro consolidation, SCHMEN/OE
  programming for ACP 7.0/7.1/7.2, D0/D3 PM helpers, pad teardown
  tracking, missing wake interrupt in runtime suspend, STATUS_0TO7
  race fix (promoted from patch 12/13 in v4), STATUS_8TO11 fix
  reworked to a targeted removal of the clear in
  amd_sdw_process_wake_event(), and ACP6.3 POWER_OFF wake fix.
- Add patch 11: clarify bad-state guard poll omission in
  IMM_RES_VALID path.
- Add patch 15: defer dev_set_drvdata() until after INIT_WORK().
- Add patches 17-18: guard IRQ work with interrupt_enabled flag;
  delay *sdw_ctx publication until after startup succeeds
  (supersedes v4 patch 7 ctx-leak fix with a more robust approach).
- Add patches 23-25: NULL drvdata guard in sdw_amd_startup(), and
  shared-register RMW races in amd_sdw_set_device_state() and
  amd_sdw_host_wake_enable().
- Drop v4 patch 7 (fix ctx leak when sdw_amd_startup() fails):
  superseded by patch 18.
- Link to v4:
  https://lore.kernel.org/all/20261026044507.2310694-1-Vijendar.Mukunda@amd.com/

Changes since v3:
- Add patch 12/13 to fix IRQ thread dropping STATUS_0TO7 when a
  wake event and a device-state change arrive simultaneously.
- Add patch 13/13 to fix STATUS_8TO11 double-clear race in the
  wake handler introduced by the simultaneous-wake fix.
- Add lockdep_assert_held() to amd_sdw_read_ping_status() (patch 4/13)
  to enforce the msg_lock contract machine-checkably.
- Add return response on IMM status cleanup timeout (patch 2/13).
- Update patch 11/13 (fix interrupt gate and work drain ordering in PM
  ops) to also fix amd_sdw_wake_enable() ordering in both CLK_STOP_MODE
  paths: move the call to after amd_enable_sdw_interrupts() so the
  unconditional interrupt mask write does not clobber the wake bit.

Changes since v2:
- Update comment for ping_slave_stat variable description in patch 3/13.
- Split the remove path work drain and pm ops guard patch into separate
  patches (patches 5/13 and 6/13) to improve clarity and maintainability.

Changes since v1:
- Rework patch 1 to fix the u64 return type properly via out-parameter.

Vijendar Mukunda (23):
  soundwire: amd: consolidate pad register macros into amd_init.h
  soundwire: amd: program pad SCHMEN and OE control for ACP 7.0/7.1/7.2
  soundwire: amd: add pad ctrl helpers for D0/D3 PM transitions
  soundwire: amd: track full pad teardown across suspend/resume
  soundwire: amd: fix missing wake interrupt and group wake-arming calls
    in runtime suspend
  soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous
    wake
  soundwire: amd: remove STATUS_8TO11 clear from
    amd_sdw_process_wake_event()
  soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF
    suspend
  soundwire: amd: fix SDW command timeout return value handling
  soundwire: amd: cache ping slave status to avoid spurious disconnect
    on timeout
  soundwire: amd: assert msg_lock is held in amd_sdw_read_ping_status()
  soundwire: amd: fix work drain ordering in remove path
  soundwire: amd: defer dev_set_drvdata() until after INIT_WORK()
  soundwire: amd: pm_runtime guard in remove path
  soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
  soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails
  soundwire: amd: propagate amd_init_sdw_manager() error on resume
  soundwire: amd: drop amd_deinit_sdw_manager() in POWER_OFF suspend
  soundwire: amd: replace >= ACP70 with explicit switch/case in PM paths
  soundwire: amd: fix interrupt gate and work drain ordering in PM ops
  soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()
  soundwire: amd: fix shared-register RMW race in
    amd_sdw_set_device_state()
  soundwire: amd: fix shared-register RMW race in
    amd_sdw_host_wake_enable()

 drivers/soundwire/amd_init.c      |  76 ++++--
 drivers/soundwire/amd_init.h      |  18 ++
 drivers/soundwire/amd_manager.c   | 376 ++++++++++++++++++++++++------
 drivers/soundwire/amd_manager.h   |  10 -
 include/linux/soundwire/sdw_amd.h |  15 ++
 5 files changed, 391 insertions(+), 104 deletions(-)

-- 
2.53.0

