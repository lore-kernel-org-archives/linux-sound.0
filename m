Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505448;
	b=QKB7VlmcwjtbdypkdvjOxlXAw19WgXF3YS0IRoX7b+uadL2gY666SuQUBHTcz7gdKKIL
	 hF+2OVThrgus4aT0XLsYS0V8bgM7we6iacjRybiio+aOmzo/q1Yj5x/GzLS+TfExAFLzQ
	 8rha+G7UjbUI1YntZkObvpxRDcI/irWw1XwCuRgUTYxhlXPFBeKJ659ioRekkI/BBoj3h
	 x3yzpkRiXU5AtMI6WmaRsuIgujomh4Z6plZxjYuSxsFdV3LNn4xaD4P7wzcr+1ki/Ja4T
	 g188KC067e8UuKPYtSxtIvhXahsgREWtTYG92jBiBINstrDqv4TT/YmwENSAQGAs7hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505448;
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
	bh=ocTJk3lxFmRKEO9pOYWO/cWqUoH2msIKORlNoDdVKlY=;
	b=K9ZNeL2vJyF7kuJTtFGR3aYqtI6wmwahH92nXxRSg2EmPhl34U7+HA3Z4T5URueaaMJ6
	 9NGLK1Iu7gYLlWziwxj8cp8kcwJdRoGvxeAUAgoAjbLCX2EI9HKCsEocL0SCVDGyJrLM0
	 ILmHwjXOAlKdSbfb+3DougZni3WVMmeLNUoTQ9qC2OMPkx4YyjjCreSXWvjpWcreDDw3z
	 ELBAZTpXrEHcvKWmwidcTXhmz6ea5B2WAMyiJHUhmPpXvh+MRxDC12e6S6B6tNFwx9Spl
	 Uurc0aLaO2Z61/RVectyq8AjGTPVZf7zdRHjF5CR7hHKSr+yGLKJxqBibdFC/RXdJ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KR72rnba;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.24
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012024.outbound.protection.outlook.com [40.107.209.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70EC606A32C;
	Thu, 17 Dec 2026 11:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KR72rnba
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hqp5NSTeCZ2NnaqhtACuJBbrXUoqYUoqQ/cdjaEUPnV6M6OoY/0JKP8Xmp081mmjCLHv9leNAp1K3nHajzUWoy8K17q6tOSfR0Q0MqmUtuRPEj4uMGifXj7tqQKP2Z3HiTUhjPlDEqTEqAir5AQsJbv5WkBdBzs8gfDd6kjULJnSbgQez4FR8618UgB7x2LVLGaouF7cwZgvCipqusYTBCw29XtYx812kockhEjiNilWEmTcQH+mTdgjGiSmuf9Bs2vEYXB/jKqg6LI1kteLX+jfgzbPBhViPMgDGV4yZW21x3G4MMSeHnY4q4W3CMRhkKIbvgOc8x2FTX8APmAwZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ocTJk3lxFmRKEO9pOYWO/cWqUoH2msIKORlNoDdVKlY=;
 b=vlv4yJRO9Ma50xiIuG/TNHTfK7ZSFsuurMBgZTYhafwGbV0LEDdx5eTYzPuqbk7c1cAYJuVoQKaa7ryFRFij8eNhrI1IhO6Oe5uwunWWgPZzJ/nTvYBeDQ7p58U2uYA+uzU2SdnWEd3UWz+S49e0gX+a5JSboZYv98hKNTYRDgoPo/XFLUaQptmMOpqD4FgbuP9fSUCdM5JxUI6DIdZIaii/OcMlGKrtE4dm/NO+7OAEsQgTGCbLN/rUiaLmi52nlCM1Iv2kIk3dXEqZJFHcbCJC5KimEYOFazEb7hzAkHvunjR0y8QYBapinC6xgWsQ91pQSuG4aBTBSsTUP8NBuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ocTJk3lxFmRKEO9pOYWO/cWqUoH2msIKORlNoDdVKlY=;
 b=KR72rnbaLDaYLycvb1b6njZswljbnk+68uDv9dWHwvmHPA+vbiZLYqL4Mc7OZz4DTtP24PpsTwy+EUROkiGr8+bZQbksh85gboaDBOkHljpYgL/OEIGwUUj265x1NCk1zRrrEdnOHWPfogV+htQIpcvp6LBcSjWL+hdHwNqO04E=
Received: from CH2PR12CA0017.namprd12.prod.outlook.com (2603:10b6:610:57::27)
 by PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 11:03:55 +0000
Received: from CH1PEPF0005BD5B.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::3f) by CH2PR12CA0017.outlook.office365.com
 (2603:10b6:610:57::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5B.mail.protection.outlook.com (10.167.244.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:55 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:46 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:43 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 17/23] soundwire: amd: propagate amd_init_sdw_manager() error on resume
Date: Thu, 17 Dec 2026 16:25:59 +0530
Message-ID: <20261217110108.3531886-18-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5B:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: b7d64436-16e4-4f10-2b4b-08df5c2d7148
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	egK/JPU0dHgvDx2kSG7O1cC1Ll1KxUA9O4lLtaLgyy58wQ+cO9GnLS/HNXlY1z5M67bGWP0ZRLeY8OC12g2nYVPpqWMm5nh3mSr851hB4SY0Tz5KZjVMeu73dvQhjTgvEfB8BSCwM289EU2l024J1mwG8JrPhoEWcsl8yQjs0qvLmYw2FSWuNpqjWoCVhy+rC20jAdrCmHTWNiT3fLdjhR8EeLIWSGR43QZFScwARXJQucV9jQHzQ5gZNW8BWlPMPyAttZDt8j87j9WCwAYq4gFTwjTxDNRd6q1je8wE1hu+gkPwPe+x3KKnz3MWyJah7iT3KG01lxGbD9a3O4DiBxsZszVF11PUoMrG/qPmXIYh6KSHDVet67QHCns98VTCEgbiqE2PWKBUVnSiJzdKgShWqUu7OAAMqbDfZztbv64p/PZaJBZToZywbee+JaCnjo6DNUnX7TZHAXAGhWKRKEZB6RazNT5rlWOA0xJaLXYYAmpcA/jUCEBr6X+9/uBRjRLEnnyPk1SEUCKp8dc1qEJPPxDOpszhOgmlgQG4mYWraTR1v5TNqmRgEv22keWq/3vYvqZhFty9NWYN1jAq3YOiJqsWw0JwqL1/gjIyCxwQLgt+arnDWfj9g4WLq75Qh6VXqclTu7+QRHdm6uCJ83bY8w6CkHwZktk9RnqfyuGZzWOHo4iA/ssOE5hupHNHxCN7nW0CERJcA/oK32tm4A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Eok/dzDNmNtgAoL65vJRGJ+Tl8r5f0PxsyFktU0XXbWvzKM43znb9F5c03lytOuUQtCgG/1NJI3CgrvB7EYgLJosPOEC508eOLpwfQQUnl3R83i7WHdZV/xFC7Fjqio3NlSNq9JOZrUtD8h79kuPrrKHTKXE9Sc1mnl0Cjkm1tD0iGlctQxq63EltDZPVQkBglT8xTvXTQYWs+BM0YPdrxyDHWn5ErN5OmsCLgtvxbWal57V/dJUUwgyL6knRXkx/gfkk7E3Lrl+N9DxEHwfry6TvhshM5cvVcyAWIMCWrChjqRRhWnRlzQbGOmVTVj65fE9co8MQhdsqHQn+PPo24daFykJrZUxKSejZdWa2zd/DXJS9kYuvZzH9nUrVlnmGtwKdX/zEgeNSCQsHmhxxXFnTmTKle81DgfCOw+uD6zRcCQGm9cclzOUILbtxRbd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:55.3130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b7d64436-16e4-4f10-2b4b-08df5c2d7148
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

In amd_resume_runtime() POWER_OFF_MODE, amd_init_sdw_manager() was
called without capturing its return value. The function performs
hardware bus resets using readl_poll_timeout() and can return
-ETIMEDOUT if the hardware does not respond. When that happens,
execution fell through to amd_enable_sdw_interrupts() and
amd_enable_sdw_manager() on hardware that may still be in a broken
reset state.

Fix by capturing the return value and returning early on failure.

Fixes: 81ff58ff71ad ("soundwire: amd: add runtime pm ops for AMD SoundWire manager driver")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index b07ea3811ca7..7bcc25c5ccee 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1617,7 +1617,9 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
 		ret = amd_sdw_clk_init_ctrl(amd_manager);
 		if (ret)
 			return ret;
-		amd_init_sdw_manager(amd_manager);
+		ret = amd_init_sdw_manager(amd_manager);
+		if (ret)
+			return ret;
 		amd_enable_sdw_interrupts(amd_manager);
 		ret = amd_enable_sdw_manager(amd_manager);
 		if (ret)
-- 
2.53.0

