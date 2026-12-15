Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797375857;
	b=IDq8yC74GQY9VEpk0f72gBwDx3+Mh6qb4+JWfUIIMUJPCccbFgX843jJ2U35sl4s13YY
	 A1xXKvCoHTzZjomOfuHEFtNpCe6xHR/BO8cM9p1eRjhO/NjZ9Vn4DZiVXeSbsx/faZHtD
	 CuV3YHXxlwuAhwDFWfKM7NDRbZNiUjbLCNJ/GBay8GdKRBUgnAOg6ZHsEXB00HkyIkpgz
	 oxqTwtEmD3xdXf3iOJNS6KRlL/iacsqjNDZJr2Vszj4w+4da0STRBy1w2O9E/SJxIqqf0
	 zFxd9ScrsygvgU+3Hi6wSq5KV0Tx+KbSDlcF5jZqte3dTsQa3808nRXFfuk0jC3BJ7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375857;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z6Em8V/YI1fJ52P8A+DnuLBN9J/QYOum6Ke/bAULKHk=;
	b=0ejLjtUgLEhdXFLwM6ED73qrZao6+KT8YCocWDdrFwvoeK1Wah5SwstMGu4m7Ype/+Ik
	 3Whzcvr02XPwtW4fpp6ZiMQsY3QiXbeMbxqXhdvngWaFhbWKCDvybPFjNncoYet9Kd0IK
	 iYHUjwTm1CpYGHChzWChJnt93JNU/5WteS0Sce1KFXzPI6PxjkE35Q2UgwfNWalpCHnz9
	 cHO8GuiTfxix0AJTAldSWt63ens9X+6pg9MN0ka8P8cEax0H1Ft6b1UFDAh+pxws54TRg
	 S2ohgKXyM0P4wWvCrBB/3eaJPPvzr5YoXQtN1/ABU8ym0dkvT4uJ7Lz0VHDuccj4dyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="HDv5sQ+/";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Ngvdq7oF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837AA606A31D;
	Tue, 15 Dec 2026 23:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HDv5sQ+/;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Ngvdq7oF
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFbnX340108;
	Tue, 15 Dec 2026 18:04:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Z6Em8V/YI1fJ52P8A+DnuLBN9J/QYOum6Ke/bAULKHk=; b=HDv5sQ+
	/UtDhEoTr6j3xt8MxPK0gtuTNYFuJIwZmkQKs+AHCcIOzNmHJGgTp/0RP59u6u9N
	Qf3Ug6e25y97hZg7tSXKdzelSVDwMwuby6Y7eDTCoc7UqBST7K3Jt9riBp9WyAMF
	zMDibMxZDI8Tt4+u5/+IKtr4ixWsJQLjdvgAqbylyxePbqV4bvOPQ9n35mtVq6yH
	rKBxR6j9rRL8lgAx3S5okj2J/N4mnR0yRfSbGHmbyDMFq7imXFRylZ/J93Lo217X
	/OiXoKPfP0J7Om8OlfEXTX7jI/om7EGXzZqMZDfdHycsD2vxjsEsFArfrcxTuoGJ
	lgG/vDCrQVmhn8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Z6Em8
	V/YI1fJ52P8A+DnuLBN9J/QYOum6Ke/bAULKHk=; b=Ngvdq7oF0j5W2lsHnBLzY
	ABjzsN3BuN+Zoz0d+x38E7YsRJah+bSNshyLK+FaSzmshuc9SHIpDxDIC9ZSUfti
	I/9ICCdzgXUHrcbCzkh/OKpZ9ogjGKqHv/KDd2EPJKlyOiVZqNFfaMJ1zoUtvkEC
	PZuc2P6nzffENjF8sLzmOaYL9CfZkJ2gZHNKtHtrrLR9eVXvF9LjfbiekmcYSlpF
	rmAVCbFnHByqXoXJ9etYjd/9ajGGlPBFzV+rHebOiUHrzKDww37rsPD2z74BEKbl
	Sn+aGxtJEFmCxdZ0wnnYDnH6SNfHTP2cYOFSew1NJXFEU3MO3mwt5FfUjpgnyIWY
	w==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011025.outbound.protection.outlook.com [52.101.57.25])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8e23n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:04:00 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HHH6dscObdvSMfLBSsbpXFg0JB8/ML07V3y7MLktpxANPoS9XBrVbBBWCwopadXzrjKeXcB+5ydry7WrRJqcc2XIZ6ZXl/bCuhsE7YIyZCiBNm6vo66i+I0iKjFDsGMCm4ci1DpJZWWE3EPD6JNKECJhrgRYeO0IwFCmijX/jRGmxkpO02I/7Iy2+gLeoEJa0tTWvofUEVoJ8JDe8XdjTy4iyOaAQ1JyMy0vbsmvwrJ2m5EYSAl9QfmcWgR5M4Mh09Fb4Yi1Cz6wL8XgxZti/q7cStzxLR3U8Y8kCTB+xQ1Cw8LJ2gTvl3IGzNmTglwt1vl3HAMwyOx+ronLiqAA/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z6Em8V/YI1fJ52P8A+DnuLBN9J/QYOum6Ke/bAULKHk=;
 b=y3Z17NgWojpThhZq7q8HOaeA0neo03rKGxnqils+DAS0tGV21CBidJIbg+gNxi32oy2lOdIHc2LHEvAW28FdvF6YWY3OuASg7nt2vUzdOfLRYvcENhA8LN+28NgWSIr8uYKFOiu1fMcLoEjAA/Hw2tt0kwQda0KOISqdGKrS7rGlfwsdyicqWU9oUUWufVTXUmo3m53vPHV4TfSzmCyPZSozp+RFoop84ZhJw0TwVonfLHDE1k7FDjyDg0dvDZMlnuqSLfG6h8P/whNuvCbm5Jsg3p8hl8kMGt3jVGwLUi4147UV2jaMr4NCKnKWv9svwBnQS7xxwQBTcpQziDVlCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by MN2PR03MB5310.namprd03.prod.outlook.com (2603:10b6:208:1f1::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 23:03:58 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 23:03:58 +0000
Date: Wed, 16 Dec 2026 00:03:55 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Ian Rogers <irogers@google.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Heiko Stuebner <heiko@sntech.de>,
        Romain Perier <romain.perier@collabora.com>,
        linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: rockchip: rk3288-hdmi-analog: Set .owner =
 THIS_MODULE in snd_soc_card
Message-ID: <ayHG0whGC59i3Izg@analog.com>
References: <20261215224051.2181247-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215224051.2181247-1-irogers@google.com>
X-ClientProxiedBy: AM8P190CA0016.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:219::21) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|MN2PR03MB5310:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ca60a38-75c1-491b-c0f6-08df5affb349
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|7416014|56012099006|11063799006|6133799003|22082099003|18002099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Jm+UJ3ecjQLH7EP6eu9wk+/WyGBmN3EpDwfBVkgPzXXknIiK2+kODOuCS4ZEKRAspd9quC08LOr0uwr/MNlrivKBKi4l5VXVbDYH4eDa8MvrvBgfbPjouCxlEmzuXwtGFALN4c/aL61kmaEwbdUODcVnfHxPs+yMScJYjEYB9E6smPQJNOUn+7kJtqOaRA3p2nAyjIIWzfUC0kn+BBGZCLq4B8jAwZfnmHbRdUPj1XrsyNuIq1dqerZr8NtUkS0SmLRT2w29jPvz4KShKlNYtGcdOjHoWcUaEpqU4lhPKS1dcZ2Mm/kVOluZ7H19R9z19So/0ZgFwiQRW2CejUHq+l6CjycNiyC85qerpBeZw9YlfMb6rtGjTlMHpXkV+BOwjtlDNN6CNa5PaUSv4sa+Z3kQqXaXkeEYwlpD2IIlG1yiFNyTXa9SHD9HhQR4J93ZHU390vFyfS+bvA6O19RtymzAHXoFENr1ou9GS9PGyFHXlYF8pk8Lg2yY1++ztQ3bG3c+s6B/mIdOL4GoQSCAXxRvuR+biLi1iFZ52liNSFVia3vzOolEwPNlIs14+s/whn4aFa1Qu1XVcHjLL01is7Ilifi9jtwfd+2gePMmixSDhkJakwEMgjadt5MPR7u0LkEPrt6swReHNy74mYC/TivW2e0/ni85Ymq5uW4M9sY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TGVoMi9WMWtJNUFXUk84ZlRNL2k0Smpwb0MwdnkyZGFwMjlIeGRqeUJUMXUy?=
 =?utf-8?B?V1Ruci9ENnZVbDVzbkhGdGlRakZEM1NlcTFVR3JsaER4NDRxK3FaaTZFNE1u?=
 =?utf-8?B?V3FzUkxyYzhKb04rSzFPN2svNXkvaTI4aEJPRWRvTmlZbWJpcnpnMHV0RmNU?=
 =?utf-8?B?OHlGdjMzWmZtSVllcFFZN2tUdkQ1ZFNyTTdUUUIxSE8ydlYvak4wdnU5ZEFR?=
 =?utf-8?B?eVhVcUVUSzN6NUlvTFdiejBLQjl0dmdPcXoyMDlvSlp5T201cUg5Qm5ja1Ux?=
 =?utf-8?B?bFliZmYzUUJ6RHU2V3o0SE53T3g0dDgwNjFjWXhrQWNvcjUzYnd5VWZ4R1Ry?=
 =?utf-8?B?RVpLOFB3N3N1WHhkUEdFU1diaVRkbk9Hb2VIQVh1N3c4dDRWSG1xTlFyY1cx?=
 =?utf-8?B?MVcyV05oOG9DUDgzRjJINytyNVdFOE5DY2x3ajlqc0tnZGNrWXRNeXREbTFL?=
 =?utf-8?B?MTdXcHNuSWMzY2YxK3dhZ1JzamFrSGhEcnhScTBmcHJlYkZqbU1yNWRPRnFm?=
 =?utf-8?B?RlFmRmRNTm5uQmd1dUFQRXJ5QUtVbmxnS3p5WXI4RVRGYzFZZ2RFWS9QbEh3?=
 =?utf-8?B?NEcrbnZvcFdIeXVVUzVWV1RqRG5lMEpqenNJSzNCRFJYeG9YeTBiZUthMTIy?=
 =?utf-8?B?ck9FUjNqMEtTeDIwclQ4NUhJWW5TbkNiTWFYUzdvWmprZDI3cHdZL2hsTXQ1?=
 =?utf-8?B?eUhNTldacVdCL2h5WGYrOXJYVlU5TldGeitZQjQxU0lJc0ZHNFZsWi93SklU?=
 =?utf-8?B?SzZnVERwenVlT3ZOYWQ0UlZzajFnZWNlUUUxcmRzYkZWTnVrY0VWWGczeXdC?=
 =?utf-8?B?VG9uUHlteUZ6Y1dHYTJtL0VUUU8xM2xwMWtWc0tzTGw0eGhEdms0Y1dYWXkr?=
 =?utf-8?B?c2tQZlZqN210dVZRN3ZBYTluVTN0MzZjN2xWL2VWMFpPVVEyRjg0UU5BWVdM?=
 =?utf-8?B?QWgvR0VnRUV6M3hYSUNnT2NSMXh2SjgrYTZ5U2pkRWE2dzl4UHRvbjI4VUhi?=
 =?utf-8?B?ZWQvbld5S09BSmVuZUpZWHpERUdRR3A0RXRlbUdGaWN5TUZIU2pRa0pFTVN6?=
 =?utf-8?B?TUZsYjVCblpqMEdQSzZaUzRPYnhFWDROd29aR1VlZWVNZDNBdEJaQnhIUVhG?=
 =?utf-8?B?Y0R4RlZhdGhYU09lYVpwdkx5elZ1UGgvbXl6Nk51Sk16alBiTGpWOVdZeWFP?=
 =?utf-8?B?aGVIUkV6UFBxbHA2eko4UVVQaFdPK1pRYjZpQk5DeFIrbnpxMzV3eW1PMElp?=
 =?utf-8?B?WnpjTXhPNHQ3UXB1dVY2VjUzQmdYNzczc0JxTm92TVRVNFFqUXhNUHpUdXJy?=
 =?utf-8?B?VmFKdk1sc2xNUjFRdDRqdnN6NThTYzRxMlZ5OStPZTdJazVSOWJNNFNNYjRD?=
 =?utf-8?B?cEt5WC9WcVVGbmQvRVNkeldzSkFWbUd3ckpiRU5OOUhaOXZXZUd3RlBqMkJ6?=
 =?utf-8?B?TjVCT3k4UEs4WCt4bjRCbzJiZjhWa1hYNkJISm9UTmZSN1o2aFh4V3BxU1Z3?=
 =?utf-8?B?Zkk4NHJ0S0t5RE1mREd0QTh2NVVjRlNVREhla0k2V3VyQWhiZ2lMcGRiZHNU?=
 =?utf-8?B?NnRiMWUranREb1NFejhUUnhTWnpFQmVpUDhOQnNPaUZQTVcvSE5XOE0zcVNG?=
 =?utf-8?B?RWc2QTNtNzl4dURoVUN3ZVB0SXQ4UmxtUU1BMnVaMjVKZGRINGdhMlhjQ0xO?=
 =?utf-8?B?VVBRRmNrR3FBY0phTi96UzRmN3VydTh4S3ppdjV3b3JVazZ6UGk0dHRMRnY3?=
 =?utf-8?B?K1hyT1JWUFRPVjd6NXpHalQrUDJ3VE9pTURNcDVQeXBMT2dEQjFHWDE1bWlC?=
 =?utf-8?B?MUMrNHRNM0F6N2tLaWlWVFdYMWlTZ3dZQk5qOXE0R0JXMmJmQTJNZE9tUU5S?=
 =?utf-8?B?Zk1PT2R5RXRUaVNxQi9ud283MXJMRGxVOXJYdFlURWd3M2QyT2t3SEFZQWE0?=
 =?utf-8?B?dWVpWWtoQVBXRDVoeXFaUWZJN0lhdm1Ba3I5U1djZ3ZRSUxaNklsdHc5cDZw?=
 =?utf-8?B?L1B3c2RmM3R5T1RySkEzeXhyUDZXZFdickNzUGo0dk5XdGgrRzVIUTFPNXg0?=
 =?utf-8?B?SjVvM3BOeW1ReEVVdjhnakhUVUN5UTh6dzdDYUI1ZWc2MHB5NDVSai9KNEpV?=
 =?utf-8?B?dTlJdjVXdU81YStVaUZ2OFF6ejBkTmRyYTVCbXRjYS9iVmtYa3ZRaGNHZ21n?=
 =?utf-8?B?Rk9GYXplWERFSXNycTBUTFRSSVo5M1hKTU1iazczM1JTWlcxZElra0kwODNs?=
 =?utf-8?B?MzlyUEhwRW5jNmZrUzY3QUpzbDY5L1NaUERoMDdxQkRwUnZIM2FERWQ0UTVM?=
 =?utf-8?B?a2pBV1ZWWVR5b2krM2EzWDI3M2RsRFpPY3ZaaHZqNTRuMVF1QU9DQT09?=
