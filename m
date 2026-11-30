Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038099;
	b=JG+FVfBrrS4eGzELxwda8Lh3X+WgQlmiia+q7ADKZ4pTfH1YXzobOt6dFLovnxuyCegX
	 IdjBWME3ac4NB58ER8TmNGznfOrOtdo5kkZb2+DsUb9Q8Bvb46PYL0hUu9k3+Vg3shxhl
	 xFdcY2l4OkoEd5o25gR7uOSBTfDFdlbsVzb7TAwc/B/tVbRnhxW3QRuQJFsfgFANR11qs
	 u3L/E01F5qwpwKM706yR8IMOLGKug1xTyID6vO0rEBfhR2u7iT8hbfjuSOuLp9BGFSHS8
	 cRz3lW5yoEyPqsLPBRXZLBTCfFi41iUvtk3cl2CQJHQzuO+nrBEmxee7KeeDBcraOng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038099;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=ECL6yQiUFXfKX3aDjsuC0SiR8PcF06UYaebnDGES0cE=;
	b=uX6oEl3TmbZfXDtUfGjBgi40C25TT+ms8bKyv/wCpLsTooWS+Hz3vW8aY9O1FXAR9/8V
	 BTO3vKY7zv2zYmU6UMhSWARapiLDAfydGPzZaiqF6TvjNVsjesvP8sfNhj2rJL7zOBVdW
	 QMWqkKGQFcwyn4SBl9uIkGS8Jhtlh0zo8fgEn4Uxkn9V5jtTR3645C5Y8Mz8myvLqoxcm
	 skjZE+QI9FDQuESXGkGxus65YvnvTRuCRW8wOl/fLmiO84LyzaaW6de/gOe/c5FOLa8j7
	 51abk4E5mxsfz+Z0UzTSKLdJjaHVQtk8KyOyrO3l5jN+ETfcLgEbOraHBnxYWSaIlaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=DkjAY8xx;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=JxWNYu1N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5388C606A685;
	Mon, 30 Nov 2026 11:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5388C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=DkjAY8xx;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=JxWNYu1N
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YipD561338;
	Mon, 30 Nov 2026 05:27:56 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=ECL6yQiUFXfKX3aDjs
	uC0SiR8PcF06UYaebnDGES0cE=; b=DkjAY8xx7Ubfn0K+PMxuSYB0dftUHNIDV8
	rO0xl3Ti0lfvc2+BdXObz4XbCZz8Bh3MEsZteBF/s0O0m5A/j4aoqmLjVE/YywEr
	19M0oZfj7M3+jzcYMj4MTPoZw5hsqvkfavkQGZfnYAXWWIp/TD/ud8F8+hgvPvLd
	mQm3dITSkbpIYTQcY1KqNOpUYTdnZGfdA7nFx9h8+ow4vJvX4c94XR6Glp8/L3/A
	engMj3SH3d3wf76FEPSBk10VIay/Clycu56n4EUyFnZvJBTMNdK7lAfxG0qoE7TB
	ZY9v+Vqu5/WHmrE/kJJUnNpY/Wv562SGAgByAiwg5/E0wjMhxGDA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021111.outbound.protection.outlook.com [40.93.194.111])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8csyvk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 05:27:56 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=haqwYRapg8YBZgGBLGFoaeSj7i3ALf4EFlFUJrKgKUD9APkFt3HQNwsdk0pkeRIooADZSx4+P7XEfoeG2/J/2nhPQNJgDpRTwMTz4RToAmOgONX2HiyqmOFCh0xfdYsnKhMfdecNwlVsnla5CaINYnSguPv5pAo0wucmVbJi1V2sFas+hfk1L/duWWFdXoCPv4XdCDcJW7fMnVunnkmL9NMIw6F/erzXMlsRXMUKQMIEifWIYEP80+NKr6SOKzYAJsa40fMD2Uq2gdabOvZlCpW51OEX2Ay5kg94JFsv54Vz7SJaYU6l4UJSJ128vo/LxeEXSP46ND6km86SDkm+cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ECL6yQiUFXfKX3aDjsuC0SiR8PcF06UYaebnDGES0cE=;
 b=nCX9yhxWSMrst0hJuBxz7amUofDyNln4CZp0vnyNigIMXlAoidA9CykQ2TT5S7NGW1X/aQXAgp5Bn332Fn5ap2DR4nyncI5DMPTNovr2OhC2Y6PYmKzfzEn8trHP7oI9Nn5wO2dew+Fy53Jv3XOR5kOxeeR5amz68krsWN+HhgaMmW6+8bDpEE3ZsWMOX8mmWT/uUKD2xy0ZGPunspg4hADhN/xvLB7mkD7cFg7MrfM91FLFXYunWJ34JEb7qQ3f+lpjw4I95nL2eiSp1zPx6CNBfBp0OJ+FEU0oHK5Y72938w9BSBoPTw7o0GUZMXqREuenBzJpWKB08Ni1C071tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ECL6yQiUFXfKX3aDjsuC0SiR8PcF06UYaebnDGES0cE=;
 b=JxWNYu1NU7pgWspT94SLFCLK/rW3YkRWezIRRfw2jU7lbdPUqoEBXyakvmnRtZxELIAl/kZlSJ4+iRprYYhLZLOR+QTI2GlPFKxTNJdAIf275HdVu2Cucf8NwO+tPW4GBr//YZbxwEdi5pNbBNB7CjA8BgeDy9lK0YSIJy+nn1Q=
