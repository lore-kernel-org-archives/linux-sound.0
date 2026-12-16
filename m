Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422540;
	b=z+m8QIcZt7MCNGLvW0uolLd98dqpAUP5kIh6XW1zS8xrYfe92dei+/hlBBYZ9w/Uc8IC
	 IAfU4QlGtXnzEiM2HfD9aR24gjAr1eVb87lRPidFo0e9hCezRqzyPl2xSx1I3q8xvqGdL
	 jhldkzX2JkmrToB8+gr74AAvCl6NN9LsXKJVfOU4JlUtaUetEo5ZEhUwjFh6F3wiADpHx
	 0m//sJvD/jwAzOjVaXVW0F/WMYwD279QwaC+u5KfsXRFvSj0hIa38F0YsBYYUTenPuJ/i
	 gWsmQSRXII9HjW2IgX63Epp4Hc1Uwgn0Gw1ANSUudQTf1pnqx1I59yLgrp3ku6UMzFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422540;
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
	bh=w+M77MR7NiUWmqOy0p7PpQ4QIOwhtrvhEayX0AZKqLk=;
	b=DY2FJgkEZX4kbbg6aGeeJ0OvqMc1CSWp/KZCA02QkK3IUWxIgEHnqNJr0z5O35pVJ0EB
	 kEcvprlE87Jt5++QHZ4LDK6GetXk3yX3UNR5OaG8l8OgI3ADQhWFK3shMByTOT95PooFh
	 Pbwp95qJCCYCjJqVV/hxCG6jX7Xg0J82ijjp20Znd2jbtdj65KveY8/XJmBoeTRcMFE+2
	 7x9uLoDbuHMn5Udo0sbtOA5T6dSH/Bk583PAJYFyvqyLBdI5rcUe7FLi9P1MEZpqE3aRk
	 CkcyyebQD11LcVmE90FDxZ+bYI3mWQYBtD9JEXo1pXh/bl4UFRjI/gTVTI4UX73zTvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=o7sdtkAN;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=LVtppirm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5D6606A33D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5D6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=o7sdtkAN;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=LVtppirm
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd5ss1092772;
	Wed, 16 Dec 2026 07:02:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=w+M77MR7NiUWmqOy0p7PpQ4QIOwhtrvhEayX0AZKqLk=; b=o7sdtkA
	NevveaICKCgekl9hNRRUysWDkQzEYKeb2LyJy50s2KKRgbpA0sOHsjkqLPuE31LL
	pAez6SC1UXJ/HZsXYVZ49cXhH/jTYxZjlkyqXNbM1CWH2iuqso8Dw3bwmc+XZS+U
	75UWhhq3klB0nsJKGY+p1BQK4ZJI1pTW3jRMXpSrozDM4dSmsPKQ11NDONGE2kKx
	OSUwJ9kDhxJV/a40zoNHOpsmKeZ3pTiCMEQDYilTUB9dINVir0DUiXEugu9GxbRi
	cS2Fp0jINf/s2h4vwQy3Wp1JIQLc8ck2g01MFNkNXh0tVP0EdNdexrgBvCTvAMrR
	+aluXBpN42iT+gg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=w+M77
	MR7NiUWmqOy0p7PpQ4QIOwhtrvhEayX0AZKqLk=; b=LVtppirmFp1mRf64apeZ3
	5sbKNy/ozbyw/F3m1uObZMos2GzSiLRLjhoR9OyB9hll64jpCcO4afHAdOh2xVXC
	CS9NzHqR6/N7TQ2o8YaJHfdqAYLx7FeRu5Yr3RRRpq4SeK8MNUFFtG+uGLj4WA1f
	eBJFopxghtphHlFVWh8FMznOCM8ttVb5fjIqOaj6lQnXIeq8+w3iXpRLS5c3gE0j
	y1q8ofYQnoPieWFWFv/5M1vmNrc88e2c1OHdgbjawOfcFqDls1Ni1ennKE6wa79K
	x19t+ZCqoQpmPu32cwlpwWgILl8y6MYDaIGq/+ydwvCtl+fVH7bCrjo9RZ8Klj+Y
	Q==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012041.outbound.protection.outlook.com [52.101.48.41])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk95c48vn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:14 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NS6HXzrwdu8AgwkZ9yWEJohCO583IRzooU+tJl9uDs86z4pHO6/R9x1Y/FBD4L5Jhps9E+Blo0n9TQCo3T9DhEnA5tfdnXX6XyC9OtlO/mQv/6GWjPIui9p16bSi9tOA4vvnql4tRF10UJpFEahSE7erhtjGz1QB0rB9oQ+UzddiBEiR8eHUm99fOlW8NyHPe745DGJWYNHOjUxhbOq9i0anZ0UaCo31GI4QsRcv7wSJK7cuUGMdhTpX75o8pM+LAsb4EQbk7WfiDgjv3BWfeNclTtiisZC3ExdneWyFEi2+Lfj5pj08h95HY17/zaMd0Y2DGAonWfEFCLabDhl37Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w+M77MR7NiUWmqOy0p7PpQ4QIOwhtrvhEayX0AZKqLk=;
 b=fdve5xdvTLAvxpWeCJR/HSXDcen67LRDqDUXFfLcROL9L3pnklyPosg5IuhrOqMwK1r267icS8tplS4T21G3xSqIlzoDHHMBSuVhTdPocbQffo/vvo+naT8rYNP3++I5Pr/wEejVqefklQ8qTc4JCWP3w+0qFRHF9JrkC3gMRKAWIdRNfXvy3ptR8a3gW8unOkxpOkk3TkuuC86MEevMYMXOMTEpegV/3jxr4GcGPXLzHbxv/H1Ctd+vvP8bkhMBeUi4Q7mpHBeTSw9FodcqzPdkWIvu+gvc3b4DuI6tUnXUIqogNm0bBg7ujkudFyuPJuIbON/HcTvkwBabNV98Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:02:09 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:09 +0000
