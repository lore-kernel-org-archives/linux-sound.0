Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422474;
	b=03r2EGj5xBKU/OLzQxqTFsO7NKRqHyz2Uglx/6X66Ip9tqzqijL4QNZJ8vjTvvC3Ubae
	 2uYT0XQjXtlwii4/PPP9UnMjLWb2wbH+ih64s+D/MWMOJrVhQGPMzgrjt6yE2Qp/yjoRz
	 V5kmvDLZSKWqBJiW0OrokjqWjx7S4OT0XnDaeMKLsPD9Jkn3/8T8kTioZzcCM4Cv+HLeV
	 w91rWxXahE8lTKYjpw65l2s5VzjliTO9sPZwY6LpZPIDpbuEMV/LUfpVZPrg2Hvg+Lqy9
	 OxxUgGFthq01Ec71CpjWJKWI4VuVTA7RQU6F8/5Q1AChT9QiCIytLT7YaMjWkijzzNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422474;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jx0NKVm5xljxd54E9xzMmCQzr6TcohDUTRK3XhFWSHs=;
	b=fn7F/RnN/foAADkiYYr7hfYHJcoy+4rMSyavU8UjbiR86SXpGyldDrkmEnAhWvAJduWk
	 Dv4wOq8DWb2pHezrT7PSMjoePNHKZSHRAbWUjrFMFl2CHWSEu5cO4UPeN/WmKumUvo/V0
	 USAbtZVm5mPLfjVxdnVyA3Vss3sHAYhaJDqY8FO+g+Cxy4E8UYHIbytrqFJVnLzPYuEr1
	 empIh2SN/lzsNuQafqWx4+lmnUr3dKrJE9TtBnRPp4m3RtAjBgb5JayzZxg5AzWOnGllA
	 8fVlmFUN0Zl+OR91qBvMru8pYUa0hzsaJpOGJzxzt+BIfqnXfX2MZdN6ohsE4bMILxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="XuBkzR/m";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZUERZg3t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A95D606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A95D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=XuBkzR/m;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ZUERZg3t
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBeiV51240839;
	Wed, 16 Dec 2026 07:01:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Jx0NKVm5xljxd54E9xzMmCQzr6TcohDUTRK3XhFWSHs=; b=XuBkzR/
	mTZ4BFWaY5s1OdFD11YbaEDOLXGR39Pj2KZlH/lmJy6lDvjQ5RNYB9t4OHdVLs72
	mVYfeSfwTYvjQ9NBdq1HTpLxIVfQ/Lmry2iBi7Ja5Dm8xXPDB9KG9gFSaWd0LgCV
	+N6rTZ4VQSeXxfaJ8/aVFi3NawNqEkkEl28mho2haUUaQbNv743NPE+9kYWuP11e
	7KSqpQXhrDSXytS8jXAwuXvqg93Zevqh4t0GXMhRos3iKr9zvsCT5E2WKtUx9bBQ
	Z4zDDJcHHQ2SIkCXyz9fomLiU2WqydmFbyrz81EQHqIGO6/T1lvE1vdzgIDC3bkY
	+mW+DinmwWhop5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Jx0NK
	Vm5xljxd54E9xzMmCQzr6TcohDUTRK3XhFWSHs=; b=ZUERZg3t4cN3aWUPkxSPO
	QgH1lLZlK3IPQLwM5RlV9MhTHfZAAZ1jAmrursPJk5Jyx1u9mKG2bqJDQNafEi0Z
	G0GekGK7qYI5OceXj2VehX334euXzhY23pe082M5B0nYHQGt8arMHb5ZZdBGsArw
	S99/kTgED93elE9QZXuIybe0X8NY/1+6iGsOSnm+GdegxAE2hurKCxigQAOnLo55
	WOHKfVK5pnYfaeA7Sty+3pRvFANivN+9LUBXQTvMCGOpil9KszsZPp4l1oy1XSMq
	b3x6Ywh83gvBkDI3BtROTRvNeQpoHdOichHzNSn9sxxCp6xbPMtgOiI0gwZWev2r
	Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010019.outbound.protection.outlook.com [52.101.61.19])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5vhm6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:01:07 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o2mavihVg4iwCKh6qwAsZxKI5uXSP2KmOIJW4OOvSQXkTb/lKSD1TyCuMSKmEXRUTBBtffTznfDRaVgywQuKOumjC8m+tjVSntXE4Tp4kLBvLTQghvnTc9sIlCtUJhxOVHtzK5ktBN8xVLQjQDwaqKHH74iADMpQh2Hqux5pdgm/imLzCDgNNqreeue9DPyx6UofLnT/arMUCAzEWXULbY493T+cdP0eqcrawWia/I1BteOUKpKz1aQg92WpFVKfQyaFzlhrw2nyXP/Dn/nK9nju4du8qEaCfC1VVxeq68xjflYsLIT+NFD9SxE5oLnZqdFIbRojWY9QtJC2kAWX3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jx0NKVm5xljxd54E9xzMmCQzr6TcohDUTRK3XhFWSHs=;
 b=Q7tG+tOZvtixhJEs9jWNyCH0c6erhAv/mTrZ0KSmI85rqbT2VvGVkKzApe7gZ4ho1g2D+xRrqyiuPCvE41lL1RjgrNrlBtUtonE5PGJCMtNYchNSmdDTwcoBFDg2TweilGMNvBlYgaaGXy8SUoBDsJ4B7Rk2M6PaULQdLRCfbady3EWJ6aBCHL2V4DSobFWT4M/ij555NwHDBqpbjWG3j5PW1qUpkkNkxI4TCsiXCqWLm1knC9cuIJXhWlUod0L285hX2HQMV9v3sgvM8w8A249qyKHb/dtLbZzXesZ3jfUlfG0J1zIpR/vM2/0f+p3+tLrehlFkhrjn2wC8F5622Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:01:04 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:01:02 +0000
