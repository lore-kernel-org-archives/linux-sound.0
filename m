Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422462;
	b=5GkC/6ZnyeU1KAQ3iv3IT87sKtVduIOkX3ibJ8t6tNSKX+pA94OwuXhQ3yFM8PReDDd5
	 uHNWMjKu3qrd57l1La4KgcjKEqHt+ODoP0nUqaS8qCcg0bG7wlh1levtw4mTNIVcPtZOc
	 AoXBhvYp0M5KW/2jMLpZEzoIw2u0EwAyb/tla3KGKBQ7NJLim8T/0QwVbpTjrhaEZrLPl
	 ERnVEJLeExNj1Dp+C6kZA3wGF+OIBAtoXhlZ2K249euAKOjhioxCL99INxijgzohKfeYQ
	 b/1bwVDLt5sNS2ys4mlSPC/kFM4t8Lm9qy08tWhA41VF7aCjf89oARkzqqv/P7xPWNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422462;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rLvmJP6WxJyiXm6janw40hutk6T8tWt/JjQHtpKF2N0=;
	b=ipaI99GfdRopo7FRAteAbx+WtRt71xlPiL7vCW9VT4s/zqv4f3mATz5nHISc1VR+VPKD
	 gXK6wmaRDU3g7NIIUcPH4TeUTPHB/copjnlDDfLsSSXZvKg1snGfkA+27YogI5poGHhrT
	 cbaIkADgmT90FXHo82gazlEml8uF6cwErfZEdk4BlpgrYZ/h86VtAw8yULWC7LNZ7Ehhz
	 wpTz08tntePtto5BOhO/kusGAlIw2irznH5Bg0PgpdE4PTK81zHfUdjzlf6wGvcKcxh+D
	 CDxJWz0gFN4VrgHV/tPCbhW/mAqbDMpllE5FIe4Hpq1oOFtfcPc6+nQG8ic5+QkgQng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RdRFrYiE;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=am+fd6hS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA46606A32E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA46606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=RdRFrYiE;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=am+fd6hS
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBcxT32214763;
	Wed, 16 Dec 2026 07:00:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=rLvmJP6WxJyiXm6janw40hutk6T8tWt/JjQHtpKF2N0=; b=RdRFrYi
	ECDuE12l3lG9bSuWt1CM9maPMQSSFOI4ptAfbjJHzumHkhTX6v1q+uQEuYvn/gAH
	q8t9HTg8C/Cfo3+lquPpDHMu7Xd/31c/KRn19AweYv19xAcf4ZAZP1tyhqqAiV2R
	FQ3NfXCO7f0Yo4UJvNAvpbhkJrPhmf6sVT+M9Y6j8Y/V1W9tl+sPmD8EW0Kse931
	4uoz4qTULHbsraX+l8tHW/5j29A7zg62eiwrIzL9qyRN0piovdDenwkWwzTfunSC
	e3HsufxEho6d8FIP/bhIYINIQrVd38952cbOoPAKLSgKYLjKVy0TeKuXfyQ+9XZ5
	8WXPOFYh4BJ3ArA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=rLvmJ
	P6WxJyiXm6janw40hutk6T8tWt/JjQHtpKF2N0=; b=am+fd6hSpJ/cy+prAj7PK
	8IO55FWxfqYssX4qy050G7jDexl/8loo00fKdYFekkHA4hNN7OZKWtJuaESXiOvE
	hVGWWK1drzRXJSXGsfW3pY8wE6QyW3fWXvWXIBTVl3P+/DEhuv6d3KWHqL8DpD5s
	R18ufSbaMkWnhxN+pkR1tT/PtpYlpmIx4AaLbprHZMO4G+c+Xy6M35WjDn6DVPtb
	Ia1XAhmy1Fg2gMJci0OoqLRuSjj25krn6FNaL371kNrTa9xas0gKiZh/Ai/0QQ36
	lzJty7ElRqD0oingKjifJ5/bFkP3OKsJ0t/rxSq85L7ewUWkeaZPbmPRTi6Er7nJ
	g==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011067.outbound.protection.outlook.com [52.101.57.67])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvu2sq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:00:54 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FB1vVb7FyX/b8RfIZt2Q5/nmoXrcP2C5LmesP+WqdDGH6FA+yUe1TGt7a5TD8d7Swvfiu7VsBBqhwcij58XR25Xa3FQqM55ESU3RhgtFEjhqBQ6tkLsJDyyPkQ6qmPaOk6lCCTTMyVoeOIetSEKmAe/btRF+/B3X0WN4CLURXzRESAOBX5G601v3XKdnJp1AHok8MmRADiTstJNyfPbXgyGDLHZK8m1z+X+8IbTwdIm4f22booF3JZQaRH7SnH5MdJAXN0z9YLfoJsYfF9Mqq5H7mbFgjaqqVGmn5Lvqqr11R4PBqYEay/48/TLb4KJlr1EgKQjlWHYsdgzSghixnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rLvmJP6WxJyiXm6janw40hutk6T8tWt/JjQHtpKF2N0=;
 b=wK706kKjwIsiIA2RpFLtc/15i9baTOXznAg7n1FLI5Mg4iDF29kdZtqIeQCyJR0vIEusKHGC53jbe0R3uGwJ6MKuWIeO0ujz95JsxTVA5vW6P/Pae03g9pWsd1X56VLU/8yeCxLWbM5Z973573e5lX54UiyjU16Fbjvl+/S9LwBAQDPARLgJj+EUcMgQoicD8fgnfCqiQ/wxvEULEVQFIH7T3sOcNh7MN8WACBXq21/935kDRON3t3M9mCI4CndpedzeOI+c/m0iYCa//hWG2z0ZgXLfKNqMawiYYcsHrJUDJG3BVY1zt5IIyBa592v1yNAPZ5DfQQ6Y53GGRZuVnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:00:51 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:00:50 +0000
