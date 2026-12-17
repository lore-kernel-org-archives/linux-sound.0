Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505410;
	b=RFI15t5Tf48tA7/oWDLTpaKnxN6+x+DOQODKU0lkYi86OQPDlB0kpKfu6cWOfF8Jmhg1
	 KkRmnSThxGbKEWnBuwYsugRhVn6WV2FG6HyJ71dZbCzwHRjE3HKn0HdgrD0YbNkQlgMQz
	 k6GwOiRxgV32HDwiTZOY5yu0miaqc4r+v8uJG1UsJmzyFORPHahUwfX/Go0QsjfcMDiD9
	 8PcuELqVvWryR7RugDAOy3uyvh23SgSAF8IH60hT6+/xPrLV3IISEq9FBJc3DkOXVhLeJ
	 2i3jH50jaC7Q8QEkEIZnPh6E6O/YNNAhi7LcOCLF2tNfrIpm9YY/Z8qNa8dtvHuHGJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505410;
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
	bh=KiH+zdKh4K1mcO8IkjUZplS7GAy5GC+cjdnda37uuPE=;
	b=TCelds/TC/a8eBHatZwO4yMNl9dwtL5eOqLMy6NMACVjjh0G1mivIow+Nuu/ozqCDimX
	 7jAk9APzEFXB4nBWP3LTL621LL45yTEoOgIGTD+oEKfjKcTfpzHRUQ2JKlguKN7VRltu7
	 HYGV/GnOEPbOMrGX3OtJhFbIfQmpJzRA9CssnWEf0BJlz1tEcoE8houqJYoelWe/4LOI7
	 oyOL57Cwo09ENx37WRtxjv1Kr/8WFOKpzPsP7a4U1ttwSZxgHhmQO3i4V5tlTCgi2ZPzh
	 onPynd59E/oQJ/yCcfB4iS8nib4s5WR4m3JtiJrCSrD049kluo+ydseUjfuehUCWZRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D4KrD6Zz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.36
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010036.outbound.protection.outlook.com [52.101.56.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D93606A334;
	Thu, 17 Dec 2026 11:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D93606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D4KrD6Zz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oNO/oRKZeT898Er8sj+5D3Ty2dg4GUFSTwbjCmDMiAeYADKBsNOh5ux/PePE4+LN7hNV0N4oSVpkhky0BfvqZso4GlJaMcgRYYLmmiQ9QinqtqM06foH8ERiK4vX8dLGY/cT0qhPMQguUCnKLV4HV4ITV47zt5WIJIIGyj9BhuVrXdrcXwxv/tSvvCiFTulxJpYynd5gyejR4QvCzAFNpVJcXKvfDj4+0x6MMj465HjDm/4vjpC4NVT+aIj3Fa5DwOEA6Ko/v9t/dVVRzdigbEWGiVIoF2lImqEGfh68RZQjIyj7dZfwOhs/OYz62Y/lBarBW+8L88yfV/jSvSrZvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KiH+zdKh4K1mcO8IkjUZplS7GAy5GC+cjdnda37uuPE=;
 b=eGS0qAbkUkMUbROnpq3yMynQK3rgv8dZk8r4KNpXs6TyrW66hR0a5lAjncVfrEHCXR+br5Nru0BcVGbFr9qwL1f3ipbeZRg+aUOWYplDXCU7iZR3dZt9CZNwAizCHrY4JtvVbrzfuHttFAK628BSoOTvFRvj0IJeJG7AEnQTorT7Wstp0YoJAydTU39DdheGFB4fnxPf2/6H66gGX7flZ+Eq2yRjMka89MDaJbCNHOUkLcZnahKXborp3r3q1XorADOwuw3MOVjdMVPt6yJZrbIGiOesW86eT9dGq8exHEBkuLfY5I1nJzA5Fm5HPoh3TA3ckk9OGLFlbvZb37IDDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KiH+zdKh4K1mcO8IkjUZplS7GAy5GC+cjdnda37uuPE=;
 b=D4KrD6Zz2pmbslZWz1I/eaShsyMDwdDE4blSUhxpn571pM+TkGYDSn1IGF62uzYNSzFr5aps2gCaJx4gOQyK3RYtjAfbd9f1MGUeA9T08afbTpo7CMO/RqgUOA8lZ0BX07ako6k6pD9pJiG6F3zTCS9rjxJOVCwKMEQ+9tilmJU=
Received: from CH2PR16CA0016.namprd16.prod.outlook.com (2603:10b6:610:50::26)
 by LY0PR12MB220826.namprd12.prod.outlook.com (2603:10b6:404:224::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 11:03:26 +0000
Received: from DS8PEPF000000DE.namprd05.prod.outlook.com
 (2603:10b6:610:50:cafe::7e) by CH2PR16CA0016.outlook.office365.com
 (2603:10b6:610:50::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000DE.mail.protection.outlook.com (10.167.23.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:18 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:15 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 10/23] soundwire: amd: cache ping slave status to avoid spurious disconnect on timeout
Date: Thu, 17 Dec 2026 16:25:52 +0530
Message-ID: <20261217110108.3531886-11-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DE:EE_|LY0PR12MB220826:EE_
X-MS-Office365-Filtering-Correlation-Id: f5aa9178-1fb4-4f58-41ce-08df5c2d5f63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|261022115727099003|10067099003|261026121527099003|261021130227099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261022113327099003|261021135927099003|261028144727099003|261026135527099003|261021121427099003|261021123027099003|261026130827099003|261021133027099003|261022105027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	AV4OHirnR8KkP+f5oqk3VUvyMcaavZ1lMyVr23vEm/D9kT7hgsCuYVBRobbkjLqzNIgRC9GE79LF3TV7zX6euO0qnf4ZTiQG0tZop73Yv2u9pIRqs6JQuhQHPN1hIfGGDQZTB6rYmpGsth8Xz84SMu9adDFWfBT2a2WqdF9qk8Kot2Z1u8+pDapPpn6NxB7lHnCFIIQ7q7ioKYGwHwfyCbA2AeRQIyTKomAyeAFAqiq+65LLKPTl09+UZqHLGN/iNXbjsCWS7a2DwQKzfCRZ8fKK2uwtrDlYqAIN+tPAmjAP8cqyCVRG8SyCYkdUzSy7kk9/lCRBTx7Sce8IHScH3umQXElIOElZjkIUnnzEbMEQnbVN0voTuMQ3v/FxX0xBKHK8hTVONChTlMzG9t+a6spWtw01lshOghstAbC8PjiKBKCQWJv4PsxNaswLkjriD20xEqWUSX/jTrazzsNdAiAG7OR1s/uD6sZSquJLivwPU+Y1+HDXavM/3yA+r8QoqbMcAef/qH0Am+InGXt9A3z27U3gcxRCyZhZoG/xpEJZDvk9yafoI2UvdnSkBNNyFwWLlAJOf2KL9XTUN80qSFH8uXi5Re6hh4WDkfmtHv9ekF6Zh1upVa9NbOH9VB3ALhBF61+GLQazDREkElg0sY50eerZ7yD0AQLT3nwpnPv6Bl7tGyVdsNWiYEV28gjuLUCUfDoOHN0vrhRXbx/I7g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261022115727099003)(10067099003)(261026121527099003)(261021130227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022113327099003)(261021135927099003)(261028144727099003)(261026135527099003)(261021121427099003)(261021123027099003)(261026130827099003)(261021133027099003)(261022105027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xFLbGmkqx4/aYDObNOa1tC/laMXWSJvUPsQuGevlod6nGiztL5SkaJ5owXb3Yf7/cigys5VkalgPvzWZ/bjKTU9Kkxz54we1A0gUtWco889I05qEkJWH0CcV4aYlM0ytOEtQniWqPqvBX1qdTH4BJm+bMxgpmeNyBYoPUt6+7y07boMfJsnORrilr/NfWzfJPTC73w4vKkvh7GLoAvOXCVKME/KF/ykWIPIcE+ZXaVG6nHlL/CYJ0LAxs248WWUzw1j9SkSfgfwtFfrJv69pzWrjd1gT+C68FZuZqH2u9Dp9X+EkG2AsPNMcM4fMXvvE1mCCB1WeRO3/jDAgbAyCx51AO98ptclhy2mxWBbB4C8H9XPrMOC8SoEAgH7c7WZYwtrOi6BOe1SbDGH5X0rYh3mkDJF1yPO//ra3JSsJXtq0pb12oN/XjzPsd3JEZvh5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:25.2911
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f5aa9178-1fb4-4f58-41ce-08df5c2d5f63
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB220826

amd_sdw_read_ping_status() returned 0 on a PING command timeout.
This was indistinguishable from a valid "no peripherals attached"
response, causing sdw_show_ping_status() to log a spurious disconnect
warning even when devices were actually present.

The specific scenario this affects is CLK_STOP_MODE suspend: the
SoundWire clock is stopped but peripherals remain attached and retain
their register state.  PING commands time out because the bus clock is
off, not because peripherals are absent. The cached value from before
the clock stop accurately represents the current topology, so returning
it on timeout avoids a misleading "no peripherals attached" warning.

Add ping_slave_stat to struct amd_sdw_manager to cache the slave_stat
from the last successful ping response. On timeout, the cached value
is returned instead of 0, so sdw_show_ping_status() sees the last
known good state.  The timeout itself is still reported via dev_err();
the cache does not suppress the error.

ping_slave_stat is initialised to U32_MAX in probe and reset to
U32_MAX under msg_lock before any failable step in the POWER_OFF_MODE
resume path, so a partially-failed resume cannot leave stale
pre-suspend data behind for a subsequent ping timeout to report.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c   | 18 +++++++++++++++++-
 include/linux/soundwire/sdw_amd.h |  4 ++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 85763082b664..17f10724c2aa 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -549,6 +549,9 @@ static void amd_sdw_read_and_process_ping_status(struct amd_sdw_manager *amd_man
 		mutex_unlock(&amd_manager->bus.msg_lock);
 		return;
 	}
+	amd_manager->ping_slave_stat =
+		FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response) |
+		(FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8);
 	mutex_unlock(&amd_manager->bus.msg_lock);
 	amd_sdw_process_ping_status(response, amd_manager);
 }
@@ -560,11 +563,12 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus *bus)
 	u32 slave_stat;
 
 	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
