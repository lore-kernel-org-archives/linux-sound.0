Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602661;
	b=WAAO1A789RgH+1pfNWme1jo0CCeMV4JP2x2Q5dRXT0Cnp5uyBxUF7mYNbetdRIY2m8r6
	 9LLsnZ13p4s2s/TkSIeS7byr74ZVRiyMHUjt/Q69xjhuPXjWDwCN57AI6KGJg/1X/ajc4
	 WugQbkq8hAyLJRvwvK8EJtEIGehWW1f9VFXTVfK1I5mOLO7M33VcxPyseNuUGdKVCk0f4
	 PzPosrkRtpWLQpSPL4EL4QgencZmwswgDlAdy0ml9v3ZnW2hvqLaIiW/61CduI39HVL6t
	 chdRKtSl15VD4iBPOSnUVap+d3mFhyJXYsO8BVBvH+mhkgncU19pHiShDOhsEF0Y7zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602661;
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
	bh=i7JkKcYWedTKcgEhTgtmdF3Pa76Z+bzIEs4rzYhMnvw=;
	b=aK3EO83BEYYXJ3gyFhKmx/CpNoMg8ygBTH9qoaUclxeWmZZCQ1+gKvRJ0DXyCi3lq61G
	 5ccg6MP/4pmly2zRhdE8/fU90CS60KD5gMANv5lQn39yNk0eLXJNYnEVNveQELKe30RUi
	 hvHYlK6X34Idy96h3jPXVLOVk7orpHg8eBsMHUSuBYC/O95umfaUpchgbYtVfxSEuvQUi
	 x8gFtadNIrjMqSgDWDSB6p+GTaaZauXT2NTeNzsgqNM+b33GMuhEh9QBbvKJFwYGO54vy
	 Ow0XnvQtTNLjWots8BQnZEZ4UKvVb7dPv+hJBBzumrMNiBZ5lHaEKpP5atD25uBOisA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BtLJzVap;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.10
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012010.outbound.protection.outlook.com [40.107.200.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E1E606A32E;
	Fri, 18 Dec 2026 14:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E1E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BtLJzVap
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fgfl4bSBiOK0LjwoZCbX2S22rvWYMQ7eiI7eL5X0ks4SNCynp0mTDqjh02dXo/ik4elIfAQWwTyQOnvEOm1kS3pqtDy0xoogIjx5sSLX0SQ21IKDgRXN5SG3FYyUcMse0qGYa1Mxwq3xGQ9+sc+vkRjl+cRd5JdiRYGWMPchEPRdzKcgdnL9HxS7a04SG0pdMZFNkj7JxZxV6RIYctFQ/UySAvAUv97ldhj1VSN5SfCiNPxX3JtWbfoI/kx99DD/l/HrK26/T665EXWTajXPbIS/ZPuXcRAAEDlsl+XQLmMQ/0s+UwBY4ddpiayTYy1yW3ioy0j1vMH5KBQpBjfHtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i7JkKcYWedTKcgEhTgtmdF3Pa76Z+bzIEs4rzYhMnvw=;
 b=sc88S9Ohf9HUmjIxoCXa+XIUDOmOBG8sP5RFEqHFITacNl2uT07irsd0ASxWj8rEE8BTb+bzHBs/738D6ak27wn289VCwnyH4LJre/PL7woixlJXFbFL+y2KHand+sh4pp66ZBtLcVdUKgNMIGlVqbFtu/5CXWt05yLpAzwBv1OK2ShLW/bHiQFa8i681HJLWSfYaAwM9dS/Lbam4RVIIam3hVIDNOPjMS97kI6gYAbma53VKmVn10RRx2mLWxQt+dpbFbd8PsitrTkNWCyD9FYnz1aYmVr8/ymc6SvkMZztWq66YejTzqF8hKERiacnUJ+2/P26QtQXhadbfxQMug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i7JkKcYWedTKcgEhTgtmdF3Pa76Z+bzIEs4rzYhMnvw=;
 b=BtLJzVapVPealjMJ0ondKGo2LzbJoCV0a29nwKW4WkjeZYvlT0VKKyYFpDjx8IUq+/sPd1lRoN8UqAqsFLEXWR7kWkuITDwIzKIkq3OaGoA/bgplUotw3W9PomBbfJuvQqIYpf2fzkjxRv+TkQXK7IKiRI+a1sVedv6FIzZgU8s=
Received: from CH01EPF000C6BDB.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::b1a) by PH5PR12MB989986.namprd12.prod.outlook.com
 (2603:10b6:510:501::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 14:04:16 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::2e4) by CH01EPF000C6BDB.outlook.office365.com
 (2603:10b6:61f:fc00::b1a) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 14:04:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 14:04:16 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 08:04:14 -0600
