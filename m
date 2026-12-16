Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422578;
	b=pFgPdFLCoLHloIhorQW9VNDbCnr1a6L7Y5fpmGis6tQL4qjvQ/OVVjtcDfKFz7f57zK8
	 ZfWPqv1pGmZjrr6sfdAt32AnCKdFjo6SwHx/IuorEeWaQZY6AcPrPmbzXPO4PZGsSpuRd
	 7JpEt0t5Cu50Ji302D2DJpRZ0rDI7eKL6oqh+aNs5Y6FQ5Mzx1SDrFtHmv/lO+bV1aqF3
	 P/qj7StHqw2NwWeAYyCabpij+iF4oLhhbr7z5Z2c9GE9x0ScCEU8ZXrHCCbmVPPUgWSa4
	 YyHbISLzU/YD7izaaVjKyVuo/PPlYIdESbILxNIdboHMB0TyzdkEWljk6PF7Sr0fpcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422578;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i4rKLokVVx+KCXXVVlP57+9hI3yadQfct7eF/qGItGg=;
	b=htOmpE7+rNZI6m1vC4W2gFfoVDcznTwg13mkQmsfEAXds1oZT5h8hAL3C/3i8lGD4Rvm
	 xOtqJ/XGKRPSMg/h7oI/zvxIeKP8K99H45s9lqq4dMqBXPSgWJdhcvk33bFvngRgvBszy
	 DxJCRqPLvoTSV9tNtNEhWp0CRu4kMGNJSTDpQpRx0hFfWH1qgiTM2cvzE9d4BEraG9e9a
	 PIIyiTf5qBTcBNLNvy1nkKv7A5wF6pf2UG6iZ4Fn3ApTwlxj2N5XNSG9s8QAvUAOlIdmZ
	 nVy66nKg1wf9DWR+SH+QB/gv7fu8wGTY+gEVk4Ok6dLvpXnjcmMcTRhoFh/7AG+tsUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=krjxGVG0;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ynKFhDfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA850606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA850606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=krjxGVG0;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ynKFhDfd
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBe9tn425752;
	Wed, 16 Dec 2026 07:02:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=i4rKLokVVx+KCXXVVlP57+9hI3yadQfct7eF/qGItGg=; b=krjxGVG
	0tWjr+b/ZOjX7lDyMQosHeJQIGfMrXy2ujP2plS/o//fNjTF3Vwnf+AB/Hejg2Ef
	rbX7Bfqoc8fZRhDC/Y41rR2OxieCSf3AErGZbPKFGFgb29zQWEHbuCbmq0aY0Za4
	DsdJoFkypR/22bj99F3Mq5q93gLXqomdxxZN/9ssaOQ3erK+aUmqqm9VSuYAQ/QW
	7ULCkKGXc/NXgZGbuj/yybn23mMnPLCmm71Gngue3ULfpS9AtaGTgxGjr+rmFieN
	Fu3CUe3Or1iTBK7FuTNN9elmQZX+qUknirLUC0sg+Spd1/U+tRxUvgERMF8wi/A1
	l5mVkc6FxlRWl0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=i4rKL
	okVVx+KCXXVVlP57+9hI3yadQfct7eF/qGItGg=; b=ynKFhDfdEwzplpKLy2Mmh
	Qj6Vi+7kwMJBfTaoWafwtQAm86Mn9C7O5PDTEIBBUHlo6xQlrDNHiHuyZVoDQwWP
	KptB8DTnTe0IvCfAhh7oAO9YRveW/whQ/gOzZMLHUAKvFqbWgX8E0HfvT+SUBKwd
	dGv5BZR0k5MMbl6L7cssZFGw0SgAbYee1LprOHPfM/btTYF8SqhGKXLIXWg8P3Ww
	xSkX/qoBwzXbtSwQTBk7xU3hbsUyCQ566isaj2Yn/tCNgSa035+0TqDchbKtYd/9
	eOYeZe8oebqz75hRBLNQy5fAQJZi0fvR6RX7q5p1zBv8D/ONYdT3SaiDh5Tv5WxM
	A==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012005.outbound.protection.outlook.com [52.101.48.5])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfq8f8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:50 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TER7Su3je1N24iAHfurqIeJ/1NURfC4ehKU7VYy9teUVoR260vFIQ0ItLR/mjGtP/ERp5limihwAMwMNnzEQmi+2OzHfwAo8LMepwJsajCYdwH6GZgJ2FHlpRO5+jjNVxh2/BkuGj2FdMobTN+bxmBH6K9fywCrMXfgjD3fBk53SIZrXdzj4gK+IE+jL5fgGkHS2IHW0UuO/KJPOtJwUaNEAU8toNyuacqfuva54wP69M1XjR9/K3SugNZbM9Y0yB1DGTQpp62pQ3P3+ZhLPIk2G5EMZLKd4mHOe/mS4t9UZhce5S4zVjIZS/yjj/ok3GHo90WF+yDXM7rbZ1oBysg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i4rKLokVVx+KCXXVVlP57+9hI3yadQfct7eF/qGItGg=;
 b=Moi1jvpPyu7i7vvByn5/duYqx5yw9n1kb/f7wJ7w6esk6AgjHwqQLYbBDX9/UQDYSQDewjCs+gjC5V0d3fd5d0uhCIxXRzsbDlANx7Ufrmt7dz8RVEcwZhoxbGEqm/wdpLjOmM7WZfLNEx/2ltNrqWOq1yX+qTvtyx6ZsQHEuY2d9h3hsAj9ELlfILIzASPnfVCrJS28F8+XaCWQsJWCxCP3avWr71jX/mixINGGIYHThT1GrDCBG93hCki5OCfAvgCzalyTMk234jVSrwRVA/m31T6yfJc9cr+Il6vjgdketMc7gFDgWUWEm/TYyJhV87b6HxwRLB6T4UUsV8TTGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:02:47 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:47 +0000
