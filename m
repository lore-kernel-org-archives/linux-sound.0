Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422050;
	b=j/IqzmdqbqjKUTo8x5n5IzAkGaR6Ng0k6KlXIYEPvj5tD+PWvHk+4TK1GAI7bNSa/1Sf
	 C5IXGtb3POatI0uRLVWiPF8hUabg6OqqlFnRWGRbgITH2HlmggLNqz7OaFm3DDMIaGSm0
	 Sn1wF1FDH9imu3FYTqxcFYDdTGzK2BRMxTBVAhNiRykyqk7noupFpvR6S9YZQqE54GbNt
	 oSrG8zfJNXxj8TCnCPrn1T+H9qrFOpTByxUanf5S2ckwwLNFF7qPJv0fxEVciV2TYviD0
	 YPN0RnTQGWtRfRzzC6NkUxGibKet7qTUiS35m2eH/BHjBoU8rKEZziNhTEBTJChdBew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422050;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J/EzWkQsLA1vQw2D6prTvWra5nxCkcJYvVD1+wa5ZgI=;
	b=rTfbQBAJz75J/lMUnQB6hiA5n2cEJ+1cL4KAD3I+d+slOFxrbBaSVa/txEByYIwycapk
	 OQtr3BStZAsRse+RcuVpMiPi+QmhR7RN08LpHgoDUBZA009QaAlsgaaV81H4m9efFLTSo
	 h9kO77bf4QrSLAZir9G6VgOGqOxr7ls86jGkuU9+RezQbFrAGRj5PL9r8Da3kwjRDPF6j
	 +Hz8+1h3TT9F09ty4lReJmH74eJMe2etYZEWtVXBwt8qXEFhpcv9/3liNUWvLGKr54oPb
	 gJh7UW6Z6T7x8URW7ZVojVyQ8VsZGBBFFVsWTzHUPxV1+Ww2jB7I0zK8z8zs+Qt1fsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Y8f8qFhO;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=wFF58lpR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4896F606A327
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4896F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Y8f8qFhO;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=wFF58lpR
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd2GK2214821;
	Wed, 16 Dec 2026 06:53:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=J/EzWkQsLA1vQw2D6prTvWra5nxCk
	cJYvVD1+wa5ZgI=; b=Y8f8qFhOTvHd/54U7wY5dTXoQwFZwTc5Z1A6Q7iyk/WVV
	hP8dYA+gNNQ71kKihSHgyojjEz78gOW1auJocvjDKl3lgKXL6wUO3AP9wgOCTZBV
	I6/dawLTOBxC0Y44DTmfea2s7tIp3vJ3pw6tn9iSPpxtTO017J5XejGYsbdbzFRc
	d9KdAfwNcUes7FECppfHGzcqxTQXYZhEweVm3qUrRfo7EUyCBJt44jHAjRh/AB7q
	INpR7vj7mbKelxqgahYpGon+UMWEVlSufcAS9F2JtnKxBO2beFqG3oAvqT9Q0Fi8
	yfSnj8Lthxx2WtCcBIfda72yVFNEvILcWeVQetc4Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=J/EzWkQsLA1vQw2D6prTvWra5nxCk
	cJYvVD1+wa5ZgI=; b=wFF58lpRapkdzvQIRotrw88HonlWMswDBDXqjatpPmRE8
	8Rvo8gZw0/EQtoC7zC0bCPxz6Yos5uFwoOJWspqhms/2gelWB/bbLatjsfmt6vhQ
	UgxLcpgMy6GdFNr+Ij8bNrv3pCVGdMd1uVSRIdpeFeaV5te0u5whvTnwM4pllbl9
	CGMRhIqmnF2m7M/CoegowSf+CWgdGSxoSgHoPETep2tSGY0YqP405zF50BrrU236
	QkC1+b4/0EgZzikGHB4msvjYMlSV0AbFetqduyMlj98GKD8cfMfrGzo0dQ1xg5jA
	u+80JC+f5OfKFduPRoP5HLlSSecuhM9Sp81k6l1Ig==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013029.outbound.protection.outlook.com [40.93.201.29])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvu2ba-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:53:58 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TBh6vHuZBm6XhSSyBr0UPansE+rvLoD/6H4jLeO7+DTxNkwDf4Q8jivudTEvk2RxjzXH+VHEfB/UIq12y+2CsulyaEhLH+wqbun3hMY34MIQnQBbrKo51/AmBnaFzii0GEDT57ZqksCTNXoQmB2EHnA4iGrQY5EMZ8sAhKZOlg6pnPxzmqxzkQPvt0mUSj/QXwe7KRd1oS1vMxmzt8+KgZ7UJXRvjYAGx9M1XIn0G/B0Z0l2dZgQmPpAgP3q9tTsmUXgvq9zHeTgN8dfbNQcHphpoehxv/GwNDIrrj/BHuH6kU08x0DMebXICcZLHYMT6GdnkEPppew4JOc1cpoRzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J/EzWkQsLA1vQw2D6prTvWra5nxCkcJYvVD1+wa5ZgI=;
 b=kvjVw0bc7YMJG5JY6vWelVNOOScwMmQccMQToiQq+OmgfvQ8Mb6SwrgHYe8JMpSPs4ozVhF/udXx1KNHaloH9HBKnJ16jETqpCw6e0IJAyNWnfNrbk2bP53ZA6eae1ycw74Kbsi8g01KGFce6Og9tZIpS8mzh3XHblJPw9mjQ2UKMKQK86gZcnwQXHi6dyQrbsEHbnWtaOcbacMbIxCnaYxS4/wJVHlljZYb7Nm3sHxZBgKihHpKKM6Sm9NUlCR+aqDXkMzCnUR4XMrnwLksOcTbKvIsSQueD0ByfeiL+P3i0Nrgyo/3TRTXAHRAqKafujwNfU1iU1Kk0JKbygDMyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by LV3PR03MB7636.namprd03.prod.outlook.com (2603:10b6:408:28d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 11:53:57 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:53:56 +0000
Date: Wed, 16 Dec 2026 12:53:53 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        linux-sound@vger.kernel.org
Subject: Re: [PATCH 11/26] ASoC: soc-card: add struct snd_soc_card_driver
Message-ID: <ayJ5DxLQRka3Joxq@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87fqvxzwhz.wl-kuninori.morimoto.gx@renesas.com>
 <sashiko-outbox-272074@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-272074@kernel.org>
X-ClientProxiedBy: AS4PR10CA0007.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::9) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|LV3PR03MB7636:EE_
X-MS-Office365-Filtering-Correlation-Id: 47b8800e-66c5-4956-3a66-08df5b6b43b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	4aMuc/W5++HKBHkPN9trNQjfmHgD+ENEIMpexzZ+wUgdyIzf3bJ8MfCUq+wmoluiyxU6CNhjv+FJOuW6EXk1ew3bDacHq2n6WtjG9HWBTi9szZlUeiJ4EUEGVhVdGrU0JMSNzvcTAng4q7/iWias7hd88fWFzqshKtQIIfn+4FI7A4HvzZzAwuRH6Cneksbvg4JTIzHoyo+Ox+z5UtzqBMfET2Z6gDwjxBrg0vfOi2DLT38unjXGYDgLvWwAYIMaFOkCDJKVRU0zadCZcZ12LL9gij2pv6UKg6emltoLJCzyVP7JBCCmFCO+BNxTuNMzIlTnKNCRjrRe1x9/4hoExrz0FS62as2P19wA392WSaiWZ3w9/utDEp7YvkWPNF0zeFqLDpZ7x9EDB3dmcHpNK5g71Ahd+hCCMAkXbqv4sCxtwKhYcygRWx2m2zGIQ1uuYGB9txCDXAcTGtCWUx6hbZsm6UhhK8K2aK2ZEEQLiVdi8OoZrj++gb1vWU26CLW+Qgz0GxZ9vhkYBz5HA16c7fMpAn8pouEtRJrzPMkOnnBiD/l1qGhyrSN+zDtvakV/luWab5b+AqfMgjKHb2yonDBleb6WIRsmgd342G7fmj/av1gHEAJpJWaAJamRQ+4ukN9y//JVzwnES/dDjjhIWtm8CRImSzZqLI09kt1sVOg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b2lLNmZTbXk4aWtTZ0lBQzJpcWJERUpyOHJJRmVZT1BsQVMwV0hYQldFbmg4?=
 =?utf-8?B?KzJnMy80ZTRoUjlhTDFTYUFxRE5pU1piYnhWRDdveHlPWTFzUVpMMG5TcG5Z?=
 =?utf-8?B?M3FmR29iRVFQdFNocExmU2E0WUtQNnA5dXdKN2JkWEFXMXEyQ08wQzJ1elRH?=
 =?utf-8?B?dWUyNk82MzB2STZ0M3UvMmRBaC9GbDZaRlNWQ3Q3QzJCb0FZNlcxWkZQaGpJ?=
 =?utf-8?B?bVRZL3d2clQ2SFNiR2lvUU5VWGtCTVd4T29xZEkrRDJZbUhTNEVGYWlXMWU2?=
 =?utf-8?B?dXFSYjZCMzJubVJsZHRmd1dPYThvdW56R2IxeC9rSGpPT256bUN5QWJmWXFK?=
 =?utf-8?B?YUZLRGlEL1ZCdVNWNEZiQkxDN1duVDRlbDRDbER0Mnh6dk9TM0NsZkUvMkhM?=
 =?utf-8?B?S2tBaGtjcnlwenV3STVvYkJ3UEQ1ZDNtcDAvRXpUczAzYllzb2pDNXRVWndh?=
 =?utf-8?B?bjhSdWlYMWpJVWY0NnJxMk9sek02cWRpUnIrWkl1T1l2aVpxVW1kMDBxM3lv?=
 =?utf-8?B?ZjJSRHB6aWUzRldhWUFSR3RRR25rS3Y5c1drS1lLUGR1VlhKVzhUaXFwTXlR?=
 =?utf-8?B?RVFQYSt2enUveWloOU9VamdNUVF6NXpyK293VzdqZmF2WXVjTlNRbldDd3NS?=
 =?utf-8?B?WG9KaG1zUGRxMTlsdGRMYTZPSlYxcFBrSjBJZGJCOTdtd0tzSjQzRVJmanIy?=
 =?utf-8?B?d1BrZ1dBRy9BTmE5MWRwd2drZFFGNmRtMlJuY0tlTWQ1Z25hKzRUZUwxbGRV?=
 =?utf-8?B?cDJXZlFpRzFXRUdnUXVscktzZEMrbFd3ZmNTZWNtNlJ1MDlka1dBckIrMjls?=
 =?utf-8?B?ZVNXQ2lpWFY0a1J0L2Z5MkVHMlNBVVJ6a1RLNE9uMjhmRklHajVTa042emRE?=
 =?utf-8?B?TmZqVWZRU2t4NGFXdUtacjIvQk02YkVpbGpZNm5FOHQ5TWpKeENYQWJRSGIy?=
 =?utf-8?B?SXlPcmh2YzJ0dC9oSFcwREtCRGxkVm9BT0VKMXc5cHo5RjZLN2xnZGhwZmpT?=
 =?utf-8?B?dFNmZExhUGIvOFJ2WW5EZkp4QnFubWtWZFZIaW03RS9OL2NTT0ZjQVNhRUVP?=
 =?utf-8?B?MjYrbmZhWkh6RmxBb3FxM080OXFKNlV6aUFicXZsKzZUYW9IQTNWYmdYV0tU?=
 =?utf-8?B?NnY1Q0p0azJBYlBUVmFZWWhnVTVQanVDR1I3N2VteU81dmxZZ200MWIzOWJZ?=
 =?utf-8?B?b3N1cDVjRUc3L01XQ0RlaW9iOWVTSXV5Q2ZocDlieTJxaWw4akl1RVpUeEZ1?=
 =?utf-8?B?VzlrL2FFbHZMOHFFbVhQVU9abVYyM1F4TXd5elNVakhWOVdmeVc0dHhBeVV3?=
 =?utf-8?B?SGp1d1BCMkJHc1RQVVBRdmhhK081NTljRlJsd20zNm1LUUtMbGg1M3VhRE9P?=
 =?utf-8?B?Y0VoNy8vTHZOV2xCd05tTVhwY29KZTJZcFdZV3gxeTN0UHh2eUdFM00yTU9a?=
 =?utf-8?B?ZHlaMzJ2alljY1R5K0x1N2g5enVtRXc3Zk9JNUtyb0t5WGx3UDFQUnVKWVVH?=
 =?utf-8?B?bS9yejhHZkVhQ285NnhrYVU0dFh2L1B1VFFuYk1hS2doWmUyRHVDNUxWMjI1?=
 =?utf-8?B?bWl5Ym5OZ21UNUI1TzlkTzZ6WGEzVHUwTk9LbWRvK2YxQXlZd01ncVlFWG1K?=
 =?utf-8?B?S2ZCdjE3OWl5UFN2QjFNWUoxaHE3ckJ0L2o0WkNJOUxZTGZreG82bWdpSWlw?=
 =?utf-8?B?b0JhWlR1YjdBNUpMSjYrRGQwLzFTR0JFSjE5elBOd1pNVnRWMysxYmNkaHhr?=
 =?utf-8?B?TDFHWUNxWE45aUovWEV3MGt2UHRNaWtPLzQ4RDMrcG9HOXFPWlJXS1YyeXJp?=
 =?utf-8?B?SEhwTlZXTThBMUlvRkR4c3UxeEFZbjRLTE51TVM3ZnE2Qk5aUkk4dXhtVUor?=
 =?utf-8?B?bHhUSE5GM3JFZFE5TUhkNDFwa1diSnU4eXIvZGhHRDZ2UGF4UkY5TTNlQ1BJ?=
 =?utf-8?B?WlUrT0RZSUlVOHhqaWpWWWt0UGpDQ1hTOTZSUzA1UklmaXcya0ZzbUx4RHlD?=
 =?utf-8?B?QVV2d2VCMUN5RE9lMFgwcXhPME9DSEJ1TGRaVjN2dnRqRDVEQUtNRWd0aHVR?=
 =?utf-8?B?eFpmQ2tLRlUzSHB6KzdBSVYzdTQvK2Q0NEVxN3oya3FhenZIZXV2QVQ3UWR1?=
 =?utf-8?B?MFJtbDk4WG42Z0VWWUFtdE11SHZvYmNPSGVxRzN6MUxqcW1NWUVqVXE4V2pD?=
 =?utf-8?B?MmdobGQrdk15ZGRkQ2JhRUZTZFdjeEVxVFVlajFFQzl5T1Jlb3VGbmxYMlUw?=
 =?utf-8?B?MW5yeVBKOUtTa202M1haRDdOWW9uazlLVjJjSGZSdjI4RDhQVFgrY0ZEYTZq?=
 =?utf-8?B?WlNhTG1Xck1XOWRYdXl2ZWpXWXg4Y3JTajlCaTVoZG43TktYVi9yZz09?=
