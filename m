Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318419;
	b=wrQ07vdMgODdl4f1y3Alk6BqzaD9r9PheyUhpfn2+da+xrHR9FFW28bVqMsw/rVER3Ng
	 c7G+uY2lMGuXU02YP22ZhYOzmSUbeBI+9MDOFdpkkdBUoQwjHkY4yWS5VObgAvN0+sIZz
	 Z6cfPUIIpyIiUndodOEmYvIOmZNgT/BWkMLJWB4V4LWTe2n1eShQgk94hfdLaea8IsDlY
	 j2CaS9qrvjbGsWF+ngF3uX8Ru0ubeYu5B3Esx9r5BO2PFuJzkpzE4ukZjG99U+Po+TZjA
	 YiYTvQqxkBI3HpcNPYPucvktITGTXIMq9B+3Q/2SXIhiJdc4/eUCEeBcGgs8xx1YpiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318419;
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
	bh=t7B4sPfN7U48IZ4iST0Q7BbdURNJhQCJ7MSSmTfmJqs=;
	b=r2QbTdfa5qexAltzK977RAYdSNXjksW0AMAvX4pgXWQMRLPXOUPTf7q8vXHYULB01Hl0
	 IBhFq9L8vToH72JbYgciFcLDYEo8+r8NLUvCKlBP1ZeLDUc33ee8VbeKrt9ZA/yFUslDy
	 M4aalHzprygy2rKLqNoDOLPYvkYYsBNBL9nCa5hPBnBrEe/wepnW9DH3ndPJtwKEv5/xf
	 SL3uGZsvzRYGDqc/+8+CXWMHud5ae7Hg/TH14SkWE7vO/AKg0ULxbk0inoA62ZJpOI6vi
	 Y2IiGxnLqO3YtfIdo87Q8g7gmLOT8SUULrPf6mCD/dab6mcmq1J6nnNfhu77lIdYUGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x97nMTmH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.21
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010021.outbound.protection.outlook.com [52.101.85.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BA4606A337;
	Tue, 15 Dec 2026 07:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BA4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x97nMTmH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oqnD50QSEDISiVOxln2kkfjTMdLoMbOFRPzvivTCyOwGdB41dw9IjAwGYLUZpb9K2mV3YNNEEBrLSbm4hJIM3PyCJjw/TKFfXQ/SUbUNvE/YnL2Aqmxn1IwuJDoOseUixCBLlFFRDM333WwlWp9HJOj6zRfxN8Sn0cOsHkkOZex9Ep6YCeXkpIn+7Ngc/QDNippKgfOe0UzjYrdiPs9sFF89d9uz0yQ4ZHIrc+9V2FuvNV+v4yPP8e1XINavCrCCoPa+6SCN2ngXpgBj3Kh2ay94g5mszhIDPyyljMcn+ZsXmtaFkYxPtk2wDOQXt9mkIflPzANXpYQZYiw+eoLGlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t7B4sPfN7U48IZ4iST0Q7BbdURNJhQCJ7MSSmTfmJqs=;
 b=ovOTDbEXaBxnO/vqHsxbtjj+Wh8J2+YuHGfI9kQ8OSKqYwnTxLc9yxh7+GSrILIuSOsnTcJZ0nLmG2OsrKHwdjgl7QZB4ELX7YD8UX/zM+Wefvq/IHuAVBEZY0/rQUlfl4dNqoOcQAemlYdXkhuvDqiyilXnJlqRE43UtetsrWbDU/W6eZSSdN45+pRmI3Pi5uQSkza567Fy2Q5ZxhNdFrWSwl2rC7tSssKBeUGFuecDrgGyJFy3vrjlZlpU6BotDp849+4GSmRqomW6REgMNB0RZqvC1ir7RgjKNEWTgeKFPrPJZ6SxgeYxhYmfXoJdyFakQkZYz7ClzlPPAisoAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t7B4sPfN7U48IZ4iST0Q7BbdURNJhQCJ7MSSmTfmJqs=;
 b=x97nMTmH2n/IE7QH4Qi39D9Ut7vsJe42WyBwYZEgvTXaxfWAmyAJK7wMDMPA2K1mAvjz8NWVO9v3HWLXqythx+TaWWhtXgCfZdFG2dvXL/tVDMf2SFHfgmWataMV9fL2CjMgKdiKyjXxYzQNky4yA5Yl9uu/6RkQ0VWFxixYv7s=
Received: from SJ0PR13CA0204.namprd13.prod.outlook.com (2603:10b6:a03:2c3::29)
 by PH7PR12MB6660.namprd12.prod.outlook.com (2603:10b6:510:212::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 07:06:50 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:2c3:cafe::ae) by SJ0PR13CA0204.outlook.office365.com
 (2603:10b6:a03:2c3::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 07:06:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 07:06:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 01:06:49 -0600
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 01:06:45 -0600
From: <sravisar@amd.com>
To: <broonie@kernel.org>
CC: <alsa-devel@alsa-project.org>, <lgirdwood@gmail.com>, <perex@perex.cz>,
	<tiwai@suse.com>, <yung-chuan.liao@linux.intel.com>,
	<Basavaraj.Hiregoudar@amd.com>, <Sunil-kumar.Dommati@amd.com>,
	<venkataprasad.potturu@amd.com>, <Syed.SabaKareem@amd.com>,
	<Mario.Limonciello@amd.com>, <Richard.Gong@amd.com>,
	<Vijendar.Mukunda@amd.com>, <linux-sound@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <sound-open-firmware@alsa-project.org>, "Siva
 Subramanian Ravi Saravanan" <sravisar@amd.com>
Subject: [PATCH] ASoC: amd: acp63: add RT721 SoundWire machine
Date: Tue, 15 Dec 2026 12:36:34 +0530
Message-ID: <20261215070644.2292841-1-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|PH7PR12MB6660:EE_
X-MS-Office365-Filtering-Correlation-Id: f47990e3-c0e9-4788-1803-08df5a79fd73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|11063799006|6133799003|261022105027099003|261021121427099003|261026140227099003|18002099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	47JPb7YE6lho4aTAPw8n0vXbflZYbdifFh7gb7tmi5LJD479uEfkhljas3UF8qAkkytNVgI9Wg3gGi0QbYYkcy+9gIDpYtPv0UzVEpKDxmACRwvLatvYZAoxjuB3OY00pjRLX4VFiXNiE4//tfxLAb5zGp6SZqHXMEmx9m/jG+XSfIYnFnoqocNhXZWqF7vVJa8nZ7MmFtQ1m34R5uqVkaK1RHGhN+cqqIyXBC9g08Q5KWXMk48d65kEvd201PE/stt7Jd7eq0gnM6LoWqOEECKcozGbLjXGmiYTI3a4QQrKtPS1/1URT3JuBjHOASnw+BWrg7Q8qzcoCSLK6Snn/8LI/Li+kBRlo0gBO6aQasSeksXVQnrImKvMviJ2Qwp3WOvzv3GJqY0+wDcGiJEt8ACkOo7oCobdcpc/+o8HwqyB84rFQFQoW1ujMAtrdIH+MxucXLny/JVJ/t/FKVzPRmwN0el1hnGZGRYBpFBaWdu8kY39dyaCQ9yeGaYkPWir2OlC+VbZKjP0SrGAWotUdfLMyiCISi+ntrY+wd++ZZ9Dv2JAdtMSW/WTw1ibSdoPmmnnLwNi0XyLYPb69dptDvjjTGKDeHuOGrYhZcFx35A7J2bwVz/38CjkW1+iNxQa/FoaEVKyJ0+LIgng9kyPf48eJK9dUIcHtc3Hjcicqc7N+2yo/QcEmcvm9TdgMcU6fq3oQM2Br/f6DMHGDzsavg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261026140227099003)(18002099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	twEwL83Rp2e+idSaomW/4M1ZLxaoFJHXkRDxCYUXAYE6PgC7SA+QFDEFgcPUvuw8rM105GuxHjkFXYfTu4qYZQlhXfgv4u7c/nt/QggkEq5L/z+MHrExz8CWCJhFi2yxUIeZ9i+/LnVjPKyMTY93o/pu4erhkuhjskOPw53bn81C2YGQ3kAZ2nwGr+Jcq6LEuihYofcviQTxq411nww/C5pQ0jAySbvljeolmOwUcgvN9eefyJ0mf8tqd2nqqeE4Qpex0FNMSxK4QbaSgzfuu05ItRDB0bvwrglpbysfXZ1KrD3O0NAye94m7pAuomBf4RQMixrb2yuOGBgN9ku8WLJlEL4UD/9zY0TNJwKCcC8jsARgb2YXoeB/4n8qNw60R0ac8FS/buHIOlIwDeV05jxcgYxksRE9FEBn1J2arQQW5ILvak6k9oAuh/TMqdXl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:06:49.8339
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f47990e3-c0e9-4788-1803-08df5a79fd73
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6660

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

Add a machine entry for ACP6.3 platforms that have a single RT721 SDCA
codec on SoundWire link 0.

RT721 exposes three endpoints: jack playback/capture, the internal
speaker amplifier and DMIC capture.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/amd/acp/amd-acp63-acpi-match.c | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/sound/soc/amd/acp/amd-acp63-acpi-match.c b/sound/soc/amd/acp/amd-acp63-acpi-match.c
index 4f448c711c2c..5dd257fbe54d 100644
--- a/sound/soc/amd/acp/amd-acp63-acpi-match.c
+++ b/sound/soc/amd/acp/amd-acp63-acpi-match.c
@@ -510,6 +510,45 @@ static const struct snd_soc_acpi_link_adr acp63_es9356_only[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_endpoint rt721_endpoints[] = {
+	{ /* Jack Playback/Capture Endpoint (AIF1) */
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{ /* Speaker Amplifier Endpoint (AIF2, internal amp) */
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{ /* DMIC Capture Endpoint (AIF3) */
+		.num = 2,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+static const struct snd_soc_acpi_adr_device rt721_0_single_adr[] = {
+	{
+		.adr = 0x000030025D072101ull,
+		.num_endpoints = ARRAY_SIZE(rt721_endpoints),
+		.endpoints = rt721_endpoints,
+		.name_prefix = "rt721"
+	}
+};
+
+static const struct snd_soc_acpi_link_adr acp63_rt721_only[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt721_0_single_adr),
+		.adr_d = rt721_0_single_adr,
+	},
+	{}
+};
+
 struct snd_soc_acpi_mach snd_soc_acpi_amd_acp63_sof_sdw_machines[] = {
 	{
 		.link_mask = BIT(0) | BIT(1),
@@ -533,6 +572,11 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp63_sdw_machines[] = {
 		.links = acp63_rt722_only,
 		.drv_name = "amd_sdw",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = acp63_rt721_only,
+		.drv_name = "amd_sdw",
+	},
 	{
 		.link_mask = BIT(0) | BIT(1),
 		.links = acp63_4_in_1_sdca,
-- 
2.43.0