Received: from CH2PR04CA0008.namprd04.prod.outlook.com (2603:10b6:610:52::18)
 by SA1PR19MB6966.namprd19.prod.outlook.com (2603:10b6:806:2b4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:25:57 +0000
Received: from CH2PEPF0000013C.namprd02.prod.outlook.com
 (2603:10b6:610:52:cafe::58) by CH2PR04CA0008.outlook.office365.com
 (2603:10b6:610:52::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 11:25:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF0000013C.mail.protection.outlook.com (10.167.244.73) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Mon, 30 Nov 2026 11:25:56 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 37F3F406540;
	Mon, 30 Nov 2026 11:25:55 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 1FBCF82024C;
	Mon, 30 Nov 2026 11:25:55 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:25:54 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
        elena.popa@nxp.com, cosmin.stoica@nxp.com,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: wm8962: add GPIO interrupt controller support
Message-ID: <aw1dQupJ/MdlTDkz@opensource.cirrus.com>
References: <20261127170039.663-1-laurentiumihalcea111@gmail.com>
 <20261127170039.663-3-laurentiumihalcea111@gmail.com>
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
In-Reply-To: <20261127170039.663-3-laurentiumihalcea111@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF0000013C:EE_|SA1PR19MB6966:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f71db9c-ec74-43bc-8a7e-08df4ed4b3af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|82310400026|376014|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|16102099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	iCtT3OQbxxnDaTxlqmrnJmj52U4A241grkzo1d7s4LLPbzARExrbxN3PtSNlS6nofjYfNFc5lGIL3vw2gIEspNrzlDnLmyDk0nkSimIH9T+CxOauOBM++g44qnvvSGSD8wI2Qqai8OBOnhieqJhYf1NCJ/StyTRJTA4Hmfz8lPXh1qTjEG31XRPSkAAWZKDrhIBRQuP/NNrmjK41Fhu5hv22g8PWPomZPNChdj6lplGJiU9BQzF3Ow3F2rHaF0v5BkBqo2UNqgqIeYeAkTGxMHZb6W+DW0s076xH6Z1bSe9fKwReH+eLkGRGMCRk0oXt9p6zaGMKOTNPGubStJHL5sKEYbn3UG1G/P/vhWyb80peZ1LJcKm104LWAqIAGpnI2JOBI3BHCzK9QkMA/YOdHwvMBskaXK893l6QDGFMlmRY8RUfBs/KUQeFA6Dtl5PhQPcpO6wDb3x6WIuUWp3ukqkWf5jvLwcpKAvpsQ4kFnLkuR4hDEfVlRitfAcJucdaffCzH64SVvnPufz+qBz6EVkL4R78mDA+FCi0vpiTWxhAeLGqP2Tp9RG044mceBmn9+lWli+kZKVStHVwo+0w33fqR/jn6vfbdMMcdqzGhEFsfk0Kyb0BLbR6Vc/w/d3uavNXCg/DqOb32SrxpvHtKpztFpgPjqO7z33WDOi2AySauW/m0Dc0xSmJn2+uFSY6MmW7ILwssjOp7obBNyXlHA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(16102099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9vVd4PJjFl4Jzf1jy0H/mi2AozmjN1LdoboTAbFaf+jOso2i7jmJbVf3iEqNrO7rrcSPFLFraxRdbZHKjT1kCAI2aIuDMl/d/Y6QuVQj4MYB02KD3pF3VxjgrBHPiHjmBPwy3QABH6OARQdPgrgPz+fz2eMzB6H3RjJqmGCHHcVwjULSYWK0R/RXusbblF6Nuu6AvQIzg3cXevIwPwUAd+WfE8qTMOSYgIdVghYrSgshotDhaQGWRjbQ5Bvla6PMlpkl3zql5GyW/HupLB9ZbCuLpCWgPGRwfvuJAIStoCjskabfoRIhOKqtI8OXPNDqU+v7Pkk7sesLdZ+FAEU3IKmBzXO4BbuzP/WOcK0KJc8Bca2efp5pIJtvDVh/eJk15mkNIzlxxOtW0I1LzPkR891MvVRO4+m/4r7cUwgHKguJZFlKhLwpZOsOf8roDz9g
X-Exchange-RoutingPolicyChecked:
	PRdrN/DyAGWnHRXbXmmzBJeGVPmuZ8HSgYj5rCdjHVttEEy92vXAto0Ngx1iH+XQBU4TdMmWY/W94wIhORSfn0nWrKM64Thbn/tOhb9JYru616urx77H4eJiyIrqruHwHqFePbuDxiaWCsTcqtgdfPZmkdJXUG3nmq1uFGZWPoWHo86czcwuE7dtINucLsY3ml13sdRIB6yaTJwtluISsXtLRJoycDYZDhsatdETgEovyrybIOwXsQq8gSR2lRSd2GBxNIqB6RCfYSfM9/26WX7dbXjxpliY43DU72qAKVPSFX7//oRA23pz8awI85nvygJAOaOPP9rwjxBZAyUxdg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:25:56.2190
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f71db9c-ec74-43bc-8a7e-08df4ed4b3af
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF0000013C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR19MB6966
X-Proofpoint-ORIG-GUID: zDZ1p6RJYZsYjnHKPj70tqVa6nOFa_mK
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0d5dbc cx=c_pps
 a=Xow/CfGS+sd61STD3JSCXQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=8AirrxEcAAAA:8 a=oNVE2RmheIMLedbTiJAA:9 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfXySi7VPJhCEoR
 QWaqrEB6ro9Zl5u3VRL5s9EnIFPesKkWRNoVapk4kBXL1MY28BZjJCzjy+39vQp3qQiR2nOUV01
 7ONvX/C+ntubkx1rT3YvNMjY6MfHQaI=
X-Proofpoint-GUID: zDZ1p6RJYZsYjnHKPj70tqVa6nOFa_mK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX5slcGBFy+2Md
 lwwSKX/n4s2UzELeQ7PKVbAr7VXEBRfr+46oaQ2Y/kMFVgqXppUNj8c6epqEf4Dh1xjowU2SJKY
 6AsyLanZq/SlwZ5bUapXjFHVKGZKGL9uiN1UsUExtx8hxRKZwD26BC+tAAalmozhn1Rfi+xa/Wp
 G2FpW6K7ckuZFo+8w1puDB7nWCkLFACvvipzd4YPIMCTZhFSzJTdxA8iwU62+10tsYMNVL897L7
 gyC61Bm0ZDl5kkyQfLES3G8kpGeu7TMmnswUv7OSWi5Q/8YhALNHEC7ouPcIni9w1kgWpOt+Xda
 dVZYVOGrcVZ//E2PljF2jpLA/xUCgEfjnRgw1MF+ZK51tAqqosPko0ca9nCixMQobyLfg0Gwt+j
 +eYleRvJo1YaZ91wkd133FX20ihZIKuVj6f0TTHtbXEFkeD66ouYIOF7AOqs4GrPDDYoSexb+UW
 Xocl0akYcwxekX+GtNQ==
X-Proofpoint-Spam-Reason: safe

On Fri, Nov 27, 2026 at 07:00:38PM +0200, Laurentiu Mihalcea wrote:
> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> The WM8962 codec provides two GPIO pins: GPIO5/GPIO6 which can act as
> interrupt sources. Therefore, in the context of Linux, GPIO consumer
> devices (e.g. in this case, the sound card), could make use of these two
> pins to handle certain events (e.g. HP detection).
> 
> Add support for this by modelling the WM8962 codec as a GPIO interrupt
> controller.
> 
> Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> ---

Should this not have some sort of mechanism to enable/disable
this functionality? This is a fairly old part presumably there
are many systems that already exist, seems bold to assume all of
them have connected those GPIOs in this way.

Thanks,
Charles
