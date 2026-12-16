Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422489;
	b=sf6YQlQw2mSObLhyujuHdoGqa/ZaL6rCC/vBU3gkKC+515yg+FZRkIkaAzBR05yYVbLZ
	 EHMrnmBb73D8g75rNFYDwIA+skQFj0GCYML1c08EcVg2lWQszz5g5KrclzAC0ajdcv7QG
	 GefD6IWX4ZVA6rHFlqxDIeZoYikxKWXMagmK3e7lrD4EX5OaBZ4igzx9DLpbQCvO834bB
	 vrt8KFIiFiOeqEgGYrYn2375KPU8fijQAlf5ty5ks+YEbB/XvRwZP2H3thdBg3SCrOv2h
	 Mf4rFCl2TszoJZhu0R+s1Jqcuw2q9uU42otRbdkFaPRedYxua3yIPkszmZRhtPnUCeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422489;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8J16S8r8i+tuUEXpa63Ncp5g73gQ57ChGbsmq/gHrv8=;
	b=VPoBebmSRE+Hn567gqJ7Lf+xcS+nWHZxqsowE5S563yqGvna9/ebL1rYSK4VGTHGysRK
	 VQVmIFKybajtGCljOGtMR8KhQd+e76NWMMTcF4qe1G22DK8XdxgNlKANVqzEnLz7X406y
	 Eq4Zhe1khqtWu9sufbVzSLWukxhC8gENRa8wx5Sl5oLecUJ0XbWjpUnfk2I30UkVySuKl
	 W3CqXGdRMzRn5yJwXxM9iq8TF5h8nabRSly98FfRcIowGafdsvSpDiLySs917h8obW4UF
	 AidsaxL8CmhSs4QuurXHQpiwSPK+MAnHR7uUc8dWyBQe7gk2Wjoseq0P74lIFNrOhqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tHhd6Dcp;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=LU9mcYI3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196A6606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tHhd6Dcp;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=LU9mcYI3
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBewNd3388235;
	Wed, 16 Dec 2026 07:01:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=8J16S8r8i+tuUEXpa63Ncp5g73gQ57ChGbsmq/gHrv8=; b=tHhd6Dc
	pkel4l94TB1rPElDSKZf7ZTStfCG5YrgmVtO08l/xvcxJUllW2QOpt37/mQ5bPMR
	Rfs1eBmq/huoOsC1DFv3vtJAA0sbafue/4YMG4C5mhQwN1u1RMBQ/y75O4WoFpQG
	EbJk3GiYLzm9QZv9EQJcH2yZCAM80ubNf4QCgHmkfzL25ZLajfX41OePfjVunckt
	ToCfZc+UNS7Qb7wO+mDifsBkbV+yfmfZSGyZwVVRzr37dg13OPtmaRYaNKKZVial
	EoX6pXioty2ICW1gTp6Q2z6Tc2tx3o3oc6q7Jv49nn9g/lsN+cxM44hUkCgcbVOq
	C5X07zP+eYs4AMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=8J16S
	8r8i+tuUEXpa63Ncp5g73gQ57ChGbsmq/gHrv8=; b=LU9mcYI3qG9VqMofATLtz
	yXMlNL1yBZodNQCOeUuvd1eB1MiiYpqT38wOH/Cr/gV703zF9/Z2DcUEeLLFlbVU
	4Z6fsZ51NX1bvUfQWWniMFN0RNIlu3mVVdQVG5Lz8DaeQg5JC2/7PN5iDSAwfPCf
	tkoUAUtGulGrHxa8EC6esONu5Ys+4VpMknhw7WdxyuwCbQaJpd5sDYatq/gspCHu
	WX8IuZMTvFg+4kIC9IL3ky/iz9YBUKpCuu21dYRC1lmRvo0SuKSD6VIfPnWEBsdn
	YOOqn3q5P6OWTVEMBHoUddCjN3B1QPXrGWkRkuEcITd1AveKmLjPU+2c1Ds5o3JP
	w==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013051.outbound.protection.outlook.com [40.107.201.51])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jjt3xsf3q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:01:24 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ya/uDwkDb6Rs9B8QS10bGHxy3RdFbXtEYEVghPobUIgHM6SHy50W6Q7JVASP7LNIHTvBOf5IHpiXLKt7X1GSNssOwrc9E9MEPiYAJrNlN6M+DIcWO2n/AUGlY9+BPS9U+puo+iD85WegkNSuvWlNR2GSqZ38XDkEiiIEr6fHp1bXKr+zO8q8MnDu7sWKw4wuhhb+B9w+PmmdxMg643fCb8inA2LUA889h+mN7EQD+ct8X0SmjtkLWETpMQ0+kTnnu3d9nE+uuBqXr57/QelAENwR1deTkybPAgZB3+tIVv1RpQ6cdpA5mREeMhLcabJJyG4gAf9QgbTjfWwZdM92nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8J16S8r8i+tuUEXpa63Ncp5g73gQ57ChGbsmq/gHrv8=;
 b=kES+BtNFhvPQuv6P1pl636Uc9OwSnA1458HE4Z5Q6Wx/wYxpqZWL0yfPExf6HjRyefubonq1e/yl+ESQCIICe4tSf2ULLT6Rx/i0S0cfUzuPfa63bGjbFAgfHdY9pF/pRL7uueICzvYRRjrtnx9BNzG/eMMTmKRQYjEaafNAQdzoxr3zRsZhezr0t97jsWW6MsvxdVugEUs5uo4eCFwh+g4DeeX0DNDktLRUaw09t+f2yTQ8hsns/k0ph4HIl9dyYruuxP7i4iAi28tBikOuNfbprYKecuKXwft2XJ6SjeniHWyjkhHiZpBHYTsCLrjXaMYsMfb8seV8vOLCiwNIfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SJ0PR03MB989404.namprd03.prod.outlook.com (2603:10b6:a03:3eb::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 12:01:22 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:01:22 +0000
Date: Wed, 16 Dec 2026 13:01:19 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 08/26] ASoC: soc-card: add snd_soc_card_to_debugfs_root()
Message-ID: <ayJ9hhTyde0LkXLO@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87jyl9zwic.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87jyl9zwic.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: FR4P281CA0445.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::18) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SJ0PR03MB989404:EE_
X-MS-Office365-Filtering-Correlation-Id: b5ad82f7-13c9-4e87-6e2b-08df5b6c4d77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	97GrU5pwspp0P/YmZdwkDcBZKun0PDiiyA2RgVitd6cVZPzswR9S8dbDocq5/WXjsMq3mtcPWvS8+qUoGkUR/rU54mp4O6TGLJMcu6rVCV2Vxbi0Z8OiuJ2ahYk3S4NM1pB+keQbPgZ3cKbCtOUFdBLK7cGXE79sslHqub+CvpT3iZDYc5MjHeT1y3KjZtLz5HaV9aCUezti1DXmquPeeAmarEMSpph7aApKLGHNX6QAWyOaVmyIpFvFW/nED7mxhrclgSM25yNmiuFcUoIOmMXulroZb2TtHDDSKoCOIe7aIC4V1OxfbtzMbRwHfUV+b7sbl5miXGfLyfsQ82jwh77R0LPqlHXYntzVC1SOcd5qqXPQeO5vuQULQi2Lx1Bvqf6wAz3oQmjsKg8GDyHgPHtJL4t6EeJz0vvsUncEhCy4/1LqRl5b3Rv57P8ZebPv8tFYg5D9mI3E6HFpjhJ9DQUm7JdiKqXaYSE2q0oTTLgsekBOyMsbHoVFI5dHiICp11E/VZDWlEBco+kRUYWkSpZqbD8ukgF+UWuXms4KW3i06EW1KbpcIRt8NN3emgkxDZ4sqo6wmLgvB3Gu9OGCM00/QKUOHBRWOX6FrLUb3kZLsMWldtXAbSQCejeYkWmWjLRy2rmG65r7zSzQmbaToA18uDbP/PX8hHVYlU9BXf8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cWsyTGFsVmw5VnpjRXNTUGRLWGRMSkpCRGwrWFVDVHQ3YjU1TUgyR1R3YVl5?=
 =?utf-8?B?RlVJc1JtRVpEU1c2ZGFFeTJrZUhKb25RSWJMQnpYMkRBcDZYR0xOM1o2dC82?=
 =?utf-8?B?Uk5QTmRJYmZ5NzgzUXU0RlptdytBYXVNc3c3Y25iVGVzUTJaNm1SUkx2OVhl?=
 =?utf-8?B?dDQ2ZTBMUEJUcUJJRUh6MkRuaFE2OW9TWG5jck9HR21xY0R6WWd5NGt0a005?=
 =?utf-8?B?VjZmZTJCSnpjL21MNkh3OHpaSVBnTlpad0NMQ09BbldvR0kya1lsRGlDMEZm?=
 =?utf-8?B?bVArOTlRNC9SY2t5VXhKQklpcHlWV042eEJpMHRYUkdqK3JtVC9mc2NiVjgw?=
 =?utf-8?B?SzhOMXdmZFdMQU5ydmpNazlGYVNQRzFnQTNQaUJKRnFqdi9tZkJ2VU5CM2Mv?=
 =?utf-8?B?bUlJSUhLU2FOY3dKdDNvaXRabWlldE50VEtmbUp3NlpoVTVCWi96TTA0M1V6?=
 =?utf-8?B?aDNLOU9EdGJjT2RtQW9YMFZQSzJGZThSaEczY09zT1BtYlZGMURhU2VCbkZr?=
 =?utf-8?B?T2hwdjVZWFdIZjBzbk1WeGxmLzhHMG11VGxLWUMzZEFLbTNsc3VUWlp0aVB0?=
 =?utf-8?B?Y08zV0NEQUxNZUo4eFFkZ2VsV2ZXdm9tNUt4RXNIbzZBMlJITTJ1UkxWSjk3?=
 =?utf-8?B?N0Q0SzIxZWE0Uyt4U3lnTkRscGk1L3ZwTSthMjdhRDE4VWJVSzVleHNoOGNo?=
 =?utf-8?B?WCtNaXVVY0lLTUdWN0NlWXpyck44RVlkWThLWlJyRTNCZmhhcDljV2VJZzFa?=
 =?utf-8?B?cnlhc1pTQTBQVlAvNko3Zm11dWtNVFI1MkpQTjNTRkQrMTNJQXlBL284ajBP?=
 =?utf-8?B?OVRBZUh5V2JjTHZUSWJURmJscS9udGVuZEx0alY1blZmL0F0MjJaVlMza0Ri?=
 =?utf-8?B?ZCswWHREWTRPR1lKVWVEVkgyNTRHMGpNUFdXWWRkUHFxd0ltZUYwMDVYaWpW?=
 =?utf-8?B?eXkvd1NLaHU0VllsREl5cWNwOTgydUJIbkFnQlNwOWdjeVRCZVcrVm5EZjV6?=
 =?utf-8?B?RzBEU1p1dXQ3MXBDdk1HZ0RxN1NIMXg0Wm84eEtWS0wwWGNYTTZxS0F1Kzdl?=
 =?utf-8?B?dkQvWnNWbUQvZ21VY0lMTGhjTENWUU4vOXFEMjJISzJvQWlQckQwZVJVZUxm?=
 =?utf-8?B?Y2w0U2NQcHQvd1BWR0l5MUs5MFdtQ0xtSGJiRDVoSU82M1ZJeVlLU1RzZHVq?=
 =?utf-8?B?L0ZuRnBrQVJzbFlhOGRGSlUxQWhCaGcyWlNMQkF0VUgweDVmN3FMa0ZIcmww?=
 =?utf-8?B?Y0xLVU42clRLMmMzcXRmdytmTEJQalF3S2xBMWFVeUVmZUpXallYOUQ5Y3Np?=
 =?utf-8?B?di9rOVhhamFaTkpEUVJERHFCZ3RLOGhyenlSbWtTc01jQlkxWU8wOXpVaEh4?=
 =?utf-8?B?dGtsMi9ZQkQ3V0UwM1RVemVXb2tkaDhxekY3dlFlREFaOTZTRjltd25KemNZ?=
 =?utf-8?B?cHJOSU9KRmJLb0VYbVRFbEY4L2RzeDBsbEVaaTBCR1lNZGMwU1lSb0haVGxF?=
 =?utf-8?B?SjdvRjFweWh2cGgyZERTZ0FYOE1MUzJKUTFLcmp2c004TGo1bnpISlIvRFZo?=
 =?utf-8?B?WkpzcmZCcHVEWWV4NUxoSzlmbEx6U3kxc3BWVTlHRGJBQ2x3NnI4Z1AyTzF0?=
 =?utf-8?B?OFFYekpDUmI0Ty8yc0FjOGMvY0VLbXUySVdNTjgyY0tzaktTRzM4cWxVb2ZX?=
 =?utf-8?B?cE1XdzlhejRrV2M4YzVkRjlOUDBIOWcrb3VlZE9wbkd1ZjZaTVk3c2ZIM0to?=
 =?utf-8?B?Uml6VENMNS93VEZvM244MGNvbDVTQ0NkaGc1SDkwYmZjVlRCUVpLSVVkWVhV?=
 =?utf-8?B?TjRWakdTRGlQZDVFUy9FSktENjc2VXFJSFlmd3RzK2ZFcTRuZTEvUm4vSkMw?=
 =?utf-8?B?bWVabFYrNmErWTZkclB1VmpqdXVxaGVFeElwK05xdTJGVU45aDdXbzlUZUxv?=
 =?utf-8?B?eE5Zbkd3MjJySkNjTlVzT0FSZ3ZjajgramQvNy81djdpeWM5L2V3VVFobTJy?=
 =?utf-8?B?M0lMZjF5bFNSRzBYTVVjNmxYVjl4R08xdEh2N1BMZjVvL2pvak84NWZndTdI?=
 =?utf-8?B?RWplQVNCNXVxdllnRDM4ZHNsdkFGbzRpbDllTTYzUjlBMy9YamRBNjFuVFgx?=
 =?utf-8?B?T09lc1QycjlDdVVFUGlacmJUSGIrcTd4emo5cWdvN2JOUkRuS2ZNQ2hVdjBQ?=
 =?utf-8?B?a05Lem5sdm9PbDlzZ2VXTVFveDBlbFZCTVV4YWJUTDJxaHp1N3FsKzF0OHps?=
 =?utf-8?B?VHExS2ZIbUJETFpsaXJWdURpd1JrT2hHQVQyZmx5OWZWSXZzc3VjS0xld2ZU?=
 =?utf-8?B?TnBkMVFlcmZhbUlpaitMc1FLV25mbU9SYi85Z01qTW5pYVFSV2Jmdz09?=
