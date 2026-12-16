Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422565;
	b=S2xyCfP/VHJ+tqyhHSGOaKOkRjoPmlhJdvkMD612/CH9vulCqYT6USktxjlYl2+9uTyI
	 HKZkulpnYEHkNuJqz92d7RPE7gmewrW+62MpCEeXH2gh9NVsARUw9VxXWKBAhKzdHW+f7
	 HohppBkgQYQKgQMSxEJQQw7+P5QjX/WA+Lgig6yuOKd6H12FNt3/FAIGvJ2I+Kg2coozc
	 FvY8A5MZga8ASXXCytvw3iBWPTdg0X4E6W8qhe6zbjifSVE6ZK2y7/3BC51IOcGl5iaMb
	 yhHqvtBgwNL6N3wZv0uud8V42EbDK2dKIddoTZjU52zFJd1xxG9d5rmlH0UK3+YLkVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422565;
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
	bh=0jEMLcMVkMgX5oJNvlUABK8/pAkme6lkdHRH1wah7Ac=;
	b=2//DpVgiLWhgLqzkx7earIB/n6ySHQHvBa/xCFIVW81IMZHLf2L110SDvKFcLA9wUm0U
	 ZUNM7KRw5vnMZE1v1Aje/zLDTCrzlqnZFTxNNqhxtIUY46ArCCnM6qBTVs53iHkWYEaIG
	 381y5dPKumSusmkqrz47vnkIbNGKIymUFhNkKLc0g21qw7SFelEvPm4B1w/3S4Oaqqtsz
	 fN9mLq9CVz4+UZe7KkKx4cb6QZJy6TGGusQgXa+vL9UzqL8VIs+PeM+otHWqueBBGiP1M
	 xqPzHORaJLgbpHaUE6eEkxhIIDTgnbGhr2736iZNXyFotF5zOdeHEF43LoHpEPRd0iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tl9dk9NF;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=o6wm7JAo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8717E606A32E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8717E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tl9dk9NF;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=o6wm7JAo
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdPYD2215499;
	Wed, 16 Dec 2026 07:02:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=0jEMLcMVkMgX5oJNvlUABK8/pAkme6lkdHRH1wah7Ac=; b=tl9dk9N
	FA/kTv8I6A5Erh/x0lwktd2Fqk5tstt4hU5gD8YwesV7zGp7LFTLulW+vDb4Zjgw
	+WPuswc965hc5SnX0K71hVSfgXJjBVjGfhNWmE1yfyXEq0akA+5/rquwOk4S1WAb
	uponVkGQW33TCd4xn00IQvNE5S8Z/eWplOC5w93c6Q5Pk3enN4zBL1y+Er+x++gs
	iUOA32dPGdvFgDSP/fzrA8CjgfYcFDFrbmxjTSDxDBvIDQ/8ueqrFDeVfaWyeWDn
	xNjGxYQ54SbsI7/Sl1qfVEAWzyf3/3zCvrw/JMGgrVVNua5zzXp/juB6RiGGdsX7
	IHTKhmgIxRnmu2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=0jEML
	cMVkMgX5oJNvlUABK8/pAkme6lkdHRH1wah7Ac=; b=o6wm7JAo4pU55WQ7FXzmA
	sJc+q+2NohOca2iPTW6rvhfc2F3uu2iEkr/dUjbEtwROB8UvUJ2wEB8UWrLSjjUp
	7uXRpJRTV3V3zJSYDaDYWNXfcIowPYzDqnB3ff1hO3+UVHbeDtXoCcl9Pak/PFF7
	D85di9uGo4pVLCjDgMgdovjyPKSxfSfTgSYiN6hrCu50z4eotIgcPBP6MPm5+JqW
	SLsrW3+zZwDnsNGaESfOfrFirECLmsb5+2ew0Cj1rqPq/cQIFtJsORTvz/AwP4Qn
	HiFeJ+fBb5Z3Zbd26kMo5dUaJvia9RjK/915x+JaI1lRcSRPD2e7KRdQEicIKrvf
	g==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010050.outbound.protection.outlook.com [52.101.46.50])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvu31c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:39 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tXFe2j17BkYCsva6fMJo2yd5hvDQ3QklxQp32SbZVtWXnljedib63go89AoZjkZXVWEiUQ30gqBouxnaOlv8TWNFtuBdnS2ey/zBrOrSKF4Y4CX2IkQiMtyLPL79XVCYzVjfeku4oUKfclzhr9O+KdCRrlfwIWtG1zyN7Nnm+lmILsYdpwmgVQiX80qpRC8ntTn92OnOpP4tTap7+yFqLQ8jiV6Ur4p00b4cVG59NDkcsBJibIfAZADsdhgwcJeSerba3J6wxYzAkI2WaSG6jIvr2hXiQ0Sq1hQrPLkta0IeTlnd/YyR4gp/Ukp+tjB3qVJPdikCj1RFUNr+auUmdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0jEMLcMVkMgX5oJNvlUABK8/pAkme6lkdHRH1wah7Ac=;
 b=ytXxUr8l5rgjUXUcyeWRHmgfjto3hwovihc9ZEiGXeUT0eDIa/nDG62oezK2uy5uKPFnV7yzIxybgA5coRt/5c7ZQ0yDZJqxfcQ8X+P30t7tVSxdyVtMCFKTC1b+lW7bXhFceV1zTLIwsJN1V2OxxZpXNFx4PsWPMTO0hir6bYoS+vZUQ9nOiereD+zPPK6Ds2nsK3Rb4FDxFd+jJAAmVUrLatBM7HJ5/8M4JdR/I4Uw1Q6wgLBV/Je6dyTap9rJuvLV6EPfW/sKL/a7t10HbjCGTdsvfkD05DcWs06i1NS3ld/aM8hJvJR8eP1lzRGAtlSqPB4InNrd/62Cu1QXRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:02:35 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:35 +0000
