Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797384261;
	b=mocfRLSI4YF5dVZTsCee78nNV/EZANwxhFZexErlt7xUR844LGtZuP2zD4NBXXDg+NMq
	 YLXcjBTm5JhPaeugMqKW0ppeavc38T1rEr1YhG9z3JQoX7tQuvg6A7zwBNhXC3WSk4EZJ
	 8X6kL22pMnAVE7Y2c9xNbPFO/Gy1ZWxewWGQASrT8Y0artQRlcA9vLx+fgdeRhz2iSZ+u
	 GposRyhZlike6PkdJmtBDIrTt4aDzkdVIoFgjiT+RIjrtnj51vYfTMv8Q/Tzbw8+/odjc
	 IkuOEOvGny10e17vV+bW5kpjzp9OIJ/xr8Emy7QDUUyvBh5/jbhbm609P5my/FOENhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384261;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kAibE3OmE3QtBqJUEK5H4OYI+6Wrt0tdq1S11yTK5V0=;
	b=bn7JK7pewRfNZ62ITjkk/XTa3kd51C1CN7soHQiVLXiL2IJt5nSk/KzuaMq3av8RNFs2
	 zuZpo9ORYVcpaiwTfxX5c/Ok3iZZOiTOQ2wHJBCwrk5Y34bwGXKMjDVt4mTlp5u1hIp+h
	 IJbtKaFMaYu7iFKm+57nMU/Dca/vm//qIJxptLKemz2PjWoOrZC370KLsBPfvD/E/+vxE
	 e2XIoxATBfG5riXJAyMfkIQfewSwLEUkZ3/kRyE4NkHXo8APN438rGVwPTg3KY/KgNEFp
	 P/m1DPZFGp80YuWzKWtIeuH8RTM+3w33SwXlXgc82Q2P9M2/7Rcf0iJADdEJRhS0ppA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=F5J5pgCC;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=egGZyQZ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B48A606A31D;
	Wed, 16 Dec 2026 01:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B48A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=F5J5pgCC;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=egGZyQZ6
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHB7n1635389;
	Tue, 15 Dec 2026 20:24:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=kAibE3OmE3QtBqJUEK5H4OYI+6Wrt0tdq1S11yTK5V0=; b=F5J5pgC
	ClWvF3WgyY5Du0S6I2ubZuS888T/gF2qsX1jA4kKUz9FIlIJbbUOuc+Blp9TSYFn
	HD5cWwds/rLqGUjQKnFUvJSJ7iK8gsmNDeM4LiddLwOkAQZGqvKchvi1bhZ5p5f0
	aSRJKL2x1yvdd8jjEIeBxVVb6r6eFgMYgOvKzlIhfCdm6zoJunnp6eKW2+IWxwG7
	o1EuMh3vXG8OMKlnFSTFkUJmT6/TwUCd4M5M3F+P9RBSeTeuy5bM7sX+RhTqTDkr
	WDKUAzvB1ijPEJNTws3b4TV/bj3LKq20Ay9nFd6XYTdN4NyUwjR+914Y1ql9SyAB
	eme2MrJUARRtlFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=kAibE
	3OmE3QtBqJUEK5H4OYI+6Wrt0tdq1S11yTK5V0=; b=egGZyQZ6bdaidjpkGfeS2
	+bPiq1QbncWlFdCeHLFIwmN3cC/xwFoxDsk1q0WLMWcOM66dirP3dUiwzsVJ9glQ
	TIRyL8t/vI6d4/aI/RJf0TvAmfoEM9pLOyU9YKEQ0rOMgyEc8tkd4tljTBQ6brFt
	+qmnU2phJUOon2LpFQcW1uIyobwgbsrzEyhsYT7mGN0RAczsU/Ip7tmQbdLPi+ui
	TGaHnXEzGQv4hEUR6iX6YPYurBsrLWnAfzfS3rjMqszwhmKQRsgzs5Tlbgnn9J7n
	6PS5sRX55552P7Ihva0YWZg/1oLj85FQFa0If+u0ElgScklToSBDRoRDUptXiV9o
	Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012021.outbound.protection.outlook.com [52.101.53.21])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkaxp1gx3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 20:24:10 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZWetgfXMDozH+qO5ktOWaYp7YCRbJYq2diLEiotonhAJSgSKoDt5ZEZ2QoCLOerTzMzDsR+tbtqRwlmoYh3iPMCOye9RGHt/7KOantUUcJi3uDQSYVdfZe3Z/KI/mC4pM5VhbDjwF3gajd+lXvDCjGi6eGveSAStgTKmOXQmF1Od0GUC4pY9y2X+p0brbzziVbiaVqeMCINDGrwTNRD4y1RY08nQh3DFvklEm7txa53UGE6J+EMMOBhETpez6qF714KBzwmKtnwGP00hhZfJtOJXYjZpZwy/Ovv4SV+rwZEBpgBzg02ecS6QkPZqVnJf9i2AAFEnk82sU8GdUs6GAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kAibE3OmE3QtBqJUEK5H4OYI+6Wrt0tdq1S11yTK5V0=;
 b=jCARh0705C4Q+NdrFa8W+pSS4ZPAnjPPgl/lSYBtrwQlrDlKrj+xZp+fg+G5kzM5tCGIq1riKPnv1zNLQarPDS9kuKfnCim32tEgyZDoz1QXjQoJsc03tEZ8tsc5oxzPL5a1kEOGRgAMjW+3ytIM8OgySI5BRVI44cIgv4eCNOXc92LHFiYInKJQvbo2O3XxNyOsQd1oFtaLxbLtlIYHF/xK+vUjSVpQn/DP9NEGg+yuh2XAtRvjidk0NamDKuIIQoi7SmF8YCMdF3w6EqWqyUWmCAVULqAH2Qf075Bi7D973zeWcGoaZXSiX04Ui+4mQolGsFuoqgcplKz6/WJiEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by CH1PR03MB8141.namprd03.prod.outlook.com (2603:10b6:610:2b1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 01:24:05 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 01:24:05 +0000
Date: Wed, 16 Dec 2026 02:24:02 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Maxime Ripard <mripard@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: hdmi-codec: use the parameters of the backend
 in prepare()
Message-ID: <ayHngN2SDWemQoQL@analog.com>
References: <20261215-hdmi-codec-rate-v2-1-6c007e728bbb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-hdmi-codec-rate-v2-1-6c007e728bbb@oss.qualcomm.com>
X-ClientProxiedBy: AM0P190CA0027.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::37) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|CH1PR03MB8141:EE_
X-MS-Office365-Filtering-Correlation-Id: 605af186-0a69-4a99-34f7-08df5b134692
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261022075727099003|261026121527099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	fhiFhqZe39ROhTKmkc4fSLjccKTRtfgvmT6qYDrcC8UcGJecCjNsGLR8qb+htIYcxCy2m4WqI5P6HfGeFub+JIAinAxHrEgwObT1MOefAg1xcxYtI7UwzHHM9zDpbns05jjzZ3KrX3J1TfjpO2Brrv65XRROaIi/Zz+AF47G6KtKo5KiHdbzOvXAYpbGNUMfQ/ZFr1MvXoZxrKiIroorMWfkP9sd9KusZVWsvuQvrqKHZjX+lNOYeYsuo03CUquUETPLxWWUQ/+3uXxrCOhaZNPDKJY4A1SdAR+G4TOWiAcWKJxHxqIwp3zFsvG7z+46NEQRLwR6JDXab6jctyckCB7x8mfB9y86BhHOjdqn7xM04HmYcCGin7FcHQJdsAalcR0t8Z4/5EGShvgc9QlgND0NPHVNIetZbpOBSGCymuT9l5tJxvyFpMOuuMo6pPwUGIPdRToSjucn3ithw7xUy85vyPBOEtxwWinouVhk6sdY+d+HLXGv90ROnBd84TFCkvQGG8phpUI6XqeFAH2zP0VK7nGYroWJTxcfoz/NLwYmG4GG9zFHoiMemmeWActAR6XggrKw8Y7y9ntld8lElOafpNWxtWzNR/c3HYyR6LHAeFFOwA86OLpVdOQA6RnFP3qPYX+Ob8ue/z7M9ikZ/7tCWJ1DOihf59jsgm9pSJA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WXcwU2l3V3JPOURoMWJGcXpJMkF4ek42U3VOQVJqdUNPVXNucFhpMURhZWpC?=
 =?utf-8?B?eklzNG1JdmFiSWNkSDBVOTQ4Z1M0M2ppcmhzaU8reituNTJueVZ4bTduZE5I?=
 =?utf-8?B?cGkwOERrVnF3RnpwaUZieHNUMkhkS1dOQlVtYzNXcmsxTzUvbDU0c0g1alRx?=
 =?utf-8?B?MEVjUTErL1dFQklyQVZ5LzlTay9waklHUnRqRUMwZmk5Y211Sm5tbEkrai9V?=
 =?utf-8?B?ck1Db0NicjRWUlFzU1N4WWFqYkVHNzlQT2ZSazhRU1hUSnh1NU9zRlVEODdW?=
 =?utf-8?B?ckRqbHRrUTRxK1c5QlZia0ppc3N2OExPeGJTNUo5by9iNTYxajl2K0VodHVu?=
 =?utf-8?B?RC9LNWZrZk9jcUpQNWQrNmphRFJEaVNwYk5ESmZmRWY5cG15anI2QldQdUVq?=
 =?utf-8?B?VjZzMFkxeWY5Q0dKbGRpZ0hMRnhvZGYwZlJCTVlhL1J3Zk11SDRrVlNSM21x?=
 =?utf-8?B?bWpEc0taZkx5L1VIYUNRUWQxZUF0Y0pybFc4dzdQMXliOEluU0xtRXhLV2xw?=
 =?utf-8?B?enBwT0NydjNEMWRhU21nQXg3aCtyZzR1a2syMGZ6Z2NOYmMrTUg4YmR6UzBW?=
 =?utf-8?B?ZytYNTJ0NGpqMmNrYlpvMSswTytVOFZQK04rOFU2VTZDc0MrYXpOcUVUR2xE?=
 =?utf-8?B?eThiR0FEeHhTVDFZNTJKRUZCc3I2RzNtQUEvY3lYL1VTUFdGcWFVQ1hkV2NB?=
 =?utf-8?B?dFRoYU1qaEJwdUZJdDgxMXBJVkc5NW1oU3BPKzYxZmRkNlpRZWgrbWZ1LzJj?=
 =?utf-8?B?YXl3MEJGMU9uYys1ajdWaWxhTHE4TXpXcW1nb3lub2VYTDVGblQycmR4aXNp?=
 =?utf-8?B?TlVhQXJmcUJzTFVyTlFtWDJYdHJORUd1aElRNW1iYmxKbWVWR0h6NDlRV3lP?=
 =?utf-8?B?SzBma1A4Y3J0OEh3b25yRUFqT1Brd3lyZTE3SFRRN0taUlJxQUhEanR3S1R0?=
 =?utf-8?B?cHNrcEI3NytQTGZJOGxrM0tvcWpvRWxpb0YwVCtIaXp2VVZlWXBnRWkrSnNI?=
 =?utf-8?B?VzQ4SCtGOFdUOTdtSmtxY2IrSk1VV0VyVkVKb3ZuempqVVIvVlJXYU8rSjZB?=
 =?utf-8?B?d0hRRWhDaXpLYjBGQmVqZWJJVUZyMStiNUtLbTBycWgwSkd5amhTa3E3b2NC?=
 =?utf-8?B?SWRoaFliNzQzai91T3RGZHgxVm1UWVc3MVMrMllxenYrMmc4Unc1R2diZEhp?=
 =?utf-8?B?dWRFTDEzQjdVV2tYWHF2c2RVMUdoK0dzUVZuem9sWHdGaXZMbEs2eFY1SU1I?=
 =?utf-8?B?RGZ6TTR3cVR6NFpjeTFXRkxFZVhWb0RwMGUyUGxIWFB3Q2RVYVVvakZIQ1k1?=
 =?utf-8?B?MS9hSmUzczU4WUIxZ0NKWmtRUG5iODlkdXdlUFpSRy9ScmltOWlaUndvdFZk?=
 =?utf-8?B?WGJtMGJZU1RkRzE2ckR6TFlxSEZrakhPZlBQelNvOURGcjBURkpZQnE2TTJJ?=
 =?utf-8?B?d3lSN2R5alN4dFAyUEV3SXZhSjRwMmI4aTVnSVVwODZIZ2Y5Z1BqSGVMM0xv?=
 =?utf-8?B?UlN3aTNnN01tTmNNazc1Q3E3c2grYU1MMmJ0SFNkazJybkhSb0JRcGNnWVJT?=
 =?utf-8?B?c0g5WFZvWlVPNm54bVZVTm1JUnpxODdTU2ZhRUNhb0FvY2dFS2ZnRFhJWDVN?=
 =?utf-8?B?bGlpQkI1SnVDeTNZK0JpVTg2RWZ5TlFYWWdlbjNyeDJ1bXE2RTRNZ0J4SjRL?=
 =?utf-8?B?SlYyWWRqWkx0YzhlbUhjRkdmby9nUjF2ZDlFbC8wSzd0Y3h4RlhJekNHSFFX?=
 =?utf-8?B?R2V3UzgxQjlPMnRQQUlTMXRQTlhVUTN3WlNYMFhkOWdYUEkrN0tsTDliTXQ4?=
 =?utf-8?B?ZmxSYmI1MzlDZ2dzTGNIcEN4Vmg2aSsrdmpPbkRmWU1IZzdGZ01YWlJucGo2?=
 =?utf-8?B?TW9ncTE3T2NzNnJuaFlDRjI5cGFHLzRMajRUN2tUYjlvU3E3QjRyVm5rNGVa?=
 =?utf-8?B?U0hXV2RFeS83SzBhMVMyWVBvUDIva2oyS0JhYkliMUJ4ZVRUUVVodW1yaFMr?=
 =?utf-8?B?ZGVhd3Bvck83UHdNZ3dxNjN4SEw2SlJ2RndESi9ZVzVEQ0EvQVNlUHJ2RlpO?=
 =?utf-8?B?WXgrK21DYkRzOG5ycnd3SkdBVSs4eFNvb2pORVhIL2thK09xdE9rZWFKSUJX?=
 =?utf-8?B?OWJCK0RuandIRlpreU9yUThkT1ZnL0JzWVBmdFEwRnliNi9WdHZQaTVuajRn?=
 =?utf-8?B?VlJCNy9tOW5YbWI3UnU3VWl1Yk1PT2MxbVZMVmJ2Y1Y4TnNTUmhkMWRTUDlO?=
 =?utf-8?B?bEE4WTQyMFYxaXlpUkZ1S0Uwd3Z6T05wZDJJdnUzaVl5VzNRRGZ4UHF4R3Rh?=
 =?utf-8?B?dUR4MU5SeVkzZTMzUFlGR24rVXVjYU0zMmwyOEphUk5pRVBtUlJSZz09?=