X-Exchange-RoutingPolicyChecked:
	WcWwm5aUpDVwt1wJalq8fa0NDjhopX9Jnv8+1kTcgo+HUD4ajpf5zKjiW5iHSPgd/9gv05B5BnsIcT8NTyvfTmk2IQZPQMp825/QP9kW/KkWTVUnP2mvjX37+b5pvhjk0/n0mxIezfW+3lxX5pZR7GqpeBPl6/PVy48HeSzbZRYnKFKjjFOCDrgqyLXpqVQg6GitYneH+u0E38/DNPjkQABdObRquUovvhwP2sbsIgjgyx5LuXF0QtLyRqFQtACdNo6xJksKkV+bO7a1WcWCtUH80IDPrT8KLanLkrdHDZeDIslbFUSnwUGtTss4j8v4whVlG8lc5b0rr5QQ6+5TUw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5ad82f7-13c9-4e87-6e2b-08df5b6c4d77
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:01:22.5219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FJ4MlhY4w06EeziL9g+krwP2e63akcCSnso/yGr6mkIOyZ06mrJCuZEsJp8ylnA5mVltWO4k5GhDsiKcSrfoQrItu5iBYjBHL97p0NHuzYk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB989404
X-Authority-Analysis: v=2.4 cv=Gt/XaU1C c=1 sm=1 tr=0 ts=6b227d94 cx=c_pps
 a=N1HVof6comP8M0nYzgPe2A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=b3Ra17t6UrxRwr5a8poA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX7QQYa2Hx63J1
 VwaZ+HAcZ+3CZ2dRpD1KEcPWufvn9yHLJT3wZATFsR67e3w5fbt3KYqz4Gp0Iv6ql5uWxXzc/qF
 4vSd1em57i/eWJJt9f8r+7ByHGDxDPgU7LyVEzqvzJQ1a9Gco6MN
