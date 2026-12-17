Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505417;
	b=NtnoD7iB8RdOJ0iZNWYiioLNlGk1j+Y+utj0Zigd4NU4Nhjzt+Ce96a7GfEEI6qtVXuj
	 zWxZCSV+u18wvHXlTnJ1ZnnYTPWSE+NkAJhXlQvBZzcBYdxIlC71Dv1P36OV30NuWSByE
	 YcMKq9odNAQ1aHumLYzQdYqvGI0szAmb07We4M9rTottGHgl5wG+9QlcuzRIIZb8m3V+N
	 3OQ616fMZtfroE/tAv98OvkHK2fYGFkaZaKmWel8lgFyuhr7nYAY05RZi+uJYSY0Ow1Xk
	 FM6bJw5poSmfb4/2tGmAKFtRYolJMcr6GelGkcgPP/j8D+Md8Ya1VT6aDqORDkoTwjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505417;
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
	bh=VqxJSzZJH9gDI/H4241GQJidm2qdhMOLIH1jB2Uvygo=;
	b=QmHLoa8YYFU4Rkgjw5elcC9cqWEiHX9qmFE2e15ZYnqSBX0sxMACb3AreJTc9t36dxL8
	 Cy/uIoaCQ1zVWKk7DaB4/pUFXFVkJjrQYNq74OE/MIK+d2agrP6c+/AqUwT91IuehxpGw
	 5W0JVTHiSqBTAt0AiWAIkD4kOXI6/Bu0cEvf3QBr340cqQfIy1OzNvhYn6LgRFvGqKzBE
	 KP+Zfd+CrbDdDZmt21VUKCOVJ2vUkwiYnA+mksND0+A+/F+FO84UceQO3FMRSPypl8mqW
	 vcqWqdhV0v/mZgo94bweTEDZ4YVJDPcMs4zMPr4cweT1AJBIr0WzRxYVbHppCPfYyMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JdTrQbEx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.53
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011053.outbound.protection.outlook.com [52.101.52.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96C2606A339;
	Thu, 17 Dec 2026 11:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96C2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JdTrQbEx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eFbpOUDqR/3A9sPdu+OBLR1kWoTaEq2NN5DJoBlerfQ5EbQK4tnk1VTM1t7wrXkeZDSC6riBb0qdN2QOJWeUj5xUtPoXQwkmRnzgIL4ySrJGFaZh3x+r1rYjfrHxdzzKASes1XJAnpKRjzNf2Qz8ueO9rRGXNQD4TZ1c+66YFHbExLMoOkuobjzHYtS183HNs9IZZsZHc1T0iHRX9vwRaH2vN1TiEeyBsaYGAbs3shAqtzelDqdbyppQytzheqSmN/VBFrcTitUplca0+u65i7Dw72BOT70vFNRX0PbMjssPT38H2Jn4RlPn/wcxeqNsLlTEZkHwhmhrRdWx8F6PAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VqxJSzZJH9gDI/H4241GQJidm2qdhMOLIH1jB2Uvygo=;
 b=mdSdCgpnlhrSZ3S8vmKg5U/o7ccGMA1dV7h21EiFk5+BLYbhBUXmVzM2dKS6F1UNQ3QGyR2ywt+5U75B2oa2IL73hRiFaCfn5OX3Z8xXGpt4TzDerAWyMpDXx26tgV9z1Q+1Bg1AqHzSw5ZmgM+FYKXAPYZezP4NunrR+D9oaYcVCA7lMZCUOM3D4XuwI66zg1+mJUBoM5FeIB+11cqFLm1u2Vy2IRo7hlW5VF41LuF/pvtEvP+jbLfxVfQYBSLjs/zTLYsYsPIA3I3Zd43KbTPk8ZbsupM3v1XkvzO5yFtnNejLWd/pkaQCB5EZcZ8LhpTV6umoz5eHGSRGJEqnVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VqxJSzZJH9gDI/H4241GQJidm2qdhMOLIH1jB2Uvygo=;
 b=JdTrQbExbpO5ZITwxTcHsW23GMOqjLjzgdLHTHIaEtMzam+KFz4DVWBPbJsFF9ueKHF8Q4HF7WQd41cByCpp1oT9Dg4EEd6FOQto1iM4+USkgDaacuWKpdMdqekjU4aNc8k9FPHilWiVnaWgRv/U1xxv9jbYUGvUGd3gM8mJe1s=
Received: from CH0PR03CA0101.namprd03.prod.outlook.com (2603:10b6:610:cd::16)
 by DM4PR12MB6566.namprd12.prod.outlook.com (2603:10b6:8:8d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:03:29 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::62) by CH0PR03CA0101.outlook.office365.com
 (2603:10b6:610:cd::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:26 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:23 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 12/23] soundwire: amd: fix work drain ordering in remove path
Date: Thu, 17 Dec 2026 16:25:54 +0530
Message-ID: <20261217110108.3531886-13-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|DM4PR12MB6566:EE_
X-MS-Office365-Filtering-Correlation-Id: 38781992-e2e2-4894-fbfa-08df5c2d61f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|56012099006|11063799006|261009223027099003|13003099007|22082099003|18002099003|261028144727099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0Whc28dQmv18zCFGl1kCW7VUmitKcNZshnJtw8B1k5g/hBap93QA86DpMQdFJM8DOY7qHf0dWHQkKV24qUsbfENiyqjOhEBZ7HYy/Mf5W/vHNN98inbAd7fcrQHG9L+lvoUoPstKbccYhuwPWMYe9UeGWQQgvVc6cHhv95dlUHgwfULsILCY5SQjl16b945gqCw3lsQP7z2ZErTrobpUtXkOx3UfD0Fi1/5oUUF1nwP31vkKeRdiU/enLIRKJpPJZnc8sEqQ963Iggn99TrsgUCDtgpbPP5MtTrnT+SZm3VCVk01dU0HzkbS4DUdXqzupwEUo+v0kmtSUp+Vwhlwe3ZSrP9U+8Iz+T2rJqD4GhcrZMPNGXMKRBgaTrQCXrgTN4FEKn0Q/Plp4StG7WujLULVjdCFVvETGe1nelrUZXewmuwGwooIQc6D+SJQOtXRy7MAOvz9VwQ5i+jcFHLXzaFB9YUcPgxNpPdgGD1iCwJC0ZXXsZE5jiVLy+oTrMGL46Yp5TdDuPaZFRqMrqR345boKXXjjS/qvHx+W4P7/Qy0Z4gF1VUPLNJZNMyMOCNxj/3mMCeERSAL1/1dawYB13cvuukhXmM1nP+N0OSmw6Q/I8LdszPGQ3Bnu7g8UTbDYAVQhuzKeiASuvsr9o1WiA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ma9W+HhAuKTchptfrf26vo1iow49KJtsVZTgEnN9KwtVuPmshJDGrmpeRbnJt8cRXDjTPA+vg7KGSCAIQpeVgkrdjt92mP1BWLVeq2SW/eOPRDWz1t9gSsXhKfNDeLW39dnZxrLrSuh0wSdZ92bKW/GPcvYD6FSkbKkJ0uk07wmfgi7E0efoFwHGhQbhcDjRcGCCCOEsAunbnsIaGg+tjSJWWvYlJ3algu7ZzBjm5MWvi7+7qptD2H6t1VxkkYIaoS3BoE0/jKzrhEU9rf8o7z7mFtUEQKRU/kr9IQJVDz84Cg8cQCINae0ok4UEqR0XmiFtrlcHxzaVNhQ23GaF7tOt+wIaeJvFrSTscmyFZIuySn2dhvz/7/iEyVNdMimeu25RfP4OsqHvq2Pn6Tj04n3VYQgf0ZmbEllpJiXs4mSoaRYEwgtW9cRsbz5BqoiG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:29.6689
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38781992-e2e2-4894-fbfa-08df5c2d61f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6566

amd_sdw_manager_remove() cancelled amd_sdw_work but not
amd_sdw_irq_thread. Since amd_sdw_irq_thread() calls
schedule_work(&amd_sdw_work), an in-flight irq_thread item can
re-queue amd_sdw_work after its cancel returns, defeating the
cancellation.

Fix by calling amd_disable_sdw_interrupts() first to quiesce the
hardware IRQ source, then cancel_work_sync() for amd_sdw_irq_thread,
then cancel_work_sync() for amd_sdw_work. The existing
cancel_work_sync(amd_sdw_work) is also moved to after
amd_disable_sdw_interrupts() so that any work item queued between the
old cancel position and the interrupt disable cannot escape draining.

synchronize_irq() is deliberately not used before the
cancel_work_sync() calls. Once SoundWire interrupts are masked, no new
IRQ deliveries can occur. An IRQ handler already in flight may still
queue amd_sdw_irq_thread, so cancel_work_sync() is used to drain both
amd_sdw_irq_thread and any amd_sdw_work items it may have scheduled.
This fully quiesces the driver workqueues, making synchronize_irq()
unnecessary.

Fixes: f93b697ed98e ("soundwire: amd: cancel pending slave status handling workqueue during remove sequence")
Reported-by: Lee Jones <lee@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-9890e8dc-4b7d-44d3-bfb0-171dc421e28c
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 5efa8f77877b..3a827ea27bbc 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1267,8 +1267,9 @@ static void amd_sdw_manager_remove(struct platform_device *pdev)
 	int ret;
 
 	pm_runtime_disable(&pdev->dev);
-	cancel_work_sync(&amd_manager->amd_sdw_work);
 	amd_disable_sdw_interrupts(amd_manager);
+	cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
+	cancel_work_sync(&amd_manager->amd_sdw_work);
 	sdw_bus_master_delete(&amd_manager->bus);
 	ret = amd_disable_sdw_manager(amd_manager);
 	if (ret)
-- 
2.53.0

