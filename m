Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505369;
	b=gUVoCywtl23ek0GbXqURpx/l1lMud11byE+SskMoUJpZsd+avuj19+vC3NzuHzistqZA
	 Pn+CTsfauQMDOzSvJspvOgdYtQ4vkNTJHAzn1FFjTpZRneEcpc6Jw+iVwUwgvVN490ErZ
	 vdsgj3pSdpwX++UDkv33+lwFKl5xObrLUu94kaKA9Eee3zhM406NbADDrPdxgcOH3YTYi
	 7ib5C/y+cZTRKdWG2ciceosRPqMnS+zPZve5T27Irtpq50ViPpLhIjj69Al7V459F+MEV
	 vRQ1vOQHL9Mr6rTXWCz2PmCYWooMKlN84+zSK/CuN+nn+SDO4IDad0QmiOB7Ymig9Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505369;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=rCs3DtPLjWB7npjmHSUJurMZsmUV787+vqCpxb73mqU=;
	b=2dsdZbSR1t2gTFXtsnMWNw+tNPeQSYAh7DIzxfMSX9hbhrjYWTk82lYaOnKX3Nx9tkF2
	 M7+vIxVsmn0ZPTEmBtphQDAKVKB30oz8gkMHX73/Br4gaCCizadPLjjO1iouRWCpEJQwZ
	 dy1e8nBxkNG8xl6rbARWqBCWN4CWpdZRA6wnnAyTj9xuNwUQVk9MRVoVY80R+RpbqrwIg
	 16Zev0k/pa1j077NgodyIUaS5lDMLJGKJVXXpxPVjj/DLCbL84vXxNCycJmoV532cUBIX
	 azGRk4HF7jhIwzfXBb0PSfeRxe04r/lm6Lcl0IO2mdKXNtjtDk5xA3EU2CHZaRgUGUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cEydanps;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E8E606A338;
	Thu, 17 Dec 2026 11:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E8E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cEydanps
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRSWv7x1incm+MIXycGQASGtMiHLu1Td68fvqGCrZxhNO69+opGwsYhVcdDcc7hUlIuIaItn6hnxDVw0kmJtFIW+bemJWoaI5eG6Ey66Mgk3vtY5WAYycRyBrpwuK0/WirbAKTBh4Qo7goFRx6ENvGxXNNDUVH3b6ltJZEhrjFzMihh6bRLKALmkaau98+lzsOzC7m3+PJ0W/4dUrIHbST5Tg2LAEQK0KdHBYgr7MkZyKBfeQFVzJYtG4hFr4ICB9OtwmK4FWv+8DF3T25/815c+0WYX3UPTpovXtQu1S6KkbvAzC/LoQf2rKz6vRGuh3RBw6bLvNvH1YEFnKch1Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rCs3DtPLjWB7npjmHSUJurMZsmUV787+vqCpxb73mqU=;
 b=Q+pmJYDaT9Ql0X4JhfjMxD7/grhy6J3av7fVhcQXGJze0wdnF+p6/4IfrkT34fC+NJ6m+hFnGtoZTUSVwfRDqE0VnQNmfBjrPCmjz8+RrZGAKIeQBQZTGO0Ryj7a34OmkLwEV+LtrXw3JNp5OgBcy1GLmieTC+spjFC7SwUoX6U37S8g/3KFxBJ3I4JKsE5twRe/6n4rLBTEHuKRRZ8LRXaRrvTF/7SK8IDaDRWrW8/Cemnpt+PmJ4wEF6Wtsbaau5gut27FHDIZyY/Duqxon7PtceliKOYX03pncIeMIs1pPcWzkqdqKxYWF8dZHHMSJbfkmY93Dbqj3WPYQSzXYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rCs3DtPLjWB7npjmHSUJurMZsmUV787+vqCpxb73mqU=;
 b=cEydanpsFtha3sCS+d3wWyw9D4z/kSiFJzpYmZmN/ZfMuXpmNQMprdWdwoSeUVGrUCjPkMFZYLbVdKUqVAp7eq5LsVsZ2wgdD5XIz0qvsuLyYsfK43eHMecfXsJ4Bja+90XAL6NDXtA9+dV1BegKnouSjj5mddfwpXqujvQGirY=
