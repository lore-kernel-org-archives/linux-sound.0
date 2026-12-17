Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525339;
	b=3AqRcbFopXl1wSe1L1rxXoyR2ras+vJKNxYqe5FJLqNDmFSClSkdKQ0XTUfmZ+yhyLk1
	 yQN/nhKu0ReZQDeiRjFdkK58DPQkf/Sa8gAf1zGlh3o0FS5PRAmEAUfLBkW6tCsQ0D7Jw
	 vf7KW8LVp6CH4YV5RvvzMjwDJsS3Mcgp3dSxos+fRfWGkUUDFCbl2sG0kMcVyJxdyizJO
	 SX7Iw4tS5fIwpIwMJBpPN7O5gNMFQcI8rhC76wnbSSWiuUCwNyUrbBYhWrvKMjoZDjkB0
	 lhYyBevOdpq/mz4sKQ7bkortEWDOktht1PNpIj4A1TyhdWrmUpHaMEyk8GJ8Mva31Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=PGOMypymxKalqLc/Nj57ShW4V+xoVYuVzv74fniqLFc=;
	b=OXgs7SIGoiMZ6AkpF/plJwUtrKswkGgP4qm1aOsT5OQYCjQyKQiXkVIe1fMsgXAKyJFH
	 gOVH93kuY03ryNG2xl3OUw0QFZyN0DYnj8bVzj5Xn4r1YTfoYncWWfJhAoPEtCP4IuuCi
	 6AarmfFDsfDYmsJpN+NsUFSkVgKBwdm68tkPxpP7LX9mdwq14em2fVcD8dbGxatOS+ddN
	 ycr4+4oEDiYj61B5AkV7F5W1CZf2rtPj6eZonV8g/6OMstWPhLTYMz9AelsmO/ZmFQVad
	 fuAmOsHuqytbcDnLyV5Z0WacUhevvhac6cHUc96YiX9xZ0NakCgEGygKNqpEYoHuKkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=S4bx8uZS;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=ufiDAQGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B30B606A323;
	Thu, 17 Dec 2026 16:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B30B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=S4bx8uZS;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=ufiDAQGv
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHGPKiR212218;
	Thu, 17 Dec 2026 10:35:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=PGOMypymxKalqLc/
	Nj57ShW4V+xoVYuVzv74fniqLFc=; b=S4bx8uZS0JXYrolMc/jJQlmX9OOAT0hp
	YIzM3SsC7UW06vqkrUSaOsLDmH5X+9uEZBJr8ndCJ+lzJ2mYTAVQshAcVn4NIdEG
	2LXbRJKC5/CZjrcD6TikYq3ZP7BjekWSrwCLMJsJ2eukDXYX/24rLOBC2MkP09mK
	tB8QTndzAb0uQ9E643BkcntKSNveRyY0tCpR4Fw31LHZ6XtWtji0PdAyDldymASO
	RGRgIpDvA6Hk1XgLYDKwWlF1zlq8a9wkZJj8Q5vQqyYCNTlKbn6cn3lJpw9LxhH5
	ftksIbJFO3qaA+fJm6fPIz4AjiU4eLWkel87A9/7SvdPHNmMfEXtnA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023103.outbound.protection.outlook.com [40.93.196.103])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jmg9srgsw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 10:35:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xKdt6W5F7MlpCYd1PQUOc4/wIWLma2hAkWVIDNB1jTiZ+O4M5pgMzoX82eWq5UjohkVgvauiQhSMmbrlrJj0V55RPyhMKCP1EMywVrZEasGQkdExVTJ3DXnvzScMD7Ovn3QGIHPjqZMBTq9RwEA+r8NvDknYaIXBVj7bFJcGjwSicZyqyT5YD0JCzQzg4JZL/VXqLW0LSWgOvihx2GHshppHagWBXJMDNG+SvYPq+glu0KaY8m5azTWH8ZpAn8YNXuPQACzNgWHjvCRpz3fCzvwgwTq8NbAU/8ciSwjS4KhHDuGg6YzGbV3KXNNUfjY2kToWPkbC61pYk4lx07Orew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PGOMypymxKalqLc/Nj57ShW4V+xoVYuVzv74fniqLFc=;
 b=OjPbZMu4EVZyPOQUWrzGFv3nytb82nyNuicK70S4hlfVooo6ba0wFp0DRsPW4LZUrArX7E/GQPRHWjnPUTRVY7REWC6K8w6TkHCNTjH1lf5tg88GcPDB0wx4Z1vYzGTRn/gSunZBONrRrEYpyteBzNXsAEpS/k29VpjOgJb3oyBQf6D6cmKgwi5RIPKslqpdNRZFPcMyBSTizeC7S+tcZV9JqIPFVLnrO4qOHVVg2QfnGQHzE2O1WzccEvYNKqxUUfjzVXX/f6JlzwAKIj8SpHW9SViC6gIk4gXpybg6JgF8RJl7z6Lvz+hcLSV0IHwdrETD2aJ07QjXuUdGQaYpFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PGOMypymxKalqLc/Nj57ShW4V+xoVYuVzv74fniqLFc=;
 b=ufiDAQGvMHkTzJvgHPPTjLvgfm11Yn0Qk3cw88gyuXem4do19zlMTc2/O2iZpDgEH5tBXBwIf4Qtj5auV9Epnkr+hc+qyGe86ro2/kO9FQPtusFGvi35Bepf8zFU51MjFenphJ7mq/M3r7/JPyxwKc6127bbyeYIBtrS4G7EkKA=