Date: Wed, 16 Dec 2026 13:00:48 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 01/26] ASoC: soc-card: makes snd_soc_card_bind_call()
 static
Message-ID: <ayJ9X30r7TgHHdo3@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87tskdzwj9.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87tskdzwj9.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: AS4P195CA0040.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:65a::28) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 2f77fb05-0809-47da-5a19-08df5b6c3a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+3OBwyAlu0ZcNz0nT8Uqc7qMjJQdhM7IHe68NFjOYPVRcFeB//5xsBo7c/F0LTmfI4fT4kU5pb8noAisoJ1eFIQEwYicSOhp8myINQHnFaDHdwuwHIG1mWb75zcjIqQ7K3My4LeGTcF2yxn1kk6dMeAclPi5JK/T6K4eV/jeadOgjh0hYf24L6tUpfZtNHIKflmFvdZ2HBMoZLG8PYu6Os9y3g5TVGyZ1w67WMahf+XtIVRvBq9leBKZ6gsUEH6Qx7FgslnJ0iY7cDiAqhQCuzOR3u2B06KKWf27YrMQMwCW/cF8Lt4ON16QTAq2TrrDKpUKehzCjFM0aiHBAIMEW4l7cNzygjaO+muEeEygNlhTz0sAnVq04WWUDHxwLWPXq2d4+zLOWTLI1uvhKKZgFbYJXqrO/3wjMF+tN7CYnxcEYpLexjHE5o17rsSqImp9HHUizjAcSq8NNoOEQdfgQl6pjEN8RJMX6ANsNUTIghZQa72MOiluIo7mz7QnarClmmCqnL6TmQHWbWYmDPsrMdDiWrh8m6J0HfDe6WHW9clrDTD9XK16pnq2FXWTht/ueARJnZYTJ18n+hxaFutNo3ZDufwQlUxDg1266S/V+TN3Sw71g6WD+CVxYzkO1enO2Jrdi3z5U3NcrRa/4gXWBXT8HPOxOiuObRnM+wdhnXc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHFCc2RMc3I5Y3hKQ21zTXh4V0F5ZjR0Z24vK1I5SlEya0ozV1d5Q3VySEsw?=
 =?utf-8?B?K2xqb3FHaUJhdE9Rc0pqUEFvYWRiemtHVWhpclQrYThGMkhQbk54NHkvZHU0?=
 =?utf-8?B?R3MzUVV0b1c3RTJKK2JMVllqZVVrLzN3NWtORFBTa1NZQXA3UUV2TlJNR2NY?=
 =?utf-8?B?VW9YWTRNakJ2ZUFUMld2cmJsZkFibVJiTXR0Qm5RTzh2ZzZSNHYyYUNaQUVO?=
 =?utf-8?B?bmQ0MC9RVExLWnF6MzRBTVR3Ui9IODhWWFQveUJubGFBK1F6TWRSNFo3M0NC?=
 =?utf-8?B?YTVMcU5CZnlFTXRMdEJpNnRZSktZWTh0SnQzQitKZFBxQ3Z6elBFVFl0V0gv?=
 =?utf-8?B?VW4yRWVOZFdsK3N5WGVyLzV5NGZzTnZZdnlyU3BoL1pUNzJCRFVRT0NDNGxK?=
 =?utf-8?B?dXlqaUlCNHJ1WWdrMEYzNmVxSmFOV2xSdVoxTXJlK0VSMGRrOFkxRkV0Qi9R?=
 =?utf-8?B?SElmQTU2bi9iRGROOUd0N1hYNVNkbmhKWFh0QnpHdzA2bGk2cklyczkvQTBm?=
 =?utf-8?B?YlBTMUVQRXNJb0FVRWZPSHZCVitYR0tub3cyUy9WQVV5b3BlNEJRYk5XME5Y?=
 =?utf-8?B?TnA0ZmJNSjRCajBBaFREVE14bHFsTW90L2NBMkZUV3grdW8xclI1ZDBCaXpC?=
 =?utf-8?B?OGhWSW1sQ1o3SnllNDU4VlpsSHhEYXNIZDlSbWpzeWlyNCtzZTNsa21SOVZM?=
 =?utf-8?B?aUc0ZU1xdGNneTBKQWlZd3U1WGYvUzBqT1FkMjYzbHVUdWxxRW9Cd0I3QnFn?=
 =?utf-8?B?ZVVMSTE3MG92VmFrMVR2c3ljOVVRNmNEVlVGSzlyOFZRaWFXd2wvb3FYalJq?=
 =?utf-8?B?aEg2THZUOGdoVDh5TGR1eDF4UkZsWHFyczlsUU1vNzVhRjVnU0FFSW01RExU?=
 =?utf-8?B?UU9jNlFIelpvRHJzdG45dTB4YkZXVUIrcFdweDMyNnpYZzhuWmdJMGFKMWZP?=
 =?utf-8?B?NEQzcGtmZzUxWG9aR2xIU2lUbW0ydURiL1pQT3owR0hjQWNGN251dFg1ZTlW?=
 =?utf-8?B?bU1DWVZkN01XaHlQMjh4dkl5dS9ybUM4dkE2NDVFU2M0d3M5YWkya1VYRFNR?=
 =?utf-8?B?aUhBWituOElWakhFVEljNXE5TGZ3YU92VUpEVmRCSWtBYmptZFRZalZlZy9w?=
 =?utf-8?B?Q05hV1ZGOFEyUmJndzRSK0M2Um9QUXdBa3BwYzdYRXByMncyY00yMUliUkV5?=
 =?utf-8?B?aEIzVmdlSkUxekVRVnRDVTVsYTdkeTl6YWlSSlExT253VThxUjFvTmFHa21t?=
 =?utf-8?B?VmI0ZEJvNUU0TCtXRzRVSGE1MW9TVHc2SFhwU3F6UytZSFprVDVUNjArcEtm?=
 =?utf-8?B?bXY0NERLQ3lXZktDc05nUVdaMEdHc0pOMDUxNXFYc1FMTGFLYkZXVGlBNzhw?=
 =?utf-8?B?UFFHbWl2SlFGYnZBMFBrdVdRZ3YvaDR2MUV1VXBvMjFtcmJVNlNmSjNCekFj?=
 =?utf-8?B?elVJalNxMkc3cjlLcWVJWHhxSEFtQ1RnV21DdE82cnVCV3kvcEo3Zk9EK0xp?=
 =?utf-8?B?MnJabC9MM0VNbFAzU3hwcnk2SzVtejdLcTlwSEhLY2dLd1VMOUNvaDFYUlZp?=
 =?utf-8?B?U1JpVVJjeHFDeGV5V0VieTRnTzcxSEFpV3FleUJkSnkvc2FSQ0MrVkw2SEZz?=
 =?utf-8?B?bkhkOGdXb28zeGo1MDFzZll1bm5vQUZCUHkzZEhlajUrQ2ExbkhTdDhTSnN5?=
 =?utf-8?B?aHRGU04wbzlXTFBWSUNHVHBGSmh3WTVaZTVxT2c4M2p5OFZ1VzVQZDROUzB5?=
 =?utf-8?B?Z1M4TjRacVhrVEdYWUVCenpoOWk1cWw2YUgrTWxFL0d0WjRUQlVIc0NDcDZN?=
 =?utf-8?B?R2tINlhHNERETnVnR0VzS0NCcXIra1lINWJnM0M4RysrRVhjMytmUmtnck80?=
 =?utf-8?B?TU1QcW1oc3dpZExnLzhDK2U5WmtQWWU4LzFZWVdBdHE3VUdFdms1Z0FBUkRu?=
 =?utf-8?B?dFVFbnl4MldQU3lqWVZjQlpLZnBEN3ltM0xwNjgzUW9majFLNnBrM0hiSXVF?=
 =?utf-8?B?Y1BtVDIxamJFRlY4VnBpNXA0N0Q5VTVlMzY4MW1MQVowUmJKeHptMDFhb09L?=
 =?utf-8?B?S0FRL0V4WU80cFFIQVlEcktmbUl4cnRaQkJJdkVyMjkzUWxKRXNUWEVLRVc3?=
 =?utf-8?B?YnpsRTl2dWw0dWsxYlM4dkdQb0NLRmY5UURuQ29DaU41eVJTUkhxYzZqb2Nk?=
 =?utf-8?B?ZDVhZDd6cmxkczUrVFNpUWVBM0hBNUpvdnlJalhqTjhKVUdSeVVmeG9kN01E?=
 =?utf-8?B?eUlTdFV3VkRsekJBYVRVV3hkWU9hYTIyMFVsVXJOTHFINHFBVjJJV2UvZjd0?=
 =?utf-8?B?UzFyWk5IZGlmeHdMeXNyZUNSRXpaY2w0UnU2V3d6RVMvR3E4VkZOUT09?=