X-Exchange-RoutingPolicyChecked:
	SlCCLpYz4wnl+es37e4hPc40XkH7hGcs2KimAHlCG3eCOIXhg6JdQt+rSaXX7dC/M+oc+zp1655u0A09GftCPXsWE8F5sBLk16mbfirSFf5ve/ppS09F9Hhhx82rPI3rZe9KkoroOnoFaNbEARzlc8pMtl1qLXl/3g04K3R/2hGxcbPiC2lZzautWI3SYLrDJQzvGzpp7zOJ3MBMMS2WHgc9HE2lqfh+gvLhGGu4ObBdDUL3Tj83mMSN8pJ5TzB+eFaX31EaDbLp0APX38mxVPM2lfWIQZgRYcUPn0Y+FP9pG2Ribf2OrmdXdozlF6DJusmgoh1+C0XKdG0BBkh8hQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47b8800e-66c5-4956-3a66-08df5b6b43b0
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:53:56.8055
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4DcRnzWCoSzgy6LaEv6kKK/jDoH8UiYLOUNhx9MQ8xJ2bDStqaiF/NCtD+hCyCwaiMae+c8TQ6oGGOjmLlZq+07b+EvtSe4byf0RL4fP+7o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR03MB7636
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXyBhenO3kpSrk
 pS0fuqRS/aZXxj+2R+PBRoJUYSZR//0X2gjPlygc8invs2r1r3IqV1T/PIJ2J7bzLHZZWlICkgy
 63oJgaxBDKiHBian1sWFFYGdqXE/xVSsNjyBnDrTerVvetOfJYFK
