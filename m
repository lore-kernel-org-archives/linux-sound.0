Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297734;
	b=LFj6sAHGRw15dWFda9Y7UJPv4wsFcUEd7VwTVSCACixrwwsJl4iX2Pq0LjaX03mMkCb8
	 XxPuGWMdFm3vPQ48uPvaHB/UqYeSLsWwH2BQfZl2hL9xd+39deN8tgg92PRQHIJGToUvv
	 ZaG2YrlB/Ije7qOVVVmHM6go1ROMsyWP8ht2dBgwYONLtQUdSc8G7TqGkEAohD191rZG3
	 Ur+hXvMacSSPb0VFZrBfGdQOOcm5NNQ6zkf4FmqwjLEY4oXjJD+hSu76edJ9wHU3maBTs
	 1u+rfys0udVc7V4NbRP2NWHo5LuHT7gwFZL+1rU5N19eQHb4kMmo6O573ByToBvnQXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297734;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NotSetDelaration:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=kJKmhDK3uBW0s4KiIxS+vLT9dFz2V9Z4WvKLPl7A2ow=;
	b=P2QHDayOyU/P+K0hUJFuxeWU371T6yqm12LT9h6WLSZ8GOPFoQ33v+ZcQ3itnm6SedGA
	 jq02EsWjv9BNlc7vk4TOVrav4uvHOyd+FdASaU0ADS/77c0mf4pLwA/Xw3JbXjSslpQWp
	 QkaMJFzwFPhgVjAMFr93rAk0ODXdNC1nGhYvDz6OXWNvBvlLwI8ysIsaM1iUzs9kkK8xL
	 8uHKisCsONyRx7ZrfoK9sJhWCXf+XlD1l7Yc8KCcBOzMCWgkRSRZXN95RArY8RYutGGPj
	 wpKdKFn2ch3SUIVH1AIvGF7av5cNtPT6iFNVTEsYTURWsdEPNWW/jvO8IZRowEaIZfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nuvoton.com;
	spf=pass smtp.mailfrom=nuvoton.com;
	dkim=pass header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=gp9nO9SG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.31
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11012031.outbound.protection.outlook.com [40.107.75.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C633A606A31D;
	Tue, 15 Dec 2026 01:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C633A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nuvoton.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nuvoton.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=gp9nO9SG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p40QK2jPpUa3lq9Y1GDd1xjFwepDJFPIYO5R4mryUTLeiktktWzkHKpdOZTVZd+9yMnp3c0uu4E4xdPsOQb8weE7942vBnmMcdPuNk2GXQklDTV15bYYIGuBkcbY0cjh8XvyCtFqkjGi752OrF87FP8Ba88oNN2Khotr+P2ZKqBsIJ3ixByRGBxxQCA1LOV6sJMoBK3/6fC3SkvFGbzpAHG1cT9nx/IzlpD1TGpRdMM7lu32n56YpkDNKDEG5vW76jY2BTkOrfh3RZwRsHbAPPUJD/jwW7vojRtETq+6R9XOXHybRrW3B2OnNM1ydlLHgqofJqCplL/NHArtGUjpww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kJKmhDK3uBW0s4KiIxS+vLT9dFz2V9Z4WvKLPl7A2ow=;
 b=BiO363CCkHMjZVKyhEmAqoeGjiodV78I+vR5Fv6V2x9Cu0HxDdy8+7PugyHepacbxJ2Y3ihF/YY15N4AAHn4GFN/h/HMe/5tGc9xWkB591sloWMHvTbVHds4gzSeiZrWeHusQY/4qdALRlLrTKENnv1q6xDx7K3Ube3vZ92rej0e26wmsammAux52IjegUcBJ6bhie7ouu5bRY6thfZq6CB2nVI7i87UcS5eFzb3c57A1TVJyUIki2KmkgiU0xZvBqxKIMzaRm3e+fW4LXx6ihmeXIblo8v83uJBDoFRGBhVc4+i2DRgsTZl6NyQmuWcy9OaiuDBuDRkRaBZtjr6NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 211.75.126.7) smtp.rcpttodomain=kernel.org smtp.mailfrom=nuvoton.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=nuvoton.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kJKmhDK3uBW0s4KiIxS+vLT9dFz2V9Z4WvKLPl7A2ow=;
 b=gp9nO9SGZjWVmqvQgY6/0FZv6zo7HPUCEDo11guTMcQkOh+DlNQI8qseCfVj9krZFEv3LRui59KFdc38rFg6ALKjQmNgHis0IKJ9G4D3K6jeYhVpwZkrRq+ytsfUB1wQYEXYf4OTGnbXXU4bcKeMBxpHZvSwA+QLqWUcRgp4yEXyDPwTHIxUcaPlVtw+iy59KxJjWg0OOttNR7Yzb+dLSQy3JT04DPT4FgQWJIA4wlTkEmLahVpUjOEnHd9tby1a9Oxj2nqHCLa2EvLgbb6Bvc/cSAa/ZZ0ZbJOH/LHNPzsLpkwux4V8tanliCfFr5VwNeH3z4icajkSpbYtw4UJCA==