Date: Wed, 16 Dec 2026 13:02:44 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 25/26] ASoC: soc-card: tidyup for_each_card_dapms()
Message-ID: <ayJ93hRK53qQ1H7I@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87v74tyhu8.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87v74tyhu8.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: CPH2EPF0000013F.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::61a) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA1PR03MB6468:EE_
X-MS-Office365-Filtering-Correlation-Id: 054d7360-e150-499f-4633-08df5b6c803e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4gzid/SVPUZMGEOhTn4lc3Rs/2+4Wch/0g40FHmOFNN7TK76BrCU/SwRBc037FaA8NSxh94REYfC/sT6mHQHzYgIzjGcVrFRK5u6pXfSc/RPKwY/I1ruBRgcFjJWfdj/QUDnU8YQur5YLe2NkBuGveXP72HlABGFD3W2fybRsrjdf5HqmLxdQZfyBOCwA9VBiKmIYkxGlJt92MjFktKSt1x1S1eqDMl6ymX+7HjXahjlC2CZIYtwlmW3NLoeAICRKdn9ZorGOMRVEMYg7ipJaKeoQAf+BeYO03Pan5GgzoE6reF4gkFJ+WBGCo7GupOT9+KXeBDGBks7IuP2Y8ejeG/vLzE9pmGNYaTUTSgTHEBtdGb9U4NSt5s1rQpZv5auzQ25noMPYFe2RjzY0M40nHpBNeO2bLoeeHPtQv9fg/PX2L28rawR5szuNPG/6n4LlVy+atHeNMeSuxlvWbO6FgqFtb3dxHmLGAeXD1hLgD8LW/hDZGf4iBxU8PwqHVZ44bNAAdKPlwAvOROCwttDopOd19hGLscoMlNrq4l73gltBmo4x0SIeIOSWmHwfV8BbX+8l3XKU+8cKHeiNeWu5AnAJVG5XWzuZSHd7kNPol9QbZTePk00pcqjzENszWco7sO18iIhYTGYkggDoQgWceLwbUT8WHAscL3uz6Iwn4c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QTNiS21ERklta0VsTGdFSGN1eTl3K0I2QStjOTY5cGZGdVVwcWlpLzRZN1Vh?=
 =?utf-8?B?Tk9iVTZjdUNmT1UzUUk5aHJoekN0eVM1NllPM2JMbGowbG5jUkUybHF0R2di?=
 =?utf-8?B?NEFaSHJFN0JSMHdyM0k0NEsvZjZJSWxYNHdXMGRRZGxGK3F3aXlxSDdhZUQv?=
 =?utf-8?B?b0cwOUIyYzI4UWNwMnR5c3ozVGF3bUhicEN0VjB6UFU2UFZoSExFMGZ5WmFl?=
 =?utf-8?B?VnlmbUg2L2JNUG43WVUyOUt5MEZySnRYZmxwK3BnVTlPVjF1dGp0U2Ixb3R6?=
 =?utf-8?B?eWpHRG1NNldqSUxabUxUbFVocDRnS0xrUDV0TktFc0FuVldhSXBNZTMrMktJ?=
 =?utf-8?B?a01vSEhqaVpidWtYczd5Z2lzdVpHOUpXM1RGdWFCcGVmTXNuOXFNRk1CdFhC?=
 =?utf-8?B?ckJxa09rOWZIZS90eGJ3VzRqTE5Zd1RiTVh0WFpRbmhxNE4wY3lKWVM4bEd5?=
 =?utf-8?B?SnI2NHlvVFJLRnNlMlpRZVBMNFNic1Vtb3FOTWp5dCtreU1KYmw1MDVJMm5h?=
 =?utf-8?B?c3ZxUEVKVGRpSGtkbE1aK1F4bGMxMGZ2YmR4U1laSWxJRmtEWmJQbGgvd3do?=
 =?utf-8?B?NWRTd1lRbVd4SG8zSFBKNUR2aHZtc2V4VjBncVRRSjdUMzYxTzNLR0ZINTc3?=
 =?utf-8?B?SXBYK2FlLzRSOW9xRTFvcTZzQVhqcjgycDYyNU9kdzhSVmM5Nm5zUGdvUWNt?=
 =?utf-8?B?cVRTaFlCaG45TXVTWG1LVFlURFhiczJyMzluQzB0T3RwZmgrODdMa3llUWpV?=
 =?utf-8?B?RXBxYXlNZzRiTWpuNlZjdlp4QkRFdENENGQrdFlPeXF3aGphOWZBOEw1WkhD?=
 =?utf-8?B?U1pCVFNVTGxnZUlPM3J1T2ZsbjdHUkxGTi9kSXNOKzZTSWQyTGJKM1NKYWR4?=
 =?utf-8?B?dmJOQWZsbUFzQ2FEQk5yVzRWQ3JtM3ZxaHJsZ1JnVUFUMHlPbWJQNDdRQkI0?=
 =?utf-8?B?SngxaUFRemwzRTc4dnVYMFFuNSs4YVRPWlJLT0taODM1QVRoQmIzd2pVN01B?=
 =?utf-8?B?Si9BK25MOVJtMU8vY29BUitJcEdoMWl2SjJLb1RteHNPRWpwN1kwTXYvVkZ1?=
 =?utf-8?B?bnRsb1B3Ry9wYjdGYkVlbzFRYkk2a0RzVDNtbWtyUU15eEh2V3pZeHVraGRJ?=
 =?utf-8?B?d3IrMEVicG5WblNGT2Z3UmtvRGJrbGVIRFB5ekFqbnBGVEcxblJ2UmVZUFFi?=
 =?utf-8?B?cmx5VmxHMkRmdXBxMnJKZGFNUDJBemZ5NEdpbjVHK2RLTExYVW1nc1JZOEdE?=
 =?utf-8?B?VTVZQUZuUDZXS3VuT3dPVjhnSC9jN2RVdUlTWWd2VS9SQmc3cXNBZmNpdWl4?=
 =?utf-8?B?cGF1TnVFWnY5TkFHaTRWUnR4ZTZwRGF6QVhKQ1ZMb21nMmVEZ1FabXRmYThh?=
 =?utf-8?B?cmdaZUpQWGloUTdHT0FnS3QzeitzSEhVWEFhaTVUenYyVWVOWCtrVjJ0SzNY?=
 =?utf-8?B?U1JsYm1sKzlTUHhVTUQrdDBLMkpWaERzUkQ2UDgxdExvOCtWTUxIN0JhcTB4?=
 =?utf-8?B?R21TUkRTbEhXWE1ZOGQrWUFGajhMd0w0TEtjMmdUVWI4emlCTXhiNGI2UXRZ?=
 =?utf-8?B?QVdKSkk5a0htZjZlQXpHK2YvSThlU0U4S09VUWVURkxFYVlqTG8zeDg3SkJG?=
 =?utf-8?B?S1hoRjVjK0J0WG5HeGwrZXJBR0Y1MkIvOW9jTENiTWNIY1hGUjhFOTNEa1ZJ?=
 =?utf-8?B?TEN0a1E1ZDY3aE9JWlpLdndnODBuWWcwY3lIcmJZWFBueWtmV2UzWCsxSFFP?=
 =?utf-8?B?OHdQMldzd0Fyd0VEeXlObzB2eW5OV1NXblQxd2pGT1UraElFSU5wUFN6Ymhy?=
 =?utf-8?B?RmJGSmlIYm1ZMno2ejZzUGc5Z3B2ZExXa2xkc2pKVW83RWl5ZHBFZGEza1NM?=
 =?utf-8?B?SkJnNys4Qjh5WHRSVytHa3J4K09Idm8rb2JCVUM3OTc3dUVGcDJNZnpsTXJU?=
 =?utf-8?B?N0tsOTdIQ1dHdVpxaHZkMy9ERlNWbXo5RW5CeUxVUzlBRGFJRTBCUUhNR2I3?=
 =?utf-8?B?UjVIaEh5SEJtcGdEbVhiYzBtZm1UMXNGZE8vQ1lnNWtTZVl5ZkhVNGZhZkc5?=
 =?utf-8?B?emlRcytyampqV2FMRitvRy9veDVZSm9CNHBYcHdjRDhjUWxadlp1aERreVkz?=
 =?utf-8?B?cC9ZaEhrWllWNzV6YUpIWUlIQjhBOEdiQzBHdWczRExjYU1kNUhtZTBkaFph?=
 =?utf-8?B?K1J0Ym1DRVdKTkhSSlk1TFFSMWl2aVpBSVorQ1BFalZhanFrRDhqWXRpbktI?=
 =?utf-8?B?OWU5b2FPQjhnRHgyTEc2c3ViT2EvTDR3alM1cFRqYVpPaFNxcC9WOUZYM2xP?=
 =?utf-8?B?MlgzZmM5SVNPelJVRjNJS2RGMFlYbThVLzhHdDJUOGJ3TndKOGh0UT09?=