Received: from CH2PR03CA0007.namprd03.prod.outlook.com (2603:10b6:610:59::17)
 by BN5PR12MB9540.namprd12.prod.outlook.com (2603:10b6:408:2a8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:02:45 +0000
Received: from CH1PEPF0005BD61.namprd02.prod.outlook.com
 (2603:10b6:610:59:cafe::94) by CH2PR03CA0007.outlook.office365.com
 (2603:10b6:610:59::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:02:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD61.mail.protection.outlook.com (10.167.244.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:02:43 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:02:43 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:02:43 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:02:39 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 01/23] soundwire: amd: consolidate pad register macros into amd_init.h
Date: Thu, 17 Dec 2026 16:25:43 +0530
Message-ID: <20261217110108.3531886-2-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD61:EE_|BN5PR12MB9540:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b0801a7-f1e4-45f6-810d-08df5c2d46a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ee1AEO31RPHufOd19dekbWKy9lzRXBxiXiVgjYQoDiP3pdcuNyBwYsgnCi99BPcI93qwue0xAXPVOPugEsHjhVrtO9/BNZyzAFIU1Fmna99llnzto9OH91ztY4pDmSH6GzdjAHJxpJjEjbfZbKd7U2Z+UzKYq7XmGHN0o1+b7A4/Uc54j4oxkATtX/rtkf1LJYMLndhKE8Si0no4WOj0/VPb6KPnFPj2zDVdcDVzpuSI6Lb0FKxQYcQA3JPsjGJUapLhYX6f8HXC8AH2K0r+fGcnFaTEbeSDl5hxrOB3BINjWjEQ+BNrDOqMl3kF8M/zn/RcdedlJQ8kyP49c7BouGVHKhl5rYEYsm8a127OsO7dtVRKx1ng6/kVdQSLi7f741Lz/wYPcFUa3hHAcPPt2el8Geghv2oNFQ6+2dX3qATDYTEUfyY+z2+fK2sFuC9bVNsRS+6V8wD2rTmvufGQl3x0Q3DWPTuvKAzKFMeOzDTlNuCJ/1XBtGkN0TMXUmzTr+cDfyBOxjt+jpxeGXtFlh6XzV+5PI5LhJR1lHbs4VbytxV+fEl8PN7uzA5nok1q8BoCJFPSXElbYiEi/T14WMZ73fturSRZuHrc/R4j/LykGT4xVNa5o/b+KaTV+8WhdcFB5yogyEEgF111yE7va5o+kWfYtaB3QBufuGQSkSVzUVUAjOAacxJLtmS/qNKTryYUnHTFU29otIpty/0HkA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B4d29vl++jrs1zCfXYaQQhTj1iBRs7QkoYv7hOCafFLDEDettCFI7jScle1Sh0NH//QQc3CmsPzzD7a0ydlf+E4CTOaHQeZqpkYp9fYzevqDrw6omouBWRGNAhB+LG8SDIlkdFHrdSrruGXXCDYLzL7eYcpF36sJKhpU1WEDD2o7Ejivr79Q+6E9+iG7X72l6hbo9FATkIr4Fn+9wZPAfuRmTd5Nef+d51r26r8vi0SEoi+ylQ6tnzFcGAYvPZP5WsEdsx0EII3GfT8i8eAEI4o+jl2XaJEUjbv0Okgih4vije5nWZSNTWqpw3G2UsEvh6eU0hdseA6NPN7MNJvMA7o5DRGM3hqyIMlFlq8IoVk7Vju4bju9B5EhQyb0/I7Om/y5mWP9rdhg6YC+FnN/11/5rtvkWM2a2IVOLxYZ+keuqCq9PEb+j/38YRO+Em6l
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:02:43.7855
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b0801a7-f1e4-45f6-810d-08df5c2d46a1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD61.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9540

Move ACP_PAD_PULLDOWN_CTRL and ACP_SW_PAD_KEEPER_EN from their duplicate
definitions in amd_init.c and amd_manager.h into amd_init.h, so a single
canonical definition is shared by both translation units.

Drop the eight stale AMD_SDW{0,1}_PAD_*_{ENABLE,DISABLE}_MASK definitions
from amd_manager.h; they are no longer referenced anywhere.

No functional change.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_init.c    |  2 --
 drivers/soundwire/amd_init.h    |  3 +++
 drivers/soundwire/amd_manager.h | 10 ----------
 3 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
index 8e419ddfa516..b4f45bdf3c17 100644
--- a/drivers/soundwire/amd_init.c
+++ b/drivers/soundwire/amd_init.c
@@ -16,8 +16,6 @@
 
 #include "amd_init.h"
 
-#define ACP_PAD_PULLDOWN_CTRL				0x0001448
-#define ACP_SW_PAD_KEEPER_EN				0x0001454
 #define AMD_SDW0_PAD_CTRL_MASK				0x60
 #define AMD_SDW1_PAD_CTRL_MASK				5
 #define AMD_SDW_PAD_CTRL_MASK		(AMD_SDW0_PAD_CTRL_MASK | AMD_SDW1_PAD_CTRL_MASK)
diff --git a/drivers/soundwire/amd_init.h b/drivers/soundwire/amd_init.h
index 5e7b43836a37..106852464dc7 100644
--- a/drivers/soundwire/amd_init.h
+++ b/drivers/soundwire/amd_init.h
@@ -8,6 +8,9 @@
 
 #include <linux/soundwire/sdw_amd.h>
 
+#define ACP_PAD_PULLDOWN_CTRL				0x0001448
+#define ACP_SW_PAD_KEEPER_EN				0x0001454
+
 int amd_sdw_manager_start(struct amd_sdw_manager *amd_manager);
 
 static inline void amd_updatel(void __iomem *mmio, int offset, u32 mask, u32 val)
diff --git a/drivers/soundwire/amd_manager.h b/drivers/soundwire/amd_manager.h
index 88cf8a426a0c..98c814d5d7cd 100644
--- a/drivers/soundwire/amd_manager.h
+++ b/drivers/soundwire/amd_manager.h
@@ -11,8 +11,6 @@
 #define SDW_MANAGER_REG_OFFSET				0xc00
 #define AMD_SDW_DEFAULT_ROWS				50
 #define AMD_SDW_DEFAULT_COLUMNS				10
-#define ACP_PAD_PULLDOWN_CTRL				0x0001448
-#define ACP_SW_PAD_KEEPER_EN				0x0001454
 #define ACP_SW0_WAKE_EN					0x0001458
 #define ACP_EXTERNAL_INTR_CNTL0				0x0001a04
 #define ACP_EXTERNAL_INTR_STAT0				0x0001a0c
@@ -180,14 +178,6 @@
 #define AMD_DPN_CH_EN_LCTRL				GENMASK(2, 0)
 #define AMD_DPN_CH_EN_CHMASK				GENMASK(10, 3)
 #define AMD_SDW_STAT_MAX_RETRY_COUNT			100
-#define AMD_SDW0_PAD_PULLDOWN_CTRL_ENABLE_MASK		0x7f9f
-#define AMD_SDW1_PAD_PULLDOWN_CTRL_ENABLE_MASK		0x7ffa
-#define AMD_SDW0_PAD_PULLDOWN_CTRL_DISABLE_MASK		0x60
-#define AMD_SDW1_PAD_PULLDOWN_CTRL_DISABLE_MASK		5
-#define AMD_SDW0_PAD_KEEPER_EN_MASK			1
-#define AMD_SDW1_PAD_KEEPER_EN_MASK			0x10
-#define AMD_SDW0_PAD_KEEPER_DISABLE_MASK		0x1e
-#define AMD_SDW1_PAD_KEEPER_DISABLE_MASK		0xf
 #define AMD_SDW_PREQ_INTR_STAT				BIT(19)
 #define AMD_SDW_CLK_STOP_DONE				1
 #define AMD_SDW_CLK_RESUME_REQ				2
-- 
2.53.0