Date: Wed, 16 Dec 2026 13:02:33 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 24/26] ASoC: soc-card: tidyup for_each_card_components()
Message-ID: <ayJ909301YhylxV9@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87wlp9yhuc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87wlp9yhuc.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: AS4P195CA0023.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d6::14) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bbed2934-0c6f-481b-4c9c-08df5b6c7912
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sIKGLRisjLn4pETuSIu1oTBgrgs6fK1u2pAB6ZvYy8efiHPOGj+YXqRvwzkD6HUH1uVy3gk9fiRk2jmciGWcpNqaf4l9REUzlvZRCebFzwaMRDT9HrZZC3TY8KnE4n73f6tpKgNp9X69tfAr++e9S9D7l9j5p+h6vrZ5nzGb60CE7kLXFRo39l8fFMRIq5hgSStHirRbs/qF9Vv5FBnAJwvXgOjHXuA72+YTk1Sgp6sKHVAQUjRr2JMDrWPzBT/QWg34LxJ2r7gGuz56HrBn0P8hlDrunWr3Skkw7esXw8d7zUlQQ3Cy/9tugO5XIB9twQilVEwxxUUJFUVcn67OgmFsUp0sU4vfiPKtpJPOGu4z0CQhheWaJNCqvQy6H+rTYLlv9QOCKbY8Fz79h/R+8ohKAlNfG3Lm8lbeRQSsyMR6a9E3Z1QRzUUP+PBFUVABPJehLt1uHtm+IH6n9HZsi1jVAJuPcvNGx+tj5oFsq+DkAnZa16xW4VEr7ZN6RO1M47wM/jFA3oVMsO1COThKN6ENMHFCXuPcmAjQoIAxXqYjJPc9CGtR9jtqdR4wuwsAck6/8Dzqhr62OAmPcNUlcvylDhtIYf6EvjdgH89HboADUa5ow4e1jwJ9/yyatrKd+I4DFOpaD3jMvyHl2QXEQ7HSvoryQBQadd96Iq/9/Zc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VEtsUy80RStKTVd0REcwMndFclFrQ3RDMWlQMzN2Nmk1ZG9nVStRZWlKazRM?=
 =?utf-8?B?dU0wZEFEN2ZBQ1lEKy9DbGMvS0dJTmZsUm1aa29qTnh1Q21PekdvZmMvU0dC?=
 =?utf-8?B?TWRNNjJ5Tkt0S243UGtIbC9OaElMSUZjanl2SlQ5UlFJSU10S0Era1cwWFVi?=
 =?utf-8?B?K3hwTkswOVVHSXFaQWt4cXZQVXRCczR2WHdQTzFBSHk5VU01WmloMWh4VzQw?=
 =?utf-8?B?TE5laXdUZkVnRGlhTWtReGlZWjRjN3U5WXh3OCt4NTdYRFNoYXY5TWQ0eGtj?=
 =?utf-8?B?bUd6TmluUDNKdzcrQ3JhcFJxUGs3MUtOUUtuNVJtckt2RkJmb0RJU1Nia0Fp?=
 =?utf-8?B?NWtBQ0RQL29rODNsdU84allsT2FxZ2NJV1ZaSlJqYWpHNS9UOTk5WjZDelhL?=
 =?utf-8?B?N0hZV0hkVVh5Y0czSmx0cFpQL0ljNW5GVFB4eU9rMERna0x0Q1VLSzl1NDA5?=
 =?utf-8?B?Sko4ODRzckNLTUNSQkpydEF2RXJWNHJPL2tBTUNiaGdhUmdWbldCUmVLYlkr?=
 =?utf-8?B?UGN1Ti82ZXNqcFV4Q0x4ZWVwdnZvdTFWcEdlTldQbTQwNDJiVkZ0RE9mT1Ix?=
 =?utf-8?B?QzhHd0Y2UGpyS0dQM2kzYUp3MlFzUjR2SVAvS2hwdXR6Y0pwb2hzZ2s5U3Y0?=
 =?utf-8?B?Mno1dE0zZzFUWHBQbzRSMlJtbXNPL0I3cXRvazVjV3lheGtqb2RtU253WkUr?=
 =?utf-8?B?d1JXTEszYk1uR2ZJV2hHMFNKTlVoK0ZIbWl3T0FRS2pybk1zQnVpeEwyQjc1?=
 =?utf-8?B?dUttKzdnbFhSVGx6WXB5bVZBU2h4YkR5TjltZVpFakI5Z2hrSm9qak56QmpK?=
 =?utf-8?B?SEk1czZ6MEh4cVUzYnhiaXhjSnFHNU1mZUxzSHlXVGNlK1NtWFZ3NHRwUEFm?=
 =?utf-8?B?M29jd1pqWGROTnhacXFkRmJrekFET0pDc2l1Mi91MnlJVGp1ZTVEYURRTzF3?=
 =?utf-8?B?RzNKRVNyR1BXYXdMS0UyeTFXc1k1bVh0aWx4d0w0WVJaWWkzY1puUXMyYW5q?=
 =?utf-8?B?VmllTDBFWWpOUkpVRUgvOGxKS1dWNW5ZRmZWelpMMWtYZWhzMFBpOE50VXFN?=
 =?utf-8?B?U3dWcktUbG43aFo5Q1hmK2UvS3BUQjVGS2hPM0xVSUdmWThnWDArZjZmaVor?=
 =?utf-8?B?dTM4SzBvS0dESkhsZzhPajNUcmF2TmRvMklIWHV6eXM3VWFZQXpEaHA2bFh4?=
 =?utf-8?B?QkVSUHB2cXI1RFE5SkdkN1VDZEp1N3BOeG5jT25iQ1Z2aEpPUlA0eDNUanA0?=
 =?utf-8?B?T2c1dWp0L0N2SnlHbmpoTE02a0ZGVExWeUNtSnZQNnlCVXl3c1c5R25TV29t?=
 =?utf-8?B?dG0zWm9jcFpRWWx5K1hKUjFXOFJlSzJKWmp1ZzZhTEJIdnovd01Jb3g2VVlK?=
 =?utf-8?B?UmJMTDlkV2NMV1U2b2xrdm15V2FhS0RGZm9iNGQ2cU5jWVNKOTBzaFVoWG9X?=
 =?utf-8?B?cWltNkl2UVN6NW13b00xdzBJTWJpUlVKOHVvTG55SlFPTm1aeDdKaVFPU3Jt?=
 =?utf-8?B?L1c4YzlBSFhsN2JyM2s2SDZka3BaZXkwWm9taTJEdzdISityWi9uaVFOUlBx?=
 =?utf-8?B?Ym9md3oySUdid1laMnV6RFFMbll4Sy9TT2VVc0ZsZ3JsY0trRzZoamRYY0VI?=
 =?utf-8?B?bkE2dXordUZZazE1T21TVDhkOVN5Ynp4cFRXMkRHL0lNVHk2VzlUbHQxWTVl?=
 =?utf-8?B?dW85c2xGenJNdTZIN0ZZc0M5bkxSK3dtd0I5M3BiRDRzYWJabmhlUWJBMFVM?=
 =?utf-8?B?SDVBemp1aS9uenA1dnl4OGIwc1BTZ0kvdll1VlpaR1dXSGNDUkhPQUovZlpW?=
 =?utf-8?B?YTFxdDNobTU5TG1lbzI4M01NeW1KVmUrMVJoNHVHZTZTeEprUEpjRXVvVS82?=
 =?utf-8?B?bENzYmY1dWV1cU5OYXIzVGZuc2xZclQ2NmhFNWE5a25mRGpZWFR2UUluZUp2?=
 =?utf-8?B?NExIbHFuejAwQ1NQeTBXZEpVdVROTlpBcnlSU1VvZFRVM0FKeEtiYjgwZFVR?=
 =?utf-8?B?N2U3eXg3NzdrMVNFdUhLNVMxdCtNZEFlREljeEV4T1JSZm45dUN2ZEV4dnEw?=
 =?utf-8?B?Qjd3RFNMT09Wa2phVTAzdlROU2ViajdGcXZSS1hvYmRMWGRGQURGYUFQZWlj?=
 =?utf-8?B?TWY0S0hqY3lRRmJjayt0L1QxejFLa3JhWFZJT3d2RUgxRi8vTHMrb0QxbUth?=
 =?utf-8?B?a2xFMTJueFcvUTFQZmFNNWg4TDB1NmdmWVJYTS9IL2psMGVuN3B6ZVZqTTR2?=
 =?utf-8?B?UmszOU8wL2ttNWRqOGFtSWpaMFdRV2ZRWHNONjlEWXI4RFVTdTdWY253REpN?=
 =?utf-8?B?OW1mM21ETjZJcWd4WFBpaG04cHNVN2lMSFRmZEZoU1dNTzlMd3J5Zz09?=