Received: from sof-build.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 08:04:09 -0600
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
Subject: [PATCH v3 2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF SoundWire machine
Date: Fri, 18 Dec 2026 19:33:47 +0530
Message-ID: <20261218140359.828020-3-sravisar@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140359.828020-1-sravisar@amd.com>
References: <20261218140359.828020-1-sravisar@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|PH5PR12MB989986:EE_
X-MS-Office365-Filtering-Correlation-Id: 76d9f646-327d-4af9-9890-08df5d0fcd5f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|6133799003|261009223027099003|11063799006|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	PdFEwvHGeK2Gm33w9cRxiHURPWZqBKRvRfZvFGTaiq4nj8or0rpYoJw2x7gQnj7odlKVFToK1OXu3oK0HvBmASv5nOj0MiUE5TZU5MVy/LKfNrDYdpr4QnwZK0wCysUI8CCUEo0VfjneGWmJrlDXAb3mCSVRhvl5k+FZuetHave5FpDX2goERyRzidf+T87GcKmHmm+JdKocB/wJutvAJu57fre61GdOrpWImNzngnYi8NdBGdR+k0xsmLOvLvlMb0cB5W3DnK3rHr0PvgWdXTh8Qne/DCnO/0vQ0umXw20v6wWJ1zCEg9/rJlTRfaPkPtaggP4X/3VV/abr9YksLIyPMaYxDWZjbxY3dydgBUA/x4opaWa5AIvVOcCUCP6erma/hI95tB/BNBzXf4Xxn1xJu611tJphRPKTjpmM85iUYlcVZ8XBda/0//5sx+/HKp+8Xs0vDgTJZy74cJZDLB1cDSTkFiLtUFNOfz1y8kXWjj2YC+PbhmZOnsWz7apBGAMDWZgZuhSsiqxUEC+kLHMu/RE+YpcVfAD2kZLd/26f/jeOp/Ejj+7HeQ8sSQR7uNKfCQBNqK54gwKQFNr33VHhdu29t30V9DzjADo4VA70I2MXthY+eBiK0mSlINJJiATGh462YoYPVUsWrEKaCKVDPQVfhbZpasrwq3PV/H1vxPCEo+y08/w51t9bqkjGmflHkOVZIS4H63dhsRfbRQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(6133799003)(261009223027099003)(11063799006)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9AVgPRcg4+qy3ZdW6b1Iv8N67R4eBhjrIvB56owQfxSmiqF6AUc5nH2iVmUJrflBVBos17B4dBEh94htDDLXUCbaAdT+9LboZYYiQVrironoeIJ1WWvn/ClP3jV4tE8+j7YSn+zmmoJiSZag3OW+Dt5aANljEgQodmX0wVqoGxU1oqYX87dQossrP7TIswf/0di0kAPpOt0VOOqTxBxkzzFj3tnmtHEnoxZnFwUYZLdsv/bXFEC87HL6dD3NsIliQoalHCw7Ov5L9AgBY4wrIbciweAVMm9D5Zh19gI4V4GbzINQ28tVOGbnsAoGNCRdN0gVUgZ4r4fMYdCd45PeFrm9tKkFe1tmtaTvAbHpCqlN+oX1BSOvrh8T62tyvu3qNRFIqfI/qq51YNGGZwuQ5f3hSM9afpwc8vsuCFdP8pDjwAuDQhTiQb5yEXe+o4IR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:04:16.0588
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76d9f646-327d-4af9-9890-08df5d0fcd5f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR12MB989986

From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>

The SOF SoundWire machine driver supports platforms with an RT721 SDCA
codec, but the codec driver is not selected and has to be enabled
separately in the kernel configuration.

Select the RT721 SDCA codec driver so that it is always built along
with the SOF SoundWire machine driver, as is done for the other
codecs it supports.

Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
---
 sound/soc/amd/acp/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
index 71d727db2bdb3..3809842c23032 100644
--- a/sound/soc/amd/acp/Kconfig
+++ b/sound/soc/amd/acp/Kconfig
@@ -157,6 +157,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
 	select SND_SOC_RT1316_SDW
 	select SND_SOC_RT715_SDW
 	select SND_SOC_RT715_SDCA_SDW
+	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA
 	select SND_SOC_RT722_SDCA_SDW
 	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
 	help
-- 
2.43.0

