Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595017;
	b=BTQzJkwkkZaCq2LA2ws2plIG6LjJ7oCkwFH7XOcf8sWVPshYfTZlEIb2GIQqUuVF/M5r
	 7BQ02vSPELRh2n8RAa5jJJthqU05oUaIa2aohMJJho9i7RNpBZYG21y9431Ur4NMkPUYB
	 kAe/1GHBTU2wH/lfGqRzW94Aisv2OASUSn3GaTUg6UIjFKlJ83U2W6ZSgxjdY8Nj51jul
	 uR7LNyEXO9u8YePtEM9vwsa40IgzZ7BKJqTSLHWOJQnTErYrvkt0q32kZD5fj9du57Pn7
	 qZAoY/2VyXhiLlTdHdvTKvzmyBJrh/M6yvzb8Tf5IUSZFjWKKqMWuVm7MPm1TdkkmwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=tuX0PXu0xRHHNZ1VuJFxZRlBFCx4npfFngsjADJ6MUk=;
	b=aiht2QDXxaCPDJY67KYcXJhIoPwbQqVz7IucqhF5Z+HsTP3jJATqS0G/uSjvxacXrJcl
	 khh8U9DaBAm1/zbWL2kBG3BtBBAh+ibPZADgj3Od2VliAL5gItZ+rLImj3w/9JB5UqEnj
	 xHOEi9UjveDlsJMAPtArnSmU4odXaiV5pQYsjEUB15AMdiHpMZOkW9y5M8114l06fhgEe
	 xqAoDOPLkVpPow3njlwJq3JKsR7siTQ5ZJdWVFoSkl7XhNCb7V+sZWz31RkiqOZaTS9x0
	 4sIZMSQEZvBXKPUyoOkngI0kV79hWVxhhqCD18UD0HO7qRjvlP63307IEodG6q00smw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Lkl3euxK;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=t5K3GfVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A6E606A33E;
	Fri, 18 Dec 2026 11:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A6E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Lkl3euxK;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=t5K3GfVt
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBt8hM2222858;
	Fri, 18 Dec 2026 05:56:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=tuX0PXu0xRHHNZ1VuJFxZRlBFCx4npfFngsjADJ6MUk=; b=
	Lkl3euxKDvXFkxNX7NInGUOd3RdSP3KNdlI2M8cRRPbToep1mAWvFtgZHoSltRqg
	3JfqKNc6IsBDt1ldaH97uGWQdMSKjm/5IOEqJkWrMnmEfoEPqL6g2zN+4YaUmi7j
	0tFcJ8y/C4osKoPko66aoPJk56osn/49EHtOshbrDlZSMFfaxbaxD5FIfT3a5rTy
	bj9m+n5lsAbqxRfLKq3GF1wF3ZQlOv0XRFUQ9h6rGsCw+w1ztD5JABaWR2QsTRR2
	RbUwHGt7eEkomaWxTvKA/FXWwpFU7V1xzh7NJXmmjwnCn1Zwk5DOs88o597sasKe
	3rLSZpd/wrHNenUGI8vxDQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020096.outbound.protection.outlook.com [52.101.56.96])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jmg9ssxxc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:56:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S3XYM3tcCazMkVZN+qmSuPmfj+ZcceGXOjfxnu9orxS8zkHK1U1eg5BQS13rulVUy1QAila0ubBIhgrACCZvjIsHzQJrg6bLRPknbpj7cKBLUhwZZ214EX+Uy5XZygOXiDFCnVQyk/S7Lt+qEHUswGQYDrbICqNbFjp169YTtCSTyix5ZQMgCK3l8DWKsXq6Pp9eC89bZZhSj9+DTNdAOPcsWo/HwGPasQ5BpCjQTQeg7mZobC6cYUxLXBKBuph9Zo/BSQhrF7poC2ZJhDvSkpOctaQGrCi3nbI1OADe2DI3BiBST6Dq8FIAQruIuwEXM2jMIy3n28U6WE4C7q1mvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tuX0PXu0xRHHNZ1VuJFxZRlBFCx4npfFngsjADJ6MUk=;
 b=AMeEQSCYT5kE+sjr4PnDwRkliu+eCs4SbQaL7VBMS0SO43Rw7LzrvQ4GM1rxuakKgU30Gur1wAqoRFeFtfvA3i7by8212PRqnCYZ2oGQLwKFNn1ANterItMep/OTH/cYp2rS7GQiEc4L+PGUteICONjJIwvPZlTehj6E+aAo7wRsk7sosyFjxQXLiiyP6LgCSWExkVD2dsnPmJvpw4rOBdC0axS29j3p3Otqmwfgs7sD1a2jA3+QIGuJNJ2ixEoLt1OXRjjshkyV1sCHU3yIKa8AGtyzh9lkW7C5JCXnFY16E4ey58AS62BA/Regg720MJREyCOgt8D9YoiqTm0G4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=lists.linux.dev
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tuX0PXu0xRHHNZ1VuJFxZRlBFCx4npfFngsjADJ6MUk=;
 b=t5K3GfVtMFde2glhSNBOWcPzWjcQ743qVihTCMRGGoHLveDAtZph1JVezUHRfcIIfd3+aWOsS9zhHbpcNw9V9n3ZXAHQk/7ziQGcvtnyXt8lU7Cveyh5eoW+dQ9UzQtw5Df+O0ZxiNIV6GWV6wo8iYB0CSXnqLlJscay3GQ/fCY=