X-Exchange-RoutingPolicyChecked:
	fdFyxTauAB7WaAb5UaUTVXKMBVrzjjz8vziBJ9o+VNDtxtctX+giV4Fbdr0P+oJlw/1b4CUeFCP5Brak345VszjQ5pkVr34WAq29wWYSvSqq0Nvw2Xla8X0vwqGmB0NeB4xP0zO56avFVD3IDPESmrSXfCidYnDgurYV7tRMMY7LbVKWk/sG42KtgH2iG9hHilwmDvN7TWHph3LlPWO4GOUXi3A11qivMVupfT3suTnzCHWV9EzmJQKG6Q38KLr6uNfQV7t4KDkyRi5VJnfXATFemiakbDScDGWr9pB4MnQwTJzPjYb3XGC8yNDOozMaadqBxzNJz1JmaSojy+hsnQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbed2934-0c6f-481b-4c9c-08df5b6c7912
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:35.6387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: itZWPgV/MY+J3HLH1gaa/DxcCXcvkW44hFXQx9ca0B1HgVoCJU8I5u7T579BCCmTBG/hWr/aBEsMXW6cATmMMRqmw23hURjEOS9T6na0qqI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX/jl1HnAJiCL2
 9zGJLZSTYsm+kI+Ad5t/n/RCq+f4s6mfY3940NHBlPrhZ/BZ7TD8b7BMEEG8xa4IgboHWduuXVF
 IGG9mQSJ2Dxur2nlho/v6+uXL36CBKDEAC0Zifd/9GEGQvtDR/4g