X-Exchange-RoutingPolicyChecked:
	cHrASlCYHQ+G/oVH1BWhmWbCmJlzjCFALvKCpfkdVuF0ileoEdr6NhRfLM6+bAWHm06jBOXxm1qfrbQuyBpa61YVAQVjUiGsLn7jM1cKsHvXHcKjXoaxFRhL5DV/EJbgbd7FiCcxru/1RmKU2abOolbhb8PMBPBRKXjhT2pAQ28W3MzcgV2s6bzKD6sAY9CSXue14jAAJEUT7vGiphGMLSpQ+ETE71F4V5mfXWR1BOQ3t09cZ+keuE2W8AKsqnDWXQd62TmvcB5NpG5dwMoS59LvS4LxCY1ilcGrd4S8YT249OZkcMvMSt8aU/RDByYFJ731ReEZ7g0PH7w1qgjqvg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 054d7360-e150-499f-4633-08df5b6c803e
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:47.6823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1w45KgfE7CrOztqkltSmU1wRAaWWNiW+OzJg7Ih3Wwsswy2FhzaV5kySDrGEVxTBFJlGPraKIFtAxcdtIQQaWiVwiUOCueD9wZdygFGagWQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Proofpoint-GUID: 1_t6U1hjXKZcoEeq1sUlw6ixFkC25U2J
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b227dea cx=c_pps
 a=nMxr8a0Y/G08GAkVjTcMpQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=VP9yee2nhwYCoce3tMYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: 1_t6U1hjXKZcoEeq1sUlw6ixFkC25U2J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxynely3nG0OL
 Gy59wUdFSLy5M4C6WjpjNI1D2wkyt7L+Q/x2H9+guStEZ7fq1CNcuM2dc+sImzOdBthcuN3vQ9h
 +b5DMOKufY5vZtAQu+cpY3FV3AEzCvcgpX7rhFlKmBLTdIne97jJ6ZNMEqsxHNKDq5+6CCqw7vf
 +lVQCNflxrsAi5uQ4Mi9DOelXoMvNx8YV+ginpkIyaZWs2fTYyyi5qaOHB7tj34QCK1e6dI22xZ
 xswzRKpGTjBOhVSCQjApMNxIJa+COk3h533QrJPJiXgZplvxA2iastWWRlbF4KUC1ofMWyXO/5r
 7yaJbtZ4dncjYMP+WQSfgdRBxCdTTVDsP3AiPn1TK+u5HZRwTIRKhJqWN7FvB7Y3gFbAXuA5bJQ
 Ld/BJho3wgtt/RpL+g6Mu99vU85eZ3LIPjAODslCMo6TujMj8nj/jKSlFxxrXc4kWRBsinI+oKs
 mhRvIdlQ8ZRjv4InDOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXyFteMSgAxaCR
 aNdXY86cTyO0ERbYloRrdnU0hSPeVUYbnUGsPdeU4PemyQ4E86oeycETntI4Zmghby/zp582pnT
 F++QpWxhaCrybX78vBVKVWw5IISXhVwH+iB/+8L1N3aicjYOwN2b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:23:12AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Don't use card->xxx_list_head
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  include/sound/soc-card.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