X-Exchange-RoutingPolicyChecked:
	Ks0v46huUi7VY0dayr4RzhUkMCQxs3IXiVBRajj/6HXU8jllhcpiMBlRUV6S7etVjqiu5N/jVPHqJK00zoPaEAg1Qg0XPb5kW0r/Yu2WttUP0tpXGHG1XtkplXW/QoYkBMODk/RmBVRz+PBirNSYIYBOtyM24guWbP1Mgapgkf6yIDelo4f9UU5jMlfF1ZWx34Qll/e6EdZewv9jL5QKOzN3YXuQmKUPefSr0xtBTJLvK9tKNSMc62RiT4F5wbwrgQFV3YrRdQNmErbSVwitygPbYzw1HzwnhIR75VOjgfDBION5jzWKCW/p6bgX7D24v+xuXB1e5+qN92IqdTZdKQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f77fb05-0809-47da-5a19-08df5b6c3a8d
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:00:50.8404
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TSIqgY42Ld9fHXwOoKNsAEUaacrOVXYZwUkPZGUJX1IpJIZz2cQ9ZxxbQ5wkakWeBmCJUBi7ZKfERnYW4xF269sG3x2kyb/BfEmtaiH4YTE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX6IpQ3wlLMRVn
 L/V6UegruYOefVduc3Oe0Rg7wMwS0yH1aFXkxZ9KIkciPDB5AlsDpAMwgzWNGJudF3RWmnIK6gC
 75OZG99YRM/0jxcxuz9KsDB04nfkJpK/EiYwHmq7bumjAczA1QKs