Date: Wed, 16 Dec 2026 13:02:06 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 22/26] ASoC: soc-card: tidyup for_each_card_rtds()
Message-ID: <ayJ9tgh0nP15cf8L@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87zeu5yhuo.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87zeu5yhuo.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: AM8P189CA0010.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:218::15) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0e8e941f-680b-4b99-610c-08df5b6c692d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NoD27X1ky1A4tflJtb2zKF9/QxJfJQ5r9pt3V/+kpAxuDwJcEXLn7zF99R4qtmN8gEc2bsEM8WUdBVNIgPhyAFTy1QvVn6pmVp2hkFatSSJqqxM3tx4qIx+l9pDrQDRW/d5i5bVO3yXWU+Okvq4HifIyz/rKcDESoo0FSSBlIRqQbUpAFh3YJpEDYEgIs9VNNV/bvTd1MyOBYLpum9ST8Fdbs0Y8xSgO37zV1W5w9FzHu8ehEsBvp5q5NoKHlO6T+GU2nhZLqzomBIPztuY1n2K2NEHUxguQ62wMCr0gw6aE6L9JxwWMWiudlALXLdt0uWEbL4dTEVJ3OVvmrnR7lC0kVk5jtOz2eWNIS24SJ5MaySMP30KoFN/99VU/AZqkhfIU5a6wy/odmLj62OgQEwRb6497t3IWXXbKoO7Sm4UA43Ah+NPmhnvptsMV1p3ScSwXG8BplsXPUcMJHSrOMoQVyrk2BcfJxJ+y++fup/NIilxENMzDkyGtAqustoxtChWTBAATBV4jvK5ETkc1fU83MQEHzf1Pks6VzqEJjMNs+wgifcDZ/nDhdet8J12rogrZvaC8m9gHN9GfJ70J2QWcKUl/SpCFbQ+3aclfs0kOWHVh9lrqNlSQXa3F28sIx2gUi2kaYMdLhHBtMLRgkfo7QciBiNt3ZsSWDvQc3kA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEJrZFI2YXpxOFlycFVVblhONFUrRWZFNTBLZks3azIrdjVqNTgxaGhIUDZi?=
 =?utf-8?B?QjhlZGllRkFLUkF6RWJwYVZ3TUVZUHRCRFdoQ25pbm0xcHl6UTZwcEh1REVl?=
 =?utf-8?B?elJOS0h5V2Yremo4UTF0OUNZL2NKZUxGdzNoWjhGR0wxZDlnYk5iUFRFQWlh?=
 =?utf-8?B?QVNMNUE4WDc4bEJzcDZOS3VzVmpTTWpseW80L3VsM2RXbEl0VS9zRXpzOUdD?=
 =?utf-8?B?cVNXSmRlYU9yTm42QlE5YmhKMEw5dTl2d3JsTlVQaC9iVFFWWkFqRGljL1lR?=
 =?utf-8?B?a0s2WC95RVFXbCs5TnlzUm1wVGNrUnVlNDA5MHBhVThJbUNZYUNrRHpScGZp?=
 =?utf-8?B?QVlFQ2kyd1o4RC9sZmdKdDNEcU9LWkxtejB6RHpXTUlrZk44N2FaS2padE9C?=
 =?utf-8?B?ZzhpemIzVDVjakwrcSsxT3VxdmZSWWNCSUtoWFJ3VHdIYUQrbFVyZkN5S1RV?=
 =?utf-8?B?WHZQTzVzNzlEcTZhM1Y0UW53amEwUzZzN09nSWt2ZGtObnlSSDROYXA5TVpN?=
 =?utf-8?B?UDdXVElSWjcwWWFnVTRlc2kreVlQZXMvUW15UjVyOHU2eVovOHhZVlFaU1NK?=
 =?utf-8?B?RlZDWHZVOXFBa2hOYWh3WkdBTjVOVUF2NDdlZWJRMEZ6dEJLOVBxUXdnUXdn?=
 =?utf-8?B?ZEZkYXZmem9MVlBWSFh3ODNHNTIzZS93Y2lHV2dBRXpKOVkxNm1PSndIR1hx?=
 =?utf-8?B?RCtTaExLNzJ6TFNvR0E5Q3JBczcrV0xRWStzK2tIclZ3RUQ0cGVwQ1ppb1NY?=
 =?utf-8?B?QWRKb3pyOUEwREtPZk1aaXJSNUYzUXZoOGZ0aDdlMkxwYzdxWDV0TGtlNGd4?=
 =?utf-8?B?eEV1SFR5VStncFJFcFJ4N0ZvekgzTW5OUkRkTExKbzZaMGNWU0U3MDNNQTYv?=
 =?utf-8?B?T2pnOWNmMXFYNWJzbVEzRFFtZER6Zk1GMWlNeDFkeThTNUR4VlJIVjh6cFF5?=
 =?utf-8?B?OUQwWWJ3dFpJZmhUampsOUtOcnBpMWpIamZabTRsU1MyUCtoSUxwZ3JOcEN1?=
 =?utf-8?B?UXNKcXZqR1lGeXQxRmU4MnFHRFJsT2xHMzgvYUlDY21EOUdXOGhya2tNV1RT?=
 =?utf-8?B?bzNIc1JJN2VvT01yY0ZPbTBUTXdPenBqZ2RBZXQ4c2pqZys3TnJlOVNsYnlP?=
 =?utf-8?B?bE03bTFWVGkxNThlOWpTRTRZUEw4TWN4SjBWcmxiNk94ZGVmTit6Vk5TaGNI?=
 =?utf-8?B?OHlCWGdOQm5iZmdQWnR3dUhLSmd4c0VYUmxzbjBSdGdDL0ZmVlIreWpwRkdx?=
 =?utf-8?B?R0NOM3E5SFY5UU90dVJqMytBZnV3bFY1bjFxanVVMUZwSEVwRGRuMER3aGxv?=
 =?utf-8?B?Q3h4NTMzcUdDRTM5eUttQTB6bXkwTmhlZ3hzVWw1b0xQcmFGeFNDUzl0N0tV?=
 =?utf-8?B?UUJZVi9GNTNHaU5rQWVxcmQ2c2ZDb2NtZHpZeXZMSXFmdmQ0Q3o5UU1VdExj?=
 =?utf-8?B?VjRXZER5V1E3R2FrbUFDVjFaM0pRQjdtRDhBMmR6SnBuWlp5dHhXanFLUzFW?=
 =?utf-8?B?K3d0YkgzYUZVRDNXMWVlbS9SVHMycXJFakY1enNWTlNJNnAwdldGVEFRdmRR?=
 =?utf-8?B?OE03WkQrTnZ5U0FnVVNyZnhramNoUFJIaEFDaHdYTWNNSlk5TVEyUXlqZGpt?=
 =?utf-8?B?SkRTMVZ3MGNGOHkrd2RWVFk5aXJmdjRDeW9Oc0x5MXRPcVBpWC9VMWFvNjhF?=
 =?utf-8?B?L3BLZzJWN3NDNFlwaWJROEZJZWEzVjY2aEY5QUo0ZHhvcFNxeVNjQkNWVWUv?=
 =?utf-8?B?WVQzTWdEdkU4M2JMWjZvUVUrQmliUEFyYk1va1FTQkdzT2M2dTVrQnpLa21F?=
 =?utf-8?B?bGo0dmE5UkQvZlQ4YTdxSnNEV1hsVTZpUzdaYzVTQmoxeDJsNDFrMnpLME9Y?=
 =?utf-8?B?RlBLWkpXZFB1K0JGK0U2Y1BLMk85ZW1SMXJJZVp4V2xTL21Ed3VRblg5azNF?=
 =?utf-8?B?NHBobGN4RFVIelV5UFdrQ3k3Nmt2N1hDUEw2RVhydjdtK1ZpcTdZc3N5Vkds?=
 =?utf-8?B?QU9EVll5a0FhNlp5dnNvQi9lTDR3ejJUUnhPTDVMWFBEOUVaU1hhSjF0Z2xo?=
 =?utf-8?B?NkxhMGtUOXovVkxDaS9rMEpqYUwxMCtRa1J2WUNHeEZrNXo4MFNMa2k3Rk9M?=
 =?utf-8?B?Wis2QUFxbXdnc0dkSkJQSU1hQXA2ZHQ0S3VIYStEQWJRcU91a2NueE1McEdm?=
 =?utf-8?B?dWlUVjVKTVZOaFdrdzh3aXpIeXBVU3QwREJqR1FVMzZIV1VIZ3ZVWlVCRnQ0?=
 =?utf-8?B?a0t0MWVyZTJQWk9vVHNBcnErY0NxSUNNeU1iWUVaT2NYRDZ0QkRNcVJjKytG?=
 =?utf-8?B?M21Ra2tWM1RXK09TNk1XZWtxVTRBQlI1OWN3UGNQcTZtcE1RSzltZz09?=
