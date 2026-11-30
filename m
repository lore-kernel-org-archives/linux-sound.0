Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022674;
	b=EDOGQTsU5FGL9G+sxap6WCjtKxtgCXrDvH7Z65t+TWkVDTm/gPc3teOhRSzRMa6oQSqT
	 vxvrPUfQ2gFLXaVX+78HsXkHgqbVqVXwWlZt+VvX0kz7jInbOw8duWcz0p4Y5w7UfqI+y
	 kIrRMR4WsgInTCmaioT8NSMXMvgiON0lEC0ukfS24N+EsRirqFrVHzvE+VG10XE9XnrTV
	 QcTjNuPP3WTu0RYPE9GWwkmg1nc8ZS2a/ASfWpjN+8nP/971m25PUP9BXQo07hmGvk2tP
	 8FMWv2R8VYLJwrX/LUJYpfRj9/qmWsJb6qZ4czzu7CCexrqRqXQHZKE8PhCN2ZE0/tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022674;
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
	bh=+I1WLNIffw5k+5HMCw7fHvQX2EIlTUTrvOVzL/Yigfc=;
	b=DFEOtnyx4NHMLk0Mq00yidkOXvjVJVDU2ZH93uZ19Oe2yX+KqTn4Lrqc24IXuHJpYm/+
	 D4+wug7ncnlJAVD6Y5zJvO8ZFIu78pKL2U9TH4gqLvAMRAiHfPKIJUPTo8dmrUaHUSd58
	 0ZbVJ2VMPPui4y/EAnpBdu4B4wSl1oEAEJeElYfgK4i0X9d1jwAAdC1lIm31T6/ZIKmOi
	 1K30ciUGBln2xdivFWswwWT41Q8mXVB8zOCHSu+6dFBTaitBGOjVLz1daywAakyIlHbwm
	 O2ej/x3dof3n2zz+WqBoFszYaSZS+AhehgoPe7vC0vmmYw0O3vNXYop0ZqjfYAbNTKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TmwIt1O+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.32
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010032.outbound.protection.outlook.com [52.101.46.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380F7606A695;
	Mon, 30 Nov 2026 07:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380F7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TmwIt1O+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ztn9jQlM4B8inySWpOrhRxeKxKLmm9+wJAuPECXuz4QHgWIBUSpwCy1GUyboiffY7FWApLA9Adc8dO10rK5EIqo+24P26m459fa2d/0DpBydVzJ5iJw1itNpD1et0PTVojIIaLzOm5cdbL+J2mCdLyv6zkJsQVNdgJkQhI6yuKs0ICiZM00QPduGXq+rVchkzkTgCDXwuhLL1vzU5VTyevdLS6bkdJM7/5KXIW9gl53Uu/XtiIga3W9S6jutuLfy9VZSvAB0UuMD/yg9PXO4MvLK411B1bt0RvclV1qoDwmhUdZoCtd3k+8BMvg0e88wFj93KohElhL7YH7392IRVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+I1WLNIffw5k+5HMCw7fHvQX2EIlTUTrvOVzL/Yigfc=;
 b=LOKMddFEIUJ8uh3/yiXEw1D+qxQyKLfljIIk1VNi3W9Npo/rKG6KfVZbq9rXosVR09p27hrkr3cooUO05eqyui/uhc/F5NhgSAErlUfnEjYXcx9akEln7kl6UZLlqO1XdfydXkoel3M1fysgL4L0iHoy0Csk3P+ueyS/EIi4cuMeGpjsU/b9nuZ5WKZp4+fnY1txbriInAxdxbvuy8Lv00wcoWiMJ5m1IZqzIcK9anvFAoifreFRrQJMtGglyGc3ExrrLAkXFKNRMWm5wpA1+Tr3r7XN9Hu9Esmf1dAP81aOiZmBWl52fI2gjzVon7Yl1BZfUl0UWEEZHVypReKQAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+I1WLNIffw5k+5HMCw7fHvQX2EIlTUTrvOVzL/Yigfc=;
 b=TmwIt1O+dAXnAPnu53A0BII6vKlKniDsHE69UBwNXl5VTUWMsY9C/aZ2RwkjHH5dmuS50JqpuJzDaV2eD6eaHJpXCnqlbsJWh7yAM05MokLwQ43JEoibX/oG6+q2EyKHY2kh5VNE7RuFj5hmegEw+KaYOWQdAxADd0LGMjTF788=
Received: from SJ0PR03CA0049.namprd03.prod.outlook.com (2603:10b6:a03:33e::24)
 by DS0PR12MB8248.namprd12.prod.outlook.com (2603:10b6:8:f3::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:11:05 +0000
Received: from MWH0EPF000C6189.namprd02.prod.outlook.com
 (2603:10b6:a03:33e:cafe::7) by SJ0PR03CA0049.outlook.office365.com
 (2603:10b6:a03:33e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Mon,
 30 Nov 2026 07:11:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6189.mail.protection.outlook.com (10.167.249.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:11:04 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:59 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:55 -0600
From: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Michal Simek
	<michal.simek@amd.com>
CC: <linux-sound@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<naveen.gaddipati@amd.com>, <git@amd.com>, Dhanunjanrao Katta
	<katta.dhanunjanrao@amd.com>
Subject: [PATCH v2 6/6] ASoC: xlnx: formatter: advertise up to eight channels
Date: Mon, 30 Nov 2026 12:40:20 +0530
Message-ID: <20261130071020.2144873-7-katta.dhanunjanrao@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6189:EE_|DS0PR12MB8248:EE_
X-MS-Office365-Filtering-Correlation-Id: 92d1a465-21a9-4c1f-4272-08df4eb11941
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ohrPAH+NB5G3lr1bHHukRJuZA0rgTSfPgIWivBH3Ta3Hdn7cyuM+zNYfrbXbQZvyClFDvnW/VP/TFs0I4XXirWYMdsYWS/2MM+AucxIyZkTiEQ6c4hDGl3/sNyvTok/Xk8c3r92BIMppn4Hp1wwO1huaQ7931WXiNgEieDoxHdASl9xDEyTS9mk2fP56Ij3PYgaZKx6WaqNzHBUvRnzTEHPRomlCA02rj7xA1WBWkErWffJcvTCrWesnzthNzTD7Lr/lLs/B2x/hU/5vSStlVQ+nfLbbkcWs3PDEK6fHjzyhBiah3e7kgPrZaraATdQ1DsV+3YrRka1ewckuosQ72sfck80TjGFiP9eKmoMD4XYRfqYLJ35GxZV9BcjfkkoI/Bg8Q95eWFOB0WGyqUB9HNBvgmsE8HsRL3tOsvSSinRICLRO1QmZ0uHxdTWGFIj8MKcGOBZhNjfP1BvuadP3L/SK/uqTBvH8aPyNWDUBcpuQdjtk5q/vYCX0tOY9yCmaXQ5vkzFJxlinm5VT7ZMu1lYj8IIzpweji5uf4kAltGE7iY3Le8kZmCoI3g6ILtz0V/OpZx1XxtBJOFxQJlAj2iBCN+e123nHaYAgHBkfqGTv6ib76iKpMZD38J1IG15IfiyItulIJnvWZSAY9LJpmsOOU/XPm2PiKoNN32SIK8tE3AcYnh8eRd01SMD2iTFm
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3pZUA0oE1c8K0kSorUltHCT/L6eF/mknp+plB5EEDW203dvK+ObF9/dDjJfOJ6s2JX9VdMVGv5hpI8dxJK4IKUTua4CkpE9lv3AtechYadxQKmJ3SzslvByDp7aKnEEUJ0vm9Q2/7R3oOdRHw/Lq4EzNbG+PC86VQHIsRIJbXASvL77xcFUUp18F5530dhEnvz/gumvUepMloWs5HMBrDhx0stVqTdZxAKBbmoytt0pRu562VdCxLDg9HGYZfVt25avMlSz4JOQ92pC//a2gW8PBnBirq1WU+uv678bfUZJ3/miRafGwE7T6lUskrKe2C/5N4Qsu5a6PwHqUy8eVCw5jl8r66wDnMaG7hZbU1rhdwyPZCl4o4wpQWDDXNjnz1NOb+2MA5BybdxTJ3svCac8/8mdGmj3x+zgYDd7WMoZbnw9ZVjgDaghluN30FkO4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:11:04.8422
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 92d1a465-21a9-4c1f-4272-08df4eb11941
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6189.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8248

channels_max is two, so a design synthesised for more than a stereo
stream cannot be used for all of its channels.

The active channel field in the control register is four bits wide,
and hw_params already rejects a request above the channel count it
reads out of the core configuration register. The advertised maximum
only has to cover the widest configuration, so raise it to eight. A
two channel design still refuses more than two.

Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
---
 sound/soc/xilinx/xlnx_formatter_pcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/xilinx/xlnx_formatter_pcm.c b/sound/soc/xilinx/xlnx_formatter_pcm.c
index c412ce49d634..ad28f0dee81c 100644
--- a/sound/soc/xilinx/xlnx_formatter_pcm.c
+++ b/sound/soc/xilinx/xlnx_formatter_pcm.c
@@ -110,7 +110,7 @@ static const struct snd_pcm_hardware xlnx_pcm_hardware = {
 	.formats = SNDRV_PCM_FMTBIT_S8 | SNDRV_PCM_FMTBIT_S16_LE |
 		   SNDRV_PCM_FMTBIT_S24_LE,
 	.channels_min = 2,
-	.channels_max = 2,
+	.channels_max = 8,
 	.rates = SNDRV_PCM_RATE_8000_192000,
 	.rate_min = 8000,
 	.rate_max = 192000,
-- 
2.34.1

