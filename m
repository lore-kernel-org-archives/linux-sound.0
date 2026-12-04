Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381366;
	b=d1CAfijytSFClo5qasHCBlLcjvkExovYD1GTBpWGvyavHOBCO+DFRj/JlJb7s6hXKKCp
	 +umUtQoY9KMT0aWZ0BvsACWPP6zBLsz36TZcUQ3ufjT200jIDrFnkPddKg2Zt5d9PMSSS
	 J7cmkttNmb6AjZ5zg1oy7/NoEJxC/DglW+ukkQlOQRnu2+U95drAomMzGRptnJksUSQ0S
	 xC20XWvt1D+tc8p909CmZW6Z6xL+b7Yu7g/vlW+7XVOKzmjOE4khxpSk9tHfCxxhSQrCI
	 VAP6r2vjvc9cp1ToX+OiaZn2z73tkRDqOnwFpcY14EM0QNqkGmDW35+V1C+r/NmfhAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381366;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LOeo1O2d8VosG1Gm8s0AvdmyTkOcN+VhwxXvlexn9g4=;
	b=aH+4ERsm1g5X8cGTQYs2ah7encolJI5si9QDZYsRjD6CN3el3y87+/IWBDoQihn0GGi4
	 J+kuMm5+vx0bKyBZ+l7Qd7C3wM9neO91jmYsL7FGAuVgExuwTAafiY4jJjjbNRti9WC4b
	 a1+vq7gECTfOzhPxKlVInJTypTqHDZ3t7YCTS/UZWlDkBBN8iUyH2JfLJt5f90MMUhhLu
	 XX9aI59JhxokhhwPXlVIdcQi+pz64RiVuW1xzG83NllEeeKcao4zsKbr9BIBaNVpzdsxL
	 f4b1X4V2rpR+TS6kZp7Tbl/gT3EX5FAci4BhIUfZ/tuHWe4WUrYItMtgfSboVFYDlzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CalK8dDZ;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=r3faR5xZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514F8606A33B
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 10:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 514F8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CalK8dDZ;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=r3faR5xZ
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4A26sb1509382;
	Fri, 4 Dec 2026 05:48:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=LOeo1O2d8VosG1Gm8s0AvdmyTkOcN+VhwxXvlexn9g4=; b=CalK8dD
	ZOviOp1OpHNY+mSFli0+s0vPhLvlsFB76A/VnSyq+n4TTCrYHCmK3R8XiSfBMjr0
	TKL1Xzzj955dyChLCUsuLL3/JtNg/fhuQnlAHUnDgcl6EW5dxBupg2eiqYYkT39B
	ZCT9tWAr7Gdnl/vUHEx7UrJFXfZrFI5PtZ4PbeX2k9ARNaO8b1Xni6EojWJOeMDf
	iZLZiPoNer487eAEZB9qZkkVf5jNQ+AEZTPgz+doA4Abc+HN32iCRzTDbqqp6Mcu
	Wf2dAhHXg1KBrRnJ2ydfzj2WsCPMA5r5asGHRTGGaRZ4eNNB0miBOOqSB66aSOOm
	mjCv0efBY1HKATA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=LOeo1
	O2d8VosG1Gm8s0AvdmyTkOcN+VhwxXvlexn9g4=; b=r3faR5xZOm4yi7F8/NFLJ
	xGgN0Z13tybTfgJWVOgtpVyBz2t5gYUlG7N8jZi6HgxXp4ZFlOdrDtoDwYwD5w4S
	t0PnXaxwPsZd8pbv0AwxruVji0tu/Hs3hnInFbPh2ENcqcqMSgAZWAwNEFUbHqLt
	9RXJo540vPELX3YUpUA+4NV9UMp7T4H/6FkimO7NiiCAPQtTdmR/ZZMitks/0Vz1
	vX3jCGgncuz445BBYIetPWsQd+v4xdGvvvubPWmyW8bAd+hRpmpev+f58I5gFNJa
	sQOeAKycha63GmE+t7/bE0qYka+wyG9NJwTJD7JJwgZqxRSVycaguklKMXW0+M++
	Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010029.outbound.protection.outlook.com [52.101.61.29])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jbq9595k4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 05:48:54 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VuDAcbW58qg6a0egF6N6RBsSi/9MG5x9oq2zl7zZVY033IWZpfhdmK0ScUzgAcOyR9vAi7jBVtTjJ69fJzOfujVWKVK5k7pAuEDuHEv4U5pqsZnCGslLhiYmesdRdPRG3tDh8ogH5uLjpNzgsVisPlMzMuz/wn6yK05YcDYNcfBbroymSPqHPVTUT+9GrRR9Fl18/UpklSOiFhtG6suMjmojctxAsRlVgnkjsPtX0jG1106wn5y7q/aw/5/xTS9w2QKy2zAaTInMRfAqSe9HmAsyCAZJj6XiS82ZYCxaQp7jUgsmlFlfDECpFnKlfpcsUCdpPGYDEby6jTOYJC7kng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LOeo1O2d8VosG1Gm8s0AvdmyTkOcN+VhwxXvlexn9g4=;
 b=HYpe2BDLpydzbpDqd/W6D2t5d3F2/KmE/0im3N/PjTq+nKcP/wFGl108N/albOe0pR8xXBbzNv6Ks255PHiBVYE1/tGC/2eZHLyIeigHzbZeCjB2V2Aa6lcsFgf+ut0uLLcm8avnaEygjBLgKBPa3gLetOVxwPfcxenlYszsEWdGJA3IcLw4vw9xLt0mFGAsA4bvICwoHcLyQb7VrQcG9kkF0ol9X26ftU05xk7XXUOIkZbeTVSGp/CKYI4X8L8QbTATMaVYafGSpEVRp7BCtSZ1Q7fI7HdlDnKOELBzRz095kpZmFcsU7GXrbG362/9RGBDaEdWqexNB1XfgJvt0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA6PR03MB7903.namprd03.prod.outlook.com (2603:10b6:806:433::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:48:52 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:48:51 +0000
Date: Fri, 4 Dec 2026 11:48:48 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Li Jun <lijun01@kylinos.cn>
Cc: lars@metafoo.de, nuno.sa@analog.com, lgirdwood@gmail.com,
        broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
        linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: adau-utils: Fix divide-by-zero when freq_in is zero
Message-ID: <axKaGpozYiJ7bOvv@analog.com>
References: <20261202092812.2283516-1-lijun01@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202092812.2283516-1-lijun01@kylinos.cn>
X-ClientProxiedBy: CPAP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::10) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA6PR03MB7903:EE_
X-MS-Office365-Filtering-Correlation-Id: 4764fdce-10ea-4e25-feb0-08df51f42f18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	VvC3aP/xa5cu4DXSsgW+1oMdx+tXar2x2FFapKP5BQV8KFpv+mLncIBN7GAHSZY0yx0w2of4xivMfxZUyL9LQMkh+mmRXY3yZRsk6s2jgez3chfR6i9RMlO/66s1U1m//QwadUO9Ow4bUhlHfWGRruY5T1gOTds2tzSnTumkIIRduWncFuBtLWNh9qJXA20O5Rz1rMcLKsGC1A0R/1OqSBzG94re1j34pww7Smb/FxoILnYrEpxa9P6Tme4NFifGVrsBWzbkhSvO5LIwCUOByyVWLCDa3E8JAg09UCNqUhxSMqfNB554L2m0FY5GrK7N+xi/K9sKztweSXQZVGzUfOZDJpZmpX7L5KA64+8tRd2gXB1djhIf/eGCVp/LfxB5kKTivDI8p7/vo33DSXYVN4Cul4xoYj2XCrUvDvTiDrAntDrMFCkHlAHi3J+qEHu/3iSuDVVZIUErvZzghcxuq4bNnP6x/kqEKdxDNhsyanzWVSF8gMTcd1+KjtIcv3Ws2wUTvIOhsx88jT9ca6OwqvxOB7AymRQucB7MXOBdTJ4ECxf9oFCBdOUtPmo9NL4pLw4bHiOmUTGrN3AoP/ZmBVPuUMSe3Jb2pHYbOs+9ZB7Rv0ycsdkFfOsO6Q6HqlPhqIhHfB1y4eF7HoBaPIvhU/l5jZ+ZbKkuNtp7yDaJmUw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UnhpOWpSdmVmQi8rMHZucjhTQTEwY1l2K3R4dGZlK3c3U3lFNE4xQXBGeUhO?=
 =?utf-8?B?S29HamEwNExmRWdBVUJRMEZoNHZUUm91aWU0VmFqZHhIOWZzaisvQllFTWVx?=
 =?utf-8?B?bzZkZGk0MGUyWEQyZ3ZtcE9JOFJpeWp6cVJEbGt4TGpKYUxZS1ovelBJZE5j?=
 =?utf-8?B?SWhrKzFzbTNPZGtSZTFQSzlyVGV0dm9DaC9uNXpTaHVzVldXdFQ3Szg1TGw2?=
 =?utf-8?B?RGdYbGRFUEsvc2VHK01QaWF4L2FHcUFrczQ4UkVEbklsYjFLaGZFWjZZallx?=
 =?utf-8?B?YmxURzhlbkxGZ3ZRS2VKWUFsV3ZMRGxmeGJqcjBjWEtxalY5VEdFSlAramhY?=
 =?utf-8?B?ZzFKM3BoSEpyZWhqYk5HWkt6UlQrTUZpVEszWUh3Z1pLc2xYUFkzdHlRNkUr?=
 =?utf-8?B?VHRQQUpQME91L0RmcGx0SE5hQ3JSL1A0LzNHZTBSWmlqakJOMlBzb3FKZlpj?=
 =?utf-8?B?QjJydlRoWXlxNGpDS1lJVXhwV0dRMlVtL3JoYktWYjlsZTlDMkR0Q0Fva0hu?=
 =?utf-8?B?TjJZdDYwa2VoZHF0OGptUjRFWFJTWnNlWkJoQlh3aHkxNHZsdklmL1ZIOXoz?=
 =?utf-8?B?M2xWZkh2ZXlyQzBJWlNORWtSS3E2eEFnMXdLWnVrdE5BdkJsMzJONk1Ja1J0?=
 =?utf-8?B?WlorRER3cE5LblhQS0x4OFJRRi84dTlrbURtWWRjQUY1UEJ2OW1GZUpXRnU2?=
 =?utf-8?B?VmVOa2RFTS9yWmZ3anJKRUMxa0o0NlJodkszR2xhNEcvUVRFUTI3UkJlS2Rm?=
 =?utf-8?B?eit6dzEwZmRnSkZNdXJ0a1kvWnA1UldibGs4ZzMvR1JjOTdkQklLeU5WMFhM?=
 =?utf-8?B?M2JTcjkweVZ6RnpoMW05UkVBalFLQ0NvK0ticUViWXJKdk5UYXh4ODFXN0Z2?=
 =?utf-8?B?WmNyRCs5YjZLMjBhc041ZGQ0UGlFYmZwM1Bkd2lNY3JVeTlpSkxrcENidHRr?=
 =?utf-8?B?MU8zcXhxbnVtOTFwVEJ1UENqVmp1blJUM3ZuOTlJOTlSbHE0VHZlYitWRFZI?=
 =?utf-8?B?bVpBQjFiR2ttMlUxQllUYjFUSVcySWh0UTl5U3FEWU5held3aWFVdmFlU3R4?=
 =?utf-8?B?YWR5VU4xS2oxbWtKenRhQmhNUGpMWVd6RitUSnpNdys0NTMwakJKSVVxLzZN?=
 =?utf-8?B?MGtZVkZIaE5NKzY3RXdJMXFTbXZ4aTkrYVo5UVBRblljcTFXaG5TM0NaNTc2?=
 =?utf-8?B?Q00xN1NTTDFSYTBodEFqUkZiZ3RUNkpZN1BoRUp4clB3bk1veDU0bFc2R3BU?=
 =?utf-8?B?TVlRY2xqcXhyRDhuOFJ4QWJpbnRBZERPWE03azUxdEFwM3lQWm5vMjJETHhm?=
 =?utf-8?B?Z1FveWRBZmV1cWUybG9aVW5PbU82UmR6MG1TTlJ5YWVqMCtTamo1TjNwTGYy?=
 =?utf-8?B?Z20reDZGZnJTQ1RRMnN0REJvSVZFS1VDbmljdmJuZGpiTzh5dmRKYVFVYTFF?=
 =?utf-8?B?YUJVYzk4QTlsQW5UbE56Yk9JcEUrMzF5T1E1NGp5RUZHRjRja3hpU3B6ekVq?=
 =?utf-8?B?QmEwV0M0d25SUWtyVDdPT0I0dnRpSXk4YnRBZGpRNFExeGErck9xL0grV1FZ?=
 =?utf-8?B?WkNwZUVrQXl3RUN1R1JUZjNzemYwb3pGbEEyQ1NlNTRqUHQ1bUlCOGtCOGFt?=
 =?utf-8?B?RzBuYVpQcHVYUDFjdTF5L2EyZG9QZnFBVFc3bnJsU2tiY0o2TXpTMWdjR3F5?=
 =?utf-8?B?RStPN1dMZlNYbzdNb25yOVJLbnhGTTVLSnVsSE4wTm1iVGQ1NHlpdmdVWDR6?=
 =?utf-8?B?bFNyN24rU3BHcEQvKzJNYkZuUDJBUFlyeC9wT3hFQVhtMm1MZnhjdU90NE1q?=
 =?utf-8?B?UmFKendUYmhWTjA2ckRHNXdBZExCNklKMVEvRk1qN0FDeXdwdVAvUXVJYXpV?=
 =?utf-8?B?eGgwclRORHRiMnR2VlVTUjZBbnhUL2pDQXNrcjFjK28vcFoydDRVa1dKbTFM?=
 =?utf-8?B?czREVjhzVWd6KzVTS1llMEREK2lCd0JQbXpXSVMrWm9qTUFhZEVvZVdqYW93?=
 =?utf-8?B?S1hMd0lEOWlzMTNkWnFGc3RZMVZ1WjhCOVhPYmk4bm5xeXF1ajFQSEtyVjdK?=
 =?utf-8?B?blNYOXVmK2ZTMlVNclhhMThJcWhwQndTb29tZGFKTk56VXFocjNycnBqWTZ4?=
 =?utf-8?B?WktSMUV5NWJRRGx3T0FSNVltSXNCL093UTF3dGlJYzFIVUtPYk93L1BhZWl3?=
 =?utf-8?B?cHpObjY2dlpiUW53QjBYZDFlMUREQWZ1QWJ4bG1GcFBnWEsrUnNTNGZZVGtT?=
 =?utf-8?B?Z3ZqdVlhM2VCMnQ4dHdHYnpnK3ZJQ0pybTd5c1dFUFJZbDRaRmZGUFZUWWJV?=
 =?utf-8?B?WXE5VHZyNDlzTmphcjdRaXZHbk5MRytlS3E5bjI3WVhZNzZnN2Mydz09?=
