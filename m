Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247802;
	b=HNBg/uYcbJfqf25Hbg7h/tk+INbd1MAASsVjfMHY+mvOZ5fsIWyuBDiVvc7OZ+uUQlh7
	 ybDRPhc3gzZs6PFyi9Ee/zLau3riNWOwYa4GjREwO2tHHvRHPyg/+sZnfufePzYtWHlUm
	 YwjT3eny6CplFHIHsYUVc4RVCz8XPmWcQcBfaCbB9YUEcAT4N7ZSNQoIZPqlckYvsjA7k
	 V2dpC+NTkLjS5RIp3ws5l8ETH7K4p0Ee4GJF3Obc/dx7N8IiD3Db1gxP4dcBSEG6+11Lk
	 +Pfic1XE1n4Po8xkA5yqlmy1613gNjYxvuOr8U5pWRFtsuEUkKjVnl9Ho0aMvMo5Scg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=oJaqkLKiVJgBka2yDVzom9YLdWpVazLOw1hquODstfI=;
	b=ed4DVc2T5LxViBSUSV9eyFuhqyZkEDjJ5aqt5PONVuJiRR4SQuQLdYGPOO+/cBAbuA+h
	 UEL/2w4Dpytf43Zu2AyGmvUwrjFhFXtlXrOY3ZgohBRU0QqMU1mNqCCXVQ8InJX/6R15e
	 BPRfl20zCD9B8tSD5UNNv60vJPV904yoQO9H+uhfmjoyQHv72+j8ju3/ZlHg1Iy39Bbls
	 ZcGQIS/F16ZV/BzDmu0Fy7NtFw7kVXydM0tPJsP6jmCCQ1ODvWQl59D9rvbPLpCTQVs54
	 uHMMKQv+oNJnd8M9aKns/KnW5yfAiMcfdC1Ids1NuaV48TfImGMVE4THlWHMpcMEXFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HBOFVdP9;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=W32OSWnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEAF606A696;
	Mon, 14 Dec 2026 11:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBEAF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HBOFVdP9;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=W32OSWnU
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEA6AtN488527;
	Mon, 14 Dec 2026 05:29:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=oJaqkLKiVJgBka2yDV
	zom9YLdWpVazLOw1hquODstfI=; b=HBOFVdP9rvbKVOEX47AWJX0gryasUhzFFo
	EroJbgSwJmr8BpLh416mzVeb9JkSkx3B8ZmhiVbBb9xEZ+jCK2TTfrlhx4L2zIUr
	72PnXqMWSSeASJqVvf8JeFyD0yeGuyP6FAugafMqmGFbHm741Rj1domt2asQaJ1p
	yfP9p2cutL3dIe0G+pykBmd8YGKGf/7l3JWuGgdahiXiocqJgwApikRWBIOxNUCF
	b0fuXCU1cy+T8S3fl/I4h8r3tmT7iLmt09Oweu2QIZ1nN1+ZUk0Qbgt0/rZ7wZ9l
	JyxT4WqF02+jJkCyKmf7ajlMNT/iZ9OA95ShfYEAgkqNHxumVjMQ==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022130.outbound.protection.outlook.com [40.93.195.130])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j19v6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:29:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aBphq2qPyINAnAt1m4Gt0Ob2DmXLVheqjMe1Sc4BCH7rHKlYsySqQ/x9w2I4aics7OhXcYSPEmy1kWTkeiBBTQf62yB89K5+n9Y6nRYZk4vzb5bJPA6HvferEGCtuJBngdJJFTkd552qMPX3qSC2gp7EfrPZYFk0usG2yEoyb9qWa8VCbeuZTHoPbT20+9hGewtVKDyy2spIvi5PK8c/9FFaMZKnLjWJxh9rK4ETLf+eqbDFpV2uXrz3ZzKN01qOV8xtQ6JiYkor+DzhlSDPpo/G4PtZn/Mfj9TFuUmsaU+PK6Hk12B6XonM7PcehjV5gOho6R3AYfNPA+w52+ugHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oJaqkLKiVJgBka2yDVzom9YLdWpVazLOw1hquODstfI=;
 b=EZ3N1aINUGrxiujQ20c7AY+OH/cv2MzCZqGFjIbDVeflEDCa4eL/opktTLCNcMvFNmuuA6mR3DKIJY1cidHRM5ZBfhwuvKbXqNR4dKS4kZcUnYPhcHruDH3w5RylxMs+K2B3GC4rp5edcRzdX4kyYA3Q5oCPUVCeJNXTjVgN0f0Ko/1J0elRC3Okz6vWdXPSAVA4Q1FL4LSI16Goi7KL+Z5q2blSDB145x6qRbuPMV5ASa1lHcttnuoqhEqb/L0dx4D0a3lx0hTZE42hZfNC3+54ezh4850isxWbk37rPy6y0SsY0ysDOxtc+dfdqX3qeTz/3KMq3AsSaMbKNKZKSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oJaqkLKiVJgBka2yDVzom9YLdWpVazLOw1hquODstfI=;
 b=W32OSWnUFtU0JwhW2y7mK3IQgKIuvp3RB8OeDtMaf5c8rrvaD6Oqpe/WuMk/GWdGFfRjBIXWs0CN9qCxVd3N4YmaDpKtwJnGEidrqW8JeOt2AewVOijHdBcj4TeIal2xLhfQnTtUlas5d/6RpGHJYKZnsAvBsRoSm63HJFhqPOs=