X-Proofpoint-GUID: ERTUXpBEWhG0b_Hvt46Y0IGc661YC1fW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX23Cdooo4WOre
 0hKOILS6ZV0bnzZzyqyb9INxlYDMQNfCxVP4fvjznujRquGBjnfUzznIGIlHUzOkYZQ4xEnGRxV
 FK/+RSa5NJ44qIa5zawJpd2ku/plG8wKhZ9m9AE0MwxLKpNy/2MkgG51j3GigtZD5WN6GzKuAzO
 vPrz15SltJI19zf50k/Lb+Mkaxo3f9E/p5bsa1Djh22A7rC+q3mProG1aOaOaujizsc9r1EO1wY
 +lDHxzmH0FdoZKwQOSUBfTNJpaV6x2u6AfG+vj1mSbDbii20AHtoe3ona17Gm6yq7BubkHNI/f0
 UCxFLEHpANc++vbtXoLA9DAQm5vfadO+txOqODol7mlO0aZBxpqUz11clv9ZJRkT6qhMKyiHe88
 g9PpGjUs0tVUdF/ractKYhEnQf7oIP9ishqyF9GxMvI27o9tj7ahYRisZ7YCou4XGfcIlWtuqVT
 nDRpEI0PARX4ti4rO9w==
X-Proofpoint-ORIG-GUID: ERTUXpBEWhG0b_Hvt46Y0IGc661YC1fW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:20:59AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Adds snd_soc_card_to_debugfs_root()
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  sound/soc/soc-card.c     | 5 +++++
>  sound/soc/soc-internal.h | 3 +++
>  2 files changed, 8 insertions(+)