X-Exchange-RoutingPolicyChecked:
	H3250LojP7GHRjSXNFTKdqwwdV4eXkgshztPlFezMC9aN33PMVvFX5VsFWE3e9vRpzaHH2VZNm0Wm9TZntZg6TSjJ2zQ5D1YVuRYbZBt22txW0yliFBJmusDrBLsBhbVYV1qh6q3nR8gMEqE1uoP5HG1jgbd8vIYeN8pm8tCB/jvp78LUrDLwr0UzMSd8hmu6P/xfzjkIxrUpCbh+3nNueYw5TehIXjHoWlp5Q08i2sEvx1Ya9Xp7YQaK+3f31JFg5uMkq+ag99leHeFAWCM9I6FKqsFgfv3LMFTDsHbxv3ZhY73IjJzgrYM2Xo0SNV444DPKg6Vwnwq7O6VuArB7A==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4764fdce-10ea-4e25-feb0-08df51f42f18
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:48:51.7031
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OkdDk1+3q1YjoCPl5X/hzcGgHVHeVRYKRBQdSvDZCr6gyCD/1/JgMKdmnYHX5CSeln0izohkeSpNYhp9x8VH4t4eqvlFnYIgrZKViA8STbc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB7903
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX/xwqLT+i2398
 JZYlEYGUzAxrnsuayTe+wZDctBODurK4r1lpHkGZw1JhO1UBWBBHGzgjRUUzfwYFm64fpczco2B
 OnJj2/XBTBPaQwPnXxbChT5VfWeusScJ1NwrWWgtj/TWrT2Jy8co
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MyBTYWx0ZWRfX86A+seKoCZ72
 mX8XJTo6qFfl5yDYF7CWHr0pykm02EUU+hDyS5YCAWVpwlcZygxoFAe2wfD3DVeOJboV+JsrpvJ
 C0piAMX/TgXIG1DjVqcs+ugohJvCz675a3ZJ7cT//wavCWEs8ygoOiS4IJypVVzrJGH7iI1BmpW
 JxBkahp9J6PjzLboRb9lJsU9cb3A++YCD4+aRbk1EDUrNfDLmX+YPfpZx/BCvDV5MNWATSAcJgk
 kGh5US+/tPZwtCHLUc6KJPAGg/BJkaukxOO/y+0A00ZbpQASasccx7so/wqZ6bgJcp06fjlWNx3
 vOWetf1BWcxnAZhelvKJ7qgAAqoyDOAGOAsW6ieDChCe5vPE57ML99eulf9aiOWGu+PlAwBflaE
 ouk+wnAUIdQgch0MFLO6VG9WqaG586wEJyxkYD7yxiPKVaKPSljVmf3UI5ATt4RaxR7onoZpGZ9
 lu7MCa8oNTcrJ+q6/sQ==
