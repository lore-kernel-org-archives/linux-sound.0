Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505454;
	b=TEGsHd4v/pV6OyDAPy4hbDGCJrqPY0OwyL1IEpOdW790tli8sBPrAVzdYyDLrHp+iBO8
	 KY6DyA95CYjSSmlwt6hIfOvE9ljsPBkIxzCka2Mk6mNXh2t7fCK9tQh76pmA1iVIYl7RI
	 euEdQk+mCFwZw//ah5Pd8v7wxjpxt8b+4iCdH+qBvh4V8mt2TsfjixX4hEZ95ly7qsb5V
	 5w06PkEuQnNEZ5MnHvwh0daDvVcJT+EPlRk0HfGu4jmWGCVLg8IdochHh27YYqzvt/udG
	 JZ4a5/ELRKWI/RVfLqCcbSVMN0BDf6nwTV3449kuweQPMow1eV01dM9vQMr08REsEKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505454;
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
	bh=X8Kvj6n0YwywJixatk3LTorml6oo7DB6V42a281TnzY=;
	b=RBcCstGce3snllXNreICVJkTgYC8I83oDfyX6CgXCHGdBh7Q12ncdCViuTw/+v9K49m9
	 rcWkf6Uos0Zt3NGIPQ0PwTpFQd+zovbq+LQdLX6dA8HB+G85Aa0Md+KYIaNGEdaIwC1w3
	 Oen7u40s8V6a7scjvuVOMl5CtT5gZI9TBVVZmYyvmahVEIT97DEpv5jZ07ACS/HK4NTw3
	 wLcXi0ld64yJ0eRJMyQHUXw0jLyhv/HgefXsf2cET3FWvzhhf213TkO330aXdN222ASEZ
	 I4j8nfB4K3TccaO37Z9+vGW8ngob3glODGh2Bv4Aw3Vuy1z92nYU2TB6JvSWrHb+zXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="y+sD/6q9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010013.outbound.protection.outlook.com [52.101.46.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6466606A331;
	Thu, 17 Dec 2026 11:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6466606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y+sD/6q9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w2fQe/y+It/8k9v5/DqQhvyBALLjdHGK0bc6BMR2IDT07TSWf9ZfjoA+B17ZbMymq4IBgRchBYrNbpVUAw54EPy8SdDMeW3owCDtGggzzpvm08U6r64WhWk+1eyicLo2Lsj9abKlwMhb2S8ccugnTHeGhUJ6hpg0bJrBtRpGmZI8X72KOQTViQzr0odqm2qlq2yz5LCQqwSHaniBdQpw8sZtqvuTbn8w8OE8W0jm9nvJixpporyqQZ3TSA6xXink8QQD0bOAv5pB0C+o9bZU9ssGZOBjqdvhNTwYvswCjp60Xt5VhFBDwq6OL7gDy8qVu4VkNeNAHaX4VF4qKnZ+zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X8Kvj6n0YwywJixatk3LTorml6oo7DB6V42a281TnzY=;
 b=Bn9rQfshuTy7oouFVtDonX5Gv0dl5vM5+HuBJMzUNyw9verHc2YFkUXms8QWQkaL7ojLgCgDqN78+dSIlSUHOzMa55K/XLE8AxHOLjiYVg/l6qBfl11MlEo28RZjQ9HO0YZ0RMdAiehxDvlCG+s3vNkJHKqMaCB/0EO36u3XDCxelmKUuyeJjiHIlObaZmoHn3dEjfxJwBKV9VOrh/gh0Smh/wEDZjKgxegJjYzc9ZvhIztngK9alA5OhZ2EEj2F/wkm4J6q8zq6zqnJVaKcJcLBP3oGnb9XmjYSuEFZTIqAj+bmOSYQWHtdSV6gH3gyM4GC+3WsoL3CfbRufGWIeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X8Kvj6n0YwywJixatk3LTorml6oo7DB6V42a281TnzY=;
 b=y+sD/6q9GGPyFptmEfDM/f79obs9w7gGZZdrRlVMpAJoBNp++f5in/qucG+9KyBCXuhDDNJl6mtjHWmi0kI+bRc2T+Tvv2Fd88xoTK/Arj7QxEnNiP3E1Y9nUtXMyZpUy3FpL5vGMii5zvyBZwvITxaP5zvm/RqlTp0r1FjJMgI=
Received: from CH2PR18CA0052.namprd18.prod.outlook.com (2603:10b6:610:55::32)
 by SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:04:09 +0000
