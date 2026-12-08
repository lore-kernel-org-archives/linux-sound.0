Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748819;
	b=NgSYmKb2oncyMh3Xa6lAgKaROtDiSA/wheSqeR1z8UdfprJM9jsZIpQVxNV2WNAfUai6
	 GpTG1D4SteWE6uz/eSpejw1ti9rKuRBHdHV+nR4a95dzlALVALmrrCax/MCA2QqVxxrEq
	 O+0mCxZdyrurAS2lSwxWkaSlZYtk2CRxobWeOxUFldC6lwCH9z+D+Q/2Pcwuhbzl75ho3
	 sjxN9CA4xrTDJ3u95pI4WzNcw61Fa7n/681GiwitsczLoX11yqq0vOWZA7NKDTKkrC0Or
	 KdQPpddZ7ueGd4IMqGvZy22/hlaCujWQyaTukBqnxJafQKHa9gfNtZMXby8NA+q6EEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748819;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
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
	bh=8yC8QcuyowjayLaNiNLshGhz0kfCVSZPEsEhlFk4xrQ=;
	b=fxwuDHD6kwl/CuBIg6UAm0KxJwgM0Qe54C5hEycbDJn9eCLjngejvaI7kwoVBJa6hcJ3
	 1teVw5tLvlk+ugW3gLt+ofRcGl6tn+dOpItDsIdz1//NHYSo4VlA5a29I0Lg79mR8dAL3
	 SV57YKsrj2pCmVTHJf0bsFUctVax8ETxZ8EphdavO01ohQFKTzBfiskoCwmcnrm95QZrX
	 4uSkUHiU8VXWPwqSpsZPxJcOLJ9K5x5vunrYstrQRXHmYAzH5D6W5O2JiHiDJnNYbX7kY
	 YIr8+Y2P53mULSCsivQbxFNX3ruCkqKsmpqrEIYTk4WcBXizKgay2L7400eMvMzeM6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=PKeeXfCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012039.outbound.protection.outlook.com [52.101.66.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F9F606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 16:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=PKeeXfCG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wGqV2GQAqcMxzFvs/o9OWAOajHSAVXKjBedHzmzO9wP49MpamRzhp400fbK2Kop2joLWnou3T1wIc1cVAOS3QC+mkNveGggarwnswZkXfFR5WbwbLdCKwsRbDKsMNGKYH0Lu0zIEfrJr63fQwXpijZmBVlQnt0FVxdpuxN3k4vRQjZmKmUTPknHHlP+B/8x89NvORZtR6fsnpuQpkLu+NEEko4oKeTjEMlOFcQgiisURII77y6YyJtj8OV7f5Hb6rE59PtrnNHCZrPst0XFp/01Lq57iI2Y9b2qclM/dzj/zwzFStlISNnJQXKePgxLybyVld1kyd4J+/vaWA8yLAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8yC8QcuyowjayLaNiNLshGhz0kfCVSZPEsEhlFk4xrQ=;
 b=Of/uijVE4ffxS6kFzbwO6WkBYgeE8Dz3JMpaR1Aie43VtjOHrQLpr79PMMJRibsXjtxcTeoxfIb926AXUixKglstr9qWTiKoToAhMMO429gDic6Yv2Krl/sVGNpKav5ZZI4EZW1iuqzGQbzDVnn2KzA/dMSmPwZnKc0JB5QIYV8peBvNf4+c7UNG7CAMNyFe25UHOi6PfjaBW8PXTSl0wgq2adsxMsMaF0bCSwxgLa9mgiyfF6lQhiFuL63YLR602gzyVxrhAO6VT6yltKXLgEWUZEJ1psLeP/zYlHl36zwvS81ADMRUj31CE+K3uhqrT5yAlShWymEFqeCLkXOgAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8yC8QcuyowjayLaNiNLshGhz0kfCVSZPEsEhlFk4xrQ=;
 b=PKeeXfCGPj4d7AF8+dKCccIvaGLsDgn7nl8g6JBk1OA2QqpZogj/ujjseVrSm1lgpp1j720T+zsm4kfZmwRS9TamnVpRDU6x8x762bwFb0eflcepujlWxhNMTspxotzILq7WVgFVaX30aInNQfdCIlB3klKi6OFlQrg57hzZNemyerrjmoGUeSfAd+tiMT1t2uhfsptFUVc/4xFQmGCErNXg0UzYwwg1/RWs+jc/dRyXrShFgqk8Fdg5LJn8+6XAnx9O1rWdSQ5tegGM+opvb2OR+MgmAbfd+UREsRhgqFjZ7yQqTCWhFlUYHkLPb8c49ZpvVYKpwnyMzo6hssAf1Q==
Received: from AS4P189CA0003.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5d7::8)
 by DU0PR10MB7214.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:44a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Tue, 8 Dec 2026
 16:53:34 +0000