Received: from DM6PR08CA0045.namprd08.prod.outlook.com (2603:10b6:5:1e0::19)
 by MW4PR19MB6746.namprd19.prod.outlook.com (2603:10b6:303:20b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 16:35:29 +0000
Received: from DM3PEPF000265C3.namprd03.prod.outlook.com
 (2603:10b6:5:1e0:cafe::5a) by DM6PR08CA0045.outlook.office365.com
 (2603:10b6:5:1e0::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 16:35:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DM3PEPF000265C3.mail.protection.outlook.com (10.167.23.184) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 16:35:27 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id E7D65406543;
	Thu, 17 Dec 2026 16:35:25 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id CD173820273;
	Thu, 17 Dec 2026 16:35:25 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org, kuninori.morimoto.gx@renesas.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH v2] ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind
Date: Thu, 17 Dec 2026 16:35:25 +0000
Message-ID: <20261217163525.2581664-1-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C3:EE_|MW4PR19MB6746:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 987f0f29-b458-4c5e-e924-08df5c5bc209
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|376014|23010399003|82310400026|56012099006|11063799006|261009223027099003|3023799007|18002099003|16102099003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4tGBewVmfUyShF3N2vx/07yZh1Gc0vqXwGiBTuZydq3bTZ5liF1WBxtqzh9mb52waY4PjDMcYFhLgD1c8korPFUCDWUfTranXMhX8BnbWuevwov77Yo93M2pPCgj5Mw131o8eSXcjb4rBqItTwkJ390KlajYKQozODf1wwf/4zo6ktmhRBnwm4Kjy6nB2dgvk9opoq196BuTodsLW8qKgfLwqFhmk+BoSlMuFrOGKVHcIJISPHepRlJaL2I61rCGGNyi8T+JBxR0h6nFbKA/YYObd3sOlDWvWPJceldrzYKqTIw23kjO5sI3qllDfSFNfmr8HsvxAtknueragdWMtceGwNyxyR6CP5Y1HTWgR4xvGBqax+CHR9ZizDpgc7aQ+UzKm3E2gmFZft8Vh5XsdBlVja/ptXp3cyewToqO9lsm7r46kWMjcXWat4kbR2qOSwenQlPCirrIDCfSJ2F2i+0+B2wtMDheaq+UEAYMb+uz7TXTY5P/XP6fYRl1KdPSgvCCAcLVQ+ZzKWAeUCDHKS367fh1iKXmCkQQeg2pEqiJEUMyjv5lo1SAanA0tboOFWZIyj3jNqvPRofpHMbYlc7waPxj8vmA0cI8ueO9pTYvHnCaeBryFLsw/toMTk1Bl6grYAYuv5/Ac1zxgIt4t2JQHANPih6aZ0H1MNmNXXjGjLhh8eIR0qCyEiGOFNyXpnK5PRfv3Z06D+r8Fv8IeA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(376014)(23010399003)(82310400026)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(16102099003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jSZmk94nBDItNNTvZyz9eOaeWojw3TSuBS2OblpRrLwfKTfIkGLXeslqUVv+Zm9Tkf7qHcT5AaPh1w7xoyE3qrAi/fThWNsNFpWbrliatS7N+mTFEqnAfcSS3v4JbfRrPAeS8l0Vy08YfsQ0dFbp2B3ZZpsrL835cZqfk02oRJw1OHWN6CqneDj1aeS4WtNJA0dGHk7wOk2mKDEmWB5ZOPU3JH7/B6xOWeukU4e9+wx82w2ozBhuFFRgmO3X6O3ERrXKAMx7GmCun4G0ZfwssvBjcHlXAY/xdV/U/XVCysIgbdcKZD8pUbNujwALboKd1HK5mggHRSYYRU66M/7mFWiMjavbkMjNpmNjoVYJdKlpCLRcKfa+2T9f5OyTD6ZU3URUtXOJRDGwOmuj+TU4zczCchuM10GdBXhylhj/I/ja7wI1OPMFQFkC04jW5otd
X-Exchange-RoutingPolicyChecked:
	mXn+4JWhVYGeXHJpKRTOYbs2q9ZjJlXypXtn1Lrx4jX7XuPy782wJirpGIFD0cCbBJ/fWz71xRc1LbzH+SdQtOS4IUiSeZ1a63fski7Vx0VkvHSOciO3m8yT1//VjtEdGf4ELYIYgP0eNuwUGwa7Ym3VIg3R2pEy1TuFgdj6/Dv0TJaNISJRxp/RGK+g0uoK6y9t0AlMEefOC3XvNuRiTvkMfY276K4/Z25jTGkVlHWGNGaNTafQyTAxwxsWfJuZvVguROTYHLgf26b/N3oH0+c+FysyQ2bS3w/JtzHWK8fA+sS3S28iLY3Jhcj/kksikjj9PRiXzhbX0Gvbv1O2mg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:35:27.4333
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 987f0f29-b458-4c5e-e924-08df5c5bc209
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DM3PEPF000265C3.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR19MB6746
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwzhOZrBDQF/V
 hdiOIZGXR5PhfcYkeAHxyt1x/+EzGOENejPJbWltBHxQdvGHRIlApx1ycPnCmP7V14192vANWXr
 +P5w/UB6+7aZ4q7sFYBS9aEh5gGzQ2Q=
X-Authority-Analysis: v=2.4 cv=T7UZ3PKQ c=1 sm=1 tr=0 ts=6b240f54 cx=c_pps
 a=wzqVpK3G+266qiwA4JElng==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=RS9nvGeEd55RVqHSamcA:9
X-Proofpoint-GUID: RwQ4nPdBM1JUFvoiyuGrphz_s-Z8nPOk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX9mFPuH6sHccg
 y/QP9+YqJhSNvqel9+5VqErrJzlVb5VvB8/oSv+5Qon9kt9Xkez9AvvSDkBjbOQVyAY66bGNTWB
 dffNAPmDjO4c5Kd3P86PDf8VNopARqTiwpCPI+npZSqo6GXyONtSpgGEGn1IYqmADPfeGCYI8W8
 REce9KJIqg7xzwMTBTgz+Y8jZO4DExblWgqAU06ImXI0f/6+IYw1j+bF4A9CQfQk2SidH1qdRcL
 P3ZKaqPulfJZTZM88+sTw2aKd9t0mHo82Xy8PGnsLU2jmRRLfy82qO8ToybEj839LFU5QOdl0RV
 WuJF6oPuyE1YCQ4gw83ya8RzykuuasY6IzCsGyoDOFXibES2Hc/yO7mfUKse04EcXu5/QKbWCdN
 GDFszbXrgRfMlZOFW5I6yskOCnSSw3x8y67nh01pw0sRqQ+LlYV0Ey7hddWOwY83tL/s+22uUGy
 atORCsNmCdt8xYf7BxQ==
X-Proofpoint-ORIG-GUID: RwQ4nPdBM1JUFvoiyuGrphz_s-Z8nPOk
X-Proofpoint-Spam-Reason: safe

In simple_init_for_codec2codec() allocate codec-to-codec params memory
on the card device instead of rtd->dev to prevent a use-after-free if
the card is unbound and bound again.

This fixes the KASAN reported BUG:

BUG: KASAN: slab-use-after-free in dapm_dai_link_event+0x1a6d/0x1c90

The dev_err() is still logged against rtd->dev because the params come
from the runtime, so we want to log which runtime was missing suitable
parameters.

simple_util_init_priv() devm-allocates the dai_link memory against the
card device. So it will continue to exist while the card device exists,
even if the card is unbound and re-bound.

simple_init_for_codec2codec() devm-allocated the c2c_params against
rtd->dev. If the card was unbound, rtd->dev would be unregistered and
devres freed that memory. But the card device would not be removed. So
the dai_link then pointed to freed memory. If the card was then re-bound,
simple_init_for_codec2codec() saw that c2c_params is non-NULL so it
re-used that pointer, but this was a pointer to freed memory.

The potential failure sequence was:

1. The card binds. simple_init_for_codec2codec() devm-allocates the
   params against rtd->dev and stores them in dai_link->c2c_params.
2. A component is unbound. This unbinds the card.
3. snd_soc_card_unbind() calls
       snd_soc_card_cleanup_resources() calls
           snd_soc_remove_pcm_runtime() calls
               soc_free_pcm_runtime() calls
                   device_unregister(rtd->dev)
   which causes a devres free of the c2c params memory.
4. snd_soc_card_unbind() adds the card to unbound_list_head.
   The unbind does not remove the card or free the dai_link. So
   dai_link->c2c_params still points at the freed memory.
5. The component is bound again and the card re-binds.
   simple_init_for_codec2codec() sees that c2c_params is already set and
   doesn't allocate new params.
6. When the c2c link powers up, DAPM reads the params from
   dai_link->c2c_params, which points to the freed memory.

This was found by AI (Claude Opus 5.5 and GPT-6.2-Astra) while I was
working on some changes to ASoC core code. I have checked that the AI
analysis of the bug seems correct, and this commit message is my
description of the problem.

I have reproduced this and tested the fix in QEMU. I don't have hardware
that uses simple-card-utils with c2c links.

Trimmed KASAN report:

BUG: KASAN: slab-use-after-free in dapm_dai_link_event+0x1a6d/0x1c90
Read of size 8 at addr ffff888002d15740 by task swapper/0/1
Call Trace:
 <TASK>
  dapm_dai_link_event+0x1a6d/0x1c90
  dapm_seq_check_event.isra.0+0x1ac/0x200
  dapm_seq_run_coalesced+0x1bd/0x490
  dapm_seq_run+0x16f/0xd40
  dapm_power_widgets+0xf36/0x1d70
  snd_soc_dapm_new_widgets+0x64f/0x15a0
  snd_soc_card_bind+0x158d/0x2520
  snd_soc_card_bind_call+0x80/0x100
  snd_soc_card_rebind+0x5d/0xa0
  snd_soc_component_register+0x295/0x410

Allocated by task 19:
  devm_kmalloc+0x3f/0x1e0
  simple_util_dai_init+0x561/0x9e0
  snd_soc_link_init+0x5d/0x130
  snd_soc_card_bind+0xeae/0x2520
  snd_soc_card_bind_call+0x80/0x100
  snd_soc_register_card+0x3c3/0x4f0
  simple_probe+0x686/0x950

Freed by task 1:
  kfree+0xb5/0x2b0
  devres_release_all+0x15f/0x210
  device_del+0x73e/0xc90
  device_unregister+0x9/0x20
  snd_soc_card_cleanup_resources+0x447/0x950
  snd_soc_card_unbind+0xcc/0x2a0

Fixes: 75d1b39067ed ("ASoC: simple-card-utils.c: ignore Codec2Codec setting if it already have")
Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
Changes in V2:
- Add comment in code saying why the alloc must be on the card device
- Store the card device pointer in a local card_dev variable so it's
  clear which device is being used.
- Rewrite the commit message to provide more detail about how it gets
  into a use-after-free situation.
- Include KASAN bug report in commit message.
- Say in the commit message why the dev_err() is still against rtd->dev.
- Change the commit referenced by the Fixes tag to the one that re-used
  the stale pointer.

 sound/soc/generic/simple-card-utils.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
index 2316ab3e79f1..17ef467039a7 100644
--- a/sound/soc/generic/simple-card-utils.c
+++ b/sound/soc/generic/simple-card-utils.c
@@ -642,6 +642,7 @@ static int simple_init_for_codec2codec(struct simple_util_priv *priv,
 				       struct simple_dai_props *dai_props)
 {
 	struct snd_soc_dai_link *dai_link = rtd->dai_link;
+	struct device *card_dev = simple_priv_to_dev(priv);
 	struct snd_soc_component *component;
 	struct snd_soc_pcm_stream *c2c_params;
 	struct snd_pcm_hardware hw;
@@ -673,8 +674,15 @@ static int simple_init_for_codec2codec(struct simple_util_priv *priv,
 		goto end;
 	}
 
+	/*
+	 * The dai_link is devm allocated against card_dev: see simple_util_init_priv().
+	 * Memory it points to must also be allocated against card_dev so it
+	 * isn't freed while the dai_link is still pointing at it.
+	 * During a card rebind rtd->dev can be removed but the card and
+	 * dai_link memory is preserved.
+	 */
 	ret = -ENOMEM;
-	c2c_params = devm_kzalloc_obj(rtd->dev, *c2c_params);
+	c2c_params = devm_kzalloc_obj(card_dev, *c2c_params);
 	if (!c2c_params)
 		goto end;
 
-- 
2.47.3

