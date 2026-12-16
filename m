Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462447;
	b=0TIb8Jmj2dJlinaub+XNw+KF51an9Tjpl4DXMWlG3RwD9u1k5rRZiItscnzr8dSureln
	 evh1s34atDVpdLkPA1pug9y0n1JIvNycM0BHIo0mDM9g/OSrOxN6+CgrkB0Y90+UXAs/z
	 uiV06mgSn/R2cUx4j0VDViye0I+84LvMJi3R0CY7OyN9ahf1VAi2w3Raj6okGym0ax/95
	 CcmwHvrNODGxROwgdBQHWL85+ul9mPIyhld8DCs9SAbXMudobEVjzXHkhUGc+t/yeYdnq
	 XDnHtIoWZRgiIh8HNjXKqfM4jHo4K0iTRKoRvoEPXZNkpV7NYtsmSOvJFHVB+C2kkxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462447;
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
	bh=kz4dXVcqnqQfH4vQm1cCUQWtE8gbk5zc3wVr6JDNsKU=;
	b=kn4QfilQOsl03thQqi3W1So7la0+tp6ITn3pUqBfNVe4IB1xLNPlg75m+w74aHf+l/Dd
	 L0KaVxC8aIvmpSyRhjWRz0ZcxHGbChqs3jmdVjUbBrUs9bauob3jqzCYXWTT7xofe44S9
	 jtlwla1uOiCRhjzJ1XRDeC9yLn4vF942l4UOskxP6BNMdTUNA0gcb1n5AVN5nBobtQfrv
	 ZxKGSVDHL/UohFGFYqyCEN6ktFPf/52G8fUZNnYIxhrHvxhsnyay/XpzCRTD0aS0BsxjE
	 aFACX5oA9Va5RyaQQi7Mah2fbhLA8vbl8vtRWp277cK+x1duNvuC16dHmElaacVWi9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=X8UY5XZr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.13
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011013.outbound.protection.outlook.com [40.107.74.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAF0606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 23:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=X8UY5XZr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o4cMjvP5ampzVno8b2NQUyJF9OypG23FA4W1b5ukZd2fdkjunLLVf2/gCeP27WpeyWZ8hEZE4D30iU4D4BSOvsnSbI0BkMCgI7HiNAxFa0DLtCs5CTfxrFc2+sCRU8xTxv0J6ZvVScS7sNlLaonDyXtrt8F9NxhflQ28x68fFUWeYs8ym3a0VULlXEwJPHTAk+BeE5PGFBXsMbtJ0RciaMhajxh0/OQAsaAhwbnqZgo+kinhvtX6KHcJjvEfdzSx9jmAfZX5Nkda3bvqVkwZps6HQUGtzFCL3w297I6wU2VIlcrvi4qnYVpFnD44Tp24wRDHVtnIWwIu2ib+hAGpdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kz4dXVcqnqQfH4vQm1cCUQWtE8gbk5zc3wVr6JDNsKU=;
 b=uvCDJir7axTvpjxb5RDvcXYHvpo9EVaFAtRbfNbgUtid5o4WHRpude2Bm8QI4bWgjhXJJ9BB4/K+KYUwVqF9TbPpKy0j1SM+W53Do6Bu1MDOZznNRimgKizxoeu5MMDH2Jmy9M5rIJ7FV4/XARFZTgVi7SELq57Mu8Jsw2qYh9Yp/U9PTJdovYOJfqyLumW/eWBLMJdVSoH5mM9MolZKC1xFr1LLbL6XDr7YZqeQpk78LP4EfvDLFcXZxQuYNTBDVoZm2hppo3WTv31F8W77cW+ui7Rv2h8SrMPJRwEs0X7tbiHb7o2PR6woDx2fQUuokvxQ/1a1hDewSBEMNV1RiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kz4dXVcqnqQfH4vQm1cCUQWtE8gbk5zc3wVr6JDNsKU=;
 b=X8UY5XZrqkWyssnuzYzCHwhVj2ANzjt6mil80yCna+RG30Jpw6EpdEo+qsfP7158WLlUW8SHQz/U4ejG6+Wg+frGZL53njm8CcXcyuoerQTkxKpmXyllbQ3UwU2OJkEvPI9PChvj1Bm4RrXAJTSI3XivNTs4K6PxZXIl37kRnU0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS3PR01MB8194.jpnprd01.prod.outlook.com
 (2603:1096:604:174::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 23:07:23 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 23:07:20 +0000
Message-ID: <87jyl8lt94.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: Re: [PATCH] ASoC: simple-card: Drop DAI node reference on parse errors
In-Reply-To: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
References: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 23:07:20 +0000
X-ClientProxiedBy: OS3PR01CA0064.jpnprd01.prod.outlook.com
 (2603:1096:604:de::15) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS3PR01MB8194:EE_
X-MS-Office365-Filtering-Correlation-Id: 0486aafc-7e3e-4ca3-3e8d-08df5bc95661
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xK2uUce80T/xGt2DZ0Np3Ouc9yo6q9E0viEO/Pqf5bPVSDZpqPT1jBbEXgvhsx8PmMNeef2OXz9b2tAvtE6Ms3zHlVBD0jPOu8SxrDGGXnnf6STvz6m6KFiKXioGyZGN1OTnrdtXj65G4s2NYjHH3WI+1ESrZAMpmYXKkQdcBPyG838g/gVxPrkQW3dBJCpusSH0f5vVAdXDF5g+viaZH/fijFXUfbRe49NuFAbidQQeWcWJsNqOpRx/qyunsVHv7rFYDAo5S+XZ6jpErH6H7wgi9gnmk3hL02gsfhsu1QAkH6jX5RWOJSdPQ2OMB/YUD8QXY+PFXR/ZJRzKqQK/rjPQJs+Wu0FrpO/wZuekU13FLf6H+qQJw6VWXPbBAKH9SvOnN1tVl6ht3dtJecKjVEBSU09nHqHdybMRWV08wu8t4x6STtwdBkPQ66G0oriRiz/1LZx5k3KuenJ46Yvmtwe9tj21bIx+1T4Exiz6/YqjuWIVj/6wctgC1YnP7CytKWUhywP/0AyiiP85OOuPEhImZGfmjpy6JO9TGhBBeIhxqwAzw/jlnrSn1wqjkNfPN3XBp5s45IXLTNZLI9arl+S1vDbXxabchRZShGnbGcnBw+RHgXFrXn3rDwskYtupAM6QaE02NraL27ddE1HxPf6Lx5jzhRKzCj758J9dzHLYJKvZ1175a0s5zwfZhqXVLxhDpw1c0jkJaUF0A/dpN8/nTOWFJNd7DwxnCCguYec=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KQ2mhe1Fw/VldeLO7YULw6Urs7sjxNaPqfQEwYK6l3tFZbJgL56hDaeeYuLA?=
 =?us-ascii?Q?zkYdH3lOlL+c0jufzHVkWeTnpaeZmHFip1+8296BZ8SGJ4uc4RGLGqSoWKMZ?=
 =?us-ascii?Q?Hb9Fuj1Is4ZgNjztlxd9OJVKI+Zs4D1/vKz853tnjg54tXPXlbd5O1DEGhaq?=
 =?us-ascii?Q?GZq0OsFHrzmZe1B6HEx6gnxhFYHpcMk9v0Fd9B32PI4gj/wnM4rbfgSAme9F?=
 =?us-ascii?Q?FdavV5PYasvCyPccvKc/MCba/B4mqYSsUFxDUn5FCyE3mXTB3Xsr/rV5wfM5?=
 =?us-ascii?Q?oOyDjZkzb9bdEzSwxrUCVYkmC0uhbwLy/L6T16YDGTOMThtkBEuFJ5N1gFAn?=
 =?us-ascii?Q?+yNvfjwXPmiHsvtPIS7ntbBjoL/8DGl8FYUCn6ytoWggB60MlZoK+Nv2QH1d?=
 =?us-ascii?Q?TLgpbwtrpM8M6gZBdDe+2hUKcWG7sKDreI6sX0Id/sYJBERvfZgRJxgLlx9G?=
 =?us-ascii?Q?u2w2uLgf3UjSxMAkESY8uq0Wr7pVRu360uNL+87hSb83m22CZHzf0GsNnaKH?=
 =?us-ascii?Q?4t9tEBYqK2jzChY/z0gysrbNDWiROVDOeProjVIn1Kzs6WEeRX+P1VKUknLW?=
 =?us-ascii?Q?QuyyTkLnot6mtuvER5FP4h/2f8FaJGrL5hKboHcJTYnSOmW2jVcGpdPVAIVd?=
 =?us-ascii?Q?9ESr5zQGu5w4eNxnQP8H/Dq8QLQMKEi1tLddY6zLy1oHlzJ2x6RpuLlflGV4?=
 =?us-ascii?Q?cme7aMXJFZpsawaDjg0xy27YS+T5IPlRuSPfpj38mhHznzh4xZ0ITAG5a7vY?=
 =?us-ascii?Q?a3EAIZUDCRUl9WJUxKzTksd22ihHBx6AZge2pNiXmkzMKqjj5+h6tjKpT9mI?=
 =?us-ascii?Q?Fmu/rYR9KEu3/otZ4n2cSy46WCbH7PkD6MszjQtFzDVtpS0wb4ahanWxZgCZ?=
 =?us-ascii?Q?OkB9Kkb75jH2e74p7m2R5WMHJsP3kZA3NNQTgpC/TzMLuS8llfbWgQsN4pNp?=
 =?us-ascii?Q?XYpnbpBys9RTG2rOK8DAKwkQ/Ky7T4kaCJqh+W7+qUu6fxAWoAT8Inyi1slu?=
 =?us-ascii?Q?I/UeUKr/UreFHQsF8kyOWozL9pI+0URJnM4xw33mitfeNukYVseVBs8ugOMx?=
 =?us-ascii?Q?ZZQVu/XV0XXcLZi/9bIqJ19AjGvc5ncOUVfm3GyI5T0Hs1O67jhkQ0TW44xb?=
 =?us-ascii?Q?OXUn43HhLvpPkbCq1YwGI38BVM2+qTR11S570u3Em1t8Lo08uMQPjA98boRf?=
 =?us-ascii?Q?l/9VLqcDa0d6kOz8DMvyx1sOhO1YO1jnfFxnqaQVqHepMKx0DeiVdNvKvQXQ?=
 =?us-ascii?Q?VF+w5w49zl7Z/AnyqPhxykQfu+9Zzk7Rgh8Ho8VQ8uRQrZtuETW5exrNtHdQ?=
 =?us-ascii?Q?n6aiV+VIlQlpidvW9thtxEr5g/B4fK+y9Xqd5O9MT9QGrhrEgKs0W2x7WphG?=
 =?us-ascii?Q?wIlOGeiHkKMTNCozfZH0BL9jUPCHHkRr6J1XlYeYTi8Hjj8dG1v4LA+xaH7v?=
 =?us-ascii?Q?EqBh8GDQ22ieI0nRQXsNpeHT85e0/6igD3KA05IBGwy0rKbw9E3NaTT7VjST?=
 =?us-ascii?Q?M/SyCqy7W6X4td6KChlblJ9AI6ktd/hpxPxWsN3lagTCrdvEKxm6v/Bn7QRE?=
 =?us-ascii?Q?Pz3XJHj/uurnllHxkT+2TbiIKjykogf/XPEggPvxNF01lq+oi4V6fLIAQKEh?=
 =?us-ascii?Q?I2Zmer+27l+4OY5v2VWrg3MMjb5qRIPRueCuU5zj7M102Fr3Q2pi/X7GDsD/?=
 =?us-ascii?Q?Bc4kLmlCMNG9DWSEtQtaABZNaQE3oHpOyc4A71FA65TqqwwdJBJW2wvOAbor?=
 =?us-ascii?Q?w8pBd6Z5IK+NQD+lk5288gVE+H6QeDu8odzwT3rXF3x8eK2T1FB9?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0486aafc-7e3e-4ca3-3e8d-08df5bc95661
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:07:20.6637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z+p9DtqhEdO6FZ7IYZ/pX+7myf5B1+2UUhtuunIW+UVoKaO338A3gxxMzXoZJkvGMX0zedWEuL9QnzlEkj5xmnsP8eSO6ftSbvx4fAqYZiX95+f6ppOZcfvCRiLQYdx7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8194


Hi

> After parsing a DAI phandle, simple_parse_dai() can return on a deferred
> DAI lookup or a DAI argument copy error without releasing args.np.
> 
> Route errors after a successful phandle parse through a common node put.
> Keep the reference on success for the DAI link. A QEMU KUnit test covers
> the deferred lookup.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---

Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Thank you for your help !!

Best regards
---
Kuninori Morimoto