Received: from AMS0EPF00000568.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d7:cafe::3a) by AS4P189CA0003.outlook.office365.com
 (2603:10a6:20b:5d7::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:53:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF00000568.mail.protection.outlook.com (10.167.242.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:53:34 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:54:56 +0100
Received: from [10.252.23.33] (10.252.23.33) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:53:32 +0100
Message-ID: <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
Date: Tue, 8 Dec 2026 17:53:31 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
To: Mark Brown <broonie@kernel.org>
CC: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	<tiwai@suse.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>, olivier moysan
	<olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000568:EE_|DU0PR10MB7214:EE_
X-MS-Office365-Filtering-Correlation-Id: 15fe9f9b-5593-4f8c-22f6-08df554bcc2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	e6VDvqaRS3yMc9asz/59N9WtMjqWMFdniouWcyVXQcokjErsB/1kpIAZ5OXbW9m/qgnUCDaaap4AaKkTDhTMwCPtrOrHeT9xrV3mC5LN0km2GWLjFnyR51uFwr6OcK0lZV8PhWChuSbRzUYbpI6GUrBv/28kpBly5RQ20AfbnIBpIzh76JYwg4OHAsuxHknnrpoyxDyA7VdaRNotfR975ODCNHUje4dl1WzreEisZ1xB4TR1irHdG/kJbsjybg3Ph0U2eu2M1TwhbEa/O1XItPRxe9EpIny0oezxhU2DvFXLar8zyHUnguWg6cdTAMaveXsd2G4cbFPud0ob30EzAXKxlg8eFSJ25asDloMRYttb/D/HbY1gdCvE9DBDaQ6s40XMSiC2zYecXr+KB1f3OssMN5ICT1OWMCNduc4bTQNKLDA5xQ9lNixKa+QKEZDrRC/XdJDfVD4vVNLARjU03mEnleMS16V6OhcJsnAXfghjby31qUOmK5ZHtSyi1xQJvYRJgbuGqXBWeU6Qhr0jwtlDesnYTbFtYk0TKbe1aeDqs05lajtHsAJ4pmoYL5Usd7j3eV12VzOoqChjFCeojcBBTPfa5qO/KR6nZ4S+8u4N+1AevVS8M6Q/lK+eC7mqaFnwSi7VPQYkeLHvLxbYz8PiJtbgatp7soGNhPkHqpycRT2VBalRCLNpNWY5zB0OcqJoBHNIHy/mft/qEl2ebQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gkMwOLL/Ixq80VbTZheQVk7Iw1pinea1u0LzUbdz5lgadJIuIXyui2KvfJ9tUGgk5tksYwLLmaO5yezd1tMXEpTUWT8Ixzr4LwYz6L0qU29QckHOwpc2ufVIcn4WnNu6VRGcRYOoq4mCml9ny5V5Ij0rxYNZotGzO+D1obe2ec7BTZ+5m/akQAQ8GkEOIpzfNxx7kniAGxk1/ywGps9cYaLf3JMuujy1089ij2jxDoPFSZaniIQ7gRa7aKZZ/9IIFVT4YIpACawDewNiFag7ikLN8xC/XBV36VKJM0se2dsI6og0wXlz0nPjHZFU9LH3AEFeIhlvRyosu+hvOMqoQiy3iIhla6VtPfvU6amlOa//F6wRVFBKareW/GXyuQ4yPUqyS21jl3/HztZXJ7TrG1kmOGGNswe8ynHY9Ee4DdW3YJKhc87Gg/gUbWYOpPHF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:53:34.5548
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 15fe9f9b-5593-4f8c-22f6-08df554bcc2d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF00000568.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7214

Hi Mark,

On 12/8/26 17:36, Mark Brown wrote:
> On Tue, Dec 08, 2026 at 05:23:12PM +0100, Olivier Moysan wrote:
> 
>> Changes in v2:
>> - Fix sashiko issue "kclk disabled before DMA stop"
> 
> Please submit an incremental change for this, I've already queued v1 for
> CI.

Sashiko reported this on v1
- [Medium] ASoC: stm32: stm32_spdifrx_get_ctrl_data() disables kclk
   before DMA stop

I can send an incremental change on v1. However, I can see that sashiko 
reported two additional issues on v2:

- [Medium] ASoC: stm32: spdifrx: refcount leak on trigger start sync
   failure
- [Low] ASoC: stm32: stm32_spdifrx_trigger() leaks refcount on
   start_sync() error

So, incremental change on v1 won't be enough.

How would you like me to handle this?

Regards
Olivier