X-Exchange-RoutingPolicyChecked:
	CSRw3cORYrzkhrcyFcAkzmiaNLrKGphnMY/Djgwnu0hwA6EVidhKaI6pJCb1npG+PFPMS4LGGaUu+BhVUj8yyyjCQCkqVJQ58UbkAlFuB6GmWVNbWCgPfZrA0szY3GD986hjDAALxl311747ajyRbPmmvcved7PJy+2xXiCmvJc8AKhSgDa0hsoSHPc7Yl5MrB0QOhh/AINk5zD13PSNTwiO/ouAJZp7P7bZDDpx3LOEpndeupB9+r1EU3DYsEovqAzu9TYzLrpoeLp3Pq/DZJFh9eDs1ihtj2ciErqS32/dT/i+9xf+1GatjVVlCM6ouC/QruiGFk3Ep+kYWhdGFg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ca60a38-75c1-491b-c0f6-08df5affb349
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:03:58.3341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yAG2EjGNIw6RWDiTeV7APi+19B/cZQEdH4saT4mklB0L3MHd7bH4P4MMZIsttcb4rWvtsj7Ifsz8CY1UHLf5ft0HrBDYpYXbAx2yf7gUU0s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5310
X-Proofpoint-ORIG-GUID: PfjANeo9IjSeswNgdzoCUjQtfn_6z7Xf
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b21c760 cx=c_pps
 a=bgRCuGbJS/816vsCyv256w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=1XWaLZrsAAAA:8 a=gAnH3GRIAAAA:8 a=GaqTrCuDQcqQtQRce9gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MSBTYWx0ZWRfX478VzPd2P++q
 3s8j6h/1679natPdeodbRJ1dIhtv5DlyXPsHsC5y4JAKdKs6C1U4VdJp4Eb4uzRyHJqr1C4J5dp
 pCRemnVgdFcZrITfv2h4wRjAPiZxhN6xeyr4+6X9zj3BsH7jzD5Ra5gwwFWY4Zv/RCTmwbJs2EK
 dpaIPWpHsOjP+z6O2WtG2oZUX8TLB2jh/q+wdwss9P8HIY3Gd67I0Bpb2kiuPSfi4qQkUm+SseM
 FciB7x3AWMw4nBTQip6CzC/E71DGs5gGQX2rheuob/5Ly8GBgM78phNrrlzUk89K3dJ8Pa3No+d
 mwz9gYk8IxZ07bDX7cQr9lI0qLbCf56SL4E2ZFJH9X/157vMXDUOgWgcrTQToTuRMY9AfaMWkWn
 +UAZlbJjVQNAEFRmrkbka4Yg5McL2X44NtYlFlRQLR5ip1ZbkPITpU011IQkTOZtI2Dti1M8cOZ
 /FjxXQYY0UePovm60zA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MSBTYWx0ZWRfXxLMDzIO1f350
 UoJggYdT0Fpin5GFoO4bVE+8aSe8/ZYU4Ze0+jLCn+ZYrW2UULQJFz2WeLL5tbdWEm1jkkzFkvC
 S2+rUgIokTQbccXq9bM/lS4z2oCdnvL0l3TLsn39cXo9CQKCUt7T
X-Proofpoint-GUID: PfjANeo9IjSeswNgdzoCUjQtfn_6z7Xf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150091

On Tue, Dec 15, 2026 at 02:40:51PM -0800, Ian Rogers wrote:
> snd_soc_bind_card() passes card->owner to snd_card_new(), which
> triggers WARN_ON(IS_MODULE(CONFIG_SND) && !module) and stores NULL in
> card->module. Subsequent control and PCM open paths call
> try_module_get(card->module), failing to pin the modular machine driver
> while audio devices are open.
> 
> Set .owner = THIS_MODULE in snd_soc_card_rk to match the other Rockchip
> ASoC machine drivers.
> 
> Fixes: eaae2ea73593 ("ASoC: rockchip: Add machine driver for RK3288 boards that use analog/HDMI")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

I had a brief look and it seems that this was in fact the only card that
didn't set its owner. Impressive!