Received: from SI3PR02CA0009.apcprd02.prod.outlook.com (2603:1096:4:295::14)
 by JH0PR03MB8169.apcprd03.prod.outlook.com (2603:1096:990:3c::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 01:22:05 +0000
Received: from OSA0EPF000000CC.apcprd02.prod.outlook.com
 (2603:1096:4:295:cafe::7e) by SI3PR02CA0009.outlook.office365.com
 (2603:1096:4:295::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 01:22:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 211.75.126.7) smtp.mailfrom=nuvoton.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nuvoton.com;
Received-SPF: Pass (protection.outlook.com: domain of nuvoton.com designates
 211.75.126.7 as permitted sender) receiver=protection.outlook.com;
 client-ip=211.75.126.7; helo=NTHCCAS01.nuvoton.com; pr=C
Received: from NTHCCAS01.nuvoton.com (211.75.126.7) by
 OSA0EPF000000CC.mail.protection.outlook.com (10.167.240.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:22:05 +0000
Received: from NTHCCAS01.nuvoton.com (10.1.8.28) by NTHCCAS01.nuvoton.com
 (10.1.8.28) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.61; Tue, 15 Dec
 2026 09:21:59 +0800
Received: from localhost.localdomain (10.11.36.27) by NTHCCAS01.nuvoton.com
 (10.1.8.28) with Microsoft SMTP Server id 15.1.2507.61 via Frontend
 Transport; Tue, 15 Dec 2026 09:21:59 +0800
From: Neo Chang <YLCHANG2@nuvoton.com>
To: <broonie@kernel.org>
CC: <lgirdwood@gmail.com>, <perex@perex.cz>, <robh@kernel.org>,
	<krzk+dt@kernel.org>, <linux-sound@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <alsa-devel@alsa-project.org>,
	<neo.chang70@gmail.com>, <kchsu0@nuvoton.com>, <sjlin0@nuvoton.com>, "Neo
 Chang" <YLCHANG2@nuvoton.com>
Subject: [PATCH 1/2] ASoC: nau8310: Propagate error code from nau8310_clock_config()
Date: Tue, 15 Dec 2026 09:21:56 +0800
Message-ID: <20261215012157.3453280-2-YLCHANG2@nuvoton.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
References: <20261215012157.3453280-1-YLCHANG2@nuvoton.com>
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
X-NotSetDelaration: True
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CC:EE_|JH0PR03MB8169:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f94cc33-03bb-4284-e4f5-08df5a49d475
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	fx3Z3+ZfzO5t+DEZ3mRxAzVOp1wxtlb439ntv46Gh3/BtpTxl6KSfuZPbZW0lgeCy/nh7QXA4RooiyFlB8U+QMmKMIZcXam51OSQtYhBju9BMFbAQIcNvWEEuhci3iEoxKkqHr4Im7wuskxIhE/wcUHkgirKMHKkdvcA/XPehsRBQHxSRHBA5Wfd+oGiOoJvDyto3lx0D4hRZO/ZWEhOl/vYLJCFpCglqEK7I0jUJXDYohmHjVIoBDYxciojZ6RgD59OcZX15nuz4aq9L2vD8x2ijeZb6ukdwhHVzt22V1kdiUfuy9y1QX/2N3/F5cgWuHbkpNMgO9QYloHjwfyFSqPeLgD4J1cvF4npFg+aF8PslpGnx2RDIuUgNOxKsGwRLgYaB2d5rWNPBeDpVQHYw2dmchwO3SBUSFoVE1nYz6NfHkvIf9Kfh9hqh/Dxl7crz+I17dzKKXxFGCriJdQZIsw/UY/+h4P9HhuA48cXMjeFdYqWPqXgMaH7nMVjZG5o7Vv0pbmwe25qS2QC8aEwIdT+1r+cvJ5byf38cIH1ca/j7tP34oypgONgeWrrE98IWn2dZ9clEVaj5ygN3pKzPhGNH6JGcwjcY2jewOxfdHf8B+GqYXfcGp9IocdnQ0BsKYIgBM08SowYKchQvpqXHRHpeHzNN5mzrLYuLnXYidF4BNckMTg27IA7IOI56CDihcZqV4nDZFYDL4euqah/qQ==
X-Forefront-Antispam-Report:
	CIP:211.75.126.7;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:NTHCCAS01.nuvoton.com;PTR:211-75-126-7.hinet-ip.hinet.net;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CsloISPsCzN5PshysVoLqo6cHGQpkXAR/ROv2wzTmc9RqwpeFAlCi//UW4BWg8UDhygIzsoVxdTzX+RoaYckt9ZDtPwUU5dLD8k9Vei7pBwRndFyaaaQDNA6Vr9GoOaxJ5raMmWZDkNFiPZ4nMTqyvirO/xmL45bTwjw5nylH842MHSx1HuY9QD1ATzLesI0CxppTlHiJvgC8f3PWPO/OCe2LLXqLX2CYcWpGoierFYaJtR8IyHntIoKD/yuafnilSs2ePp83Z0au5DkIiKrk+ms4Gy31SeV4EfshA226CAaybPBFdfUMOzLMdOw8cByTfUFwz6Qz+OaeoEYZ7+7ngAXyE0bHQTDDAOv72WS6vykDhPce5XBy3BsSNO9fARc7jDLdq/GeSw6PaUnIZR6Vv2eZV6USOBpz/Fg6UBH7MT4JP/8T/LFyUakecpuB/Zd
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:22:05.2478
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f94cc33-03bb-4284-e4f5-08df5a49d475
X-MS-Exchange-CrossTenant-Id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a3f24931-d403-4b4a-94f1-7d83ac638e07;Ip=[211.75.126.7];Helo=[NTHCCAS01.nuvoton.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000CC.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB8169

Return the error code from nau8310_clock_config() directly in
nau8310_hw_params() instead of overwriting it with -EINVAL.

Signed-off-by: Neo Chang <YLCHANG2@nuvoton.com>
---
 sound/soc/codecs/nau8310.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index 712e86ca5f29..acea39717fd6 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -1063,7 +1063,7 @@ static int nau8310_hw_params(struct snd_pcm_substream *substream,
 	}
 	ret = nau8310_clock_config(nau8310, fs, nau8310->mclk);
 	if (ret)
-		return -EINVAL;
+		return ret;
 
 	switch (params_width(params)) {
 	case 16:
-- 
2.25.1