X-Proofpoint-GUID: O1F1LSLFFX3t4PLSaK8CrA-zuTy-r3c0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0HTPoyfRfq5R
 e/7n2+CgG6pu+3d8IT13hVXNuuj0XsOrCqZ9l/LMcbFtxnbzCwgbfbcCuI/+SbcU8pPRGxo4g+6
 6j/j4gZWxZgDh8T78wwV+Rheh+hFjV0JA11Fx4bNMpUREZTE+CUlgWLtUDLPv2i4w03gODEH7Un
 ixhcHfe22kGVBSzY4XHhvd66ezDMCyTJg3TiRn7zgsnMzSZXllDbzoEFhZZAf5sMelLbAw2kq98
 C5/B4McmfBtHrihbA6ryIrEEmC7SeniNBLHojTeGZFxirSgS+KbwP16JkOIMTf+/CJ2xyHpL5qA
 pRJnVrpNDzZk5rrsrFd1/9TljZ/L/FWkVGJXNFuumuXPMf/mKEqN3N9cP002afc0mnlHlxgOSHU
 2ebMLwCnmrXqiwR0nR8RP3Uyw8CsWAZbG8hGI+JdQYS1MzCM4r5rpFYDqFRxTvcRMU7c6iLpKV7
 YbTxNrMyRfpWur7i3HQ==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b227d76 cx=c_pps
 a=mt+QW+PagoHSMqpqf5GGBw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=RgnFbe8O-nytVv1H1lcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-ORIG-GUID: O1F1LSLFFX3t4PLSaK8CrA-zuTy-r3c0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:20:27AM +0000, Kuninori Morimoto wrote:
> Now snd_soc_card_bind_call() user is only soc-card.c.
> makes snd_soc_card_bind_call() static.
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  sound/soc/soc-card.c     | 18 +++++++++---------
>  sound/soc/soc-internal.h |  1 -
>  2 files changed, 9 insertions(+), 10 deletions(-)
