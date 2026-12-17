Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506274;
	b=VdZtnyicWkAxTRs5SipO6Iz9oWsHDMABlIFCfi9q6uxeV1sjBDdQurLhxeFoAT6SMDuv
	 50l80goGaCj+Fnw4R3AM3rNnELapqhJrLEueyhVpI3TX5qljzpYvb5UE/4jcmL4iWLSsg
	 /4cunobLgoXh4+0r3NJEHr4O1ETUk69qawdNXt7t/dbLA6r9uOJeFcyVlvmAHcgm0eD9S
	 PjEiDw/tkkZYGAhyggz5XkYGA6AlUyn+IIf4A9x4Mw51sfrVHfhrrdHHpinoZh49OE95v
	 41ayCUDziq88TQwG6izwSnAWCaaG+904H5m74AAD18kf3cjlNpvVICrW4AWBfZAnmog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506274;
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
	bh=5FIQcdy2UU/4ogqG6+jxfG2I3jtEZWARi9ytZtbyvUo=;
	b=nu9kcOO+HXvQHoOanm5ghpauByTufXg+pRm0zDfUPkvQnQ//JTnOXrjxQMcSXPPAC0iK
	 n4shTAXjKl7w5AAXkQeI6XhodeQcZKHvc/h0FdaZ/3o7oBgr1TCFB9YfaWitCp8pODrwf
	 BH3WcrZp8qD2w9eEdX5sHQR2hVxFCMskAOlbhQjS70dv9GQXSEVudnviFwxzKZdP4g7er
	 /qDZ9ZcUKFPzB47eRqyNBrDXjAcSVGlJywgHMDtFgnaSwKQOJcPkTvOldDbZSJrizRQuD
	 m3+j3hXFmLDmkTlFv322wPa03PuT/k2XeoW2jpHkVtVNYQNWRibwNeWwK/nWVaBOQ6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zlu7U1rW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.37
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011037.outbound.protection.outlook.com [40.107.208.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6F9606A32C;
	Thu, 17 Dec 2026 11:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zlu7U1rW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cYypahiRaBZ3pTgTP9WgGXZ7HKhN2fo4VLPu4PM4lK8KNa8NDbuvD4ar8nD3k7r7pjE0VxarvOgv8oDCPmqtLsklP8ErVNuDcWYYgjaQtgJAzvbLCokUB6RjdUAw2b+VHDpakuJgL+zZJkZAhsIMtgQ0LmPqIkXqXu3EXq0Vd3Yzn3753zDJX3ejW5zinB56hRA51xq2aeARnx6SfVt+h+a029Jo+Od5QksyfCGosxPhqFt+Jx8kW9wuqTyiehL45C2xLXHYF65STvLyZDtLBgtNDI7cxQmE/yA5ioVJRYj1ckpJIDjNy+gFL9GMRgcQ+0xhJT7nTa0wi5k75TQS8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5FIQcdy2UU/4ogqG6+jxfG2I3jtEZWARi9ytZtbyvUo=;
 b=bsNvUQ9Oocfy4fRggTZcjngoMPXPz1lKAJXsOzq9rFDbigzXweF1A65oAXz+0mJCBSM2/jCxQ+JkIoWV6jeE/6NTjOEzcN5TqZ6b/AEQ+Ylah6dIdwMO3015j78+jU3QLtkS3qTM52GQiCpj4pC+/pUy9aqIkhOLnTLQ+95lqNpF07bDBfyhKIRNoXUJnB/7ae43ETboB2NsvtcUfbaue+hS9aFuuWm2rJUBbQB6QkPNrzr7mHChrjxUufcl/PfaFXBweHbGgYh7vR98qERskc5it14aDR18BZadLA1+ut03V1vs0RXrKcFn0U1dAeFJHQqohNWxrMZjyJYG2cVBOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5FIQcdy2UU/4ogqG6+jxfG2I3jtEZWARi9ytZtbyvUo=;
 b=zlu7U1rWODbPwm11L0M0s/6jTKVio7KXdQStlwj/2AgNvGolNLkj/l/S+eMAwLCLLXGejIyN1eYmCx4JHo6LFNojv7TFkGjIRXgjK/yTy3RweMsSljf8lIIv+kVpX2Lm80Y5XqYJ6fmSleRS8No6FbWB3AOLSLLHEq5FvYgd1fQ=
Received: from CH3P221CA0030.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::31)
 by DS4PR12MB9588.namprd12.prod.outlook.com (2603:10b6:8:282::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 11:17:49 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:610:1e7::4) by CH3P221CA0030.outlook.office365.com
 (2603:10b6:610:1e7::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:17:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:17:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:17:48 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:17:44 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 04/11] soundwire: amd: add ACP7B/7E/7F DAI PCM capabilities in register_dais()
