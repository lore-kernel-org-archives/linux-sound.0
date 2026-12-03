Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307276;
	b=ov6DjtBA7FCuf6TO+RSwCVRjB9nHmlbfCEyFVGlXZs+66d+20VDDRuI//FJqMGTX3w4D
	 NmoJlBeSiYB0FVZoj0Y6oSqmrJtqSpmgOTDIXbmLmh6DRMz+SuAIypvI7HlSSMjsZWCA5
	 qsBGZzaj8nl2rwzhPusp3MAbQu6IXRB5dsW8aXmayTCx43oAPQAz0ENsC7wzqUN7KkHWm
	 WK2pdPdFcQrEzKVQWBjpmPy9ghUbcMiktCQRF3Lvf13JNgPvwJz8DhVh/tPAqankeRDJJ
	 QKaoWFK8evyhAOUfZQ4O3zaiLTcI9/NenI9sp068ADQosI6L0Zl9gszW96faMTmdDPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=8aKG6PZVrOeZLJmJ8IN7bFZk+Az6xTg4neTiHqDe4Fs=;
	b=vg+i7RXqFd9tjUCZ6zlN9h59AvzxTb7xmRWnyljPP+IS792r3ejd6Y/uf9PbNed+Cdhe
	 fwRga3909zfpiBAQf8uSpSPBbkAsfHxHYq1K6bi92MFHvRTM+mTSCJh35dqNJgCtwGNVD
	 ff9s2jcbdsIyetFBESZ5seVLmXZXmnhEP87JOldB4lSILWFVhyEpjSRs0/sQb3WmyMNBR
	 FODlSfvH+QaAfa+mO74bMG9yT6tn9AiAfX1udGEwzEK+rJSUrO2hpY3nlruTdc6K0ijdV
	 CbINO1zD38HsVJC1oi7BByMvwQ2Rd6uRGI5yeDiDgWhVjRODATbBqJbAd3gYSkRa80Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CQFG9UOG;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=KLZFgwle;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1229606A333;
	Thu,  3 Dec 2026 14:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1229606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CQFG9UOG;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=KLZFgwle
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrAml3580815;
	Thu, 3 Dec 2026 08:14:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=8aKG6PZVrOeZLJmJ8IN7bFZk+Az6xTg4neTiHqDe4Fs=; b=
	CQFG9UOG2hU3zHXBjlym1Hfn03lyOxC8TUj0PMMh1ZA/9PNYcta6jp5vE8IJc1NK
	oVlEu8qVm8Irmn8nTxC9QiYGSelf1Sjghvx9hNFEdNy9IJia/uCcuc2NHaWo4Yp1
	ADTDQV3tYM2CN2vRQy+4KXCiO18uQgxXlDXkmhX/qNT3MnaX8NHq28yPUnKLqFKI
	vRvYgAczXMfd5rpEX9+gHhuUvpr04f2yXk7ou+Hc32hQG+1YdIk2z2ygVrA/JOpH
	WZjTEJUrSxO0U09ySneZYrl9zre00icSoK/dyAm9u5hja4fq2Izb6h59EQBCB5TB
	QoErmwCzM39ZY0/hz0cB8w==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021079.outbound.protection.outlook.com [52.101.52.79])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjgst-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G8mYPX0SmHAd30v1RjK0zzO92eQ5qbaa+94s8Ix/EFFv1n7isHbK3FwnQP9v8lhoW8RYNQ1lPchFPwt/hIl2blacQ1DS5VvuKDUSmzA5j9MwsN1Ji0StiFLls0tfqif0ueflQlShBX7e6ngfUsYXcW7JNfJJdR3FEYLcemF7HlONetHwtbUQR1w74R4elvfKrNCEOEgZAL+UOIGCXHN4a3seY9aWvjjfrN4KfSH3912VIWQEnO1JM9MYaK0oF2bqk0O5FVljh7eHz5m5Ws6u5viB5NcFapx/Y9O5592RqzS45XbZ/lW1H1R/WOFcDc0f40gBNL/RusOgrAouiplnrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8aKG6PZVrOeZLJmJ8IN7bFZk+Az6xTg4neTiHqDe4Fs=;
 b=vLpBTNMTrV3hQ60/rw2VLVBMovjtLNAaKxCObqNN1rWrIT4Lii9zydfnhgFevmjfG3j11yuTHNau8x4k2Vj9mf06XuCOJMmwFR5Rs4rMxWLApbj37Lotoft5gcdgZ+5Zu2qBBrfr/Y5GoMZzYJ5rv329jso5GCGxF0tBdwNgexDea+ODRN9hCqeZWjiiucybiU1amg/+npRM2nCIRoCYLnKL5G38nuUKIF0chk3744oumf3cxTmXg463naxC8OHx3+iWpkSXNEDhsputvbsrXUK5IsTmVycf4GPRsWUMdo8VaSqWOTh+wp9xr9D0uGBtJvcKGKBcCOK/viMZzYo1AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8aKG6PZVrOeZLJmJ8IN7bFZk+Az6xTg4neTiHqDe4Fs=;
 b=KLZFgwleDQxHw03J36U5Ilmjc2+pNILfVxStm4EQaK75j6xrX8QVo1JVS6CsbC6DHZRP0sGB+7pPiO8Jad5ZvXCRGUiDfHiIX7bybPje11MSv1v8f6QBHs45HpH+RTXNYdiUFTTudE0fyAk8wZmZ47/McPCLZmG6LNaqLN36jus=