Date: Wed, 16 Dec 2026 13:01:00 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 03/26] ASoC: soc-card: add snd_soc_card_deferred_resume()
Message-ID: <ayJ9diI7ZjNcg-az@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87qzfhzwiy.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87qzfhzwiy.wl-kuninori.morimoto.gx@renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: eeea81ee-2e46-4508-f1b3-08df5b6c41aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CeT5DUe1UnJFngYLe4OjgD206i4ogg/NTAc2CYKCJ6mK7h5WQ2yhNhYqurR6mbRz6uSqjb6VBnLBLxQoLBgTJxXmgh1FFdJ6UBI0Y1QXuilqIGclThU5k57G3flV1zAl2O1YaCodkXHVIgI+8Zq0INh3vrVP7vApYugsYDgbYesau3cOEmZBzdlNq/Q7WG0WiVXMhWi7jhym1TjLfoxUjTMqoa6fzwPw30jcWPBGozDdOZgw83EiG2MrJ8WVzNT3Qbi/uCnb6sJ9vsE7A2OUV86EjRyeWWvJI64qA4izKGXSd9Y3WeT6XCxFIiJD39rXRHVmvtewvgnXmM6swqYwc3wMdx8X8gIujwzk5iIzy1B/ErgNoV3JBn1dEMAjkiXe1TJ17NCDZg2jxldePzWIdp/b3Pghk0A7KQ2lQzc63EpmtyzTsGBa3327TMoo2pfS3OB25cLgvGqzr51jI1Q2zZhqsDlfQ9n27fP7VZyWH8nD4rjicNlDcfvc5/rNd/feFt+LcklGX/Ki553Mq2K10YFYZMLb3ulg4fGjHwTghmNOtOqvZ67pydbfHF833eChAWEo1KPBZQ8dLLOyJN06Xk79bQo+7Et0vpHaomQPSp6XuyC/RUSNGtT6haH21jaH+EhhoRcZGBsADwXCkIqnY3UweMefparLoVuT0wSHSKA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzFSU3dWTENjY0s1OTAwM29FaTJXYXZKRmEzMHRib3NkZ0lHbUdrMVllVXp5?=
 =?utf-8?B?SEJNeGFmenBxV0NoTEovVUJ4U0RnaFo4SEhNcG9FU2tqTk9tcng2N0kyRnR0?=
 =?utf-8?B?L2ZzRWxrWEg3cUkwWGFZOU5MLzd0OGhmWFlNbmtCcXIrVkVIRGZQZnBZSU0y?=
 =?utf-8?B?eFJtSTdqOENIOFJkUVZ0RWg2Z1hZMUk0ZFVYQTNvcE1Rakg2MWUycTZlMGRF?=
 =?utf-8?B?dDhBYXRNZlc3TWhmeC9lYVYxSm0rZHBpTGQremFpT21idzVKNGFRQWFhRFpr?=
 =?utf-8?B?ZmF0UkJCb2hteXlUNnVDVDFyc3JnOC8yTndFTjNFVFRad205NmRkbWVwallu?=
 =?utf-8?B?b1FvRW1MTTZoMWNheUdia3ZUOExCQkM0encyQ1dUOE5sck9oUnpLNVBGZVh5?=
 =?utf-8?B?SW9naUwxOTJRbm9sQndZTWIvMzNMaFBqWUswWlhMVWttSXhVNlJFY1dkNmJW?=
 =?utf-8?B?NUtuS1AyUjAzVHNSZVd1KzB5MmxKdld6VUZwVXVCaWxwY0lYb1R2RDJFLzA1?=
 =?utf-8?B?MTN6d2F6aDFBYVRlRkJmMnJUclZteWkrd2x2Y0EreDFBR0Y2YXFJRkF2ZnR3?=
 =?utf-8?B?UU4yUmZWZlV4UDEyU0JkMDJEVGh6WjdGRHk4RkljQW03NkJlRWZVOUhDeWkx?=
 =?utf-8?B?ajEvZm1wRlZyb2kyT0tNZ2ZUZ2QzSENNMGgrc0JMVlQrbElITkovcjREWWli?=
 =?utf-8?B?QmxRenZGM1pwUVl3RWxJQkdvays2am0vMzlyRkY0S3VseE1Pa3J2QmdVRWFS?=
 =?utf-8?B?d09xcHI3TzFGUTY5WmZ4OExtY3BQdFhCZGdvZTBLSStwY0EyU0g1VnQzZWkv?=
 =?utf-8?B?ejdVdHZOdWFNQ0dTU0lUM2paWHRDRTc3RlRScXJWemJWTVB4RkZxYnR5ME5U?=
 =?utf-8?B?WkVMWEpyTXI2Rkk3V2tyNHoxbTJLNStGRThjLy9wUld2WDQ3bFdqajJpQUli?=
 =?utf-8?B?QnBrRTRQckUwMTBGclUzRVNRbmxibjRFUE5VR1plL0V4dkIrYktuSGdIQzJ6?=
 =?utf-8?B?UXlobzlsRjI2bDZlRGh5cGNBbEdkbnBmbjV3SlF5M0ovOGZqTEwzYWxTdWVW?=
 =?utf-8?B?RDlmV21MQjB4dkEvZ05LSU1uSGJGMmh1bUhIVU9wRWk5dDR0YmNiMkhjNko3?=
 =?utf-8?B?bFEvZG1UMGJ4ZHR6YUFhWU9EUjBXdXVXcnZJek5tR1E4TDE2eHcvaDJrM0FE?=
 =?utf-8?B?RkRsYkpsbFIzRnVCazM4MjlHU3FxUU16L0w2S2N1SWNOSUlIbjFWVWE3eXpG?=
 =?utf-8?B?M3FSRFkvWWZNeXNicTFQbnk5c0tMOXpENGp1d3gzTi9kYzE0SkI0bWlBRk9y?=
 =?utf-8?B?TWY4bEl1bTRFSm9mbUdkN2tva1Z1T2E0a3U2NUJiTXNDTUJ4QTc4U0xKKzha?=
 =?utf-8?B?cVplNzlBNEhqVGM2bGJlSUVwekdoUFlUakVpQ1B1dzN0eUJyalcvWWQ4Qkd4?=
 =?utf-8?B?N0JHS250ZG1FMTVZZ2ZkL1lGbmNpNi9ISkpyN0VpUWY4UlRId29GOWZ3M0VI?=
 =?utf-8?B?R0dNOTJiY2I0SGpwNFdJM1NFcWl1RHY4dTcwaExLQ0tuejVGVTFlZnhYbFlD?=
 =?utf-8?B?L3BqZktvR1dIdlUxNVh6b0hwOXoweUhEelVpRy9MczU0WHVMOTczejh1QVdE?=
 =?utf-8?B?eklCQ2FuOUxiWVRsUDJ5bWpzQmRxUC9SQnphM2pHSlkvSWtydHhURG03UWVM?=
 =?utf-8?B?ZjgyVkxDNWRyeHp2YkE1bEJwcnhzbW43WFFLdVBlODVudHpsQWN5VnJMZm5z?=
 =?utf-8?B?M1dGazJodzI3MWhVRHFUUDdNUWtrNzkzTHFWMldnYXpHNkI4a2pneXFyWmZ6?=
 =?utf-8?B?b050K0lpLzdlVGtWaWtlblVJMWVCeVduL0orSDNhbHNKcGs1Vm5UZ0lSZDZH?=
 =?utf-8?B?S3UrQnUydjlnY0RpYk81WXNFTUtMUjRGNzFKZzNNTStYcTJzYk05YzFSQ3VW?=
 =?utf-8?B?S2puNGNDOXp4OGVzSlBQdUpIaFdld0R2S3pPenVod0lvVkFnV2UwcnliOFor?=
 =?utf-8?B?ejVpVzgwOUNSYmZrYUZhNzIrTlhSZ2hNLzloM0NQSmovVUhCUGlPeExFb01Y?=
 =?utf-8?B?RmxQTG1EKyt6VHhEeXNpMlRLOXBGbFZFL3gwSkVqZ2VZcys1ZDlYQy9IS0Q1?=
 =?utf-8?B?U0l6UHVTV0FYem1IVjBNZ0t5T0Y1RDZRUmVVUzQwWklBZ3JqdTZtaHNqYlB5?=
 =?utf-8?B?NldCc0NSRjhJR2FsOHZSWXN1dFl4K1VtK203NmoydkYvb3ZJNmxlSDFCM0Nx?=
 =?utf-8?B?Z2xraHZUL21WTGg1Tm9ZM0RiZ1pxaDVQZk0xMEt4TlNLS0FESDNPdU56dXh4?=
 =?utf-8?B?ejAvMlYwakhtSlRFUURod2hwcmtiT1M1OGxZZnVkQVBSblBqRXdpQT09?=
