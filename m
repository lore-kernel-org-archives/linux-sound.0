Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797806729;
	b=BSTBSqAMiHF9bHBOwFdcGIcnqUpcWgdDTlj72tNUPUBM/XypxlixAztXRSNQKqyG4FyL
	 NHoPDoLaOjCXU0BdExAzAqnCS/1xzB0zfTCzKWV9FaYA6tf4FNcJ2BSraGonBDXUl5Wmg
	 Ov60CLksjAyDWTScxbH0bDM6qPYVCMgE42D5FTv5bnyuYy7PKpuCV4W9TPEm6iviXU+Bd
	 yMRfjD4vPw8J+u7f13SSqUfCor0cTccRQbd45YfvPKf8bSw/8afVw7PQL4HfU5HagLacd
	 /0+e9LVwBpg4kh/q/2YpmmG8ch9DI3R+yqs4ok/n0uEFgI8FwQUSxT2auXHWyaNxO6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806729;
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
	bh=Ojrn4aImJpXBy8mRQmZUb2XNJLwo9rcuUw8z/kPJ1tQ=;
	b=0RVeNzJeSUbuxCYCYu5dwhN8drBd5DpdaqLHNOZIegaf4/6IPl/kOGXXt1STEWarjq8q
	 1WlqarxWxCFIBqw0Luf/vgTG5Srz6KVRso1ihfwa/qNhKu1d1sV6OAzjHB0PHxwAQucgN
	 QA/ULOvJT8C9khIxqZZ+TEq9XGbz62CXTrvGQkmg/8KTIjUP3J/IQOQ70gUq0Txw9PQVe
	 YvnO78fHdw2QUnnVc0Q1Is8BsuRDRc8Oapu9eK1eP0mb8gYb/HdeDb/PK1PHksuZcFijK
	 8B/2Eyyr1w+d7UnvJMiF1SEbOPl3JG34nj6vcA03g8dnnuJDyh1Fr2ad9FElcpqL8lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="TE1z/3ES";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.8
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011008.outbound.protection.outlook.com [52.101.125.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC28606A687;
	Sun, 20 Dec 2026 22:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC28606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=TE1z/3ES
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oakwmoCUZCd1IyuImHQBgm5GRYHRn299dchdi/peVsp7xVc6sNotTEVXQopXBwJaAYSIIq7mpdJcksoeyY8qSlqsn0HY3gGeWWBFEWbEq7vyNFZzWO9Vyv9FiGJEzY9Lpb75p38h+g3GWnbmoNIvGxwbOSROstbt9x3Q9HUFQmWNQX+9FLHGTcRwDDseFf82endndVSn1ekP0DyxNAePZWOEJ0OrjDBR/k8vcjbv5CsMvd2o9ocK1+6Ai6TQ/Iq1IHbFlj5K4XRgP6oRTdRTVEqC0C+B1ckBgDiGLpTW9FHVOJuXAfnQ0trNQTh1aQUZqvt7WEIQ9GKKXA0ktdACzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ojrn4aImJpXBy8mRQmZUb2XNJLwo9rcuUw8z/kPJ1tQ=;
 b=GhcKsqiEFMhJ5laFV+viUTDcMdKPxdX9pudyjGRVC6GrfCmvKejtyb8nhf6MEh155lTcs7f15byYggVaJCYc5m5+YjrICz4xDnWN7jz1aP3k1EWSZ9a7piejvpKansXxbGP5IuFzffTd5Qjrv5hhfdjSgL3k3iC/JZgfEqSOuyYmjSTuPeiDq6mFEqZ+Fx9iAXSPzJ9Q5FPzDW8SRhO1TK/ztAmbvCuSO/iLaGc3hEjS7lBJflglljUbYYeofgylj/r0FyGtkJaYWc8L/zNTwjCu38KfLQIVu/+rHmFB81oju6JOs1anOrCc0AlnCjIGLw6aWkGDLKdRlAZf8fDtsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ojrn4aImJpXBy8mRQmZUb2XNJLwo9rcuUw8z/kPJ1tQ=;
 b=TE1z/3ES4QyqKNSRK0lBIEIDPTSjUG1yQJNJJ0cfF7UNQ15RzrbGsY6MT6JWARh7Pd41sHug1eaipOeeHsRLu5E1Kl6iPmRFgMBnDwvjTUy3QH7ymz9vJjoycT/lcesLl5oNy3NWIhwXNWBy2DZhuIkTwcgexfmUkth/V3p1cv4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB13420.jpnprd01.prod.outlook.com
 (2603:1096:405:1c9::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 22:45:24 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 22:45:24 +0000
Message-ID: <875wwnd119.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: broonie@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	patches@opensource.cirrus.com
Subject: Re: [PATCH v2] ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind
In-Reply-To: <20261217163525.2581664-1-rf@opensource.cirrus.com>
References: <20261217163525.2581664-1-rf@opensource.cirrus.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Sun, 20 Dec 2026 22:45:23 +0000
X-ClientProxiedBy: OSTP286CA0106.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:225::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB13420:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d53bbfa-eb50-412e-2944-08df5eeaef45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|23010399003|1800799024|366016|11063799006|56012099006|38350700014|22082099003|18002099003|3023799007|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	CMQuOAG8EiZiqzD/inzM/jReel0KPHEPIngPwgxVa4BKsF9NlHFDOpKrSkrpU9sJ3ctNT2RllQAe2jxogz/R/MdxJMtWjX3VKW/htn2bFoBaZEohj3LQjphewkOYAFYd1OwWq1/E42KVSLMNOf+b5eWaxBXcqUsneOy/wACs3MnJQm2xmSDI/3AuCrjpO3LlgAv0qbg8qFQXNTZ3SCgr75uzmp+pYx9/+hAYAlBUNvJMQ1xSc7hGnMMrulv5r0PiqcFiF59C70XhjuqQw82+FC4lf1iDwWqMtB07kZqb5N4wLOr5yoWrsnufwMTuYfdy8GH0cpm9qwxOMR6yEL0K3meAgXuwzHah3XNjGpZYY5ZdzHrAeZhpNTeU85oHBMWkvX/EAsMeuhsPZN5EMt5TiiPfEkbhW8e3P14lkvrZzWHhKBNN/meAe0CtTrAyJf3wDybNaAXz4edf1ATHrSBvRoWxLwg4CAnBabL8Wm4s+GO7KKPoERma/xF0YBHN75fs2yrX837FCqDVA58iTEGlNlU9pNlbZ/jwubRj81m7Opnp093NCBX00fhWy4kosrAldr5l6xI2Zy5ahSOXnGHFLcZYcK+EwIy6HR0ekQMITEHTuUl4mU+7nAHDvWwsftGwWOgX1r7QuDyGcM1llWkepa8vF7WHXVAArNE1AGOKhA+KkE0+k1Dn1XrCOAClSzmq0xvzsla9+BFMqdyTbNf6SV2r7/KU2Oegu+5j8BJgvYo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(38350700014)(22082099003)(18002099003)(3023799007)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ot6s22sVgneB4VOeryFS+aoh2gEJBQdTp7P0G8nUvQweewPHltVeBaqg72/e?=
 =?us-ascii?Q?eelGGU6x3eAQE/fsAB5XUUghMROaaZm0Go/CnS0lH+kLAdoOjycdCWQMnYzv?=
 =?us-ascii?Q?qhqBn0dY369h/whaJs1adUnoNqb8xv305MR4rR02aAI07SlU8p0hpI0YCw1a?=
 =?us-ascii?Q?wB5pZRtkvSbafk9NmHZ5vTSkkBWacGBkpVFQZNfqmKvL1xsVLBtENVr76GzD?=
 =?us-ascii?Q?c9NI+zozgc3Wn/KDGkVtzGtd1f31BbmENiPye97j9Rgb8VYEbni5IUfBAr/X?=
 =?us-ascii?Q?DFOua/veAatxlwGryTpsQJFDcFg5GhSBqffx4bVKNyKmW8BK1ygaoTFvlTzT?=
 =?us-ascii?Q?jCKqyDmibLVxhTIJz7PGE5gDtSxzteVLHGiH+7ntn7u6IqL7C79aVH0DAuPX?=
 =?us-ascii?Q?Kpj+Lg7cbXX8u2GhM6lJze9eRCDPP2Oe/2bN0cP6U+gCsLur8pvRm2rNOpn2?=
 =?us-ascii?Q?q0VJdYLBzbz9BfxQBp8Qt38V9K1xF+qwCL3GYzr1uZqPlSihieZjwv1ai/2f?=
 =?us-ascii?Q?uPCxMkXScbL4iDDMzlMGQqxv0KT8wGPhZ4wogYt13uSRP+tC1BpHQ5OR8WPP?=
 =?us-ascii?Q?tY4uVZ+QdcVaiDGPW6p6E6DLZ072G7fOvGNFHlFfOEct40NIMYTQvJC4yt30?=
 =?us-ascii?Q?xdilBVBP3L6Kmha6Kv7cUb2sHfE5ZxtJfTBio6vnWfmEZk7EaZ0rWzsA4zGA?=
 =?us-ascii?Q?EwWK0mI+zF2U+N/MP7nmdQ+pXa0NkeaWBpAdbcoehXnIR50lHOm2OXN61KSg?=
 =?us-ascii?Q?doRnSfYbfnAKLHyV9ZZDW1y/SHqCNTY2Xhx4rs1W6DWwiD1IjnXYaXv/czpP?=
 =?us-ascii?Q?hdkjxkhVVEorgLruc8ofY5Tt4NuKnhAJLx/pdpXWaNbM5ag+mGCHD34raCeG?=
 =?us-ascii?Q?D+/w4Msy4OljeqWgInPGZHu5X6ueHoxRfu91joWR/Z3dwSexoM5C5BJ0d1FB?=
 =?us-ascii?Q?1ulZl8KhMbeeW1yD03Kq/+1lfZ2/CE+9pSs8BfieZtjFYu2sB1tpCwVEcLrl?=
 =?us-ascii?Q?NHdvqtKyi13IYbU4YN1P7DnZvOqeTvN0PP+RUFZqIaTxQDmPJYyVPJr5b2Oz?=
 =?us-ascii?Q?WhkrFAe7IL/PJjHac02jEPCaUq1YuyT1MZ7rfxk1mvNmX+wfgZoS5LJAA1hI?=
 =?us-ascii?Q?9BsilcTF442/tD+GChzYtUp/d05y0fTnshODy3bDNbyjplYHGL3uoJeSHpAG?=
 =?us-ascii?Q?6S8ASOsZmtEICn1UXX2wba7AldaCLsEnnBGFKL5n1wSKotUz1Fp/LPFjwPqX?=
 =?us-ascii?Q?1kQq+QBotZ3vO2xxS31HSJ4SrRvOYAoZrW1615Ef+ePs3uoUAoaCgcz6CIhW?=
 =?us-ascii?Q?0BGMy7KoPW7KBi28PBLXJGxMvG6vH9ehY1LwI9VtN9hbKH2b5+cnOutv0C0/?=
 =?us-ascii?Q?4cVoONcHcb55uzzhX9srEJGcPN9jy3uKe3lt42sVFjmVrXI8g8wZq+4wqBPO?=
 =?us-ascii?Q?lsmtQGhDSnRGry43kKemE0qaAbSu5Eh+jAyVZLieEb/d0mcZZz3K41OBjh+V?=
 =?us-ascii?Q?pY7mUQxKZN4vYqMM6TU4vNV5M85+88gHjieWZMXwaayf5EwVaBbKpj0gcDdE?=
 =?us-ascii?Q?R8QE90Z5iBa5b9Dn1PhTzz6BuwXvtU6lSM5At6q/jxD+C9lIaP4UxYjjekOn?=
 =?us-ascii?Q?izMQxlIk8fMNOX4WMjLrRIcNGTu9VAtdalVBxuxJB8V3QJEtSZi00oa+7I7j?=
 =?us-ascii?Q?emMbArT0dyofFUNE1m7uvflQzaPV9TkadnXBwwFTSd9NkYaWdJnL7LWboDU3?=
 =?us-ascii?Q?d0akiQ9EtXgBpR1uVsQf3rc9X+lZf1I=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d53bbfa-eb50-412e-2944-08df5eeaef45
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 22:45:24.0732
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zBv9D7kNOL3FT13mThZ8qC7U+S3aIINjVCye6c61iX7kiI2DVGysy5SlMatgTmsLB1V1xWEYmVInVYi4rhMApWSSgYbp4hPJtVjywIOt7qxFNX1Th3OgW5Yy5FEe5c8t
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13420


Hi

> In simple_init_for_codec2codec() allocate codec-to-codec params memory
> on the card device instead of rtd->dev to prevent a use-after-free if
> the card is unbound and bound again.
> 
> This fixes the KASAN reported BUG:
> 
> BUG: KASAN: slab-use-after-free in dapm_dai_link_event+0x1a6d/0x1c90
> 
> The dev_err() is still logged against rtd->dev because the params come
> from the runtime, so we want to log which runtime was missing suitable
> parameters.
> 
> simple_util_init_priv() devm-allocates the dai_link memory against the
> card device. So it will continue to exist while the card device exists,
> even if the card is unbound and re-bound.
> 
> simple_init_for_codec2codec() devm-allocated the c2c_params against
> rtd->dev. If the card was unbound, rtd->dev would be unregistered and
> devres freed that memory. But the card device would not be removed. So
> the dai_link then pointed to freed memory. If the card was then re-bound,
> simple_init_for_codec2codec() saw that c2c_params is non-NULL so it
> re-used that pointer, but this was a pointer to freed memory.
> 
> The potential failure sequence was:
> 
> 1. The card binds. simple_init_for_codec2codec() devm-allocates the
>    params against rtd->dev and stores them in dai_link->c2c_params.
> 2. A component is unbound. This unbinds the card.
> 3. snd_soc_card_unbind() calls
>        snd_soc_card_cleanup_resources() calls
>            snd_soc_remove_pcm_runtime() calls
>                soc_free_pcm_runtime() calls
>                    device_unregister(rtd->dev)
>    which causes a devres free of the c2c params memory.
> 4. snd_soc_card_unbind() adds the card to unbound_list_head.
>    The unbind does not remove the card or free the dai_link. So
>    dai_link->c2c_params still points at the freed memory.
> 5. The component is bound again and the card re-binds.
>    simple_init_for_codec2codec() sees that c2c_params is already set and
>    doesn't allocate new params.
> 6. When the c2c link powers up, DAPM reads the params from
>    dai_link->c2c_params, which points to the freed memory.
> 
> This was found by AI (Claude Opus 5.5 and GPT-6.2-Astra) while I was
> working on some changes to ASoC core code. I have checked that the AI
> analysis of the bug seems correct, and this commit message is my
> description of the problem.
> 
> I have reproduced this and tested the fix in QEMU. I don't have hardware
> that uses simple-card-utils with c2c links.
> 
> Trimmed KASAN report:
> 
> BUG: KASAN: slab-use-after-free in dapm_dai_link_event+0x1a6d/0x1c90
> Read of size 8 at addr ffff888002d15740 by task swapper/0/1
> Call Trace:
>  <TASK>
>   dapm_dai_link_event+0x1a6d/0x1c90
>   dapm_seq_check_event.isra.0+0x1ac/0x200
>   dapm_seq_run_coalesced+0x1bd/0x490
>   dapm_seq_run+0x16f/0xd40
>   dapm_power_widgets+0xf36/0x1d70
>   snd_soc_dapm_new_widgets+0x64f/0x15a0
>   snd_soc_card_bind+0x158d/0x2520
>   snd_soc_card_bind_call+0x80/0x100
>   snd_soc_card_rebind+0x5d/0xa0
>   snd_soc_component_register+0x295/0x410
> 
> Allocated by task 19:
>   devm_kmalloc+0x3f/0x1e0
>   simple_util_dai_init+0x561/0x9e0
>   snd_soc_link_init+0x5d/0x130
>   snd_soc_card_bind+0xeae/0x2520
>   snd_soc_card_bind_call+0x80/0x100
>   snd_soc_register_card+0x3c3/0x4f0
>   simple_probe+0x686/0x950
> 
> Freed by task 1:
>   kfree+0xb5/0x2b0
>   devres_release_all+0x15f/0x210
>   device_del+0x73e/0xc90
>   device_unregister+0x9/0x20
>   snd_soc_card_cleanup_resources+0x447/0x950
>   snd_soc_card_unbind+0xcc/0x2a0
> 
> Fixes: 75d1b39067ed ("ASoC: simple-card-utils.c: ignore Codec2Codec setting if it already have")
> Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
> ---

Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Thank you for your help !!

Best regards
---
Kuninori Morimoto
