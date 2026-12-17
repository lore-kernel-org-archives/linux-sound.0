Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506262;
	b=cyjDimKAVwtRs75DoGDSGZrvKKYcp/xgPX+SHVlkf++ylCV5pGzmmkbshkVCL9N3abeT
	 0l/wMbzA0La/bWMlxhjNKI/06BTzUDBabx2d+4mV3ulbjt7VhhlZTZvZv/mJ7GLz0ZTP9
	 dLpg7JzkmzRM1qxBwsjnR7OBQ+pc+w9Ucfa9If+HGibIQJFbu8oum7zSlBJBG3kvGSf3n
	 Qy0jSca4OJYcdm+84jj/dPCXVlyu5GiNGIufRg3qkF1i+N4O8rN/wAKvmXeJE5jYYvuw4
	 Ziq8UaZ6WDkoEOWBy2I4TJsPk7lVvoudYwD2UKk66H8C9+zjbiohOQc5vYkxDfznZYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506262;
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
	bh=sGC3ldkyAoPMsa5X8TeWol9rVVkxDY8oL3mg6HrglEc=;
	b=QaRyFtxv4vPKanNZN7bLn6fiZgvF61nDviX0kGeQoI8PGYayskeb8OPqKX1JXU8ljhyM
	 Jo6lOLbEAQzYICdrcNc8ro+blncnyFmczpT18S4Ljy7qArJYFZTii9ot5TSEJeoGU/1zj
	 RqV5HNP/+T0/FTe05TSD6kY01zNKHUY1IE9VB9qmNsQh8OT1NTHfUz9kFzmW0Yse9v2jz
	 0CIIiAMlk/4K4LA1DR4uRFaYheEbsh1kH74DF0iNL7RP8Yxqwx09WrSDDSV+kMwNt0LlO
	 vj1zB1mgHMG+QQG8z/vYJlnrsVAZeuvW91OM+2UexviuAR5X0GTLu5uvNSQr2XP+y6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="NM/OrSLh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.33
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011033.outbound.protection.outlook.com [52.101.57.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69648606A329;
	Thu, 17 Dec 2026 11:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69648606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NM/OrSLh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MiDc93GWsfe1OVaDMw7harzhvAy4OFFncxdUKBFITg1x8C49PqF8VgzjH/ik7cRfVeqMglCamRJwFginToaui77MIRjFVFG3SC2BOIftIUTzAxdjgtNx/ggOQVtnsWXgYuSvZIlQBAyhgs83fmiXPpATAQYsCW6qOa1Sdu4za0PB+wEGeBbCTdOeq76BeB5pUWLHgdEGbAkkfboAF5AObm9n8D/reu6y5OCbZXa0pRW+a6AbJPFOMK7c6bMJvjBmGMQSGRBaVSWSSSZHA1Jo313z3p6x9lIPlhoNz4BJ9RkNhUtHa+wcPVXfNhV4SavXudHh9x0OwPnOj0lBi7ETnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGC3ldkyAoPMsa5X8TeWol9rVVkxDY8oL3mg6HrglEc=;
 b=Snn+lGUvswAhXC3CYp/8mZt8XuR0hGPFTZhlXbadw2eoJb9AOl+fE3btIAejihzSjqBWNTI1GOqdU4A5/wHfnXYw8ey2FwsmeavdVkYScH3c7gEDUSJHJAT8c8UU683BywnkHrGcK0RmHLxfRfwtGZ9LXWFtKdpGISLy5DLINHk4fyZFOZVITVGp816qEufXEZuPrIvBkVRHILrE7YGXsRGzDChkvJ1J3qYMdWtVYXSdKeh1FH5YomDEkXr4KgwSYI0OvwZ/aluUQU4URHcvieMZJn0u/0qRyRpMJC6zT1j4CjAPqt7dsuyviP/xDElvWdb+G5VnJhoULO+XsQ5pMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sGC3ldkyAoPMsa5X8TeWol9rVVkxDY8oL3mg6HrglEc=;
 b=NM/OrSLhaOO+oFEpupwzDkzXpBB/kMzdDnnVoY8FBdIUYc/LAur3AL0EY4qOK1vmqvDhMDoo528D3Tdca7t9bZkV7E80UPvJepPnuH4vJtnFfWQm5R+5tUlupa9rsm9uEdDXD2jr9FNOyPltPtenCUlLuGninWIeCUUDybrPeec=
Received: from CY5PR22CA0033.namprd22.prod.outlook.com (2603:10b6:930:1d::33)
 by DS0PR12MB7828.namprd12.prod.outlook.com (2603:10b6:8:14b::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:17:33 +0000
Received: from CY8PEPF00000051.namprd05.prod.outlook.com
 (2603:10b6:930:1d:cafe::17) by CY5PR22CA0033.outlook.office365.com
 (2603:10b6:930:1d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:17:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF00000051.mail.protection.outlook.com (10.167.247.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:17:33 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:17:32 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:17:29 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 00/11] soundwire: amd: add ACP7B/7E/7F SoundWire manager support
Date: Thu, 17 Dec 2026 16:44:52 +0530
Message-ID: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000051:EE_|DS0PR12MB7828:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f00f260-8ab8-45e6-75d6-08df5c2f58ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|10067099003|261102123227099003|261026140227099003|261022113327099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261102130727099003|261009223027099003|6133799003|11063799006|5023799004|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	8tEixfd1yAA4WGDYxHO+aMOehckXH7TJWxZXz94ticjPRd3l7t3ptZNhRJftkPAcqED3DZ9nM57Ybts5NT80NyHlfWQM8DZh1z2eG24x8EGKn8fs663QKgVJpIH5XoSrJtOEP/WyybYB/R1z1dJBEfCXIaN3DPIc7cOvcwXNcg/Ug8BK8CPhGdEjYKh0XM9EML+VaMDHq7CEs1VkT4Kgur+FcXpq6XyG75uRzOyJYpmq5cbHrEfnLIphwA5CZJ2Md0Qsc6jUAwZJiiEKcJQXaFYPb8D32y3X3ol3nyRMvjzX56bdDlzRFxSnQ4XlYhM8HWxHqYNvLFHTBRYQtLK3nqQI+q0g0seLs3jgCoWp0X+V1D7oJJtXf/1h6NB0+UqC+eL9CPY26PSPeHUOFS2S49J0/v4CDx/i1Xsgk1SuXSngMHy9hU9wm57h/QW491MrCxJoyVjYj/9gB7GJDkqh0Z2PPNi0EaaRk4anW4p5PJbIm0u4VN7Yz01bvSuWUL703t6T51T85ZF7nQmPK5mxgOTyJQdVg8H1nI3T+ddAGgKKvzIIsIAD1D0eG3tWVIjqXDVwbYIVPgwXrbb4ycA3+fAdt5rh2eVFXP3rAcjmcNhWLGV36H1Xb7gnuYgxT4GVSJmBbNyxpyf4KDiC4VvEaA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102130727099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vARH9ApM4HJ+haBeYvnVuUD09SmzioXxueOHpEjEFtwVHm0B3af/WtN01IGBLNU4QUjCPzyT/LT8KgQseIEPZ/uRurRCpvXyCKpm1fZrm4lVa4V7UOBxG5j6kM5hZFSqHaVwnN+1rH7UpCXbY8t8PWypfA5duSOM/DCKVteNxbeyyKXhRG85VZB8t3iMrOYFLtdOXIpZ0Mo3qpM/1+zJ4xAo4VVgmDKW2iPXrAWiycczJmZsYkp7SEphdTg7SDgv5TZv38bS7NsOCHNEy0PTbKHBzwfW6bvLtB5J6nNQafBbzv78T/7SyFOsvquFsz6DHpD2WHO+p6Xi7MHL9BJmXKnRZC7IkEgltZ+rqeQ33u6/UoxARD58wtqOz7aaAJBK1RVZK0G1AErRh3/JrlEhHTaNxRkkSsTQMOxl1K3jB+wYrqx44sJavtAAg8wjpeFE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:17:33.4264
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f00f260-8ab8-45e6-75d6-08df5c2f58ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000051.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7828

This is v3 of the AMD ACP7B/7E/7F SoundWire manager support series.
It incorporates review feedback from v1 and rebases on the updated fix
and refactor series. These revisions represent a significant hardware
evolution compared to the ACP7.0/7.1/7.2 generation:

- Up to four SoundWire manager instances (ACP_SDW0 through ACP_SDW3),
  compared to two in earlier generations.
- Banked registers on the manager side for clock frequency and frame
  shape parameters, enabling seamless transitions without bus
  re-enumeration.
- Dynamic clock scaling with both fixed frame shape and dynamic frame
  shape selection, enabling efficient bandwidth use across a wider
  range of bus clock frequencies.
- Extended sample rate and bit-depth support (48/96/192 kHz,
  S16/S24/S32) and a broader set of supported bus clock frequencies
  compared to ACP7.0/7.1/7.2.
- Up to 22 DAIs per manager with 11 TX and 11 RX data ports and
  8 TX and 8 RX DMA channels, compared to fewer ports and DMAs
  in earlier generations.
- SSP synchronisation tag propagation per bus transfer, required by
  the ACP7B/7E/7F hardware and absent in older revisions.
- Shared per-platform wake enable control across all manager instances
  with software serialisation to prevent races between concurrent
  managers during clock stop.
- Separate wake and bus-event IRQ paths, giving cleaner interrupt
  handling compared to earlier generations.
- Per-revision IO pad pin assignments with hardware-required restore
  order on D0 resume after power-off (ACP7B, ACP7E, and ACP7F each
  have distinct physical SoundWire clock and data pin mappings).
- Custom bandwidth allocation with dynamic frame-shape selection
  across candidate clock frequencies.

The new backend amd_acp7x_manager.c plugs into the hw_ops dispatch
framework introduced by the refactor series. It handles the full
driver lifecycle: IRQ handling and slave status processing, port
configuration, DAI PCM capability registration, host wake
enable/disable, clock-stop suspend and resume, and IO pad management.

Multi-manager synchronisation (GSYNC) is planned for a future series
once the required design work is complete; the existing implementation
is structured to accommodate it incrementally.

Two patches to generic_bandwidth_allocation.c are included: one
fixes the hwidth computation for the skipped block-offset slot
(a correctness fix relevant to any user of the generic algorithm),
and one exports the bandwidth helper functions needed by the new
ACP7x compute_params callback.

The interrupt_enabled guard used by ACP6.3/7.0/7.1/7.2 to prevent
new work from being queued during teardown is mirrored in the ACP7x
enable/disable and IRQ thread paths. The corresponding ASoC-side
patches that guard interrupt_enabled checks in the ACP7B/7E/7F IRQ
handler are not included in this series and will be posted separately.

Changes since v2:
- Rebase on latest next branch.
- Link to v2:
  https://lore.kernel.org/linux-sound/20261117080239.918428-1-Vijendar.Mukunda@amd.com/

Changes since v1:
- Rebase on AMD SoundWire fix series v6 (23 patches) and refactor
  series v4 (11 patches) in place of fix v5 (25 patches) and refactor
  v3 (11 patches); all context lines and base commit SHAs updated
  throughout.
- Patch 2: treat IMM status cleanup timeout as fatal: replace
  dev_warn() (non-fatal, residual bit comment) with dev_err() and
  return ret.
- Patch 4: add missing return -EINVAL after dev_err() for unexpected
  acp_rev in register_dais(); use local dev variable in the error
  message consistently.
- Patch 6: extend amd_sdw_clock_stop() wake_en_mask dispatch to cover
  the full set of supported revisions (ACP63/70/71/72/7B/7E/7F) with
  a default returning -EINVAL; required because refactor v4 simplified
  the existing code to a plain unconditional write, so this patch must
  rebuild the complete dispatch table.
- Patch 7: revise pad_fully_torn_down comment to be concise and
  accurate for the ACP7x context; rephrase interrupt_enabled comment
  to describe what the guard prevents more precisely.
- Patch 11: use WRITE_ONCE()/READ_ONCE() for all interrupt_enabled
  stores and loads; move the interrupt_enabled guard to the top of
  amd_acp7x_sdw_irq_thread() (before register reads) so the full
  IRQ thread body is gated, not just the schedule_work() call.
- Link to v1:
  https://lore.kernel.org/linux-sound/20261108213520.3570680-1-Vijendar.Mukunda@amd.com/

Dependencies:

This series applies on top of the AMD SoundWire fix series (v10,
23 patches) and the AMD SoundWire refactor series (v5, 11 patches):
https://lore.kernel.org/linux-sound/20261217110108.3531886-1-Vijendar.Mukunda@amd.com
https://lore.kernel.org/linux-sound/20261217111137.3576904-1-Vijendar.Mukunda@amd.com

Vijendar Mukunda (11):
  soundwire: amd: add ACP7B/7E/7F register definitions and revision IDs
  soundwire: amd: add ACP7B/7E/7F hardware backend
  soundwire: amd: extend ctl_word_prep to set SSP_TAG for ACP7B/7E/7F
  soundwire: amd: add ACP7B/7E/7F DAI PCM capabilities in
    register_dais()
  soundwire: amd: enable host wake support for ACP7B/7E/7F
  soundwire: amd: add ACP7B/7E/7F clock-stop support
  soundwire: amd: add IO pad enable/disable for ACP7B/7E/7F D0/D3
    sequence
  soundwire: generic_bandwidth_allocation: fix hwidth for skipped block
    offset
  soundwire: generic_bandwidth_allocation: export bandwidth helper
    functions
  soundwire: amd: add ACP7x generic bandwidth allocation support
  soundwire: amd: add interrupt_enabled synchronization for ACP7B/7E/7F

 drivers/soundwire/Makefile                    |    2 +-
 drivers/soundwire/amd_acp7x_manager.c         | 1164 +++++++++++++++++
 drivers/soundwire/amd_init.c                  |  365 +++++-
 drivers/soundwire/amd_init.h                  |   13 +
 drivers/soundwire/amd_manager.h               |  297 +++++
 drivers/soundwire/amd_manager_common.c        |  146 ++-
 drivers/soundwire/bus.h                       |   10 +
 .../soundwire/generic_bandwidth_allocation.c  |  131 +-
 include/linux/soundwire/sdw_amd.h             |   17 +
 9 files changed, 2127 insertions(+), 18 deletions(-)
 create mode 100644 drivers/soundwire/amd_acp7x_manager.c

-- 
2.53.0

