Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022648;
	b=LuciK2PPhNYPSKiudNbYwHX1EbEfz8qiHg3FAMRF4uclXYW9YLEPLk+192DKaaTJyHET
	 td9jWh2HO0blofhrAilCGSd4QZX7y1rIriah+y2wEptS0LhqllhPf8dTGI5JNfD6Wm8c4
	 LyyQESzF+AEat5gLxJXQKRXFKkTCwmptM98Ida70kdjFjfk11GLUvi0BA0khpLn0Aj/NK
	 m/Iz0FxRXO9OUQuTmPHOLoqRsyKR3OHYKsGu7UHzq4kjIdE0MWIAAyLP2YnMqYhISxzzs
	 DsE5eQIxMlSmxnH8mfNGPP2vHZ3A5BJcOH8HitFoIQWLVeyDJ+3wEz5UXXoUAOtxCmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022648;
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
	bh=+J/V2soI1r8OCvMf06W4KAPeAi/Jri0epw5C8zZeXdQ=;
	b=mxDx4i5pKWsGm4P+yxL1FrNAJuGZGzKXBf2rNFwn6KHvoDj5ldViAHMNKFcnWXZ+I6vi
	 wg7i96QU3gSZmRO5roU2cXQLqIdCvnEsJqjguyB9b4zKgN9Cw03xri1yL9R89ltdD0F0a
	 kaxFdkZ/ifhgj8k7iRRxhVieBzRJ6TSiCSEMFchfwfNsAb6eTNeeouPPfHIc5/gQSJOZ0
	 F/t8NpOcKAGsLzHMzTmCtl49NG5L4bW7GMBgtEpvjTAfVX9LT1BwJdebWMWodd1aXgSQV
	 0Ul1ftLO6y0PrYK/bTd27ziJa3X9XLwuA0GSHImpgdi61N6qInoGe2ZrggPZKVIH5IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y+UfehhZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.31
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010031.outbound.protection.outlook.com [52.101.193.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF5F606A31C;
	Mon, 30 Nov 2026 07:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF5F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y+UfehhZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uJsZsmHPdcAotC7KMPkXweVNsVkn69QFVzAF2RSnQPDtsE5zhTO3cL6dxUD5uZaLcH9ICcubdmfOzVhU2SrK46fZ8suMRv4TIBfiA69aZO3DGQnUyrS+/zL+jdSo/ltK3kL9NzfOyiQaoDqBj9P9ysnA/bOIKUEfe7p00MLXA7m/eQa60UItLnX6lZNi6Y/Qmk+33HQH8iBP+JZ1i9P2Ib9CvK/9+knOxJZsgj8b3Uq+2VJWA082n4of2LYOALgOaQD2AG70k+pq9tXtyPHizjdXIkU4o8X9JloRIAdultc1lAoG/vJEzI4nUF2zQVevr0x9sWpDumYSmPESuWRk8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+J/V2soI1r8OCvMf06W4KAPeAi/Jri0epw5C8zZeXdQ=;
 b=kTGQ3M2h8Pwkw074UvJPuZlaBxJwmSdJEpxpELW+od3P9mp4IF2DFQZw5z8PBGKnZ8R4t6ZiUxzdxa17CkcB3tmJqj3mYweLNd47hyhOaQ6AHq1/2WD8jDqFwce6kph7KwCteULke8GIQZXlokvV66amWspaE5VV6fCN2U3v0ofQIve7hOKer93GHIxv7rKWgBP09dsTqmSbpWJX/RqfEiJlEfVRKH04kqbt90kc+KWgdRE7zjajkhQhY/fm5+MZ/OmI64CWK5Uz0Vbme4gkNwxD+z6+HN8ELRYYWlnCAqNWnP3/enhtjqtr6bMvpOuDjXxZONrlT8kiF5FsHrwHBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+J/V2soI1r8OCvMf06W4KAPeAi/Jri0epw5C8zZeXdQ=;
 b=Y+UfehhZG2OD7uRoAV0N7BjV543rnaz5uBBwKCAhNK3yyh4EvASuBH7uZl3ejQJvMndy/0heifwUyRa3k5Gfi8eISqeX/u5ZmMKHLRuDtQMJVTYFhFMNAqk+OimQ3jZJm7kZIoQ0A3NW/itQxx9cnostrBFJNFKr564pKBtztH8=
Received: from CH5PR02CA0008.namprd02.prod.outlook.com (2603:10b6:610:1ed::15)
 by MW3PR12MB4346.namprd12.prod.outlook.com (2603:10b6:303:58::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:10:42 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::16) by CH5PR02CA0008.outlook.office365.com
 (2603:10b6:610:1ed::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:10:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:10:41 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:32 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:28 -0600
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
Subject: [PATCH v2 0/6] ASoC: xlnx: update audio formatter support
Date: Mon, 30 Nov 2026 12:40:14 +0530
Message-ID: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|MW3PR12MB4346:EE_
X-MS-Office365-Filtering-Correlation-Id: 71904145-d526-4add-6681-08df4eb10b89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	OgAuBe8fBJlT6dNPVOiANUyfyC7fqAa1SiMOUsiH4iQeu3r/Xld/J+KNgDUOB4Oxxq0yerCGe5z7xEDKc0dZcp/oMz8tNKmNHISy2hjyO8fPFJoBkXxBeZYinjOp8hX6rBdYQ4FwcOavyorWdIZtfk28BULmvvnjL5mZIQndOP8EhCsLb7C0JZArQsrIMssI3zgDf7+EzjzpaLjJZSMEuuRRZ70P4HvFad563ctuznpV4N6k8xdUyMylg+7KWMRlc1uyoBMxvneabAUW/B+p/mj5+xgsNzwLVa+ECnqwmg/oL1FyjNVa97yWhMKnMrpUi43M3xpQE6C06GkuwcRZQn3C+MXOdK49GJb9ECLHu4iXIR9uF4hAuL6AFmKXvZThbiEyKx33gf/sNcUgz3pzkCowyzy/2frBit/9Vl5KpoR/s4XLnWXUE4uQzEX7KwHq0Syf+p5YcfiKaG9dY/IhjyyENDrqiakUrP1zHrVwFQxxrc55C6GIOmu9ghHxTmRjOyUOXQHs8+XZQih9BUwT2cFNgv8t70LVOQNI+LjWJ4LPtN0V1n+MGy82NqjHv1gHnA2Qi13xvOsNuhvcTds1hRchjj/Wo4qPsQwE4aZUfGibCOh8SKsGe3n7W1DyvNAq+pMR2iWw6Fc2NGvRXWsrdmZ825j/l9GzrYaT1RfktWg=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hO6m+JmdfvIOmE/+VNklxhmuL9C9WzQUvR14uT0V0uD6kwHFxhz1rd8o15XgI3Tge4tt2JDggesk9xVoO6/htPWzeetVdZbtAS3U0S2AivRq5ze9wzf8Ks5zoP6LQ3W0Jx+aUjHYaKpb6fX8+m/f0hLuP90G1A90F2z5E572xifVeF/PLuoKd2p7a8aA8cWvOzqogxFscCQSk07GRdWsZ0tkRWEd9l4EPIw5eStWiJpG9k1ko7BLJ5Pv1h/+GRCwIZrMrOYTedYMOjkc5zulDxgE6yfxbbsmS7MMKtlHFwujdIypJLxpajHsV4gt7kqr3X/9rAA21DUHotJGi5jYVD7HpUKkXrbWsDvrtSB8csBj0XAuJGlU0nKIcSBrAqIx8cmZnNS5ttCjrEj+YqL/jHSGizdBUpDFcerl6in48zdDbONW0Mgxqa1CfO31CQDS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:10:41.8814
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71904145-d526-4add-6681-08df4eb10b89
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4346

This series updates the Xilinx audio formatter driver and bindings.

It adds the AXI4-Stream clocks, enables the required clocks in the
driver, takes the DMA address width from the device tree, and adds
support for up to eight channels.

The series contains:
- Move allOf to the bottom of the DT binding.
- Add AXI4-Stream clocks to the audio formatter DT binding.
- Add the xlnx,addrwidth property to the DT binding.
- Get the stream and audio clocks in the formatter driver.
- Set the DMA mask from xlnx,addrwidth.
- Advertise support for up to eight audio channels.

Changes in v2:
- Added xlnx,addrwidth property to configure the DMA address width.
  It defaults to 32-bit to keep the existing DT behavior. Adding the
  device tree parameter was suggested in the review in v1
  https://lore.kernel.org/all/179571553180.142532.15022384187541501041.b4-review@b4/
- Added a separate binding patch for xlnx,addrwidth.
- Dropped uniqueItems from clock-names as all four clock names are
  fixed now.
- Moved the allOf update to a separate patch.
- Updated the clocks patch description to consistently mention four
  clocks.
- Kept the clock names unchanged. m_axis_mm2s_aclk and s_axis_s2mm_aclk
  are clock input ports on the formatter itself, one per data mover,
  and not the clocks that drive them.
  The last four items are from the dt-bindings review in v1
  https://lore.kernel.org/all/20261129-talented-basilisk-of-warranty-ab8fdf@quoll/

Dhanunjanrao Katta (6):
  ASoC: dt-bindings: xlnx,audio-formatter: move allOf to the bottom
  ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks
  ASoC: dt-bindings: xlnx,audio-formatter: add xlnx,addrwidth
  ASoC: xlnx: formatter: get the stream and audio clocks
  ASoC: xlnx: formatter: set the DMA mask from xlnx,addrwidth
  ASoC: xlnx: formatter: advertise up to eight channels

 .../bindings/sound/xlnx,audio-formatter.yaml  | 26 +++++++++++-----
 sound/soc/xilinx/xlnx_formatter_pcm.c         | 31 +++++++++++++++++--
 2 files changed, 48 insertions(+), 9 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.34.1