X-Exchange-RoutingPolicyChecked:
	Lp2ZqMmhkDJlYSH23mSHeSSvfQCGsSSlLp2w915EAS3ns7M+JceHHNY4TggihZ1A0/6jdnrcboDLiZ5ki2cFwEMltxtxDk6DmkboeSKhuhDIi3VgDACrEngMo+yWuWIuS/zK9JULGI2zq8MW/p1eytk8+WIloZq7Lzs1q6l45TcxNUpyDycXfbi4jj6vOkwGpdbrcXR9YbJRGY7bGvJsHxGynpcDJ2W3qyrvNUt86ZbCgGfhP2f3AkItkXSoqFP7Dc8iK+Z4947w1hb0l7jProu8uUBu7wCCfoMwUm5xhhvlsU/ZIvNZusNhKuUTDxQIRaOEMgbh+UKksUXfZVntdQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eeea81ee-2e46-4508-f1b3-08df5b6c41aa
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:01:02.6926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EhMmg9se/4L9rHeWZXZW41KFs2uTZET5iAORd3jcNEohOWR7hr2/oVowkY2FxrQFu3qaxTYabR6cPxjLZIY3BZcvUCzG0aHdI9UtEQsdDn4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b227d84 cx=c_pps
 a=qaVWFsimjkZEOBPZqvUH6w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=ABpWxd0Hd3W4aFzD3qkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: Wpa348NVbvqVXKMJIijOn4X_TZGY3R7i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX2Yolm11KJrK0
 U9ckC7D+692hLa/rCZ/d1eqAL0HXpGWCzGzuqd5zbkygOa2urU9ZnT+qUfqp5pCZAMlieP+SY/b
 0HDR7QUD9/5YEsN29/bEeA36i853ae//lxtDiGw5SYur25T8Z151AbyOJhk8VspKVPuhgrucR/I
 fCW9UzUU/PTC//f3O8b2P8C/MCieKeu9A3/4orEJmxYFRQrprdAR6YwlQGUnwBu6QoVegckjySW
 XLMF7xCSibgyOS9d6yu6UvcZvY9X7lYIZznVlJ6tkzvk3VVyK8UmD682IBXxGWnDhvoD1ktgewF
 yVN9UJ/LADyBZNC/MoiB+hYwspPC8auWzPC12PxCJDEj2HWkuuFtUVqMLBTVaNYrvKZHlPFUwTm
 BxTIZodRiuDAWw6EpC3VKzVAXGT8OmpHf7/2aPftiu5QtR1+R3gLmrAFhsjDlI3RkMdo/d3S4+p
 SGGlFenmbcroEZbVC0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX6kFkht/ifxxp
 4RYmCpdjoaP6qprR1lLdt2KDWVg7tZZzf3Myvfz/xlhKiyJxJbEWS75tneSbIxaOGWJaypEicx/
 6DoZ4EQKxue2khZeuj/eTsp5/VosXa3mPeL9t1jP4GiwYvHgnDBt
X-Proofpoint-GUID: Wpa348NVbvqVXKMJIijOn4X_TZGY3R7i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:20:37AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Adds snd_soc_card_deferred_resume()
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  sound/soc/soc-card.c     | 6 ++++++
>  sound/soc/soc-core.c     | 2 +-
>  sound/soc/soc-internal.h | 3 +++
>  3 files changed, 10 insertions(+), 1 deletion(-)
