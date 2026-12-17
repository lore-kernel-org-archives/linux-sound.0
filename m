Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506296;
	b=NS/UjWjL+UTj/AEYolq/CkNj1zl2kUXJmC+yf+c2Km02wK1EUsihC5buLxoUTwNPlB+2
	 w2Bpj1rRxidYR6BuABaZI4gKt7SKh5zXS4xyur3YXbzzXxrK0SSjKexvt5Q9dm1zQLxrb
	 I4W0UnhYRFpkAaMrpTupHdtqNtN5rZaYSvRGvA73QUYJtXZqNwCP7GeV3P4jlVp1if5O/
	 l3KCE6AB4yaC8xz8+1p8B61NXk3BrS80Mow7zDEWmTZXXlf0gRdWzk1AVmZiUNP7C88as
	 vXQIXwuBX5qZ5XNizNsIfDTwixu1tRUoR3jOzEnR+fa+e4C7jaIqq9aJhlulteZ5fbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506296;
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
	bh=YR4c76TKop4Acd9iAL/O+8kH5/2RtzIPxExVjfRQ1AQ=;
	b=AMUTQvKECDZUH3sYROD1VmTNNu08VPl77eaQSGT18SrLI2I50ZuERzDKzIMY+BZxxvBU
	 4XE9fu9Vn1XQk6Lj7o2Dsc+AJd2V/JTEcqEdF2gzimrwkAlfxJBdrKh6Z+Jz0jfkqK79H
	 yWvA9O0m9kbx5gGcjTwzGBlgB+AI2USrLA5pChMQofKNnTzaurcWGQb1oEe3KfmSISmEK
	 4SF49rrPYHGc2uBgkvAxZjOhN5nk65YaZbn13WXPraWwS4isBGIhtpbgHeGljtyNJqhaa
	 gGznUHFEYIc5AT5YGeTLZU57pWmnrogFU6yEBLndcbRcwhxStn2OooKjYbVuPi0OtAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hHffjvDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.55
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011055.outbound.protection.outlook.com [52.101.57.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9C3606A31D;
	Thu, 17 Dec 2026 11:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hHffjvDF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MaitvPd8AtzziOd+xxsJtpT0PbVJWeRJ1OqJ5rAIaa/gdijSAVILN6hRAi3Zarfi1b7p62Sj7NdUBghzGXrfC4mRUrT8vewd9Qtjubwo71z8ro9FZ810RqGARO9o0htqAecptR/WgM8loi3g59dJyPBNsazOhytdT8rJllkQaHzd3Ki0gank2vATrYIYj4SqbqS68cbBe2IwmEhhNN51NyV49pDqIh9mA8LVZOZ9FsO/BHKE4EasUQpN4mTuakgoMQ1rHQXFYBkxWkxB3o9MSD19674XAdTWQTzNKfgK/KvX4AeHNVL6ZPsZ9empE/i79VC1MlzeRC4hsCf3vtOzJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YR4c76TKop4Acd9iAL/O+8kH5/2RtzIPxExVjfRQ1AQ=;
 b=EgH2rmlqhw0HCZygiTynETzDRlPqab+Ixd3i6BjaSVHV7QACMrqT4BV8FKncaH1cWYZl328QkHKrZ6kJldmNWAxxgFyhBJLYv1yjjlHgWZTaVgiiniGuFKPmfLU7Ojg58JNx9JIFPKHJcWK+z2cqnsohFbg7XKubcpYYff/bzzDojvnfR7SoeZrAGhOQpQn4JE6rICeIgXSl6xu45u439N998Gb0UC/+zWY/t2Ku8dRAizoDT10fkR5LXqQew3nVg931ZQY9eqBVoTIQUvp3oirbWkn62px2PybBPyNFH2Bi9CQeQ0HE74f+VksWuGAtUQnAvGE1Vh0wpmicDZdBHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YR4c76TKop4Acd9iAL/O+8kH5/2RtzIPxExVjfRQ1AQ=;
 b=hHffjvDFlHuIYjfYFhfH53QX6r+ztC/u7hDg1wFkRLmfZkAYKkTFwB+OsdHqxlszeUr862mE69QrYSwFLWVRky3dPuhzmc2MOjKvvzufLB4JBRYSJVoArZ4RVhsww5bgo8iax3uTOTcHmRzof86JrhMXc3H6YKXKOmEn4NR17UM=
Received: from CY8PR10CA0019.namprd10.prod.outlook.com (2603:10b6:930:4f::15)
 by DM4PR12MB7647.namprd12.prod.outlook.com (2603:10b6:8:105::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:18:12 +0000
Received: from CY8PEPF00000054.namprd05.prod.outlook.com
 (2603:10b6:930:4f:cafe::49) by CY8PR10CA0019.outlook.office365.com
 (2603:10b6:930:4f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:18:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF00000054.mail.protection.outlook.com (10.167.247.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:18:11 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:18:06 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:18:03 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 09/11] soundwire: generic_bandwidth_allocation: export bandwidth helper functions
Date: Thu, 17 Dec 2026 16:45:01 +0530
Message-ID: <20261217111601.3595292-10-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000054:EE_|DM4PR12MB7647:EE_
X-MS-Office365-Filtering-Correlation-Id: 827e766f-c55c-4eda-f0d6-08df5c2f6fe1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|11063799006|261026121527099003|261022113327099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|3023799007|261021123027099003|18002099003|22082099003|261009221727099003|56012099006|261009221227099003|261102123227099003|261009223327099003|261028144727099003|261009220027099003|261102130727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3rR3jFaNilNCJrzDCv5w5tPyW/B4kxXEy2gfiz8qxEmactjlI2vWcXwiUmBpEQdZ4ioWkK4Xn8SvnLs65Ysec5WeVHZfqKK6GplOXAZAgYH4YfX1G9krnNQWJUXjXIV/MMHkUutTIi0pICfZpXkJfXW9J7aeAMgcSOxRzT4M/TYI+qfsl4I/oBtFbvaZlY52s2Rj6ipQWcl57g31WvHwpjW9gwveZmS8mZWc9wYT97tAnDY3XDN5RC3TtDVW1221bm5fn4iKZSuYwC4IwLUBXi7iYrzDmR3tvfGqnSpjszZwTFsgwCdZhLTwE+gn2udYYS5blyqeIXAvNt4YpVUzdy6INFLEOj5yMx5R+DXPLTrbQgTWfpcEEC+2FQE8OuzRibytHKL8f0Ev1ejgJcjabEsXxp75uL3d5z67wTa1uHkjCJtu2vKMPNkEf6QRLv8VTU00NPa+VDIQLQFELGdAA+NqXcnIjTHpsS4OfmOcoy7k7t2oUDJrJiUxxzpeNyHEaiBgOddCx421yF4E54TRo7sG9PggyWP0D/WGHnniZCZqPX+gJnrSBKaAvB+7vX05twy+SaPhUUHtuBXukV4jqAA05cy3xZDgM0+wFBiWZC4zyrUgSHm2UdjmkWfTIWcE1L3UE9rQN9eNUVHiI2CWMpj9nqMFG2L2oFfyNFeXeIAROgMsZ2wPjwrr8wxOOGx4ycfWsxNcohK60R93FU8gDQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(11063799006)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(3023799007)(261021123027099003)(18002099003)(22082099003)(261009221727099003)(56012099006)(261009221227099003)(261102123227099003)(261009223327099003)(261028144727099003)(261009220027099003)(261102130727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0r8SX/RMoHUtJeCHrv5zFeAYHaXkTc3UiY8qD0h0OPITXRcfBKTYFHnYl822+ziwbtvUavwVIY+awlW9DT1TUJWzQKwDhV3w3p0dzxWX2noKSuadFeNY3VxTdErxzYQc/HW3zzV+Su8PGkDfVxs0dJLONKgSio5iH5lax1Bn4kFzmH7BHRhMkKOrLFQ6M/JN1qBFFjhixFnKiSzyQtTjPFFxjW0lEZL/oml9DI2EhZ+iP5TXAPb5PI7lfJJhn3DCpZv5AoYZUZDahNPlRlKuHUGHj2k8COYmFM+sow8daa4rG703bfoAU15ezlh4MnVc8/WOgO0RV/y4G30WhDJYyI2v6w1xjEy3IsiQFj394UTz1OmIdbxSA0fzm8wCE+SgUmDgW5EQPX7tPoKzDbQrGZBfOtjQenvdTVwG3NuEBtvvAKuZ9MvJcgnDOIjjwubW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:18:11.9299
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 827e766f-c55c-4eda-f0d6-08df5c2f6fe1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000054.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7647

Export sdw_compute_dp0_port_params(), sdw_compute_port_params(),
sdw_select_row_col(), is_clock_scaling_supported() and
get_manager_lane() so that out-of-tree or modular SoundWire manager
drivers can call them directly. Remove the static qualifier from each
function and add the corresponding EXPORT_SYMBOL() and prototype in
bus.h.

Signed-off-by: Poojitha N <Poojitha.N@amd.com>
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/bus.h                       |  6 ++++++
 .../soundwire/generic_bandwidth_allocation.c  | 19 ++++++++++++-------
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/soundwire/bus.h b/drivers/soundwire/bus.h
index 476387b70472..643a05a3688c 100644
--- a/drivers/soundwire/bus.h
+++ b/drivers/soundwire/bus.h
@@ -244,5 +244,11 @@ void sdw_clear_slave_status(struct sdw_bus *bus, u32 request);
 int sdw_slave_modalias(const struct sdw_slave *slave, char *buf, size_t size);
 void sdw_compute_slave_ports(struct sdw_master_runtime *m_rt,
 			     struct sdw_transport_data *t_data);
+void sdw_compute_dp0_port_params(struct sdw_bus *bus);
+int sdw_compute_port_params(struct sdw_bus *bus, struct sdw_stream_runtime *stream, bool prepare);
+int sdw_select_row_col(struct sdw_bus *bus, int clk_freq);
+bool is_clock_scaling_supported(struct sdw_bus *bus);
+int get_manager_lane(struct sdw_bus *bus, struct sdw_master_runtime *m_rt,
+		     struct sdw_slave_runtime *s_rt, unsigned int curr_dr_freq);
 
 #endif /* __SDW_BUS_H */
diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/drivers/soundwire/generic_bandwidth_allocation.c
index b400f4c6cd5c..dcc996a15175 100644
--- a/drivers/soundwire/generic_bandwidth_allocation.c
+++ b/drivers/soundwire/generic_bandwidth_allocation.c
@@ -124,7 +124,7 @@ static void sdw_compute_dp0_master_ports(struct sdw_master_runtime *m_rt)
 	}
 }
 
-static void sdw_compute_dp0_port_params(struct sdw_bus *bus)
+void sdw_compute_dp0_port_params(struct sdw_bus *bus)
 {
 	struct sdw_master_runtime *m_rt;
 
@@ -136,6 +136,7 @@ static void sdw_compute_dp0_port_params(struct sdw_bus *bus)
 		sdw_compute_dp0_slave_ports(m_rt);
 	}
 }
+EXPORT_SYMBOL(sdw_compute_dp0_port_params);
 
 static void sdw_compute_master_ports(struct sdw_master_runtime *m_rt,
 				     struct sdw_group_params *params,
@@ -408,8 +409,8 @@ static int sdw_get_group_count(struct sdw_bus *bus,
  * @stream: Soundwire stream
  * @prepare: True when preparing, false when depreparing
  */
-static int sdw_compute_port_params(struct sdw_bus *bus, struct sdw_stream_runtime *stream,
-				   bool prepare)
+int sdw_compute_port_params(struct sdw_bus *bus, struct sdw_stream_runtime *stream,
+			    bool prepare)
 {
 	struct sdw_group_params *params = NULL;
 	struct sdw_group group;
@@ -443,8 +444,9 @@ static int sdw_compute_port_params(struct sdw_bus *bus, struct sdw_stream_runtim
 
 	return ret;
 }
+EXPORT_SYMBOL(sdw_compute_port_params);
 
-static int sdw_select_row_col(struct sdw_bus *bus, int clk_freq)
+int sdw_select_row_col(struct sdw_bus *bus, int clk_freq)
 {
 	struct sdw_master_prop *prop = &bus->prop;
 	int r, c;
@@ -467,8 +469,9 @@ static int sdw_select_row_col(struct sdw_bus *bus, int clk_freq)
 
 	return -EINVAL;
 }
+EXPORT_SYMBOL(sdw_select_row_col);
 
-static bool is_clock_scaling_supported(struct sdw_bus *bus)
+bool is_clock_scaling_supported(struct sdw_bus *bus)
 {
 	struct sdw_master_runtime *m_rt;
 	struct sdw_slave_runtime *s_rt;
@@ -480,6 +483,7 @@ static bool is_clock_scaling_supported(struct sdw_bus *bus)
 
 	return true;
 }
+EXPORT_SYMBOL(is_clock_scaling_supported);
 
 /**
  * is_lane_connected_to_all_peripherals: Check if the given manager lane connects to all peripherals
@@ -512,8 +516,8 @@ static bool is_lane_connected_to_all_peripherals(struct sdw_master_runtime *m_rt
 	return true;
 }
 
-static int get_manager_lane(struct sdw_bus *bus, struct sdw_master_runtime *m_rt,
-			    struct sdw_slave_runtime *s_rt, unsigned int curr_dr_freq)
+int get_manager_lane(struct sdw_bus *bus, struct sdw_master_runtime *m_rt,
+		     struct sdw_slave_runtime *s_rt, unsigned int curr_dr_freq)
 {
 	struct sdw_slave_prop *slave_prop = &s_rt->slave->prop;
 	struct sdw_port_runtime *m_p_rt;
@@ -556,6 +560,7 @@ static int get_manager_lane(struct sdw_bus *bus, struct sdw_master_runtime *m_rt
 	/* No available multi lane found, only lane 0 can be used */
 	return 0;
 }
+EXPORT_SYMBOL(get_manager_lane);
 
 /**
  * sdw_compute_bus_params: Compute bus parameters
-- 
2.53.0