Received: from BYAPR07CA0054.namprd07.prod.outlook.com (2603:10b6:a03:12b::46)
 by MW4PR19MB7125.namprd19.prod.outlook.com (2603:10b6:303:223::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:14:16 +0000
Received: from MWH0EPF000C6195.namprd02.prod.outlook.com
 (2603:10b6:a03:12b:cafe::4) by BYAPR07CA0054.outlook.office365.com
 (2603:10b6:a03:12b::46) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:14:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000C6195.mail.protection.outlook.com (10.167.249.105) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:14 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id E4463406545;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id B4FDF82026C;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 2/8] ASoC: cs35l41: Prevent software reset when using SPI
Date: Thu,  3 Dec 2026 14:13:04 +0000
Message-ID: <20261203141359.150688-3-sbinding@opensource.cirrus.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
References: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6195:EE_|MW4PR19MB7125:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7c58bf84-ff1c-4137-af50-08df5147b644
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|61400799027|23010399003|82310400026|16102099003|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261102130727099003|261102123227099003|261022075727099003|261026140227099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	+8vuazxHqafluojrObPhKF615WBEblT6ficv/+hoSHUHWHH93dQaSMJWY3dXah4YfzFAyJ+SEXfHX+r7B2S7AlFxpgsu/IMvfcBMZqw+n0EMo4+swkXZed0vgJCBKVJz/1T5jtDZgjQn/dUPWyiEeSHzVlLfI5Bm5UIrq9DRAg59qIxGr2y5R+FbVYLwwsyaxn2IHK6H4MRRbPp8D61+4Jp4pKErmfgH3Pz60FTJT/i3Y7nIUq4ptIZE3svBu2s9g5cjQwYFbKw9pz6Wd/abgHoIMKpPFcW+VOn6nWemWfxBCPRDHKtxNEcrD4MJ7Stv6cXgjU8LKIxx7mioYVPqt29aJ7YT5XCxK9YulCpHpdlDRwlWBsVZ491LZbJz+k4TGTWBD0QHFSOn7abFojbMeRbsShKOo0xx8HQeCFsW2MuKVYCeY1+nybVNz/cLifNEdmN7ywGoPbhuxgggSgX8YRsiWTsi3tXaKQ65p8+8Kt73ae6eOomec+dGFYKuwcQjf6ZfBD3cHdIFXgNCYlaFRWHO52dvw/zWf1ezXA2p+phaURlz4bv2RGuFvf8F76U83nzoialG+wNqJDwitX28/eNSOeo665J3UT532wUEfl/NEf0gxwOBri+ptGdUwsDFq3bWdaPb4mS8dQ9ximacwA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(61400799027)(23010399003)(82310400026)(16102099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261102130727099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	E6rtyIbXJcFVgXtYd+7L9epb7guyw5vg++UG4xZ90z3KWU9kQ8IPJja+1RtOl6ksyUZTcbOlIJQF30Gxpqpc/CQKj2gy3TQSh29gFpnte6n0SjsmTXZycIG06u+82EdhwDK8fyYSn+3yFSq2s36dr3XbBtJ41rvN78M/sRKo9OLQ3CX/zbjiJ7dumZHVsCJIk4Ar0AKSCkcYrcKdS+Tiq0cHOpFSgLwhjlsI4KAEtlThWu2xUOxF5B5G6QoKa/C/cj+KKQ5GMnlyXcZS5A7rSM5zxQONKIOy3WpKWKatgYB0Pm28o/nLbEPRPS78zPSlLpUhvWcKJ5kswP6ojTTvtUGiMwGjSfyx181P5PeoeGixjIQ4FzaysYH9smV/VLMvvvdI7HiUZ6/65rG9pi7UBnnHvL8GbW2FEOcntR0R5umi+XoHrRKaE5zP5VGqQ/uN
X-Exchange-RoutingPolicyChecked:
	cxv2LG9tiKUKeWze/1koqN9e5wrIotQWwjAL/5KvmkqXMsWNnnPcLktyXswNQcrMNSQ1DWT0hlYAFxfhSKoRrWpZbzQNUYf54F1/xcvsYxD0/shRDmybCHPwVHd0iSbnLRu+109lwWS0RD99i3jkqb1WfKnf0Uy7Pbte0QIs8oq5Y+z50aTq3HqhGUyUKwf5UW57tgsJ+6+/eq6W3IFkiDRY1jIoX75AM0x1EJa/FsYv1kVWLSPBAQ8vTVQB00UaeKexJg5iZkMF3UsWc8SZfL46d1BUioFPwhqbWnt1oS5FmjYgPGpqBDVb64WVRi4k0pc1GMcXvhIxUZj/Ki+tng==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:14.9131
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c58bf84-ff1c-4137-af50-08df5147b644
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000C6195.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR19MB7125
X-Proofpoint-GUID: CBNN3UtuqSbek091ybX5HxCK8yl3CPm1
X-Proofpoint-ORIG-GUID: CBNN3UtuqSbek091ybX5HxCK8yl3CPm1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX39/+mbmn6Ucg
 JyOS6AfIMQCEvVZEqmU7p1eHsQcu1zRB53iQzF+55IUm616iT5Tgn9N2P11L5k0TH85WNqHxpML
 tPHYxJ5WSw28nGl59XydOHqzubpMEBY=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b11793e cx=c_pps
 a=Lzux+ftsp8NJ2nFuhgYiNA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=VCxekSB35Xx1IrWNsrAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX1I4xyBBIxMZM
 NpTf3o4Wz0LkRSXbr4V7SDG616zHoTiykTcC1e3Cf08J4nPnJZ314stI8Ylg7ukIc77t6NVrXHb
 kVfBmCUEQw4Z55TPohfpjqlMdk/X/7lprwktKz1yEcRXUo5qcolBjdEznwXHTN3u/qn4oyuNYjo
 Ps7dGdPKIq+YY9Kwwq4KXuF+G/qWltMYFZqlQQNwsUl/6BYtekaAQkj6ELtY6EN4NzNpFOwsZ7m
 zWikbtXUjwO70pf82g1Ja0VNWkWaGFAntFe8W1QPVI3P40Xh8aTe1jHLjgOfR42p0aPeCrcx1Jb
 WwOnhNNrGgORoatnuchpN0t96M2zd4R4bzG6voBN72W93xjNzGGM7drqri6lTbHSGGYQj7qWqa5
 UPsQEsur+L/WMa1beUrGlf/GM7D86tV3Kyeb2RupW/Fduss9edO0fvOkPvjFATmg4sTYez1tFre
 thciSzFT18bgvEVMLAQ==
X-Proofpoint-Spam-Reason: safe

If there is any SPI Bus activity during a software reset, even if the
chip select is not set for that Amp, the amp may not boot.

This affects both CS35L41 ASoC and HDA drivers. For HDA this also
affects system resume.

Whilst the driver needs the amp to be reset when coming out of system
suspend, the driver will try to toggle the reset GPIO off and on to
ensure this occurs. If a reset GPIO is not defined for the amplifier,
the amplifier will not probe - unless the amp is using a shared reset.
In the case of a shared reset, the GPIO will control resets for both
amps anyway.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=221161
Fixes: 9bfbc1af0713 ("ALSA: hda: cs35l41: Add common wait_for_boot api and reset_and_boot api")

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l41-lib.c | 50 ++++++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 14 deletions(-)

diff --git a/sound/soc/codecs/cs35l41-lib.c b/sound/soc/codecs/cs35l41-lib.c
index 9e6bed22fbdb..e11810795ee8 100644
--- a/sound/soc/codecs/cs35l41-lib.c
+++ b/sound/soc/codecs/cs35l41-lib.c
@@ -13,6 +13,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 #include <linux/firmware/cirrus/wmfw.h>
+#include <linux/spi/spi.h>
 
 #include <sound/cs35l41.h>
 
@@ -1588,6 +1589,18 @@ int cs35l41_exit_hibernate(struct device *dev, struct regmap *regmap)
 }
 EXPORT_SYMBOL_GPL(cs35l41_exit_hibernate);
 