X-Proofpoint-GUID: APXlZe04fprBZYtwWwUW-nD6Yln107fZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9qCtUNytoyOY
 6s+y9QWb8HaaU0eQAbkf93ppiGXqX+GZ1ZiDmSHhY65Ul6s6Q8kEyoG3O+YnNaX5hwWPJjIQFWU
 F/uhCHxvG11iOua4d7yy8ngqxUl/+QN5/wjQtd1fJQMd/MdMj1sAs0F9DT0QRUGq0/+FIQcN3m3
 /y5OPY+tbiSzBFD7VjjCKLh29UlJAGS9Yks6lpL3Pix3qO9ek9Xnt2M4BpW/6rfOv9QoH83eap4
 1go0mgbdhxAEJPFgvad2MNtJOOmZcdFx9OLMokfiip7LXsyYjN+ffxIqAvGo2svlbL0kFNP32sh
 elH191d3k6t5UujiLGPKwRWVeqe/Yqn2CuyW4AB9KJa46jiN2wCbijivZmkIC8cZ8dLjyf43sF0
 xZEBgYKjcsmvZXPbx7k2YROKpq/fydnzImGcMb6sW6syVq3Pu2XYGjrmoSARmRvRx7po8AdRYt7
 UZNPsKJbvJBjWUOtWjQ==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b227bd6 cx=c_pps
 a=jY48VJWlCesAGUsWasdw0A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=VwQbUJbxAAAA:8 a=s8xQ4R3QXCTqVC8StKYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: APXlZe04fprBZYtwWwUW-nD6Yln107fZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:32:45AM +0000, sashiko-bot@kernel.org wrote:
