Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467566;
	b=POcTsbhnNDqadtHq4L2RjHROE+Sa10peTWcXbViBPGCR9x0NlaxVz8QX/RojrOMuNrQF
	 nb8/Jm8XDebCix65VvnOTVOXRcstWQ/6yUeCuYjJ7texuGyjASqJReJYqAD1Il6adz2UD
	 3dt+okqyK0U1UyWq+IUeYmdukBbXpOgl/WUU4eHgKvqehIFTYzG2DOkDWHo+NtjAo+bw0
	 ntfW4rtZQnuzhr6Q2NXVVCFO3Qjzkdg7QJRlwgEb4KeXrxuMv4zbPALPdwQJfWZ3ykh+g
	 iuoyQ4kQJwaBDxBKngbDtWU9bDb25Ka1//MKVuEnB6TSYEB9zzo5n25ysecB88CsVgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467566;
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
	bh=2tNq14Q4SO/zVz35+lHlCwN5M6UIJrWhcQYS9k+IKKg=;
	b=o5KsPFtMbYEsxbWCrFr5PUyJxki6Tf9FG/90y97TBNXQe8KqAG8QQ7ugN0T5dSFT0kZ8
	 iwGRnWrL+v5CPIULKiKMYKtvKO/fZ2XKT3aEM+UKP7dMqGkvv/1ErhTU7+mCVlSUR1QYv
	 6Ow/DbZtq3ojv9nLF0SmQImm1fRSoqThh/uh6tff0vXV6RKnZVDjtGaqbgxNpsw449iAK
	 oNwodPk2QO5mxU5GUsAJyMZDBtlniiz/k/Awqky3tICdN8dsPE/rV9TE6TCu9NzMqxyrH
	 xiEi16k4KUslxbpNc55sDxw+U5WCRXXIaC3Tr4X2SjGe1ajWF7JGzWARus9ka0lrfOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YHPia6h7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.0
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011000.outbound.protection.outlook.com [52.101.125.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1530606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1530606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YHPia6h7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gOWgU6jVShUK3gMbopAlmcQ0fbHxg5+tYjlpwptW8l7yEfsURPq73ME6CYlUQJ3Hry1p8ZrL8NpeCsTT3gJZhM16HeofVDdXS4M18TtSBHSKDyoHHddqwovi5hAC0clNxsnegj31NP0nFGcS3/aFWGOHV47n58bcDm9l7E7andiRzIFko7PT5Cjcd5zZkJEygsLDufU8c/Tpn++pdnv8xvGyBNjdrsmTixAbz+GZQ/6aXqbQO5zdTskoPR/uoHkDwzcL3NopinIjXbwXEBLywZ3ednYzFlwOYwCNNx2Glg7y/+1m4k1a9/40PAefHoNYq51Y4UyqTU8cvTSLtSaYIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2tNq14Q4SO/zVz35+lHlCwN5M6UIJrWhcQYS9k+IKKg=;
 b=ad3aD2d1ZE5hO7hpbl7zSxR7YIVAFD4EF70WGh+sXAw55NF5CoF2DATKlWmyawDlBlVa/M9nmKXkdhvhbLfGxjVN525h2dllW+PojcX6LioQBSKq7BwlLJVlGYJL7alqpVzr4rPuO4boXfyLsMo5wkDT7v7mFUFaBOJU+7UGjCUxiPfJqdWckwC9Kl5YzAPh+PSKWJgRXNA+4Dz6N7I/bUlAUVCf1mHwZN/odwECGCf6AKJGvitFQ7aALnNjvkl2BCcCOCjeE/DWaTZdx+GLcLur/Pr3PB2c7NWfz/8yEtCh4ZUUO/1pgQcMUxGxlu7WHyYCsTxBSNmX933JkWN4tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2tNq14Q4SO/zVz35+lHlCwN5M6UIJrWhcQYS9k+IKKg=;
 b=YHPia6h7M8E7kbDV0CUam3Gptg0CrzlYGW8NTp8hniIhXVbctWRAGZ4yCCxHEwquHTWYpglZPs+MctTuo68uB9vBmXnh1slhoDVKekzZdWR1th+PzuzejGJteNjVM6xM9bclQvP17c2363Hcb8wA/e8VhHul0j81313DphoaJOY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSCPR01MB14727.jpnprd01.prod.outlook.com
 (2603:1096:604:3a8::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 00:32:42 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 00:32:42 +0000
Message-ID: <87ik0slpau.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Alvin =?ISO-8859-2?Q?=A9ipraga?= <alvin.sipraga@analog.com>
Cc: sashiko-reviews@lists.linux.dev,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH 11/26] ASoC: soc-card: add struct snd_soc_card_driver
In-Reply-To: <ayJ5DxLQRka3Joxq@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
	<87fqvxzwhz.wl-kuninori.morimoto.gx@renesas.com>
	<sashiko-outbox-272074@kernel.org>
	<ayJ5DxLQRka3Joxq@analog.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 17 Dec 2026 00:32:41 +0000
X-ClientProxiedBy: OS7PR01CA0315.jpnprd01.prod.outlook.com
 (2603:1096:604:26f::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OSCPR01MB14727:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cf45709-b551-48dd-57b8-08df5bd542fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|52116014|1800799024|366016|376014|18002099003|22082099003|38350700014|10067099003|261022105027099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|6133799003|4143699003|56012099006|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	tpyYxQMrwUReJmf6Nbp+n+ZI2d+p7BSy3QPraJoNhAQA76x52TbuNNDbmtBqVEVFXU+vVxvdTTj/DzUZsHwr0ZuCEYY7RiAAK//TW0D2/+109ooJnmS8TAKM1ZwIz3WsoV+Oa7vzNL5XpXkoddttkBdOAYWJqgmNrfA4+JkibMb/9CO3szITRIe4X7Djg+CtGIoV9Z25uKSI+2FbHyazkjvYRZooPQlXs6OVoHRa92jZdKYndYpQeQFq4p6mZybCHide5qa+e+lGU8dPf6bzQNd+EzLYblngXUCMLhflVHc9mEfRMsmXXH2GV3CFWwHjqfqLpNxl3PMh+BqPS9uZtZJvw5s3FZiPZ4bl6GDgwBoeiE1D5XugG+41LxeKhzkGxR31pt0qmwTP4ggIiXwa19qswDTpQMHx+fPdbQtYhL66Xpj/WzK/VYXPWOmYR6+PWa0kYgh0VI9u0M6QXb+1XPy2ulcbQdZwJPbnKXyiGDiBwwfRuD/xpv/mLu3WPBKvOmBh6xbb8WGVhypXu3m32VS2JMahx2e66R0vklmDyRL7QhVYatjIZAfnZyCpFCXh0Tcs3NMsxLtlGVLgo7TIkDg2GIrriRRo26WpgITx87+82JgZ7ZlMwx/HNsH1TMpLQIxPkm0Wpb1vFecRrS9e6vtJrjW4LUmQuQPr4N+EXaZcpzVz0tH0zYiYYNTFn8+tbpJRHEmL9Qbtmo5jE10kMg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(52116014)(1800799024)(366016)(376014)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(6133799003)(4143699003)(56012099006)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FmAreYQJeoFIxT6EyF+ebhMVRwyy9oPtX6GO3FSNk9IR1jw2QK/cDS54LXvF?=
 =?us-ascii?Q?SXsnkxcFQiIXb9VTDASr43QAHdA32dTQzIYW5h38ZVkBlTPV+zo2BG9W4Lpl?=
 =?us-ascii?Q?LclS/FinJ+PDGdHtaAsreBwaYr1wZhUieVQzGz4w/7WJo5jAvo/SnL/SBD5p?=
 =?us-ascii?Q?udA9mZgSgtpbdkJOe0Yctiyg0SaKhiyRFHY3enVOXjDBA9bHxa2ON+YVxIod?=
 =?us-ascii?Q?mf+sZEGCBqMPIFVzrUfatb8/Em3IwoRDrpi0VQ53ISwBtpUH+vROpWHwujZF?=
 =?us-ascii?Q?WcuDCwE4/MffVR1tszIkRjP7O0gW5NkOioUmX/om4LZDC2oVILB+ewwGc/kt?=
 =?us-ascii?Q?K1LSODGh3B4vmhT1LJBKxmS9MjshUJ28M1YHUQG1ldpS/KEiowOW8bPJ2C02?=
 =?us-ascii?Q?pewxox59XdFNGw0wVF6PJn23Romf9vuOxfQwf3aUIvRQUBt+mp/Iwtq/3KR3?=
 =?us-ascii?Q?SZkNUPZ4cwUGF4PHGpTnjLnwpzHRk+WXwlXu/X2QqhENkqS9fEsNYtkkOrIY?=
 =?us-ascii?Q?xPtAsj0RUAA+3YpO7MLGdBwMzcZlX0qTb33AyA1ssJzG14PoqNzlx+j80av5?=
 =?us-ascii?Q?aNt4jfH0a/OnI/zy87C9JuDauICTVNw3ZhXJtAqFgRru8bEdvWzIMhhXCHjU?=
 =?us-ascii?Q?00Hpc1P63TihG5NycU1WvVZhn4B6+e/kJ3T1wR9Z1L4nzy4XB8lrtMEpjp7A?=
 =?us-ascii?Q?7wSZrNOuXP8PWblYveEUIQQYUF3hNE+VIdsY5xDMxS9uvMF9vTWnw3ctqd5d?=
 =?us-ascii?Q?Y425oYtkc1KoV+2Ccqki84qotn0EpdfvCt9VVZ9i9Hi34nAsAa5PA2+/mD+c?=
 =?us-ascii?Q?c8of0jE+fvkNJraKJ2dTfiO0Jc3dYW9hSGsMnuwONlBiZN4GKnKhm1zeNOo1?=
 =?us-ascii?Q?fxqcFjmroXKWvyvlpepkhWt7DJNheqEyjBdVixEmf/isuNl1erT/ycDxHnIg?=
 =?us-ascii?Q?5oJ8OydWXroaxXZbEXXOSqICChw9on2ef/ReROZslzhe3W7elbQ/53c6QPRt?=
 =?us-ascii?Q?knXilDs/e771LVjfucxCNx6lGFZwtq/eMX9WhdM4qovPP7PJ1nSMjAECmyaO?=
 =?us-ascii?Q?f9P/tslIHFhD5TB07q4nhqQ7gf7LbRXPxn2eFcPX1rLNYG4QFgpRYhIuP4T9?=
 =?us-ascii?Q?7ywY/a7D0j8ZSZeMAfT0GjGbnyu/HuRlsN6pof2S2sSFYVYmXhbcJO/6C5Sv?=
 =?us-ascii?Q?rAThs5BmSKBXhumaUQqJ/afCQWKykwcFnGg7YLxxVHZIDcXzsw94mLTEsoz2?=
 =?us-ascii?Q?ihGGUSpwy541TaUyeHf+znN9S+vJnAQJesvmiFfmfG5tVvM1Geuw/mD0lzkx?=
 =?us-ascii?Q?Igo1uq7UbDcbB6mXzME5rlbQANsfXVIZSoGZfDlM2MF1JNlVRqxfLdPTEJ0y?=
 =?us-ascii?Q?he9WuUTAJxLCbrRV9JsOE+x7niV21bgeT2Ij4YbK52OUPgB1qMigHQdMj+Bk?=
 =?us-ascii?Q?17Paa32tvtszUKGee7vNS1/XhfPtND9e5oGY56V+FhTTA+93atmyPagwC9fp?=
 =?us-ascii?Q?/cSbdVcDrt3lEtAa3QLV3bt/2ja99zhNguPTOv3LVByTZa5zr7dFXItaHzmT?=
 =?us-ascii?Q?cPptjsHWRWf2fBH8rgDLnBnPgD8pSU3w22cFSbUzMa0MauMBFguq2oZ8Qwmk?=
 =?us-ascii?Q?QcAkt/YVJfGx1Ib5f6zbL4PTymQLQh6k3o3wCtTyLwkfbg7UToL3Yagr7i1u?=
 =?us-ascii?Q?f4b1rMM1WG6VDB5iKcYLjOklvcKVt6ou+jcsogt/BqbkUfbV9iiznzO/1SoF?=
 =?us-ascii?Q?DN/hQoF7un91FQeR/xobNr22cmZbz37y2rk/5WZNaEADQcOnMGiZ?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cf45709-b551-48dd-57b8-08df5bd542fe
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:32:42.2216
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L6V0r5PHb1Na4Mc2mgaLdbaHGOrQ40BklYo4SQ925K1PzZuZu3PqJJ7klM1x/k4dHM7AlYlAUAO96u9l3QxoKkhQ2Y60MDwlytnzbGQb+H65nmdw2c9xAfnuXHvPIUyB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14727


Hi Alvin

Thank you for your comment

> > > +	const struct snd_soc_dapm_route *of_dapm_routes;
> > > +	int num_of_dapm_routes;
> > > +	const char **of_ignore_suspend_widgets;
> > > +	int num_of_ignore_suspend_widgets;
> > 
> > [Severity: Low]
> > Should per-instance Device Tree and mutable fields such as
> > of_dapm_widgets, of_dapm_routes, and of_ignore_suspend_widgets live in
> > struct snd_soc_card_driver?
> > 
> > No machine driver accesses the six of_* fields directly.  They are
> > core-internal state allocated with devm_* against card->dev in soc-card.c
> > (e.g. snd_soc_card_of_parse_simple_widgets()), so moving them into the
> > public driver struct works against encapsulating struct snd_soc_card.
> > 
> > The core also overwrites controls and aux_dev with per-device devm
> > allocations (e.g. snd_soc_card_of_parse_aux_devs()) and mutates dai_link
> > entries in place during bind.  Unlike struct snd_soc_component_driver,
> > this prevents struct snd_soc_card_driver from being const or shared.
> 
> sashiko has a good point here. Unfortunately there are tons of machine
> drivers which are mutating a static struct snd_soc_card{}. Since they
> will have to get converted to use the new snd_soc_card_alloc() function
> anyway, it would also be a good opportunity to constify the driver
> struct.
> 
> So it seems better to me that the parser functions keep operating on the
> mutable snd_soc_card. Does that fit your plan?

I have tryed to makes driver to const, but noticed that many drivers
assemble each element in probe().
And, unfortunately I don't remember 100%, but if my memory was correct,
some driver updated the element after register...

Since everyone is assembling element in probe() anyway, moving only of_xxx
to card doesn't really value. It makes just code complicated, I think...

Thank you for your help !!

Best regards
---
Kuninori Morimoto