Received: from BN9P221CA0020.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::32)
 by DS3PR19MB9415.namprd19.prod.outlook.com (2603:10b6:8:2dc::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:29:26 +0000
Received: from BN7PEPF000000A6.namprd05.prod.outlook.com
 (2603:10b6:408:10a:cafe::f) by BN9P221CA0020.outlook.office365.com
 (2603:10b6:408:10a::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 11:29:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF000000A6.mail.protection.outlook.com (10.167.245.230) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:29:25 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 06FBE406556;
	Mon, 14 Dec 2026 11:29:24 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E1E6F820273;
	Mon, 14 Dec 2026 11:29:23 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:29:22 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: devopenm@proton.me
Cc: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/2] ASoC: Convert CS35L35 binding to DT schema and fix
 Class H OF parsing
Message-ID: <ax/TEvcUv+leIa9c@opensource.cirrus.com>
References: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-cs35l35-yaml-bindings-v1-0-cbfa4f687c12@proton.me>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A6:EE_|DS3PR19MB9415:EE_
X-MS-Office365-Filtering-Correlation-Id: 7eb52582-fa18-44e6-3528-08df59d5820d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|7416014|11063799006|56012099006|261009223027099003|6133799003|3023799007|16102099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/uc9gblxzigaK5R6wZ2nw51yaLlcRPkQ3o55Qhd4bxCcPgkIJQXR57yBaSVH/ctkC+xM5BGJSg3nKUSrD4EatPJc1Unhb1tF4aSWsEyxpMlMoSRHR+XD5yFUpV57av2wjJyyHigZ7KJjNLu5qdipVMLVpbiVide74uhmgC8IeTKGc76NqyCefd9tONg9ndacKaAh++dZZFBNnqc0P613HGTOLrlKMcG1IK6XuHllfmRltzOYiKNWTrhRYQTudavmDsPrjkCQxO6x+qx3Pf7Yiom2Mx5ZkvSXBhfSNFQeYnKmzrIQEHBLH1NSDHp6Czriig95BsooTqkSDivpTfLijJ3Th1PR2Cx+Wak0MDx24kb0hmBnMejuLhhfN1xZ92h2pVZDs8ZfDHMbwHkESLZrDXQmJJRiDUqTTW++1/lO/Hz9smPlYaZ5GSXbI/gp/5rCM+MIV8k+MiqMUlZdXBcQ1J2/UN+TyGcdGrgfc4CgwJrp1zbSfKquPQtlYI+R1RXQRL/cE++QlAmmMTEiFxldZkwNlGiBlB0LhPd/1BYzyNUIHJ2IZ5HI+1EGiSkWdvebrP5bEIVT2GfB2xwTw+++9ffHOzFh1j6u3ECPg+h9urOtTIg2gbrMqbmwLIgT1Ah4qV4uz7VlQpcyt+8+W7vx30QH37jR7Vm2fWslIFxOFyvwkNAepE9GjvJHsnqWsjmrfsCuSN8L93l4WEwFNGOUNA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(7416014)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(16102099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	urDrbrjjxX0IwMv2gZZco9/QvgUsagLs7d7Ya+Dbyvc1LGbVGF7i+5oW3xtZi3JK3SoxNx90bKrQpemVHdSry0zKMN96sTpm0pgBcQVAOZP4XJ/yQpLVvPkjNufV2NVb6YyTmagPQcynA9PRfPAh6QJz5umc3N8EE06QF60cLxy/Igj3cqNdodlnHTFuj38UrdiF4T8PH3k49ozBko4f9bHcDpXs9n+qTC39HqDUd8Jj+QCTOSRJ4CqH4F+Run7CQUC0KO+GO7G5jZ2UBtKgBjZy+SHAqe0D54XI4izpLg+wRhH38vHUmlkH2nvfP28B6BROV0gvsj1iAyv+8fvebYR4Xhp4ir3KnjRpw/IAdsa7zYy3iewUJiGMNoIOeH9YG0ITJ44RgMBtVSrC05qyzcy7yBBCbv6zXdhvwojCYh+JyRr/2KKjBN+0r4+pvtoq
X-Exchange-RoutingPolicyChecked:
	NmIiDJ0AFbcOEcnp/4oeuMwFthqWPcwDM82O3YvkwwyLjSWvE4pbzzMWLa4S8boVIQyqkoJkjYBBvOUAKKttBAGYCvsqfhwVL0FA+tYCOhrlyiq5h+0uLuacb0botGF1+EFv/5YkXs50iU33tIfPV2a2s8Qlgg5D9JbczwNTqelrTIPwcrxi4gfVvL4Py4GVGmwp7+jeIAnV0WnHA0MSx5btlhcqFD0+gsOm/y8OI6+CZa8ZpOVChW/c1J03y6WY84gPkz47zwzpDyoQlOFm2qWb3dNdlR/PbF5xHcJwlcRw+0Yc3NHwupD462skvUfCYU9ybJlXKzSPWhUqlbD+iw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:29:25.2505
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eb52582-fa18-44e6-3528-08df59d5820d
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF000000A6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR19MB9415
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX0btA8G8qCdbp
 oOwndrDQU1dMREYDIs4YXAxy6zrA4UvII8Bi2WziEAEBA+Jwj8EgMWuflyPikHrCgbWQQc8UyQd
 3VhRWZlPObt+P0DpMRnre7V3ttgB0AY=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b1fd31b cx=c_pps
 a=3EBeExtWu2EVQLokDhbCbw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=1pzrjC9KfRnWmiR1mpcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: p9iO-nDpHWWV51I1qOavqduq77rBFw4d
X-Proofpoint-ORIG-GUID: p9iO-nDpHWWV51I1qOavqduq77rBFw4d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX6IGtekDWd2IU
 MP/NG5s3njC5i0OrTsWf579f/UGOzvZ49ei2XXUpqAK3KBGHIOLAftqrlJA0bepRf6L7or1X+Bb
 jpISFKtbyzz9UfKpjHx3UHTMQ0QYjE8PFKklmFBwxU1H/yP/VlBQE7jrtKFqCsEYAmH5NlRxl8t
 2P02M7Yy3W/AmII9JvWwKt8jfAO46MlvBugKl0p4GyvKQtOsyEenoQ1Y4j5zeFh8fOTAub7lbld
 6YfuFdrgCBZlcCvhUMUefThZz8OF1LFJGbsCgy2ssEIil7VVBORR9SAsUGLZYYHKnkM/ouPgjUI
 tIkqEhotavaKlc0zgeV0hWAz+A9jAA8LkzUkOSBYnlQNN43dGcZxARAabWHz4n/FgbMO2pTu7NR
 p5tS4axUQR7Cb2hNDNJE6XXw1VbgvzEAGSyqMZZH1hE2AOSF1qubBRU16Jhzt82sqFnYtMbu0+k
 XnVsSDod1PqiDiUcM6g==
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 10, 2026 at 03:23:24AM +0100, Devon Openheim via B4 Relay wrote:
> This series converts the Cirrus Logic CS35L35 devicetree binding
> from txt to DT schema, and fixes two OF-parsing bugs in the driver
> found while converting:
> 
> 1. The new cirrus,cs35l35.yaml binding documents all properties
>    read by cs35l35.c, with ranges derived from the register masks
>    in cs35l35.h. It fixes the cirrus,bst-pdn-fet-on typo from the
>    old txt binding (the driver reads cirrus,boost-pdn-fet-on),
>    the cirrus,classh-headroom-millivolt example typo (the driver
>    reads cirrus,classh-headroom), and the 3-byte cirrus,imon
>    example (the driver reads 4 bytes). It also adds
>    #sound-dai-cells.
> 
> 2. cs35l35_handle_of_data() read cirrus,classh-bst-overide from
>    the parent node instead of the cirrus,classh-internal-algo
>    child node, and read cirrus,classh-bst-max-limit twice.
>    Fix the node lookup and remove the duplicate read.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
> Devon Openheim (2):
>       ASoC: dt-bindings: cirrus,cs35l35: Convert to dtschema
>       ASoC: cs35l35: Fix classh-bst-overide node lookup and duplicate read

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
