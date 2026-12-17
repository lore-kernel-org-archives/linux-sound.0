Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505995;
	b=lLQ2nG3zzbmHimz8ENhT8W27AW8Kwa7hBt3G87qowciIav0yF5nQDMGXpmo4gchSVhOu
	 GeksO19f3eA8sXSYSMU4hMZCLgdzH9f5On6gecgDrcbiIxVLX4ieZxjrouyxckjOUOJ7a
	 bpP0ELr5Oj5iZFUW6s6dj2qfk+wHn5h0AFO6B62kYJX1S4ywcPH5bDfAgHfw90VWpPhes
	 glUhk6l/Xtq7s6DSWRbQpIrZb0/4vTTk5Z+2XHLVSlEZpCGSDNZE1oPzCsBPsjM+/N3M4
	 naYobTtxj8kwJMRBso7NGY88XTrI2U33zoJxTsfiyzEWECBG+ZnYh35Sl/HuVkQlNAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505995;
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
	bh=7usbGnQZLtXR7cBni2cZ+dXl3vfILKQiOOEYz91lzko=;
	b=VhjW98DocEVbaK8AL48afWhnBoI7aEALvT1dyINf7C/a5qW550VUYKnT900r/mZLt+tU
	 Qj7sPaodvXcQcBkIz97U/OePHrPEDhnRanf+SSJmKo02kYzgWI2XR0lCJlTscoKr5BTx5
	 yuKTDY5PabU5KM86GlIRnM6ZJO1Hyntz23borqIOqPinXAGlfUwG8IV5ytx3CBNCS6W2n
	 lfs3R7Bx4YB+kbAZXPpaMPEGqWlnjqr8wh732Ij64tGp1qMyaKtbXeKpjLyHZMSjdpAzt
	 ssO3bIsAHMoloN9ulXYTiXc3LVNadB4GX+MlL++HGJocF+R8LGuLWbmSV/mkoKw38jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1M7XO3pi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.47
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012047.outbound.protection.outlook.com [40.107.200.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B0B606A336;
	Thu, 17 Dec 2026 11:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B0B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1M7XO3pi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oyi+xIrBbJEi7zU4ixPD1rxfsk5UmaROU6gWAbnPbz7ngXQ9t3fEaGMZm0yHBtkP4QiNPb55eVykTaO7vY3CYdhL7/xJGU7cCwlLQ7RWA/0lcMESAvPbbJz0w+C5IuHFGHluH3VEPH4wlTrhcVQ2Yzgxw8u1Diy/uzKAMAIil8Qe736prTbhTGByV9j65WovodsEpTP4PFMTjNHwaDaKwQX8k5P6F0xGEppDdEBrYMymAzQyhbaHy0EpqL9wYi9+8oMFm0QslKQLjqk1VK5whqkWJAGJYp0cBtS4r7411+1DIDDi2PdYoM8ZFQjT74YJQ4H87v4Vge7IualaRLQDng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7usbGnQZLtXR7cBni2cZ+dXl3vfILKQiOOEYz91lzko=;
 b=PeOIHZiopkvjbCdFAo6OoCsysymxkG4QWbDF5OEActm32cz7SMq4Feov1pJBCkQaNHonThm5nV688rK2C8T47oQW82men97x0zorlbAvemtKyGbUa6srj0ZunrqJtMWx9VrOtVnpLL4Qzls98eVygbFIdvTlLOsbqdEF8znZLMak/DSrdk4u1ara4mE6cQufPJOnUTM82PhkAOGcvSDwUHxTEzXdC8X8qTveK+qPLVmp2Q1MiTV1/UtbzwXNCKgLqDdUP/nCK8BebJmqXrogzAd11FYFRGHxs/RpsVDvjVlTr+zD2OLtZhdxCZy3gVMz1xip/cYU+fyM2Ow2bj/Wjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7usbGnQZLtXR7cBni2cZ+dXl3vfILKQiOOEYz91lzko=;
 b=1M7XO3piplueCA/Fs47kIyvn6Sl1QMRyY+a3jC+WCkA6JxcEZJcG146S2lTCA2Sxkml0PF8rb7zlWxs2kySxIbtRE0ydShY4xvxiuD5rEYi6B9oiLYuRFlLyYbXDos3KqmI+7nklB3cRI/rBZ3aMr4nEj6H5jZSb051ecMQKDA8=
Received: from BL1PR13CA0353.namprd13.prod.outlook.com (2603:10b6:208:2c6::28)
 by SN7PR12MB8146.namprd12.prod.outlook.com (2603:10b6:806:323::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:13:08 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:2c6:cafe::51) by BL1PR13CA0353.outlook.office365.com
 (2603:10b6:208:2c6::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Thu, 17
 Dec 2026 11:13:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:13:08 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:13:08 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:13:07 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:13:04 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v5 00/11] soundwire: amd: introduce hw_ops dispatch and split driver into revision-specific files
Date: Thu, 17 Dec 2026 16:40:11 +0530
Message-ID: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|SN7PR12MB8146:EE_
X-MS-Office365-Filtering-Correlation-Id: e308de72-3dca-4ec7-c6b7-08df5c2ebaf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|18002099003|261028144727099003|10067099003|261102124527099003|261021123027099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261022113327099003|261026121527099003|261102123227099003|6133799003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	rdYY6CeXNyOPS2XpWCyT+v87GQC4/DrXDjBJCdKsYpxXU9qVca28b++9z7uaZSFSaJOOPqwHaDPjs5wi94cRobiFXPa2HLbZRh4eR4dlZHdS0RNCugzbIsQO8MRxxmG9zk/8ichG9e9FsovQhi1WGa8IagpQn95ttwbqILpJJV+NF24nUMD3CzQF8LvmkJLZE7P7ZghSevzfMq9i8wIrIAiTpVU8r0XPFy8kjtmW/d2U2wh6Gfo0sntvqixVdoQ525EW/46Mi+5+zqtcYU4wpW6DmDFG2u4MpNv+Gseh74PSuAOZsKnMcMQjLtgKcC33VQpbiRzRwYTlLbR5aJgTEmjYOKwkOkZV+cSYosHG6Bz7h+WdgJZ0QGdEPWNoboB8PPgTuWHpRM+0JeuJOwHppNFnZqWX/s3/S990PAV87dESnirMT07L06gXJeIEvIhhBbXTMJ4ndxuaFBZItvt4DcRHkgl7gCO1JYzn92KVIQa/rHAvAV/DfWYEG262PcVAcxn6EUdey9VE9Ud1zj8se+iXM6ZV8NRqGhX5EYrFBJCZoNMpF/vJhfwnyYqjcxJixp6T57sv/NK29SDK70Z3umH5ONYoIHoIDT0nLooUy+U15u2hsy65QuTdH6K6jZJ2EWs//72LKBMV+enhLoSo5w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(18002099003)(261028144727099003)(10067099003)(261102124527099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261022113327099003)(261026121527099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	k1U5r8a5u0riVfuz28sk9x4Fvn7vtsz23ghp15UY5Jz3gBpFSOi5KV/1fPWLRX08kxw11t27sj7z3DocCrw4upBs2gumST51UgPifIkUAc3OH0dmE8cBFOl4TJmO+dwpGasovgmcoHUGwskjK7PKRQynDuneSPNZK1PfANXyKDiBJK1e06E67D4ZI4tlhmtd6VVz8iptfdtFnPh6OzrZidiraAVSgLyn5cjN4af9lCkyaEewRUFUWP4DmCmtBKKoAFPwboIqxjkdCuXX2K7y8QkuPe889SS7M5nmOa/HvL0aOzAn36X/gYE6/yZM2GPWaCM3BWzHOIRtiBm3s4/V2vmpVeci/WgnYYTtHmEHFPJ35WNJiTHAUbUEAM7A23LM3UTgAbEGPSfzSIj7Uf3Jf5TWGknGisqMRKM6shSvd4WYT28UQZ/O9izFrPBn0zEx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:13:08.4507
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e308de72-3dca-4ec7-c6b7-08df5c2ebaf7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8146

This series refactors the AMD SoundWire manager driver to replace
direct calls to ACP6.3-specific hardware functions with a
function-pointer dispatch table (struct amd_sdw_hw_ops). The goal is
to make adding support for new ACP revisions a matter of registering a
revision-specific ops table rather than scattering switch/case
statements across the driver.

The series also consolidates probe-time revision-specific assignments
into explicit switch blocks, replaces fixed-size arrays in
sdw_amd_ctx with dynamically-allocated ones sized from the ACP
revision, and cleans up a few stale symbols and redundant
initialisations.

Background:

The AMD SoundWire IP block was introduced on ACP6.3 and is shared
by ACP7.0, ACP7.1 and ACP7.2 with minor register-level differences.
The driver previously used a flat, hardcoded naming scheme
(amd_sdw_*) with no mechanism to swap hardware implementations per
revision. The amd_acp63_* prefix and the hw_ops dispatch table
introduced here make the per-revision nature explicit and provide a
clean extension point for future platforms.

Changes since v4:
- Rebase on latest next branch.
- Link to v4:
  https://lore.kernel.org/linux-sound/20261117071927.830373-1-Vijendar.Mukunda@amd.com/

Changes since v3:
- Rebase on AMD SoundWire fix series v6 (23 patches) in place of v5
  (25 patches); all context lines and base commit SHAs updated
  throughout.
- Patch 6: expand @suspend_runtime comment in struct amd_sdw_hw_ops to
  describe how it differs from @suspend: runtime suspend arms
  host-wake interrupts so the hardware can wake the host, whereas
  system suspend disarms them.
- Patch 8: drop dev_err_ratelimited() from
  amd_acp63_sdw_read_and_process_ping_status() and
  amd_acp63_sdw_read_ping_status() for ping-status timeout; timeouts
  are already tracked by the cache introduced in the fix series.
- Patch 9: keep amd_sdw_fill_slave_status() static in
  amd_manager_common.c; remove the declaration from amd_manager.h
  (the function is called only within amd_manager_common.c).
- Patch 10: use local dev variable in dev_err() call consistently with
  the rest of the function.
- Patch 11: drop the second switch/case block from
  amd_sdw_clock_stop(); ACP_SW_WAKE_EN is valid for all supported
  revisions so the wake_en_mask write does not need per-revision
  dispatch.
- Link to v3:
https://lore.kernel.org/linux-sound/20261107161345.3411491-1-Vijendar.Mukunda@amd.com

Changes since v2:
- Add patch 10: guard DAI PCM caps by acp_rev in register_dais();
  replaces bare stream->rates and stream->formats assignments with an
  explicit switch/case returning -EINVAL for unrecognised revisions.
- Add patch 11: guard clock-stop register access by acp_rev in
  amd_sdw_clock_stop(); replaces open-coded accesses with an explicit
  switch/case returning -EINVAL for unrecognised revisions.
- Patch 4 extended: also rename pad control helpers introduced by the
  fix series (amd_sdw_pad_ctrl_supported to
  amd_acp63_sdw_pad_ctrl_supported, __amd_sdw_oe_update to
  __amd_acp63_sdw_oe_update) to the amd_acp63_* prefix.
- Patch 8 updated: rename amd_enable_sdw_pads() to
  amd_acp63_enable_sdw_pads() in amd_init.c; the CLK_STOP_MODE path
  in amd_acp63_sdw_suspend() now gains the same interrupt-gate and
  work-drain sequence present in the POWER_OFF_MODE paths;
  amd_sdw_host_wake_enable_by_rev() is called in CLK_STOP_MODE to
  disable wake signalling before clock stop.
- Patch 9: commit message reformatted as a bullet list for clarity;
  amd_sdw_hw_init_ops() dispatch wrapper documented explicitly.
- Rebased on top of the AMD SoundWire fix series v5 (25 patches).
- Link to v2:
  https://lore.kernel.org/all/20261013100306.2921771-2-Vijendar.Mukunda@amd.com/

Changes since v1:
- Patch 4 subject updated: "rename hardware backend symbols" (covers
  functions, op-table instances, and the register-offset constant)
- Patch 6: removed the forward reference to "subsequent patches" from
  the commit message; dropped WARN_ONCE guards from dispatch helpers
- Patch 7: commit message corrected; #include <linux/workqueue.h>
  addition dropped (available transitively)
- Patch 8: amd_sdw_hw_init_ops() now uses a static const
  struct amd_sdw_hw_ops instead of devm_kzalloc; amd_sdw_hw_init_ops()
  moved after amd_sdw_manager_remove() with a forward declaration before
  probe to resolve ordering
- Patch 9 (new): splits amd_manager.c into amd_manager_common.c
  (shared revision-independent functions, analogous to cadence_master.c)
  and renames what remains to amd_acp63_manager.c (ACP6.3/7.x register-
  level backend, analogous to intel_auxdevice.c)

Dependencies:

This series applies on top of the AMD SoundWire fix series (v10,
23 patches) posted at:
https://lore.kernel.org/linux-sound/20261217110108.3531886-1-Vijendar.Mukunda@amd.com

Vijendar Mukunda (11):
  soundwire: amd: rename AMD_SDW_MAX_MANAGER_COUNT macro
  soundwire: amd: allocate pdevinfo and sdw_pdata by ACP revision in
    probe
  soundwire: amd: allocate sdw_amd_ctx pdev array dynamically
  soundwire: amd: rename hardware backend symbols to amd_acp63_*()
    prefix
  soundwire: amd: remove unused AMD_SDW_MAX_FREQ_NUM define
  soundwire: amd: introduce struct amd_sdw_hw_ops dispatch framework
  soundwire: amd: dispatch irq/work handlers to per-revision functions
  soundwire: amd: populate hw_ops and wire all call sites through
    acp_*() helpers
  soundwire: amd: extract shared functions into amd_manager_common.c
  soundwire: amd: guard DAI PCM caps by acp_rev in register_dais()
  soundwire: amd: guard clock-stop register access by acp_rev

 drivers/soundwire/Makefile                    |   2 +-
 .../{amd_manager.c => amd_acp63_manager.c}    | 936 ++++--------------
 drivers/soundwire/amd_init.c                  |  54 +-
 drivers/soundwire/amd_manager.h               | 259 +++--
 drivers/soundwire/amd_manager_common.c        | 809 +++++++++++++++
 include/linux/soundwire/sdw_amd.h             |  11 +-
 6 files changed, 1238 insertions(+), 833 deletions(-)
 rename drivers/soundwire/{amd_manager.c => amd_acp63_manager.c} (53%)
 create mode 100644 drivers/soundwire/amd_manager_common.c

-- 
2.53.0

