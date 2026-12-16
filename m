Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422614;
	b=EUbfBH5dzqNzGDyJEyuKk/vF8R8UJYpHUBe1HPxiTWLkKIlHFOjmbo+bVWVVZvDC+f7G
	 T+BxJcCqq9+PzV/ZBPpuTdAD0/WTpbuVGe+BXkNFBXJIsS1IZOh+6ZnqGR+gqmZIfxxqA
	 OY+KJHZR4JeVuoyC7s0A4bxXgffuWyL41nsNIuVeDOphl4+aw4INIR53kH2mImYVZugqI
	 qClqpLRnAv7Hqn/mstR3D2ou7tJoThGvz+WYeI/PO9MG9yuIkUbnEmVlpN2vBt5VXHexv
	 SYvPt/GgfyX/47yYq42BfOM9dKudQZFpQY7Rgb6aQmHaHYVjRopYQNpS/O4UilgFdfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422614;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rf4R3SiDBo7dDfEMZLnitNgtr0y676yIs9CVYWyKnM8=;
	b=uUAoFHqXWNlXFPG9w5ialC/iBiGS8HDnZYQHOU/xx2BrFUO00drj0prYIfk7r6/itTBQ
	 SZVHHAs3MZ9fJRj5VBtPLlqXgWlXRZDFzWCCXGGYZYD4mpnecslseubKQ0Y92pv55A/SG
	 kkc2/pZGtVYa1Gs1zGhuI1xSw3ZEDiYX1aNT8yyNNIDebz8ULwnVvEaRw00NsKl6ZT6rM
	 VU+k/b7u2FO74AAjQseS+c+n1k0/i38k8b28F+fihIEki7RtLKtfrfjgRB0fD/7j9yrga
	 JOwDJC3KlyYnpL7eVoT+Q6+Atnv8+gFFOvz450MNBpB+uvt2Y0NegTys493ZBESFRaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=o30SluFP;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ySTt96JQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F96606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F96606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=o30SluFP;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ySTt96JQ
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd4Eo1092764;
	Wed, 16 Dec 2026 07:03:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Rf4R3SiDBo7dDfEMZLnitNgtr0y676yIs9CVYWyKnM8=; b=o30SluF
	Pjn6QDSimotrQUpe3WphElTWEsdhUKmhUuCXAk/auRXeKkgJaknB3flFoMWUezlC
	xuRF6+qL5jRA4a69RhLuFtUd8eK80WpWJFxv+CXX2YxBpSUfG3yTziOVa2iewxKH
	aTmnsDas3NCqQUSB0eW5P2QBf6+lnvjoX+ZpSYFO+WSku7YqhBqWbvXQ/TRGwQf4
	+5sBjfU56VJIwmfd/dMH3DxQtSC+UI8st3WvKZnX416qnbwldSG12m5Wy8RHTELz
	M6mS89vWpmk0/IKc/NJs3EYw/4uy6dtEWeUT2z4SZCJo1PihG6T6qHyXjxXia82Y
	DalijZ/xsxKOU+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Rf4R3
	SiDBo7dDfEMZLnitNgtr0y676yIs9CVYWyKnM8=; b=ySTt96JQdpP7UPaI+Jv7w
	lVGVEqe/faXO6EIOK9g9SvqlquA5jNysghJD8fSRce0YxZjeVG5hsquJ3xhdYv7+
	kvJPOkf5C+YgtU4pzuvx2iQPLqBVOJ8plirCPOcFKWdTUgnXLjMKYUyfeSbDxzi3
	1Bh5G1eaniB4rw6KBKaOYuJoEva5aJc0lZbkbU0F5NSJV4t9dzkb4TPKVt7/IId1
	crdbgXQ+vG32qx8AsiPpxpnqEF6nZwa95jOT9B4Mgt87tUXKdbtUH1cCU83CYbD9
	2HbtuIZ6xR3jVi0/KbP/7c8FAJrfjvmuw05sToC+s0lRtQAB9gIcREE95zOoKW69
	Q==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012008.outbound.protection.outlook.com [40.107.200.8])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk95c493e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:03:28 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y8KRGRgK5YI1u6b7+8VRbssXmtpGt3LjC8LmUcCAiqQVwrBs2tHN3KaFe1i0NxkHF/i9GWkOvHetVQNTZvI9zY7j5hPGDeq9S5OCL7jilkGcKiYxwwlP3CQXGxFprvz3wn+8C/v7J+ZGMvKsLQ+aYd8SAbhskDSCak75SXZYgmMiEFgsZ/SWliAZk6/N3uN9XnRfBcq/nJfk+pcHpdsuuYVLNQ/uAuPyskDCpgn/7mF3H2lgKN+MoEvJwbGL9cL+H772BP1TUos70TbIySDVY4k2C9749jDEqaYctqeNsVFTFUHZRykx5XBhdJz/crSajYOQ52URiXzwIx/O6wfDwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rf4R3SiDBo7dDfEMZLnitNgtr0y676yIs9CVYWyKnM8=;
 b=LCxRPxHgGZsO2Hl0TWdjsIS0ekOuSw+zoUlBVd4ZRN6BXoiNBtsHXKIr54W+t/NxvWGA1PNai8/WTFlIbOOx80DVyhE4ogXIViuQaj0wE3r8BAbTtMEFTsfTjCquZdmw0VM9pWWN9SVL1xgDxjUqT46hjQORwzjGyCWwjNW/0nhVIwQZTHn6U/nLD7Pv7MnJ9ogYQ+b4Ym3rbvWHhDOPggwKufXS4OdEZXNRtHSSRmBPDPvMemZmBgQKBbx4eX4xWybkQQVx8ooMlPfemR6/EdvF0jOLs/2NKG2i+nXLvAM4E44z2ztqlMPt32fxmTVPX/wTwfn4Hv+ABnGeIR773A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA0PR03MB5467.namprd03.prod.outlook.com (2603:10b6:806:be::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:03:25 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:03:24 +0000
Date: Wed, 16 Dec 2026 13:03:22 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 26/26] ASoC: soc-card: tidyup for_each_card_widgets()
Message-ID: <ayJ96ydOFlz43Oq5@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87tskdyhu3.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87tskdyhu3.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: FR2P281CA0092.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::16) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA0PR03MB5467:EE_
X-MS-Office365-Filtering-Correlation-Id: 65b78edd-06ad-4d37-5dd1-08df5b6c9632
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|11063799006|4143699003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	FgvPen5sy1bev8G+B/XzqKfwBny7V005PGQAKab5FK8K721JT16UYXz/Ux9mVt4LXBTjP0IW88yeZa7Bb3LPdpaI2jRApz6TJeroIK9cxg5ePwoQmpHvB22barb3yQ3qwK+3Dhc7NVXCHbisjgUUthXE0H5eS++QIeZZ/E3/LD0GWc0P6VcHcpRSGEp4OIFG//zqZYLyzSDS5KeqB+sjFr+rMayuRupcF6dujiLZA82A+7s5PTdkxT/Kyf/fIDi78ZUji3ggj4G2gXUOTc54XhUpfzebldO6n+Q4+NPXjG3OAg41zWcm/10YkU6ZleIheC09Zo9c2BIp8SBaAZpkrQEuFmBATYZJ6H2LWPF0SN+HmubnifQBZE0poyx5ctlRnHz5PHF1XtDFapTd4woIyJfu6I6FqSWI8ELr61p1OydA4Y3AKPq6nD1XeyOPXU8vBuj5EAr0xxjZWSrvucYA9KL//aoGGV7ppREVK0AYSqKywClj2tvSWxrsZamhXxX6fKNflXdfpKxs3sGvqc84ondyg2c526TL4VtVuRxmgQR8/yniyv3pegpSqccWo9eTD8FtWWGsOgLL7HHvtYOQOilkTimxVz5hOItdnR+9CI3/xSbFsMaX8/zVirU+3HIRMtKstS/uGiTOhkrmKjegsf4ff4NRZiIMAWK16KFMj5U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dnRUbTRqeTN5VFd3WEFzNW0xc3BEeitEcEZHYUVDRGh6MFZVQ09vZFdvUUpJ?=
 =?utf-8?B?VVJUcE9VNmdsRW9aVUFWRFNDcm1lQU5WRVN6aUtiZ3gyMEJIWjBKQ0FENHpr?=
 =?utf-8?B?QnpKM2FHazBPeWM1Z2oyNm0zTno5eEUzOHd1ZVRoMVFnVktWWjk0UVNvWDMx?=
 =?utf-8?B?b3B1SG84ZlFOWmhBbmhhMVdRdXhidlprY2hlN1J3N1FrQ3F4eHpoNDVrY2d0?=
 =?utf-8?B?Y2VPOWcxVWxCek5VQVlxY29aTUcrNFJsSFBBcE9RNnBWK24vWExET0h1Y21B?=
 =?utf-8?B?VUMwZUR4M0V0WnQzYm4vVlB1N2twMzNVTjRvT0JjVjdTMWltZUloSW1pQkFv?=
 =?utf-8?B?dUJsLzFMTzl3OHJ2Yi9vVDIxd3FWYXRFZjVpUXh1L0xXaFRDWThycFlzT1Ba?=
 =?utf-8?B?U0JFNUZqZmF0VEd4NWJrcHpNTXR0L2FTUjhCakJndEhpMHBiR21NcU9HYUVR?=
 =?utf-8?B?dTFQbkFIVXA5NGFwVHZLQWdkeFdEbDhUZS9ReUVZSTlvaWVCOWIvSEtpQ3My?=
 =?utf-8?B?WHFuUXNLdS9qNzFnTWZaTkJTYlpQWWdJakhIUlEzNmhQRm9pK2hzNk40alJC?=
 =?utf-8?B?a2NPTG1KMktLdkhGSm5QdzlTNFJHVkVtdHhaMERKNmYwSEltN0lSM0RneVU4?=
 =?utf-8?B?bS9INHA5aEl6aW9aYkd6VCsrVUZXSDJzZ0NxWXJZSzdUamU3NFIxQWg1V3VZ?=
 =?utf-8?B?bVVkSENJVnNReU5Fd3lKcEpQdFI1WXJvRk5IRk5jWnI3c2x0dDVTTGNkV3BF?=
 =?utf-8?B?ci9vckdUMW9uUjMwUXVKUDFPbHZNcHp5ejNzQVlXN3pzWnNVUzZ0anBOcG5J?=
 =?utf-8?B?VTJwdS9TVTdNWlA2YWFuSUNQc2p3MkRlRGUyVUVlejlGMHp6ZVljc1NvakQ3?=
 =?utf-8?B?dG55cWRRLzZ0bFF1NzhTV2VQNEU1ZmNKVENvcURYcUhwTnVUMXExUVVQaU1G?=
 =?utf-8?B?YWt6KzcrNm9mTWI0RVNPd2w1ME9CeW5zZjFnUW9kVk05OU81OXBnZUJJaEFH?=
 =?utf-8?B?VVZGQThMR0lQYkVPcWxDS1lldEhRYTJBTTE2eDZMUWJoNkdteW5tNW8rY2tn?=
 =?utf-8?B?UzVyWTRKMXFZeXN6Zk0wdnpkYzczc0prL205VVB1bzhoOFpqcSs4aCtuVm5z?=
 =?utf-8?B?RU5XV2tMNTdoTkkrd2pUZHZaK3h3azlaWlNuNnJnUmprV01MbEpTVlpnczJP?=
 =?utf-8?B?YjI1NXBFeWpmOFU2YlNEOWFTWTFMbXBUT2Y0WjUwSEtJenEwWkd1WWRHMms4?=
 =?utf-8?B?S0RXeExmZWFRb0VacEx6UFB1eFBBWXVmUVcxd2JaVVpBbzRkUjUwZlFlUERG?=
 =?utf-8?B?dGtVZWsxZnVNZkdLUFhtb3pzM0d1MjhBNDFMYjhvUEJ6RWUxaEJNR2dpeHRR?=
 =?utf-8?B?bmxKMHBXRitydEFqQkFMcWRxVUV6cDF3YTlhbzdnMy82RzA1Y3BybmpIdjBO?=
 =?utf-8?B?Rk1YdEpsSWErUExPQUd2Nnp3VURqVWlCUmwzdmh3NDVxc1lDb0lMS2xUTUxk?=
 =?utf-8?B?QloxMmtKd09RejBTRWh4OVlZd09kaCtVbzdZbjhESDRpeU1ia1Bockx3V3Js?=
 =?utf-8?B?bGZ6ZElDZ1QxVzhjWFQyZ0x4YzRGNHRob04yVThiZW9JQ3VtYkhKbjRReWxi?=
 =?utf-8?B?U295VDhhUExIZldpRGMxeGRkQ2psWDk4NVIvQXZJMTRMbCtLZHBad1l6Rlhv?=
 =?utf-8?B?emN1V3JkVDNPOGJoV1VxK1dwNWNvWW4zS3JnVExWNXJUTGpiNHl5bHdzUG1S?=
 =?utf-8?B?VUNhZ2pzSHBlOXJMeDlrRzN0dDBpWmo4a3NVOFdnT2FZZ0NRNmRzdk0wUEd5?=
 =?utf-8?B?MENwandwQWpTT2JYeklnNnBXUmtnamQ4WVR5N3NSU3dYQzRadDRSMGsycEhB?=
 =?utf-8?B?dy9RTndMd0VxTkpCblNYdjJMTUl4TWhwWE1DSGk0Zmh0Z25wZytER3U5Kzhi?=
 =?utf-8?B?aG9VSWtTeXR2OWdzcEVha2Ntb1N2aTBUemRrREhUVXJnR0M0N1BncHNBYi82?=
 =?utf-8?B?UmtJYWIyUGdob2pYbmlqTjBWSVpOdlVkdTRQeXF0RVhIdlFDRUpiY2dOSEI1?=
 =?utf-8?B?NXZSeGppR0tjSEJWdC9aWGZta0pqTUJUbU9mM2F5UWZ2eCt0dFVJVm1oelJt?=
 =?utf-8?B?NzNpeXRYTjlGam9kUFBvRVhyYUVUM0xoVmpqNFZMREdtbEttTHpTMXBSWk84?=
 =?utf-8?B?djh1S21aYVZ4cXBjYUdkcXF3ZXZxcno2b1dwd2lMK0RGdW1RZGtGLzZPSDZ3?=
 =?utf-8?B?aW5VWTljc2UydVZVZUlVSXVVeHZjU0k0SUlFZ3kyS2NwZWtiZ2Q2NVdxaDJU?=
 =?utf-8?B?N0pyMCt1VHNDTXdGM2FsSWF5RlJVOFl3UmJpb2gwM2ljR0NDakdZQT09?=