X-Exchange-RoutingPolicyChecked:
	GNqOk/iTsC7rrt+KXVGU/CtdgvA8WDDFjBDWKIpAqc7dsg6zgCGtFkpQOuttZmPcl3KawkEeIH8AEBVreAiiaw6T7PqPCdb0ySwMgkwl+ysJ9eX6s0CQHqixCvWD8wB/u5h4iniMoefuk+WUUZLNmEaXlDfhmDQsW9lbnb5Y1Ka+b5GuFrByEV/ccptdARB5TSrzTRisQ+YxJUMg6h6BbnVlMMtMOxbHjzhQ8wOuacaaR/G6IKoRz8g5JFUrrfUjiQj4jE/o0UN+3xccYgcDSxHS0P7SoIEVzl30ogUnFouSEB5mj36mgek/uMQVCyJJGP0NjXpO/0MnRzYDAoxW+A==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 605af186-0a69-4a99-34f7-08df5b134692
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:24:05.7903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YLfGhxq7bmnb3il44CPc8dKx2z/dsQPKHjOAYBJNyT0flRfHgp6cnrQLtUOKMLUM5mn/4+HwTmVm6D95A1Lsg/e9dk+RrIdoEc+7ww2sfrU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR03MB8141
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNSBTYWx0ZWRfX9MENECAFTbDv
 Y6uILCtJ1n+X5wLljiraCKkwTsE2RJKZ4EtYDLFFfY9LxoZpeytxNqwHMI+uintGBVl0kllffHj
 Hk93KUOSTzCZKwaQKo6B3EoTFSd5u2ssfhGWveaHpCbSFQqBcJ9L