X-Proofpoint-GUID: yLcREo9aF0WWV6df7945ehIUvbmw6Scr
X-Proofpoint-ORIG-GUID: yLcREo9aF0WWV6df7945ehIUvbmw6Scr
X-Authority-Analysis: v=2.4 cv=ArF7T+9P c=1 sm=1 tr=0 ts=6b129a96 cx=c_pps
 a=cmOV2DJVr4PNgr62m/JMKg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=gAnH3GRIAAAA:8 a=OA4DD_fPS8EVP32FmZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 spamscore=0
 adultscore=0 malwarescore=0 phishscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040043

On Wed, Dec 02, 2026 at 05:28:12PM +0800, Li Jun wrote:
> adau_calc_pll_cfg() uses freq_in as a divisor without validating it.
> With a non-zero freq_out and freq_in = 0, freq_out % freq_in causes a
> divide-by-zero exception.
> Both adau17x1 and adau1372 call the helper at probe time with the rate
> returned by clk_get_rate(), in clk_get_rate():
> 	 if (!clk)
>     		return 0;

I suppose it would make sense to catch this error earlier in those
drivers, but this is also valid.

Curious if you hit this issue in real life, or if you're patching a
theoretical bug?

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> if the rate returned by clk_get_rate() is 0, call adau_calc_pll_cfg in
> adau17x1_probe and adau1372_setup_pll causes a divide-by-zero.
> 
> Fixes: 0eadaa9ce2aa ("ASoC: adau: Factor out shared PLL configuration code")
> Signed-off-by: Li Jun <lijun01@kylinos.cn>
> ---
>  sound/soc/codecs/adau-utils.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/sound/soc/codecs/adau-utils.c b/sound/soc/codecs/adau-utils.c
> index 836940f2ab92..875dea223ee5 100644
> --- a/sound/soc/codecs/adau-utils.c
> +++ b/sound/soc/codecs/adau-utils.c
> @@ -24,6 +24,9 @@ int adau_calc_pll_cfg(unsigned int freq_in, unsigned int freq_out,
>  		m = 0;
>  		div = 0;
>  	} else {
> +		if (!freq_in)
> +			return -EINVAL;
> +
>  		if (freq_out % freq_in != 0) {
>  			div = DIV_ROUND_UP(freq_in, 13500000);
>  			freq_in /= div;
> -- 
> 2.25.1
> 
