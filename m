Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797384051;
	b=0ynbirLyid1D6q2Q18Yn+wf04bR0OTkKUcZEpW5TyKryMXnHV859NGv1lDT5aU8Eb07l
	 i3AX7o8TITMuv0RJJKt3Sw7Up6OQTi1URnbY3TtUduB7LzA/bxPv0+soU3B1jYxK1FyCA
	 fPN7JRB0UDy0cWkINktitfURmHTXlywvC5UNsUR4OQtEYmV3MkE7e2Rs4QQd0HV3CK6U4
	 KN34+hntPsKFneo7TlKijfh/CN9zgykQ9FQEjaG/TX/kXUb6o/kD0I5fho7P8W03jtbAA
	 Fab7Slp+DVAJEngrQeD9rXtmBVxpLl/INC1yW7DugTnBbZzz6/u0nqIThV67kBAuw2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384051;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l2U4GH1Yoq2PO76OgXamDKSOIWWL1i7gEYlAJDzAmq4=;
	b=uFPNYxL/8oDBKII1/JLxjcgVkwGcgBOXFxSWRhYDlFo7fGCyKk6UPZLMCUZH+jh0tNVT
	 zfaiZbrbebM2ZJmorkF7QZlYhIXuwbm4hAvoy3x7tlTVtp9vQovY6TJfj4zjCxAQZqwua
	 zaMJDvAbBQhZ30tX+U64v19dbSiOzY/i8TU5QVBEhqfZYkXeNX7+QG89QAiZXgdJabmHv
	 eiiSb+pEbTTeUi91Hw6kj/z3zS5hLHf9t+cq2whvvUsfrGua1VtsxV1UpDQWhwgeME0em
	 knkk+JFoxEGhmDahc0Bbk7pZWPDen+GBm5/++bEMkwFk7oaZ4sHV2g0ltqmXzTw6bwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=L4820RXc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=WMailvEO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5C8606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 01:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=L4820RXc;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=WMailvEO
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1DX8w3635833;
	Tue, 15 Dec 2026 20:20:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=l2U4GH1Yoq2PO76OgXamDKSOIWWL1
	i7gEYlAJDzAmq4=; b=L4820RXcS68N60YsVpnwcvs0Kn38biJ2QLPNbpRH2Iy+e
	32NDyx3euPx/1rCitqL7c74Bysv0ly0O1bd/kEldizYs5ElhacsdNeO3vlztx3w7
	MpyW8bmqqdXsHIH5ApyieOsOeVKFG76It90v48ZiX6707e6/VJOlPg2d2/KPPTpM
	yFfwxyKMUHH+jUw7/iCO8Ar47pAQpjllV6AxIaZvql7nisaU8xCivq2OBHrMAV68
	jM2Fo5UsC7lUemsCh7jj/rF5gYkqS1RNY3uQnzoaLhXn0ygiTRW0T53sRIGGZQmK
	SfYkCH8vL0PEZxRrgno2O72ISVKGdEwNs7EWJ2ZXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=l2U4GH1Yoq2PO76OgXamDKSOIWWL1
	i7gEYlAJDzAmq4=; b=WMailvEO5yzuArrRvnquGpwdOwXyU8DkZPlkKUAM/XZt5
	8vnz9zLKlf0+pF5lcZCOxgireXIdCP55QQ3SIXauKHaaccXgTdtTPgw4G32jmX47
	dnBsghWshQceNAK+uspqNwSnv1Cq/pOIUp65mV1IAkgG22Esd37rmyK96AloYD+Q
	DaI6vy9NpSSklW7/Ozpa+d3pGLoNF+gbjpmAEqY4Ehi9afndIXzqqokVx+HauDfR
	nfBaD3g2ki5XhJ93Q6BspDscAlEhab1N0VseAxtzwxHDfn4ScNee7EJ5aQyRbC4i
	MdfwDX+QNS49IDfHw1svAoYUNuj1js0+GvSZyF87A==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5shd0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 20:20:38 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DDiGhaBPg+loRdERcA5cKCqTX/RBXswPT0Kp204Wnl2IHIBdYCLvNHZz8fV6CV61vX9EeO59t97aLGEtVdhJcvSaAujsKr1QYGcfRVtsJy/qcg9YWsnx0xupT8MKpd2Npr7t0+A6F3ej5oDqMAjSi9YEGQvngZrQievuI18YhdD27refSmvpPuZDEiaGn7N/fzx8pv8/DqpA5j+K905k97AKEGmLVbhzvT8KZWpvMU19YGidsavovR+c2/hbL9eSK44gJJGZrdaXNV5kIB/JQdosAy6EA+g81OnzeS5ELnbU5w+2X9pC2Z+igdhFQfTCzh1k5LqPundP8/TbmeWc7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l2U4GH1Yoq2PO76OgXamDKSOIWWL1i7gEYlAJDzAmq4=;
 b=AGtBHwTbeRslV9m44YXCwU015+ly3gNWllgocgzv8hab7oBA222eafUDvjhjgCJr4MEkEuhLqfyQF7kJK5Z3KoIkQuSTwMm4NwZ76HplTW6pEzbYNoB+5KYpQIbnYVbTAUGkw4UXodU4PUWNdks6sBT/yJaitWbjsTO9srglnR2BeHSdLO/+K2q84rvcvevcISr4uPgD0crtauycTsc2J/NTQZBLqnNDw9m9Ko4X5cl7srhJ76e94vAXgbiliX6KN3JjFtRU5JT5a/iRwPR7sKJaLym+hd+X/4+1L9C+zb64FIDPS2s4F9O2pOptS2IEJIfgs/yXS9Ret3qPvOLcgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by BL1PR03MB6101.namprd03.prod.outlook.com (2603:10b6:208:308::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 16 Dec
 2026 01:20:36 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 01:20:36 +0000
Date: Wed, 16 Dec 2026 02:20:32 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: sashiko-reviews@lists.linux.dev, Mark Brown <broonie@kernel.org>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: hdmi-codec: use the parameters of the backend in
 prepare()
Message-ID: <ayHTMilACiydZ8kW@analog.com>
References: <20261215-hdmi-codec-rate-v1-1-ab698bee5701@oss.qualcomm.com>
 <sashiko-outbox-270193@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-270193@kernel.org>
X-ClientProxiedBy: AS4P190CA0002.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5de::11) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|BL1PR03MB6101:EE_
X-MS-Office365-Filtering-Correlation-Id: b4e5c220-d0d8-466f-6af5-08df5b12c961
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|261022115727099003|4143699003|11063799006|6133799003|261021130227099003|261022113327099003|261021135927099003|261022105027099003|261009223027099003|261021133027099003|261021123027099003|261022075727099003|261021121427099003|3023799007|18002099003|22082099003|56012099006|261026135527099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VinIZCsR7sWAqaSGYESL5YDZaLOFejsmRGqiG3PVvNTMjaD2MPelyCoslnA7GGIm0/dvTOOrKjlaq/k7XESScetVKqO1gzV9xHXpgo4EtaY4Cm4ZO8/rrb4OGliUDhL1anMPlQFXsjaOjCYQjPJbUd7vXZhFGGNSskmp8Gng4zKIQdwo7YzybNDPgQi4s+rMj3O8VxMq82q3VE6hdViFOtU7AT2eWkol+oYyvmWephuSfh6BbYU4JQKvKhcgCtCx4wlrqaOds5maR2suRoNN7SfjXbKLEx9v0DWVZaLtjKtZp62d4kRZ0B3bNgnv977kWB5FBWnDUUp1E2qprnJ3XWMx7PsWcYwA7jDRz2aquLAjA/dQ6dK+TQFxpSLuNdLPOdem1++4GYwMna70rP37ZHs5/EdUNHYheI9Ks40Z7WyFBpB6HTf4jrohLaeo9OnemQsAa7dOZwgb6kaYfc8uVJnsc8A5z+8MEaf3vTR3wu4MkClc1XW0VibDHbdscSwu97O27ER+RvHwFkpP8W5U8KZPASni0RQCjGTVoSu+nnQI6Xy2esiJtPsfJQjtP38GutTloOMvSUTMr2gbkLFX/XdtFVidKDz8a4QhGlEVLhGjMBX+ovH0QOWbVeqUMKbFrUEY+Tkj0VX+iqeRIACmcrXAwHWWWGEEo9K7ISF0sYg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261022115727099003)(4143699003)(11063799006)(6133799003)(261021130227099003)(261022113327099003)(261021135927099003)(261022105027099003)(261009223027099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(56012099006)(261026135527099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWlCYjQxMEZyVlVWQWlXQTVZTkNidlR4bnZGTG84RWtuMFBIVTRZVW54UU9l?=
 =?utf-8?B?TysyWVRqdFRzQk0zY0w0L1FRNWtHRkJENXlsZ1gwdUVydEpCdllqMHJXdVkx?=
 =?utf-8?B?ZFZBbUswOXpuTWZVVU1oc1o0OGRlUzlMMUxqUC85N3VuUEYwdXNHeTA4cktO?=
 =?utf-8?B?OTZPUDZxU1hKYjdhMkVVNjNENzdMS0JrVjRURU15TlNKWVdaODBpMURmeXJj?=
 =?utf-8?B?aEtvQmxKaVRFai9US3RHK3Y1ekczbExaUnV3WXRRcGpFaTB5QkgwMnM1cWYz?=
 =?utf-8?B?TFhwVEMvODBHL2ZvcXZ4UHZKU2FHU1JMa0xjT293Tkh3Q3ZPdVp3Wm05OGVw?=
 =?utf-8?B?cUQwN3BjV256YlZoRUlLWjRoczVISmtCQzFiTXJITk9kcDhjR3NrVHkxWHZF?=
 =?utf-8?B?MGdZVzZrUDUwK1NrS2l4U0pyVGsraE1STC9UcGkwV2E2N25aencvRHhiQWQx?=
 =?utf-8?B?azRKT1V0Q2tTYzFka3Nock82MEpwc0gyTUZxaHZ4RXc2djhwTzVGUS9RYmNa?=
 =?utf-8?B?V1VoU1UwZVdFcWhPRWpaRmlBTmpwL0N0OFkxd1JtekV2K28xL0VzZ2wwNWZm?=
 =?utf-8?B?RWdDZ0hhRU1zR1d0RUtmTzVRdnZxcmdReUU2cDVrdW1mL1hXY2ZPbUpqWGo2?=
 =?utf-8?B?RENZSnlRMC9aZ3QxOWM5S01rcmtiVityL1lmTk4xeDNtWVFGa3R5SlBVbC96?=
 =?utf-8?B?QlFOQXErbE9jR3hHMXRvc1RMbUx5NytGMkxycnFpaG5jWmsxWXpqM0J3bkVN?=
 =?utf-8?B?WEdjMFA1a2RCYVRlV293Q3o5b21ZZVFWOWl1L2NaSHIybm1TeVVuQ2JtajVt?=
 =?utf-8?B?ZDZLV3JUanVvWndjTmJtQkNaTVB1bDRQbmZwQnVQUXhrRk9uMEp6ZWNzKy95?=
 =?utf-8?B?alU0Z2tTL1ZjSjVVMlBhUXdrTzZQNFl3MWFya2VrUTI1dlVQaU1HMFN4dURq?=
 =?utf-8?B?UlpIZ0FPTXJZdSt2aDIySDVJaFo4K05MTEdRZjZGN2JIWHBIdm9FZFE1Y0My?=
 =?utf-8?B?T3VWZU1mUmxJdkZRaHdodXZJWDFCZEtYVUV6R1J6LzJFTStzTEdiNWNPa3BE?=
 =?utf-8?B?TE14TjRLVGJkYm13eTZtNDZGSEhNV2k2bWViMG1oSXF4bGhvbHNJakt0VUVE?=
 =?utf-8?B?blRtbjNvaGk2VVZKckpnUVNWeXJpR2JBbTJwRlZkdlNSQVFQZXl4U0lpRWlk?=
 =?utf-8?B?ZFY4TWhKcDd3UEdZNWtBOTA4enk3dWFYemhnM0tVQm9Ob3diWUJMblQySTRa?=
 =?utf-8?B?djJEZG9NOTdEa1RpWWNmZUwyOVdjR3pUaTB2MHFiSHluTVZkZ1g3QmVvNzJ4?=
 =?utf-8?B?MHBMaFRZUUkrZTljdVlrRE04bHJ3QlFrQS9sK1JNVUlqRlNqdGQ2TVBXSjVL?=
 =?utf-8?B?WXYxd2xBS0NmL1JTWDlWRnFtUzdQOUpHaWFWQ2Z3WXBnSE9MOFpHbjV6UjR3?=
 =?utf-8?B?K01yVGNZcGxZTmxNOGloaGg5REpiOEtJOElOTFM5NGdKWDhsSHZSTTNNNExW?=
 =?utf-8?B?b1RMWThhTXNxSU9ORnNOcnFXU1h0YS9DVnJubkwrRnZKaC9hbVREdjRoWis0?=
 =?utf-8?B?V1M4Rk1nbkFnVU85cm1sWDBuRG04OXBFRGszZ0syWEFNNVh2dVRwOTdUMXk5?=
 =?utf-8?B?MGpRMjh0QWNOR0NLRWZXRk9uT2VCM01VbGlML2pyWlRVWU1BQ1QzTGtJN0g5?=
 =?utf-8?B?amVvODRaaVU5YnBjRk1OeFpORkc3Zms4aGRvTUlmZUk2TE1tK2JmWkJrRE9B?=
 =?utf-8?B?b0lSR294WlVaeVlhdURIUkNXLzNpN1plS1poWU45clFpK1RPdHdvNFdlY3lq?=
 =?utf-8?B?NUhhbzVGcE40RDFVdFRueDFkd3RsbkVXMkxyd1dtaG5IRHBzMkxraUhYUCsy?=
 =?utf-8?B?SWx5RzBWQlBCd01kWk5iTzA3VnlsTTNhaVVyMmlSNzdybzl2WmpnTjJRemg2?=
 =?utf-8?B?OWI1QkdoMTZpZkVJSzhpRDR0amo3QmlmTlNxeUlSNEVVUi9RMzRUNEpTZVA1?=
 =?utf-8?B?SDZnWUtJMlFrUVVBd2Rpb2hucmhPZ1A5dVdWeTZHSldRNkdTK3MwS1pLMDZM?=
 =?utf-8?B?MGlsMnp2RmJmVEhTeVowNmw0YTJpWlkyaVlVVEZpMFZEY2p0YUhuRm1qQzlW?=
 =?utf-8?B?Nk1Va0E4UGRCTWRRekZkK0VQK2N1SnRZTTVPU2hQZC9HTTlrT3AwdlJjZmFy?=
 =?utf-8?B?Ym0wTlNndlVkdkFIMU10K3NMM2VwUXpKd0dNNE1XaHNxTzhIWHd5V1J6Qng2?=
 =?utf-8?B?S0oyUnBScGdEazBKUVYxTm90cUNuc2hTUXlqYmtVTjFjTGtOS1ptUjhnNWNH?=
 =?utf-8?B?WjloMjBKRWZYdnA3b1FvcXhrTmZ0ODdZMVE0dHJPeVd3eXdPV2NzUT09?=
X-Exchange-RoutingPolicyChecked:
	nllrVrgK6hU9la919ZRDRqE4X6Ydt2TrxTypG+0/WEKfVD7SY2bjImN75LonN7uVrMxxFCac4Hn5u/ZFnZjup9P5xkwi6MElGV/IM9ez1DdSTEhq7CiCKQwyrrokzpR9ooZbdZrm+ugdNn4MJsqvnlRg0JPYUEkiPdAfkqmji+OS9GOODpZ2gBfCUb9Bs8p7jcdHDSFilxsps+iCgjDKm2akFhOs74UlX173NP0jHnOsmIA4TIFE3N4ciVPCKcfCwuDgqxUd3VQZ7ZolqfJLeoaP++btXdn78KjnUX/1wH9TTxdk7GPn1EZk/USAgkSGag/QY0O1lt7xVFnvT9XyUA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4e5c220-d0d8-466f-6af5-08df5b12c961
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:20:36.0091
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fr0MLuj0ggTD6ZnIypZLA10X+4JBDzUya8P0iztdFV9ltnk3/qfSiOHZULru9wPi9tATeofbgAyTIWxiXaolQKB2EzJMyJF3GeQOwtSZk+U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR03MB6101
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b21e766 cx=c_pps
 a=alg3xCnYRXnG81SgvFS1VQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=VwQbUJbxAAAA:8 a=sr35h2RDkdn23ticPTQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: tRyNgFzMRv_4Pxpf752iEGZUXAN7VMs6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNSBTYWx0ZWRfXzNTs3+FC61/l
 pBHxcVIaW8fDRV6sPMhGxCNK+UEDwRyv/kTEDvRhNgZy5ev1H6tI7fRMY7CqpRc6OuE66j1Oxgu
 jIVIMCNl0xy08Xxx2vkK8JGYqY8M3+afizAjqBG3cAcfnWFT6KFM73zSfPChs7JuqgLQiHQJ7CH
 ujSyjtHTdbhLU8Oe2dt8PKCZuVyiyK0OKl9K+S3bAaZECBPeui+Yov6dZ/x2+4hgq36q8Ey7a3H
 RbYKWN2yufzZOhYoAnRzfFpx3WDI3kBflmLEPTJQEWLHS1DwEhXk1j2CqcfBsk4RJmEuYcWEjfU
 p5CEavAOfKEHhxcd3y1yH3J7WwqKn+K7Ho+41o5eEdg6AdK+0aFAuYuWHXgLbkNSkjfZJLLIxYq
 XhR+GsgpD1Yhj5T4NtTvXKqoBRSQ+32HEkbXMPuiDPeTQ+sNiMZ2/lGb9v2J0JUZeI4oHSj2OHq
 7/GxpwImZlJiKQemuAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNSBTYWx0ZWRfX02lAzE2cvxRA
 nS9A/DwX9Qfh45/bp/dl3YYNk/cFCzKK3LtoZwdrFsdjkEOS1XrnPTjQPYXBhFaD9P3+NlwMHG0
 qA863LH99xB5lj6R79qyZHlxDLPN1MXsEkM5Ssueern+uYnkWa2V
X-Proofpoint-GUID: tRyNgFzMRv_4Pxpf752iEGZUXAN7VMs6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1011
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160005

Hi Dmitry,

Your v2 patch looks OK, but sashiko's review on this v1 provoked some
thoughts so I'm replying here.

On Tue, Dec 15, 2026 at 08:23:06AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can hcp->hw_params be stale in hdmi_codec_prepare() when DPCM skips
> hw_params() on a stopped backend?
> 
> After SNDRV_PCM_IOCTL_DROP, snd_pcm_drop() leaves the frontend in
> SNDRV_PCM_STATE_SETUP while moving the backend to SND_SOC_DPCM_STATE_STOP.
> A subsequent SNDRV_PCM_IOCTL_HW_PARAMS updates be->dpcm[stream].hw_params
> in dpcm_be_dai_hw_params(), then skips __soc_pcm_hw_params():
> 
> sound/soc/soc-pcm.c:dpcm_be_dai_hw_params() {
>     ...
> 		/* copy the fixed-up hw params for BE dai */
> 		memcpy(&be->dpcm[stream].hw_params, &hw_params,
> 		       sizeof(struct snd_pcm_hw_params));
> 
> 		/* only allow hw_params() if no connected FEs are running */
> 		if (!snd_soc_dpcm_can_be_params(fe, be, stream))
> 			continue;
> 
> 		if ((be->dpcm[stream].state != SND_SOC_DPCM_STATE_OPEN) &&
> 		    (be->dpcm[stream].state != SND_SOC_DPCM_STATE_HW_PARAMS) &&
> 		    (be->dpcm[stream].state != SND_SOC_DPCM_STATE_HW_FREE))
> 			continue;

I don't really see why DPCM should block the BE's hw_params call when
it's in SND_SOC_DPCM_STATE_STOP or _PREPARE. The shared-FE case is
already protected against in the condition right above. And in the
non-DPCM case, ALSA lets you call hw_params if the runtime state is
PREPARED.

But I'm not totally clear on the semantics of
SND_SOC_DPCM_STATE_STOP... I got a bit confused trying to compare DPCM
and ALSA runtime states.

Kuninori, Mark - any idea?

Some more general remarks below...

>     ...
> }
> 
> Because hdmi_codec_hw_params() is skipped, hcp->hw_params retains the old
> parameters.  On the next SNDRV_PCM_IOCTL_PREPARE, dpcm_be_dai_prepare()
> allows SND_SOC_DPCM_STATE_STOP and calls hdmi_codec_prepare(), configuring
> the HDMI transmitter with stale parameters and causing distorted audio.
> 
> Using rtd->dpcm[substream->stream].hw_params when available in
> hdmi_codec_prepare() would avoid relying on the cached copy.

That's fine for a bugfix like this. But in an ideal world, codecs
wouldn't require special handling for DPCM.

It's also a bit crude to have to store the params privately rather than
getting them from the runtime. It's still compensating for DPCM, but
arguably worse since it's less explicit than the v2 style.

To avoid DPCM-awareness, maybe some getter APIs could hide the details.
e.g. if a codec wants to inspect runtime->rate from its .prepare:

unsigned int snd_soc_pcm_substream_rate(struct snd_pcm_substream *substream) {
  struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);

  if (rtd->dai_link->no_pcm)
    return params_rate(rtd->dpcm[substream->stream].hw_params);

  return substream->runtime->rate;
}

// in the codec .prepare
unsigned int rate = substream->rate;                        // before
unsigned int rate = snd_soc_pcm_substream_rate(substream);  // after

Besides this hw_params thing, I'm sure there's other codec patterns
which can interfere with DPCM though. Codecs applying hw_constraints on
the FE runtime come to mind. But I digress...

Kind regards,
Alvin