+static bool cs35l41_is_spi_regmap(struct regmap *regmap)
+{
+	struct device *dev = regmap_get_device(regmap);
+
+	if (!dev) {
+		dev_err(dev, "Failed to get device from regmap\n");
+		return false;
+	}
+
+	return (IS_ENABLED(CONFIG_SPI) && dev->bus == &spi_bus_type);
+}
+
 int cs35l41_wait_boot_done(struct device *dev, struct regmap *regmap)
 {
 	ktime_t timeout;
@@ -1627,27 +1640,36 @@ int cs35l41_reset_and_boot(struct device *dev, struct regmap *regmap)
 {
 	int ret;
 
-	ret = regmap_write(regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
-	if (ret) {
-		dev_warn(dev, "Failed to write software reset: %d\n", ret);
-
+	if (cs35l41_is_spi_regmap(regmap)) {
 		/*
-		 * If the write failed, it is likely because the chip is still booting after a
-		 * reset. Wait for boot, then retry the software reset. If the initial write failed
-		 * for another reason, then either waiting for boot, or the second write will fail,
-		 * So we can return the error then.
+		 * If there is any SPI Bus activity during a software reset, even if the
+		 * chip select is not set for that Amp, the amp may not boot.
 		 */
-		ret = cs35l41_wait_boot_done(dev, regmap);
-		if (ret)
-			return ret;
+		dev_dbg(dev, "Preventing Software Reset on SPI\n");
 
+	} else {
 		ret = regmap_write(regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
 		if (ret) {
-			dev_err(dev, "Failed to write software reset on retry: %d\n", ret);
-			return ret;
+			dev_warn(dev, "Failed to write software reset: %d\n", ret);
+
+			/*
+			 * If the write failed, it is likely because the chip is still booting after
+			 * a reset. Wait for boot, then retry the software reset. If the initial
+			 * write failed for another reason, then either waiting for boot, or the
+			 * second write will fail, so we can return the error then.
+			 */
+			ret = cs35l41_wait_boot_done(dev, regmap);
+			if (ret)
+				return ret;
+
+			ret = regmap_write(regmap, CS35L41_SFT_RESET, CS35L41_SOFTWARE_RESET);
+			if (ret) {
+				dev_err(dev, "Failed to write software reset on retry: %d\n", ret);
+				return ret;
+			}
 		}
+		usleep_range(2000, 2100);
 	}
-	usleep_range(2000, 2100);
 
 	return cs35l41_wait_boot_done(dev, regmap);
 }
-- 
2.43.0

