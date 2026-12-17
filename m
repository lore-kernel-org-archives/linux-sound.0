Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506290;
	b=N8zfHL7c9TU6IJQzaIrHPSYSBHD3Mpw/JjzqTw7pEG93UhLDOAGbbe4pzhrs1lyoiWDV
	 EzNYrTYxldU5ImssU71N6wSJqn2nPswJ5jMm/lcdzR6SN3vIDFMNCvHFaIBwNfNsMIo0t
	 1OF0uIzJFbi+Dcowpr83jmJJ6JQKs1hnSq3c1tutWS7GfYGI+S9XIiaeb/Y0ISpnP3d8n
	 vYo+jFqLZ28QhrjDm0f9SKuLZ0MAIJI3AhVQeinD7tkSPqcGi0SwsaiRCxvMbIwuKekOD
	 BoDkQo6RjNWfwmQOgcMn9q/7V4GOHCJwFmMrRkgQ04GTs4g2yVPwQiXLpnOzY7S/5Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506290;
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
	bh=00yBxY85gLixyJNX49vbDs6sYnYBmy7InXOGF21mqUM=;
	b=ns/Z5hdyArlPfshYDFvEpWfi1vg2F8HcLdSuVhTp3WfIEqzummUzEhdbwNRdfRERasLt
	 Y3fKi2IVsXV5fJKlKmF3FqcT++lDBUWIf8Obi1zMjU6+2IVbt/fro99xO0FQ/0learglU
	 hqOI40wQBFiYUzHQ4EzBvP9wKiJUClpYFydzUkuSUq72G3yFUj+J3YoXHcfLxvJ/K42nu
	 p7eIdTR4f4UzmZxe+94CaH0CrDcUy6n6UuB3TvYmkifO/F+Am93PRqL7HMbgduxUuCL2Z
	 fBl7RsB0znSOAW2YA29t/TSqmEBeFmsGTL0wgQ0f2UrnIURBl3eqpfaXm3Jq7Y2tZUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Fy0HPJ2G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.11
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013011.outbound.protection.outlook.com [40.93.196.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AC9606A31D;
	Thu, 17 Dec 2026 11:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Fy0HPJ2G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oc4aOuwd907HKAlrcobnurcPySZmsgXbZyCIzInpx193vmIRluX7xml0tOOb8AyF33E+aSW6fl3TwNz+USiHg11K4juuOx+87e+lmzqFHsjaHI+ylFvPIsNlLj8rW75bTrk6224dtSq8DUkcgWUj2TzIEa7bdywIffkBEU5kSZ8r/stu4L42Oj42wO6JBcnARq5w26Sk3QF3GouV4mrDQ1VTclryfwRRbgZMIO/lKpbu9Bb4CtyHg/garwBq2jzbjvBbxmxtyZzbl2La7mQvIwBopvH4tDA3tJjCp/Wd7D2/aw3QaEptLu0LLJFAI8GPlVyEj+CrtuO7LB8VdtJwFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00yBxY85gLixyJNX49vbDs6sYnYBmy7InXOGF21mqUM=;
 b=tOI9vephFfH1Rc6KnUPszG/K1fRpDKitVJlHMHug0mhI83i6wsFfYnmGcMgPcZTLW48yYoKJokgK/psIjjYA/A8JaymlBsGLL9nJfyP6vSRmqejZkW6rKYpjdaLabaPywf9IyM2BjbIbZfTtaSVZhKKtW/pJkC4LBK4VxJY7OOXofiOEJhcdUxh+m6Z7qPaCvsQuxU09tldWNI6EwTB5J5MQC0TZaPTcMjKl+IWHEUm7K6Os4+HfCWTIr2fcn65bLlS9T3lk0z5N+sxvYWXcS7rOeYXTkbF9TNvSVmmrTFIikTq519UxjQAZrTUcPPfj+l9XTfN/ZcS/r6pwvo2t2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00yBxY85gLixyJNX49vbDs6sYnYBmy7InXOGF21mqUM=;
 b=Fy0HPJ2GvCV0tSnYQIhtKa0IZp4Gedei3s8tIXz+3MCZDlkvLWw3Cd39AoWgS2dbXHvj2a/P1GWTeIpZ2/osh4OuZ6YnHq7tjbTLHABTCDtDMm6qKx0BurAUf0kAecFvPc9dq/OASnqvM0dYLfjn8ryekaPyJNZW/hgdwd4kKbQ=
Received: from LV3P220CA0041.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c7::13)
 by CH3PR12MB9077.namprd12.prod.outlook.com (2603:10b6:610:1a2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:17:53 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:408:2c7:cafe::10) by LV3P220CA0041.outlook.office365.com
 (2603:10b6:408:2c7::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:17:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:17:53 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:17:52 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:17:51 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:17:48 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 05/11] soundwire: amd: enable host wake support for ACP7B/7E/7F