X-Exchange-RoutingPolicyChecked:
	H4HHTUO/KCcxCC5kYRFYHynqDn/ob8iGChN8D4QSCPekEO4KqgkkkJ7X5Qmat+39L12j+Dv596ZZjv9O7GHTw9RWdXXIMmC5ThxEal41718xFLYKNQK80DSwhzOAqZApKecz9XWxSKq2xOa5wMaqo8+Kv2N9TGbuoWCrpkzy3/SvPuEgbfzSuxYVuQDFd8jcDngHwtBDXNZEpu2CO97J5O3wXGfoC3HfW51xVKiPZ+EhoaVmvt7ltbRWtp3Vob+zjXYXQpi+AR3Me28zad5Z7Or/eGc4GxjZhSj+jPS7FnTa7ArpxKFEOFVR5fZRJ8/x70daLZM6UzIeAcJ81b9WpQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65b78edd-06ad-4d37-5dd1-08df5b6c9632
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:03:24.5117
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +pyge4rqpN2oFrci7AHscDenIo/xrGLlh8wL3YeGAPjAXkBSSIRu4tVsAztznVUpjz456mLNB1OhzFcTJVaUtVtPVOqmIEBC9IrqbiFJ44c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5467
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX5i5T2efEJv6x
 7Xs4i74C8cHDD+ytMv1PPktczWlM6lqP76OSBU8msIT5hPKZQAbCqH3KVB94Xb7Dvvwvgt2J7wI
 mqaKGzPL77Q2Iik1+DFUvAJwQwmHczX0gbO0OQ0YtZc0iHBanRVcs3SpeOb844JB0eKTUqePHLY
 8dcq/5fShY9c4v3ku/k2R0/dzU/ScB2ZLEQNm5XdlDHtGNxS2bOs3JrcWkZdHqMPGhClVfDWgic
 GToRutXKrGz5NtGzZxflS7IixTz58HAn5snKZshKRqAg6SUn+SdoLsyA7BacO3wRrTnEQHmy/EF
 aO+hvj1xqW6KS+S0BJe2KqfFF8OlpO2Ok6950J+XGHMn4KNyq2EPymuWa4siXmkt4plyz44KYNg
 Q4EBOd+y/T8uGJrwQ8+pENbU2p2ypR32UL8fGGVBdvUyR+tQ/B+S9TZZ/ktWpiQKVot+JkygL/m
 Ahi/7eQShn17UFNwI0A==
X-Authority-Analysis: v=2.4 cv=Cqsq4X4D c=1 sm=1 tr=0 ts=6b227e10 cx=c_pps
 a=FIc/ztLQykAcit3pFYQDUA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=VP9yee2nhwYCoce3tMYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: ypLPwvNbETiU6dM8D_TP0T2OUwlMjl1u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX41+bMzbUtiMx
 OtcJtx73EqX6D2En2eLOQckY/Fak1JjWYDcdMIm6bci8KOcSzhtbw76WGpeheF/bhml+hootYMN
 IBtACw3ZmHwI6NwLO/rCRoZ+q1ale6p17lPDktZTrWfihjFtoMGr
X-Proofpoint-GUID: ypLPwvNbETiU6dM8D_TP0T2OUwlMjl1u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 malwarescore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:23:16AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Don't use card->xxx_list_head
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

I don't think sashiko's comment really matters that much here.

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  include/sound/soc-card.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
