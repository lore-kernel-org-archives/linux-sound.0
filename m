Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505443;
	b=2XT4RpsNACp3tUytv9uZsdZsxD8vActCbsxQ5JyroiVqPkiV7N+59QoZNG/rMy2uUI6M
	 N58ZTlUwKCB8uZZrMbp2U7nMSNkUQo1G1VHbz2X21y8jKoVTfzA4s2M52JpzRlgyGMQeZ
	 ChOxZJ9M4gxyqijYrwha6ENj2f0s51fSrRhF3ZL+r8NhcSXkA9CG7TUQWN0lK/Of4eXLL
	 A19LzmnkF3yXsH89n1xvibH6kSjZOMKl7Ms6R6vdRmOz1631wpW4j6kAzc0VMLL2ryxoB
	 qkedlsmwEl8W0hI9kl9v/sctsImHhAPV8aBYV6mVZYHk98VnP/da+XUxYHzu5JfEKEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505443;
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
	bh=iC5GdXqi05UM/K+6mW0XH880sMzoHiMS9DfXHZX9fW0=;
	b=oZp5Fg3rLTwFxiGmmKFgIKTFuBOg3MTyi+mUn5lx/Gy5VfzUx79/Wy/8+AYGFb/VLfuw
	 Wtnk1BnPOr05MbtfQU30Ph2uiZ/QCB7ZUeQ5L9mYVWA5uIp854zwT9/JWZQH19AzKgP3n
	 FkhxJ2psbKaFt744rPSdbU9p2J/gT2oK1Bf8hrG+Cz3Lw0keRgvswYksLGa5V02Km0rum
	 Pr411Jh9SV29YhqTtxqRNY3GuGgCEgBeXn+p4roZouCg1vG+mC+X5E8xsgqyRtCbbaVrO
	 ikI+QlQyN1Kam5e1i4ObDM5w7eVQr024VB/SWJr/FOoPMVpuczhOhZPuG4YMRdq8NZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eEeoTywu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012027.outbound.protection.outlook.com [52.101.43.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E1E606A31D;
	Thu, 17 Dec 2026 11:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eEeoTywu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZeLh7+N4x3aDO99vhAiPY6jjx6YGvSD7XJgkPyR/7kaI4XMnyjfYh4YvhfalokuX1wgSxaMh1mJmLvmQ7JD74F/dH/7z4aLkzrJ+67voCzymnqNY7a2lhr6+wOP2XrxUH2jasmRK3Sg1aMUGhPJLiKyHYDMjkZisUPljTqULNC1/6eqZKrjlzs6/8klFCFWlZ+191YZKgHo0f9oCpO6IfAq85/J86B0bt09kKD4RwWO/5zGiME//4xAjYmivzuMjx/6je7frA0GTtBWu0SSzXwlyXcl+u7jlK6qbJ5+eNx4MoBY3UO8OIUgWYjXxIp2K723sP0J3welD4jixHgcNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iC5GdXqi05UM/K+6mW0XH880sMzoHiMS9DfXHZX9fW0=;
 b=R0kcUweBuYHm3v36v/pnJjP4VTRiNxUwJd2WvOh7o3TcTm7ARwsOIheHdqgC1b3wQ6Px3yH08DNYObIk9cWHPgTjM6NUSlUVmSa2iVtIyvoi4Fqapeb16dxIl274U+XtQcskrxVuVrIpd9NioAbflDQOpzxyg22q/w1F8K/4GjyGym+m9wd/ZNKzwXwyP4wp4OML4hSK9Ee5Dw8TKo131dDs89R0aRnGM3Ii+6nqUHCpYquYUg4ARfM/1OXbeXTcglKyeuA32F3g33eX2SfBT2cTbl3kCHKOWA2R8CtNBvssfAG8PkpKY+f6k0jcuCuQHTUudDmGY0oPzs942xxc0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iC5GdXqi05UM/K+6mW0XH880sMzoHiMS9DfXHZX9fW0=;
 b=eEeoTywuxsYdkq6Yn8aaLR+Sjco15Hgt1LOv7QAjnFj8TtjkbJuPJ1jeQtpAUYXHDBqxtYsnXYfgh5I+IGtr6WJ1tloWZlPshY5JQ4/JI3NvEAz0SyLczyzWY8lSMSqs7+VyTHSOlXY5VlB9D0oXMPVyhSp3BWAk7e23PPhQ4GI=
Received: from CH2PR12CA0003.namprd12.prod.outlook.com (2603:10b6:610:57::13)
 by MW3PR12MB4361.namprd12.prod.outlook.com (2603:10b6:303:5a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:03:58 +0000
Received: from CH1PEPF0005BD5B.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::87) by CH2PR12CA0003.outlook.office365.com
 (2603:10b6:610:57::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5B.mail.protection.outlook.com (10.167.244.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:57 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:50 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:47 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 18/23] soundwire: amd: drop amd_deinit_sdw_manager() in POWER_OFF suspend
Date: Thu, 17 Dec 2026 16:26:00 +0530
Message-ID: <20261217110108.3531886-19-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5B:EE_|MW3PR12MB4361:EE_
X-MS-Office365-Filtering-Correlation-Id: 35262752-5979-48a3-983a-08df5c2d72b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	rBJAn9SArkkgbIGpdO+pqgW7SKIdP1/jNakUW+JrupufOOCXuvlzDmAfXJ9xkN1LQDvrXF8Q0Ar9UWcjtw8KgPUHa23u1iHnz0gEi78uSGG4uLTKlcvzR9ClqVVl90v0fAwXTFu/lffXfgCoj5JseIeEqWoq3eltrpp8qlgJvluE5xlByYMQdP8zLXikF0GEoRVoZ/6a0FZXszQUZB+/A38X2971ep+aEwyaEHw0A+NreYQ8qNkNY7v/SEcYsGm8D+A+ODgvDhlCYMC+51/9HLrfUAWfu7QIJrk9YBEPStojkqL+vFYaerBExFk5vKnmdhXk+1bNoScaYUgWwQxDKIA3SYh8k2k9lTYoLGBAaRaRpj3eY7xAdZA5pyc1A9cc+LVigkao+RX400AcH/a01lqxKcO2VBvanPxny82dSQMDTu9pJtqVU1++ndFUFWB8UrYlaJKW3CzNriGPDtlyDAAodVct2zP6xOkPaZ4Kl4SezhkqQlowzIicbrgyVHmGl4Rp3Z22ofPW2+T+b0B1ig+pyGR5Y4n1wqQ8p5GcJX87VrkiIuBj6lbYGL9NfoQ7344LrosZx/NvuanoPzQvqi9i3ZNXCh7FDGfWwmcBRQehvhDY7kYRI+GDaYaH5JbrkagZ650xFUtCa3CwJcYRZ4lhjDVoRHSAuiaFD+SGj8Do7nd02MCkcTcu+6maeWzcjg/zqsnDL0LavBqDZe7kMQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VXVkzP9+JfbeSz4dnDDh8KUNAL49H8OmM9hDhTX3BoA38ac30xp810tzy161ky2x6nhbWXrOkFZM2FI0y5JkQh/qWAphi14zVrCu166X1jxXFMOpewJYX7n6XVCFfVg+bOSJZDP7A7BlOLdoKYe/GlgijfUtYqzOU1gy4lQIWlu6mjyN7sQrBXAcf90nyZCh9sDfc6N8utRuYHj9nW1PMjuL4vJN02lU7Qdtxn3n+qtj9aLXupw/62SRF/9H6/AfkTbM4oJ42GlB8m8xK8GexiUykwd4mhSGoXrFTj7gnZKaBXryagQCAVpvIdLqb1hUVrHzOyv3aL4adBYafIYYamLtX+vAiR//dWCcilWCAFJBfWxFI0tlwYy/L1BGv0Lp2FOGoUCkx8r7tk5qfwxfHuzDastfmhl1PySIXOY08GhCxNcYwvWgdqxBYlPcVspH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:57.7153
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35262752-5979-48a3-983a-08df5c2d72b1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4361

amd_deinit_sdw_manager() was a small helper that bundled
amd_disable_sdw_interrupts() and amd_disable_sdw_manager() together.
Expand the two POWER_OFF_MODE call sites in amd_suspend() and
amd_suspend_runtime() to call those two functions directly, then remove
the helper. No functional change.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 7bcc25c5ccee..af9f277f59e1 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -173,12 +173,6 @@ static void amd_disable_sdw_interrupts(struct amd_sdw_manager *amd_manager)
 	writel(0x00, amd_manager->mmio + ACP_SW_ERROR_INTR_MASK);
 }
 
-static int amd_deinit_sdw_manager(struct amd_sdw_manager *amd_manager)
-{
-	amd_disable_sdw_interrupts(amd_manager);
-	return amd_disable_sdw_manager(amd_manager);
-}
-
 static void __amd_sdw_oe_update(struct amd_sdw_manager *amd_manager,
 				u32 mask, bool enable)
 {
@@ -1469,7 +1463,8 @@ static int __maybe_unused amd_suspend(struct device *dev)
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
-		ret = amd_deinit_sdw_manager(amd_manager);
+		amd_disable_sdw_interrupts(amd_manager);
+		ret = amd_disable_sdw_manager(amd_manager);
 		if (ret)
 			return ret;
 		/* System suspend: tear down all pads */
@@ -1512,7 +1507,8 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
-		ret = amd_deinit_sdw_manager(amd_manager);
+		amd_disable_sdw_interrupts(amd_manager);
+		ret = amd_disable_sdw_manager(amd_manager);
 		if (ret)
 			return ret;
 		amd_sdw_wake_enable(amd_manager, true);
-- 
2.53.0