X-Exchange-RoutingPolicyChecked:
	Rv5/cJ+60qsAjUai0jJRTqi2yptC6vMI+7CHQZfFd/GHvgFz6/6TeXUDIcB6dc5iH3BlMUY0UgW0035wJWwfFrBwscm4MyX6UUXc8BFkepMDokxcZHopARu89kMgrPW3NvDGFnBtFPQXYVnyNhShsW9a9oW4pr69j0R8EPdnj6D0B4CSAxAJanBJPipvk9fwjva/vgy8fcl9YY0hsCM0V3Fm1IlWGIDhI6vKwfCokJ+8GfFMNDrDqcS94/5mtaWEkneEwbsQwyMLs3dtG6+fOn4gMnoFQfCxGXISG4acqdaJECZhd8q9rw+EATG0qOMufrV97s8lV5v85d3oDRn3Pg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e8e941f-680b-4b99-610c-08df5b6c692d
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:08.9844
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K4vE3dqZu2v9VQLgBYfmpGjN8KVN3gvWVL5U8W4K/PKLSjL5Z1UiZCOcsewcl3z5xZ4A4PPC7DIYAMtlziiygqewUHhcbgFCG9dMJ5nv0Ek=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX/FbTQTfvGUTp
 i1IiOcWuJVs08aEaEpG3Z9DBGtV6MKB5fbeFHG2qRYpsPBw9zO0Da6Aqw0BGC61Em1pyOIaoTeZ
 xC8+MhmrjYhzZyXsYVugKJ714TLBf96xMf3MIrG7CPnFteYxB2AU+Nx2RpLTtFdabkk9EIAcy9r
 ZYrd5YuKE98SBSJ8osoLEzGttKFwC0NXqFdsCHipODn4aD7C34zacXmYNM82yj05CohJAUDDnpA
 cfQSW94hZAFu3O3RIY/h9olu4A5f5dLNX/1oN0+/w7sZ+gYt9sfdethKEylTb/IcubA0YeLa8Ib
 H3qXTZUA6XpD5Qr7cdSJ89IHA0TjpBm/1SNMSNvLJC/kJ5AWQGScP50SuvM6Uic5vGVH4sA1PBg
 8ZJI51XBiUO80xaliu+xn/lT8N0xsXC5Ak7LX5/eagnFg2m+lHQsTbRz7vEd26Gz16ZGA23PFlP
 6d1eY+wonxtayJV7ebA==
X-Authority-Analysis: v=2.4 cv=Cqsq4X4D c=1 sm=1 tr=0 ts=6b227dc6 cx=c_pps
 a=LPv6HZ59J3TLgKTE/qPS5w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=qFhF12O_sYedUf5YJfgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: MNA_9kY6oLmgWdgRhBymKCUPhYKoIdgz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0t4tC2DXtsOM
 sgKnQkoXObO77KdFvizOAzbhK1ayRKI7H/B0Z/JqbeSh1K5cN3LQJAyVLU105Rb4E1NSuuA10s0
 4cQa0n86dV6Z58COjF+Raiuxh70XRvv4iGquD4Q0Ct+P46xQ//1M
X-Proofpoint-GUID: MNA_9kY6oLmgWdgRhBymKCUPhYKoIdgz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 malwarescore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:22:55AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Don't use card->xxx_list_head
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  include/sound/soc-card.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