-		return 0;
+		return amd_manager->ping_slave_stat == U32_MAX ? 0 : amd_manager->ping_slave_stat;
 	/* slave status from ping response */
 	slave_stat = FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
 	slave_stat |= FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8;
 	dev_dbg(amd_manager->dev, "slave_stat:0x%x\n", slave_stat);
+	amd_manager->ping_slave_stat = slave_stat;
 	return slave_stat;
 }
 
@@ -1183,6 +1187,7 @@ static int amd_sdw_manager_probe(struct platform_device *pdev)
 		dev_err(dev, "mmio not found\n");
 		return -ENOMEM;
 	}
+	amd_manager->ping_slave_stat = U32_MAX;
 	amd_manager->instance = pdata->instance;
 	amd_manager->mmio = amd_manager->acp_mmio +
 			    (amd_manager->instance * SDW_MANAGER_REG_OFFSET);
@@ -1535,6 +1540,17 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
 			amd_sdw_oe_ctrl(amd_manager, true);
 		}
 		writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
+		/*
+		 * POWER_OFF_MODE tears the bus down completely; invalidate the
+		 * cached ping status before any failable step so that a
+		 * partially-failed resume leaves the first post-resume ping
+		 * timeout returning 0 rather than stale pre-suspend data.
+		 * CLK_STOP_MODE leaves peripherals attached, so the cache
+		 * remains valid there.
+		 */
+		mutex_lock(&amd_manager->bus.msg_lock);
+		amd_manager->ping_slave_stat = U32_MAX;
+		mutex_unlock(&amd_manager->bus.msg_lock);
 		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
 			ret = amd_sdw_host_wake_enable(amd_manager, false);
 			if (ret)
diff --git a/include/linux/soundwire/sdw_amd.h b/include/linux/soundwire/sdw_amd.h
index c8bd8e1a4771..bf97c790c669 100644
--- a/include/linux/soundwire/sdw_amd.h
+++ b/include/linux/soundwire/sdw_amd.h
@@ -82,6 +82,9 @@ struct sdw_amd_dai_runtime {
  *   only OE was disabled; in the latter case amd_resume_runtime() restores
  *   OE only, leaving keeper and schmen untouched.
  * @power_mode_mask: flag interprets amd SoundWire manager power mode
+ * @ping_slave_stat: cached slave status from the last ping
+ *		     transaction that returned a response;
+ *		     initialised to U32_MAX ("no valid reading yet")
  * @dai_runtime_array: dai runtime array
  */
 struct amd_sdw_manager {
@@ -111,6 +114,7 @@ struct amd_sdw_manager {
 	u32 wake_en_mask;
 	u32 power_mode_mask;
 	u32 acp_rev;
+	u32 ping_slave_stat;
 	bool clk_stopped;
 	bool pad_fully_torn_down;
 
-- 
2.53.0