Date: Thu, 17 Dec 2026 16:44:56 +0530
Message-ID: <20261217111601.3595292-5-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|DS4PR12MB9588:EE_
X-MS-Office365-Filtering-Correlation-Id: 284332cd-a499-4b60-c404-08df5c2f61ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|261021121427099003|11063799006|261026140227099003|261021123027099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kOBB3Ty3JgTNKGu36Q9mb8GlaDsbHv48MS1yDuIrGuLqUmRxlGSr0rRVjNLK0hFoQs4CtOOVSymeMrh69yHIpd85+kz4MLEBwi1KMW7m8Z1TwYkCPLjsRDAFd0dzX5z04uSfjht34w/SXvcqFbkwt5vGnGbRmtUMVlneOi9oBKZjtul+xzWEDs5R3WY6NErQFuDE1DRoE3xBDGmbk7lCak8V07eJVi4/VdAIXYq3nXG1SNgPOLLRpVzGfQykVIS63KIyoWeaFYx5GaBANubCAVMCRnOkk8VEDPD5NZHCNdsVheL9QubX0MX5RbEd1IynMVg+0kCD4qOocLWgdq+b7dtcN+P7788a3ByFsxUi/wv3t3QXyCpOrxi/BfzJllacJCa8aO4CjaWqstlPgFu4aOwRlRoqYeiCFj98eto7RD0ik+Xko3CNmqeHBjP4G9y+tm1tpn6VOD6lZo44yQndiAjmICAde8+egJx1gAm5vJEH3VFEONN5S6IcFQuXZErG+IxonT16kOfUgOnXqXVg62bcjlyi6YQe0P/ThwBWUz4jsfZHIewuipacVY6REPjLqjgL7CUwXsCyJVFVmI1aSRlhDaVZ0yiwLEWjvX1xb72QmPyzl836SHSaKRTieCKDjDFGeh997brN+oIjQWEoR5f4YqqR3YoaLkAZa53AA/akg2Vu9sGErTghqcts+r7bwICE8gsskTbomSvGJWAFVQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b6iAL+i3VMeAdwP74xV4Pab9I2ekUSFVAl+d1Yynatm1Wfd6zELWBOfPFkjoN5fLxHvoeCfLoJHkXlnP80T85xSMArjZONTuEBJLVZYN7t3IjyYsKlTb9Kbt7+jYKc9Smxp7KvrLbOeVzuXlYgZk4WRxETZZU83AcF8wjidGdttya9NEZFvFIc+0f2R+QBLAksJWigUy5qqquVJ1Pu7GHaT+6f+bXHGYTSGnCjldltOmBVTJilZpifhR9aDqsB0fwHX4wDOCi98+XGkxIroNpSs8L3L/edXE1YmV7nEtRcCWJ/PQ36v3O8ZVtCFR6wh4/h/k4O2tSfy45jFCkBZi1zIc96ZKaqpqfAH3AYlERFMlxiLez9IRNvTxMEveRMLZBQijNgkdqzptqS38WrgUQr+kOQnvwt1kXEgDcnusu9WJYiYwJonTspEUCXj9nn5o
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:17:48.5798
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 284332cd-a499-4b60-c404-08df5c2f61ef
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9588

ACP7B/7E/7F SoundWire hardware supports higher sample rates and
additional sample formats beyond those of ACP6.3/7.0/7.1/7.2.

Extend the acp_rev switch/case in amd_sdw_register_dais() to set
48 kHz / 96 kHz / 192 kHz rates and S16/S24/S32 formats for
ACP7B/7E/7F DAI streams.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
index 4c1765cac1e7..f74ae24912e9 100644
--- a/drivers/soundwire/amd_manager_common.c
+++ b/drivers/soundwire/amd_manager_common.c
@@ -425,6 +425,14 @@ static int amd_sdw_register_dais(struct amd_sdw_manager *amd_manager)
 			stream->rates = SNDRV_PCM_RATE_48000;
 			stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
 			break;
+		case ACP7B_PCI_REV_ID:
+		case ACP7E_PCI_REV_ID:
+		case ACP7F_PCI_REV_ID:
+			stream->rates = SNDRV_PCM_RATE_48000 | SNDRV_PCM_RATE_96000 |
+					SNDRV_PCM_RATE_192000;
+			stream->formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+					  SNDRV_PCM_FMTBIT_S32_LE;
+			break;
 		default:
 			dev_err(dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
 			return -EINVAL;
-- 
2.53.0