Date: Thu, 17 Dec 2026 16:44:57 +0530
Message-ID: <20261217111601.3595292-6-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|CH3PR12MB9077:EE_
X-MS-Office365-Filtering-Correlation-Id: ae2127fe-397a-4a30-ac4c-08df5c2f64ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	VKERY4tuugrb5ZvIS/1ekPNkgFuwsdl9EyHp2Yt4Rrwu2G1GNHh0aI3GPk5zNEtxmULCt2Dm/2dD+SLBFCIY20zJwmZjLEow3rZFd45ZXrgqlfcQDGtVCGS5B5e11sXesCJvwnEXc7Qa1E9R/9fAvg6brjK7oyTXxELM4w20xC2O/ZeyXt1Rgb9KQYhZ5FP6eo30SiamM64Wu4XTKQpFFi1cAz8RCkBnZD+G8fpf6vdhBP/nJv6BsOeCaD00Si/wp0HhiJMlYG07dsUd5+g5XCjvQQyGcZjRs1Bgcda/6T6N16/EhupPSVVG7Y6t45foz0vR2Db3XnOwM7D3dMhg72/g3uE7RRoFaOYevpjrv3qZ+T4rU2H/6omZBHaIdxO6EahTOP0AItd7ekF+f5h881z4KgAmVdGbsoWBo6jd2czj+//JIJrVKb+lct9GIisnVvmfAOquN8C1xd54S2ZSUIPfDkqvVrUukVxzoOcoAtQN+mZCyvJREniZVMJlBIxr2GL1Ajp9vEnQ3oizfnlH0IBOI+J11mb5i9ilvQdUvIr44/Wm9NurC2NiNomKvU3NH6cHCKWlv+PLet81hOlaVGKt2jz2TS1zlmBMQG63b3FJFCpccuXqzPVQE0qqZbEb30kpNM+ux/xLYsGvZg5iAuVK+a1PFQYTBSAdcH6OR17vCDsxgH3bU3nivL1VDUr5/LhGa+AWel3VvNKF9JeGOA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ai8OrcxMiG34RykbDL626DNJpogfCjOdYdZ1TbknGHaqnc0YjOJklx5/T4Y3x/r3ja0UX+5m0/bZLe3Xw7i0Xs02NGBv0tWh2TnloHdQgFx8XAQ+1GvBvGBLZuAvCdmcMi00ZxY3P02a/M4SiTkSSpqhk6xO1l+7xREM6+q7AfZ/VWfM+Y0WFsuHWsCfpCF3Q4TnQvhgV5UJmHlqZQ8eKLAcAcnTVxiDbSn4LIs/1zlRIyApXPWewONZhUqxJ9rqJzb1YFcRXlwseWGe4fryeV1VjXSFpe4istW6zGYM+4zkh/QESozhgHEGNJVYArDgk0jdyknaa8lHPGlwaANEuBIP5OWaieMY610xU0BvXH6q7xciWrRuAbFreyl61brnsr+D2dyzuHmY9Aaq3azicpjP8Bdf3evR40gFATJaObO9mr002MFSstA07rlHzs26
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:17:53.1789
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae2127fe-397a-4a30-ac4c-08df5c2f64ad
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9077

amd_sdw_host_wake_enable_by_rev() previously had no case for
ACP7B/7E/7F, so host wake enable/disable calls would fall through
to the default error path on those revisions.

Add ACP7B/7E/7F to the switch/case alongside ACP70/71/72 so that
acp_sdw_host_wake_enable() is invoked, which dispatches to the
per-revision hw_ops->host_wake_enable callback.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
index f74ae24912e9..65eb17669d54 100644
--- a/drivers/soundwire/amd_manager_common.c
+++ b/drivers/soundwire/amd_manager_common.c
@@ -657,6 +657,9 @@ int amd_sdw_host_wake_enable_by_rev(struct amd_sdw_manager *amd_manager, bool en
 	case ACP70_PCI_REV_ID:
 	case ACP71_PCI_REV_ID:
 	case ACP72_PCI_REV_ID:
+	case ACP7B_PCI_REV_ID:
+	case ACP7E_PCI_REV_ID:
+	case ACP7F_PCI_REV_ID:
 		return acp_sdw_host_wake_enable(amd_manager, enable);
 	default:
 		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
-- 
2.53.0

