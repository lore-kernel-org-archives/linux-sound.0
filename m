Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092635;
	b=dUmfy+K8NGs4UOk30BDEiPlbOk8fggABsT84X8b1Pqkb7ev0BASEHDUEvb9C/+yoruJm
	 ryx2om+3j2mriVCEfgPwCbNPaiQZmrrejGMdh5zxLhxApaj3UqEu9IW+xd0sXF8CEb1E9
	 ygzHonCqtMGCwXaQ7YPtduT3ZsNkowDJVxJ91e4D9iIDGecXmfQQo8+KdqhPABr421+8N
	 8he5k2TIvC1p/Jh3/IM4XaDMEKRgo0/+obQgk6X5cVeAc8JBcvphqmL5lNYm4dXLpwndc
	 WWG1ezvj5PDYrMmc0IV6bdkMNfCnw0w612Srjv2h8iX9rN6xtemFpQhGcnW7bvxUzyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092635;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tsMfwiusNUSOxnFOSme/CfPRZyHGYWnCOS5ZLEBtwKQ=;
	b=0S89eUCwjIPkdYagVoHxGfKMyPbG/01YGTdBKkmEx5Co7elYlX6TEYPPhKibSlIVBnsU
	 QD1ZA+k9adEFvnEtPM2qZEj/kEXf3Odt7Z+XTeTqUzaoga6BCVWage1AAOgRNhbNC+W6w
	 hDcC+7+tYB2jgC0RUL4XDkpPwnKXZNQcVnoUOgwx98WX5gY9T3//rgfYPmHaIZzrW0Yut
	 EQCC38OMwKXrQIcIBT91Ae/O4qYhqangk2op8vbqOqB8RN7XKtA1cQrc/mmWXNukjOwLW
	 w37jX7tGuNV8yewRyh9vlF2SHU2SIqziG/le30MDtkm5uTy9AZKiSAamXGUMGvqqj4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ofBhRoMw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C76606A320
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C76606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ofBhRoMw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h3vI3e+tUnYUQV096yDWcvwQFu42dSaAFU00XwagO9wnMYcv8ij7h5QB8WdrfVJx/qES546gFUc0PNBwYI2Y18GO2V2Ms1botF56SlBTPAMpnoBTqb+b3+LkbUINT1TE9LVgrD79dXbL/14MsvbTtMaF+Z3Pml28VT+69vyvIMtQOSDG/6v6+tEkKuafPgAskp6bY8rWGGw+3yAgHBkAk796bFGJ8WeXmIsiW+nnto12tStxBZsUfRYLn/46Hig3pILKX3zb0+bGcrSbCGvBjc5lY7XTr5eexptzP+He03ZmlB2V0gPCXs/D7MKilkrsZAissdVTX/tSuiNCXhf/0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tsMfwiusNUSOxnFOSme/CfPRZyHGYWnCOS5ZLEBtwKQ=;
 b=YSetRDg9ezQuupvf4t1QoR6KwavWTT6CvIUhtsio6Id0bSNU+cAcZCUjF+bESHmGM3yKunAtqYo8A9JpfUM9jZP35k+b3O3h155ar065G2ko4cpaXqgxw4leKonmYmo5r0YKuZEwtav0b77boHv1b3oY1w1eNo2XVEG4/PBoYntUgvykjA3mDmr9KMi8gElhzuPsNlTIlPqK/HtXWDtJsFQMr3zYRlq2ma71VdnMFGVqXwzNbFDBX+OFO+JgSpT9oGX6qo1TMOf8OAGKNA5hKuEZRN78UqLVb1yFlnt1wL8W58hYuMm0t3nd7/bd0CqAvvn5dGQO/HMjCuGewJpn4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tsMfwiusNUSOxnFOSme/CfPRZyHGYWnCOS5ZLEBtwKQ=;
 b=ofBhRoMwchoaRqyPdUKM6v0yXyv9UZKI9r3KaNrZ9rCHUOl1o4775+NV22bE3oOGmWyTJ67OzsNXvGuM+FnyAVYm0dRKIDb4qBade5Xl1an8THl65oDDqEWbhbokjJNlI2oiNTYhO/DcZXdk5WWfwgbv7uxVPDOjytfMCTTwtDQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TY4PR01MB13904.jpnprd01.prod.outlook.com
 (2603:1096:405:1fb::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:37:10 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:37:10 +0000
Message-ID: <878q29pvzd.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,	Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: Re: [PATCH v2 00/11] ASoC: rename DAI/Component list name
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Tue, 1 Dec 2026 02:37:10 +0000
X-ClientProxiedBy: OSTP286CA0071.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:226::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TY4PR01MB13904:EE_
X-MS-Office365-Filtering-Correlation-Id: 07c0369c-9463-45d3-ca1b-08df4f540001
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|38350700014|56012099006|261028144727099003|261026140227099003|261022105027099003|10067099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	IX5CXJPoguB9LCeJozy7L1dwUHw0rRFtIfKmz+/6pOda8SRWdR9etsl8zfJT/6Asthg0Hrp23XH+7cWNDTtye/bbOHjihdV5RvZwi9mQSWYLnv45sWAIpjtgBM4VmmNe+LZxwBucvLNLiELodpBGfMUulYiVuzH2RloLRVCdGSoXRtcq+aV/shz/x93iQz3v0VEAZ7h+JvlGV924+32JhfoR2quFTc2B4LolK6L0m9zTzjZsQvv8hZy+wWE45QRFzMyefmKnfjTfrUQSnA4x4/TMFZBDe/v7bAoamZ2EkSBfQYoWcLXz5KUzVKylLGr5Ly+raOhxUU6r+O70GkHoh65bvc5NpkA2fj6gpunUSst8sOujE5vdJpw15YzfJdK+bFB1teT7EfJ0oH4IhY2RO5WyWLgHvTYfWlWttaLZE6X43Rej1g18+gAi3MWaATD9wypzn1L16Irn540bRJnJMPApIhAY37oBpNZ82nJoIUOYosIBHyQZ3eSRZ0fYw4zLCeH5dSa8rAf8LAC0blYy/HNBaU9cY3TaxZnsxZhLrk6ElaATroFg6tNT2m+kf4axYsow3FewQaVRIT93EQ9l5rsXeUHEszlUE9KUzxOxaqhpWr2bsY3V6rLlgCgOaEyl8FYABwyM3hmrJBvNUTVWHoS7yocmfquh3wfc7T+i3PPOxEL/YMxvG0h++CjJrfew4qdZW4OKhAzU07E5tz6I/fIZr6pZu8RKBACAKA1MgWM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(38350700014)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cmMSpI/NXoezpAB9YXJe4ixrLUJi3QCmzoFfaizq8RwBDdpFA8EVg/lHcNGn?=
 =?us-ascii?Q?lFnKXsjsU7uuBz67g4bm6hQKN1DeLzxNGGtLA8lV1xHH6/kKkLmXzuoi+fZh?=
 =?us-ascii?Q?q94k0POhJJNbYNGsbVjiTZ1jLaW539KJguYcOWqcUWdEz/4/lhkmqr/jJdRQ?=
 =?us-ascii?Q?qmUZ50R3hrbdTTCyCmATFDYTwo8GcZVn354Lp9sWSJkZmvschiHdA4uBRV7e?=
 =?us-ascii?Q?y+3cvS2qdkZO1rDIVs6L3KumigpY4Y4CGCcwJP+xVHNlQV0Jrv5aOw748wGV?=
 =?us-ascii?Q?8DpDmDF7fo2DWWmc7ih7kefsjaAXB/E8ZQ7ECwee1Atlc4u5bY4HISp4HbPU?=
 =?us-ascii?Q?5XQq4JJ9e4jLBoWUNavWJWVYlJCMg6PbQugCSK5mCoWIkRJtMG1tojyxq6fa?=
 =?us-ascii?Q?LekVJe6lS6qGtyKbd+QX2oaa+mx/OSV8Ml+mSnQvGKAmKuug8tPTR1ZSZcqw?=
 =?us-ascii?Q?wszZ3EgaXhKN0sOdJ3/DHoCnj3yX6Gg1RSsJkvY3wk+6Ji02huMIBFniEMKy?=
 =?us-ascii?Q?BmGc2B4I1+W6GVQxQfpNoCz4wz58M6KqfNX0wpm5yXkDBOuZbGq2bIpEMz5F?=
 =?us-ascii?Q?T1YuIDQcIX2nTysEgYp7cAJNubVgHvBdq1GAHgDA75HcH6jFwtILHBMKVCw6?=
 =?us-ascii?Q?ZfyXMLtpSis66rm6/ac4rcmMC9ZXeeBbZn4SxWf3zWQNIi6MNYRwBXjQgv+s?=
 =?us-ascii?Q?TzDHbR188jXytMkMDMy0ZpNk3QwqbJs6RMHL7lsgVPUBUG4Oa0a0iWjK7aX6?=
 =?us-ascii?Q?z4bX4l1r17rngzQrVkB7+VdlFYSeYmkUWw7xjRWyPlbvTI0gsSKSR3x6/bdo?=
 =?us-ascii?Q?eM04xUArp0/xmprnDTRtTLYbkLYhue4MvA5F53GuouYORaLQA+dTxMuiyLMm?=
 =?us-ascii?Q?reHUdCqqll2qYGWy23fLfLKUzPYsdTzhVS+sSEso59lIbzcag0hew88FrYvS?=
 =?us-ascii?Q?pXcBKEeeeYM0fjN9ayQfxGwToyAwxU2TiN0L2D9pzxQxb2g0JV4kKRPBQvqK?=
 =?us-ascii?Q?0txsJ9Q0k/k8tDsudZiP11E/p/26zN24qjYGucyIZVQoErMWIXBeTrOCN8Ed?=
 =?us-ascii?Q?qjQYZjtNm7ycLa1TaEMWgb4dDWFEcLYOKTWwvXfUe4zlJObeF34ztqz82RkO?=
 =?us-ascii?Q?3cd/jTV5lwlBCYhUtEznXveRebZs3yyoZSjAqE9jYcwAdTm25S3sNbxfGWwz?=
 =?us-ascii?Q?pIwgHj8+IbYrx0VHM0mWNu2uE1o8JPLw7MGOKOSJYjL0KlJCXlwD4YlRwTDg?=
 =?us-ascii?Q?xQohEUvaX98Jbgy1HhJLLiNPMBUFetXV/bi53qSJ8/PruwOHFS9o8WBeHdiQ?=
 =?us-ascii?Q?s5xFc4cfiLcoEEMtJj3KhkXjtJjA45kfPS24uNMP7sEpepNyzWwVCWcKTjzP?=
 =?us-ascii?Q?w38GA2Yq77dkN73kDHD2z2n2omjNGfyMafGk0h6O2RdjFrf4vbcUu81zSF2l?=
 =?us-ascii?Q?pE2gOLBWK0EzhaPkhJGz8bFCnrepsNfN1vu6Q0CumUoHHbQHahdEzDmuHp5g?=
 =?us-ascii?Q?Qt8chzJPxkbeSUTFPgkTbcBFwd3ZRV39l68di+MkWcaIh99EWw77zAP/965j?=
 =?us-ascii?Q?Q/27vIktdiRNnlAkkf9+xvKfhuc0YpifPmvCRB5Fiqv7Nu9KzaZOr85yADzR?=
 =?us-ascii?Q?OQKayMAtR44SEugAaPG2I+ZaYUH9XVkCOHHDkbgi+N21I+zAdWkVUtdJD++o?=
 =?us-ascii?Q?oaxqSb6ZJ6WLCHBQMfXd4MgrVrC0jdgQp9h9cZBCUzYOFH3V5sqvZC/FS635?=
 =?us-ascii?Q?7bfWQ4yZR05kUSoD1RJLSQGiE4mJC829I1IG8GaAcTvNjIpbf8pL?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07c0369c-9463-45d3-ca1b-08df4f540001
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:37:10.6612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hnBCFdEd8js76BbyW4exIzSFjym3rm+ledmL/RzPCihHPk/9xSMZhWXjMTNlAawbVrYbYOKpcWhJwWRxczXJFItKdM0r8EqbQR+JATwDVnRIfnGruEhrqtwM0pPslOwS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB13904


Hi Mark, again

> v1 -> v2
> 	- add Reviewed-by from Alvin
> 	- tidyup git-log "darty" -> "dirty" [11/11]
> 	- based on latest asoc/for-7.5 branch

rename "unbind_list" to "unbound_list"

Thank you for your help !!

Best regards
---
Kuninori Morimoto