Received: from CH1PEPF0005BD5D.namprd02.prod.outlook.com
 (2603:10b6:610:55:cafe::12) by CH2PR18CA0052.outlook.office365.com
 (2603:10b6:610:55::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:04:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5D.mail.protection.outlook.com (10.167.244.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:04:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:04:06 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:04:03 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 22/23] soundwire: amd: fix shared-register RMW race in amd_sdw_set_device_state()
Date: Thu, 17 Dec 2026 16:26:04 +0530
Message-ID: <20261217110108.3531886-23-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5D:EE_|SN7PR12MB6862:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dd2ec3c-d6ff-48e9-70d6-08df5c2d79cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|56012099006|6133799003|18002099003|22082099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	J1KLlZ1xm26t5qsuT/O/ilzryUyX/OLt9N5VkrctqsgBxnT/KZPHS2aOd6jVOn4HAyz8E8NvmwtxgGI9z6EoO8zh0TjUyOEYfFoA1QLyBJIbcndWTWwX2kuXBS6pPYOkK51pDkK6MvsiCNAJvo2RH+3FSxCOInqywB9F9SKtjGMh2Qw7qVxQ3qrn5XEyD6tNMAr3rrq0H5QD3840O7Wt7P+NN4YCDRHk4Gsch5TViytKq8onh8vBWBT7HrxbgOQSkgGF/gPZetQ7D+F1k6nXVXoVIkdR7ZfVl1MxCWCSrupy86jOsaMasrOiPHGgxv8Z0Wsvst/iCLCdZg85lLd+5doggNR03odhEQoephYKSYhXnCRre2QvpbBFZPNj66RDwcDwi6GDG9qG4sJyothNfNAWO6zH02az5+vakJxIUqlwqN5E61iP12ZsFll8f6FM9zO6u2SRXBm5zIProTWPmUCnMaMwW/CbAfAI8jMepjbaTLiWmRtOQyWzl1KkGLuuC6pJp10yPu52iEDgHIAtt6GOy+iyeNFWO03eFNhaR9/EBJoEDJOYFbSYiC+CPh52AxvmJ+msXJvDLLuVA0lApp5VxWpRm+l2BwhofmWDY/V0ybdV088+BZxRdmPdKChgTPFgU4P4gFwhG0uOS0GoYdsrt193L+7muIdKUYOVU3qgCyqGMzF8wxlloZ6itu1rKd4YSTHKYaKFT7df+wrz1Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OZkY+DwqhEBdhGNHn/KS8vk2r7KxOKX/O8TT81+FzS4rtLVtSDmC192XDOPR9i4/9mTbNGCJgbwDdLpNtQkCcXIU7vI+R9/gvOPSaNaPcPdXZLRqsrn+aT0GE6cOt299OqmmBI4qPZy0NXJS1LuiCfgegAb0phFH9T6Y53jrmg/oPKV06vUlW14b/LnpwbKkCuirYTLyavtyMkZuNtzB57a3TLt7vzV81yT0Zv355tUqJ12+Fm9Us0YJAzAtgK0Bplzo6zDO1GCDApo7ElHwHTU8Ep3UQ+8Vq7B2rxtWkZp+PoMFWyo40pa/4YCKDz3+wUy8NG5U0n5+2cIXiVMlSVzVvHbs4duAu2NT/N9seeLXKA52qRbQVUyTQzskQ45CiPze3KK++P9gAv6fcKgYZczv0eLzpd0h/7rA4sSfvlnikC4M2C2G9N7P3JWGR+qg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:04:09.6249
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dd2ec3c-d6ff-48e9-70d6-08df5c2d79cb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6862

AMD_SDW_DEVICE_STATE packs the D0/D3 state for SDW0 (bits [1:0]) and
SDW1 (bits [3:2]) in a single ACP-level register.
amd_sdw_set_device_state() performed a read-modify-write sequence on
this shared register without holding acp_sdw_lock, leaving it open to
a lost-update race when SDW0 and SDW1 execute concurrent PM transitions.

Acquire acp_sdw_lock around the read-modify-write sequence. Unlock
before returning -EINVAL from the default branch so the mutex is always
released on every exit path.

Fixes: 829c3e1cb4a3 ("soundwire: amd: set device power state during suspend/resume sequence")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index c8dff7628d9f..89e629fe9293 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -296,6 +296,7 @@ static int amd_sdw_set_device_state(struct amd_sdw_manager *amd_manager, u32 tar
 {
 	u32 sdw_dev_state;
 
+	mutex_lock(amd_manager->acp_sdw_lock);
 	sdw_dev_state = readl(amd_manager->acp_mmio + AMD_SDW_DEVICE_STATE);
 	switch (amd_manager->instance) {
 	case ACP_SDW0:
@@ -307,10 +308,12 @@ static int amd_sdw_set_device_state(struct amd_sdw_manager *amd_manager, u32 tar
 				  AMD_SDW1_DEVICE_STATE_MASK);
 		break;
 	default:
+		mutex_unlock(amd_manager->acp_sdw_lock);
 		return -EINVAL;
 	}
 	writel(sdw_dev_state, amd_manager->acp_mmio + AMD_SDW_DEVICE_STATE);
 	sdw_dev_state = readl(amd_manager->acp_mmio + AMD_SDW_DEVICE_STATE);
+	mutex_unlock(amd_manager->acp_sdw_lock);
 	dev_dbg(amd_manager->dev, "AMD_SDW_DEVICE_STATE:0x%x\n", sdw_dev_state);
 	return 0;
 }
-- 
2.53.0