> > +	/* CPU <--> Codec DAI links  */
> > +	struct snd_soc_dai_link *dai_link;	/* predefined links only */
> > +	int num_links;				/* predefined links only */
> > +
> > +	/* optional codec specific configuration */
> > +	struct snd_soc_codec_conf *codec_conf;
> > +	int num_configs;
> > +

[...]

> > +	const struct snd_soc_dapm_route *of_dapm_routes;
> > +	int num_of_dapm_routes;
> > +	const char **of_ignore_suspend_widgets;
> > +	int num_of_ignore_suspend_widgets;
> 
> [Severity: Low]
> Should per-instance Device Tree and mutable fields such as
> of_dapm_widgets, of_dapm_routes, and of_ignore_suspend_widgets live in
> struct snd_soc_card_driver?
> 
> No machine driver accesses the six of_* fields directly.  They are
> core-internal state allocated with devm_* against card->dev in soc-card.c
> (e.g. snd_soc_card_of_parse_simple_widgets()), so moving them into the
> public driver struct works against encapsulating struct snd_soc_card.
> 
> The core also overwrites controls and aux_dev with per-device devm
> allocations (e.g. snd_soc_card_of_parse_aux_devs()) and mutates dai_link
> entries in place during bind.  Unlike struct snd_soc_component_driver,
> this prevents struct snd_soc_card_driver from being const or shared.

sashiko has a good point here. Unfortunately there are tons of machine
drivers which are mutating a static struct snd_soc_card{}. Since they
will have to get converted to use the new snd_soc_card_alloc() function
anyway, it would also be a good opportunity to constify the driver
struct.

So it seems better to me that the parser functions keep operating on the
mutable snd_soc_card. Does that fit your plan?

> 
> Because this lifetime contract is undocumented, a future driver sharing a
> static struct snd_soc_card_driver across multiple cards would overwrite
> the first card's devm pointers on a second probe and hit a use-after-free
> when one card unbinds.
> 
> Consider keeping the core-internal of_* fields private to struct
> snd_soc_card, and separating or documenting the per-instance lifetime
> requirements for struct snd_soc_card_driver and its mutable arrays.

Kind regards,
Alvin