Received: from BLAPR05CA0033.namprd05.prod.outlook.com (2603:10b6:208:335::14)
 by DS7PR19MB5973.namprd19.prod.outlook.com (2603:10b6:8:7e::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.11; Fri, 18 Dec 2026 11:56:44 +0000
Received: from BL2PEPF000352CB.namprd02.prod.outlook.com
 (2603:10b6:208:335:cafe::56) by BLAPR05CA0033.outlook.office365.com
 (2603:10b6:208:335::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 11:56:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BL2PEPF000352CB.mail.protection.outlook.com (10.167.249.133) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 11:56:43 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 1BFE6406543;
	Fri, 18 Dec 2026 11:56:42 +0000 (UTC)
Received: from [198.90.208.12] (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 0BC8E82026C;
	Fri, 18 Dec 2026 11:56:42 +0000 (UTC)
Message-ID: <256b33e3-d057-44ff-8373-31ab56911a38@opensource.cirrus.com>
Date: Fri, 18 Dec 2026 11:56:41 +0000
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
Subject: Re: [PATCH v2] ASoC: simple-card-utils: Fix use-after-free of
 c2c_params on re-bind
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261217163525.2581664-1-rf@opensource.cirrus.com>
 <sashiko-outbox-275697@kernel.org>
Content-Language: en-GB
From: Richard Fitzgerald <rf@opensource.cirrus.com>
In-Reply-To: <sashiko-outbox-275697@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CB:EE_|DS7PR19MB5973:EE_
X-MS-Office365-Filtering-Correlation-Id: 7683ea1c-8ebc-4a1b-00f8-08df5cfdfc20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|61400799027|36860700016|23010399003|376014|56012099006|4143699003|11063799006|261009223027099003|22082099003|16102099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	e3DKSQyFOrqcz7ZrJZ4vbvZr0mWwJnzlaAe1I0L4ccFJFemOJOE0OwrHccCfqQJMoXMH8aq3+UzKYWOqwy/NkQ+5FRa/RnyvunUWR30CvfLjlS9UJYZnULww7ViM62kr/Cu/0xKcjyhwL+tBW/0Mp35FMKvNZGZwcA0tCRbH0ngpofSVhJaeAas4ktIdVNHnj9vmtp3ZRJ7y9hqAFpW5ue2RwOIcrGZOpaYefZiz8LLqKsL+kU8VYqnSg9Hw5w62AduMYBkkAVHqlWS9uVw11jwMDXQM7eKBS8aVpu4pIhGeJaMJBR5Q0qpe7dKr9pV96n+oBXK8DK9dYqi8jOaaU5N7SbVos9FqIt5eDuZWxDzclbEVxxYgvJjdclQTRlkQ6zdFGPOBb4fRxBVJFpvaLKBy0AtFMcmrDTBvGgLdharr6+nEZhT2SdqO6uDIssbCUBZeNxGCwWmIRsc8n9qnm6fwgGgOB4p/PC1AZaFBuUt4cAwXLzUSEuL5us6Ozp51sx4uZk6ydKdqiuAQfU/wT7nVYZbF5MywEESK5DHh0VdH3SEwykeeBRv6SBRfWfGoAYCIIr847O/hcUlaicR9dROU3C2IBk74S+XnSP4zuud4WlGTj1SJDKKYoq1kZH32yK80hi7h2Z+szNQyNN06wAnx1J3EcvQNRCDKyPJxO8Xze4Xu8JVxXOy8+YJ6KsZ43FGUOR9iUtUI8q1TTrt/zA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(61400799027)(36860700016)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(261009223027099003)(22082099003)(16102099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	29Y77pX4hw2soK/DlAz2OgFdIPXKkrxWmxLoaSUMPD7BSfGDONaT1PQSvB2FvCWMKaXcscxpO9Z6t5DDEJL7Yy2+9iqXVT97ApfEjqE4+gYJcG28ZGCQcb2xBCK9OK6RcF2J2uaTVaQX///iNqCH/cj8mBk/XTRP7IbnZLKdhW2TOy+Fv4uJf1KIjZsphM5tPlhMmXJq85QSShb8Gm6xuvRjKBsOvBCs1V29ovqZl/9BGULI1XQiNV6/ItDy14ji+Z5CMXSXPaQjEqp++kjhWKRd7NoYFKfptMe9VOwxlIwrop8dKQa4HviLS6/utK2ZL6J/hUn9Yf8HpOkVxhjH9yjGS6ATzx9Vpr+hyBmFivk4TxVL8ESWFp7ql3Cr/GIjriY1r9Q4E/N0NZ359oPW1Xp6qJ4DyI75A8EV7iQs56jfenZRSpffuZTpqpcjLaR9
X-Exchange-RoutingPolicyChecked:
	EWxB8ycqO2PCx8TbbrwZ7Ubb9GqcqWSWkGwzNBBqCBCEVzfy6q40A5ny4nHXdElhx0hYh1Jj6fmYpa0UE1yaEtaS+5SQs/yaDfEaU7YBEsY605yBqYWlt6c22KOK49IOfD4r0YX11n2QQjsVKyqs4F4GRZTFhQx+ZxcgxTdZORRb15hyLr5HWvo0GWxMfr5NPNhpavzpmRD/ppyHge8JxmQqmmXQ0CthXefbRGeg8o1/hTZRCGcjN8GFehuZ3sGbbQZDvuTvCN0RILfW1wZFLZqEp4Fd2BW09/q5a/Nut/XC2ciSnTUiuNgWjyO+AzgXb7guyPsi7runnXvflj3uyA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:56:43.4276
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7683ea1c-8ebc-4a1b-00f8-08df5cfdfc20
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BL2PEPF000352CB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB5973
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXy9BWBdXPOy8q
 Zz+2S+N2XSmyoo94A08r8c5g4S6STsVHkD0RN7rN1WlOwX2w397ui4dwEI9NAtZ3Xjj+uq3k62e
 FX5ZMM5lAoj2bduZCg+mTsrjN5tAYzQ=
X-Authority-Analysis: v=2.4 cv=T7UZ3PKQ c=1 sm=1 tr=0 ts=6b251f82 cx=c_pps
 a=NO5CczpcTQW1gtzKHD9VpQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=0s9lzSZgqR9Ry024SKkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: rKVHdQrz9-gqNQ_Qb_eu4n251vjjALU4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3x/z+vIvMW1V
 J7ouZxY09N0+3Hd9e1JryrwSrzxA7Binf9KDqpYE7pEsIxqJYiz4CMPa2dEmvhxiPRt3N6lZdDO
 CEgEEADpYBsm9pEcLTNRqmJy7JWMWZ6/eLlE0rILeeZ4dg2nr99qtX5hCoHC/Y4dcVawZxGp1/h
 MRll3nLAvvrnjgZCll9TfGLiRBBUwpsdj5Jb/GI6ti9JdokVPNaM4R+oNDU0KYsNgTPBMm25h6e
 pxI4rxew++oaHCViw5P0Xavfi9Bb42qnLMBxkDFzEhKEYgGBt9g0c/DZyguUIo9pWlWdqU2Kuup
 rwH0LV9uWs4SUcob+wFVtBt9SPl6fZUWy8Q1pkwfHLvUfWWz1VwZQUQMxL0rNrxsVQB8kfF/3aj
 SiTk/WJU0ntjf3kaH69APMwSFGfmX/Ov09FmFgMHTzMbKl+4G9D/nq++c2n/lPRQjWxAfP34KnU
 4AbsOOKa5BAVz6ggzQA==
X-Proofpoint-ORIG-GUID: rKVHdQrz9-gqNQ_Qb_eu4n251vjjALU4
X-Proofpoint-Spam-Reason: safe

On 17/12/2026 4:50 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: simple-card-utils: devm alloc on card_dev races with
>    unbind teardown
> --

...

>> -	c2c_params = devm_kzalloc_obj(rtd->dev, *c2c_params);
>> +	c2c_params = devm_kzalloc_obj(card_dev, *c2c_params);
>>   	if (!c2c_params)
>>   		goto end;
> 
> [Severity: Low]
> Can allocating c2c_params on card_dev race with driver unbind and leak the
> devres entry?
> 
> If the initial probe defers in snd_soc_card_bind(), the card is placed on
> unbound_list_head with dai_link->c2c_params still NULL and
> devm_snd_soc_card_bind_release() registered on card_dev.  Unbinding card_dev
> concurrently with snd_soc_component_register() can then interleave as:

...

> Because simple_util_remove() does not unregister the card or synchronize with
> client_mutex, devres_release_all() drains card_dev->devres_head once before
> blocking on client_mutex inside snd_soc_unregister_card().  When CPU0 drops
> client_mutex, devres_release_all() does not re-drain card_dev->devres_head,
> leaving c2c_params stranded on the unbound device until card_dev is destroyed
> or bound and unbound again.

FWIW Claude says this is a bug in ASoC:

The race is in the ASoC core. Your patch doesn't create it, and simple
card-utils isn't doing anything that other machine drivers don't also
do.

• The core's deferred card binding opens the window. Two mainline
commits are involved, neither from your branch: a3375522bb5e (v6.16) and
42d99857d6f0 (v7.2, which extended it to every card). A card that defers
can later be bound from another device's snd_soc_component_register().
That bind is serialized by client_mutex, but not against unbinding the
card device's driver. devres_release_all() empties the card device's
devres list before the core's release callback takes client_mutex.
Anything devm-allocated by a bind that runs in that gap is left on the
list and never released.
• The core's own bind-release node is the worst affected, with or
without your patch. devm_snd_soc_card_bind() adds this node to the card
device on every bind (soc-card.c:1138-1159; same in v6.16 soc
core.c:2310-2322). snd_soc_unregister_card() never removes it, so in the
race it's left pointing at the freed card. Two things follow:
   • The next probe fails with -EBUSY ("Resources present before
probing").
   • Deleting the device runs snd_soc_unregister_card() on freed memory.