X-Proofpoint-GUID: SyCJ5JjbUdgJbPKP1ENUDx7zuIUc70De
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0Ai5rCL4NM+X
 oRKCAHP4m7GIwI8EvfL0TI/7TDXJJPB0SBvPupGmKoVA0LDg0Ft8WKmyKrfarzpvILSrnr7T69k
 kbbh0+17Nc9Bq33rTyoKOnKo6bEAUY+GHHBZAfOMPP0CI3W/S2uSico5rN6m8QSidhWnvF2b//I
 uy3g3DExTNPP0gahLG8L8JdFlj4pENoLJEms/DvOhYTM7HYDZLvPAS7KJDLP90Fg+j68w6+C1ZQ
 D6Xbgj93QdM8PDbz5hiGzm/uprwVZgARRa2ScZxbnQGuUl6aqVdffa3cVYVYMcVYNfTuIYLMWcc
 vvr2hhqLVN/9axx7cQ9mtnqqZgjsGUqNH9dYIpQoNpWrZlILdalqoQSGSyI//EfXGvNVqOMEp9D
 r3T2Bp0YRbrRzTItrFmB8x4igFKR8NTS3ACqhqylnHAIXc7G2WqzVw60mSWBxzLfMoqs5HfAafE
 WQpT2A8H2IVP2zfq2FA==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b227ddf cx=c_pps
 a=MMVmnpyRbxvAcRc6a9dgEg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=VP9yee2nhwYCoce3tMYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: SyCJ5JjbUdgJbPKP1ENUDx7zuIUc70De
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:23:07AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Don't use card->xxx_list_head
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  include/sound/soc-card.h | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