X-Proofpoint-ORIG-GUID: Mv9ZTMMhX8Y_Brd4TV90m7EGNW6XeiXL
X-Proofpoint-GUID: Mv9ZTMMhX8Y_Brd4TV90m7EGNW6XeiXL
X-Authority-Analysis: v=2.4 cv=KMnPn1Fo c=1 sm=1 tr=0 ts=6b21e83a cx=c_pps
 a=oYvfaNmKcCZhiE/ts8qH8g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=EUspDBNiAAAA:8 a=gAnH3GRIAAAA:8 a=8RWjUB4cUmOfNJoIJOQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNSBTYWx0ZWRfX13ekANa57dUR
 2f/cGaHZR5zX6bEw3hAxlUjQuW7LHQqr4ZTyguo58AuIDZgU8LmqFTxDcNbVaumHlqEQv9f3CfD
 EcBvu92fjFvsMUYKlV0KOtD/lN7PERCMVj4FLpYDjq4FgoQWdqmmM0sckUQBF3xTsCLfB1QJ6va
 wYAD9wSX8TZkKEa17DL6FzYo9y+BEgCTZtjOfIqkOM1GVzn/xswzU3q2unlVWOKa7EbH2GETMU7
 bIuPj0Mf8gAxzyO+3J1ZFamkno1Lewoe8fzpLSpcW2Hi7WkmLPF/4Wp6dYE78wZbSlMTbH06ydB
 be+5kovECM5HlREI4BfXfAd4Y0eqXKn70q8y3PF/2EjgbckWx0klcqckd9uT9SR1PpzeWjCF11U
 6YtXNOPlCgC//XcWS+c7A2z4Tvi0PN6VB4aYLruOljtp8OiMR6MBGKQQ7iWoxZ3dsXSBds8zWXB
 uLJJaU3jA7Zu898YwqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1011 priorityscore=1501 phishscore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160005

On Tue, Dec 15, 2026 at 05:31:16PM +0200, Dmitry Baryshkov wrote:
> Qualcomm DB820c plays everything but 48 kHz at a wrong speed over HDMI:
> 32 kHz streams at 21.3 kHz, and 96 kHz streams at 192 kHz. The ADSP
> converts all streams to the 48 kHz of the backend, but the HDMI
> controller gets set up for the rate of the frontend.
> 
> With DPCM, the parameters of the frontend and the backend can differ by
> design, here the ADSP converts between them. But the substream of the
> backend shares the runtime of the frontend, and hdmi_codec_prepare()
> takes the rate, format and channels from there. The fixed up parameters
> of the backend are only passed to hw_params().
> 
> For a backend, take them from the DPCM state of its runtime instead,
> which is updated on each hw_params() call of the frontend, also when the
> backend's own hw_params() is skipped.
> 
> Fixes: 2fef64eec23a ("ASoC: hdmi-codec: Add a prepare hook")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

As mentioned in reply to v1 there could be some more general changes
introduced to avoid workarounds like this, but as far as a bugfix goes,
I don't see any better options.

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>
