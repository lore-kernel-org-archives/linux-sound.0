Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858542;
	b=2u8NgpB8SiWBxRwlKa6723duR0DQO6geMLZL2TVNrLYH2Qyx2B/S4FNxDQJOpKGnrks7
	 k3jweJXqIBX0KvAW5cwCZ0HiBIF0L3cg0y/IQJOCbSHjVW1xQbZ2uLSulUHnvcx+oTiGt
	 QVfZ5CHSESVCqX9UIi5ib0mW5aEAHybEmtmCLZ/Jt2r0LSAU1ymvu4M8pB5wGxgUFqCLZ
	 PFngkhW199PDDv0jlPi5qm5th6bJJYVBmEDZXSC2tm7dV1cK3kj39r7iq9lAliS15pQTF
	 1IKNpgd7a4S876m9m4MVhmKXVFHhk0V0ZYKVgctTsRdQDe9y3yG/q0K+ImUrFcvXawQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858542;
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
	bh=T9Ipa17BjfaXsG+uO8fBXz+Jlk/bpK54yJBOn3OZSPE=;
	b=tHHBDZIWts9kBlH5PcCAqW+yoKiavjPtqSvs99MV3vuIAEvlVtHDwpxl+dCvlKwE5efR
	 iwJ63KCI5Vt29cDGaOCXlqOUPqZygv+/yQ3g7qbTnKq7TBTzCy+dL6NmH431z7Tuhl+7D
	 4KDykaw7KKLlpU6wzfzN7cmSyPK16xL3oU8A8Dw5bl8375I3AHFRSRmp3dpcf7rw4JXew
	 o515trZVc0qz5/EmkUIeNYHuAKF9xrM3Ysg9Hs9ZVBQKZuyp/DBEu+NYRbLwdGLJPbMXe
	 khGp17so13rNiIYssUWMLYzOTZ2BqgR6CHBLCBKl0RixEwNF4u4JSAk0jImHBtfFXYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cQWDex5i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.44
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011044.outbound.protection.outlook.com [52.101.125.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E332A606A323
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 23:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E332A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cQWDex5i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F5+eR2PKUgfm2dwbleHis2P36yOMLuiQlZOdvdPGnLZNYLK3vpR3Sd5JZbziMQL2a3jUvfj9L4v5ZQuZcnDTUpHil4iXOtwNVLgtyrsrY14P/sLJPcKSPXXBfThUUotaV2YtAcELqQQHeAbDMWLatDAHsC00OT7JerUdHI/ANg9LPFSvnid3VqedlIzcjh7TfMmYA6SqRehsZ704pDSiWinXap0M9bvTVCe6nSMtjv11w0S9IZK3D+TynYUEGqcIFZypoLjP0ByuGXHvKdu6QBIplmugrHrv7qVka61lKofmX8sP2DACtJ5JvUF7x3EEwOh/366fiAa2Qn5gZyB3eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T9Ipa17BjfaXsG+uO8fBXz+Jlk/bpK54yJBOn3OZSPE=;
 b=QXXbNX8AT+Y1pkzRjiqXwAowpetC1g5+vOYOevGtZpFDlf7XVWNKzQrmF1igQxcdhndPAby6yvmHZ2hzpBYs5Ft98gaDEaX0LYL5gEQ0EGK4mRuxJm6/RtpNYN/xFZcpqT6Jk5nLHRpFTEMWuK0RIAN/Gy7H8RkHlPzYnx1OLHRDpZWqc9SddNRWDskAywpPRF29OAyrwY4klKXPK2YRelAGk/E/DP8GtYM86WNngsa6Oqw02OyRCpOG30mO5975FmLz+R7ZsN0yhyqnp3EefFrV7qjNpQTWHuKDtrD51xkt2FmUypibf8Po4KOgvNeF/DZJAhQ2qJvBiKzMFD0GmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T9Ipa17BjfaXsG+uO8fBXz+Jlk/bpK54yJBOn3OZSPE=;
 b=cQWDex5ixL2pUh61J5ZJv3+3VEHNUh6MMXzQZXyoCBtsaGF62Jyt1WxCf/80U4pfERIbeFi7JNyYLSiVAAXLYIlTQ8Fsy2mH0f839CwKAwHx9DWaGwE3Mj2Nx++Imi7rjnQCk7AY5fDViDYI0p/Dm68qVpKTjiy8NbbtbJsQ3gA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TY6PR01MB791272.jpnprd01.prod.outlook.com
 (2603:1096:403:614::22) by OS7PR01MB11453.jpnprd01.prod.outlook.com
 (2603:1096:604:241::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 23:22:18 +0000
Received: from TY6PR01MB791272.jpnprd01.prod.outlook.com
 ([fe80::57cc:f94e:d96e:7784]) by TY6PR01MB791272.jpnprd01.prod.outlook.com
 ([fe80::57cc:f94e:d96e:7784%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 23:22:18 +0000
Message-ID: <875wx259au.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: shengjiu.wang@oss.nxp.com
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: Re: [PATCH 1/2] ASoC: soc-core: Drop the phandle reference if DAI lookup fails
In-Reply-To: <20261209095751.2459995-2-shengjiu.wang@oss.nxp.com>
References: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
	<20261209095751.2459995-2-shengjiu.wang@oss.nxp.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 9 Dec 2026 23:22:18 +0000
X-ClientProxiedBy: OS7P301CA0018.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:26b::14) To TY6PR01MB791272.jpnprd01.prod.outlook.com
 (2603:1096:403:614::22)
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
X-MS-TrafficTypeDiagnostic: TY6PR01MB791272:EE_|OS7PR01MB11453:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b6ae2ff-33e7-45a0-1f29-08df564b44b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	F8V6Vop6w4ms2a1KWHDY+eOO987TCixTZl6Nbd7dMQJgDNW5aLAInp8IsCfQ45w27w1a1fnkl1pcnZOrHmr6jDQ3L4vbf4ll3IukOQ+l4moZexzc9gyUXijnamDmrLAN7v30mpQRetGN+wTZR+uhlC10iCHWqPcijPJEbFuk/dPTFTFUpQnaWgSkJNVztSm+O9tFag7RI1wWlqO6cViqitIGGacnajifB1TTy9zoaQIV/bklxhwSjspEnFIMX24Mc/ti60vZsYTWGXCD189k96ORC8nBKHgfQbc8x2eCfAy9ij5xinu3CT0ok9wzSHrUDBKlFpgYv/qrVuxWyAqb9O4KNK4BwMKjl2lRDExJrbeSoPRBC7+eSMo115yxC/pPh59D+ZFdBpQ9TKzDGmYrFdfrrYKw7+5WeAounaZfH2Tms9YYWtth9kStGZrt/67Ks29J3mjUln0ZqPS+08II6ucKFNTQFGjq2WeogijzqFbCPRSJGK2XO4e/WmXOxD2F1yYUqmOc0isg28l5btY3beajcchNL595sVLvqpmp6kuE5uvFdphO8RXFllheThOAW5E52oE4ApkVCu2uDezsA1m0oRtvc51RJDdCSoeNkjlo13kpqAP5TrtEzkX9ePURpjlgpxZrQ4gUNhzwIjBmGAQ7VZNTR0grjtvFpH6XQ8MtISCQnsCy2gYT6O+AKG7w/2j7M8l1e6X+GTSHrp1xzAHvZLDOmrT4NWkyV9nd8gU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY6PR01MB791272.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9g2+2tMlMD43BwRaXslhf/9iN/8ri8e4K34MDTprp76H81nuJL875PSvy+gE?=
 =?us-ascii?Q?SIuBswg/Hnlolk5qF5cLrt7tDc10Wuj0sX9Al3c8BTRnw3MsqKuFL1UtiubY?=
 =?us-ascii?Q?RTzROkPsHuivX/Q6tkX2xqIKsbkmVR58dHr6J7d0mSZ+0uXEDZqBPjw5xjFK?=
 =?us-ascii?Q?3BCDe/05MIG2SnoaESjSXzFJBoL6576YjGS46aVdq4DMlzrgK9k1trJsgYPy?=
 =?us-ascii?Q?ZzggJMlq324vl4EdesedC2Pb04u31VsEVJhXB0rHKV2wdlMf2tv860Rgc+nV?=
 =?us-ascii?Q?WPdtvDrRBh0KU2wNrSE2DCzYLFWPVPDAiSPBmnNV8X2EOXvXW43hj1mGh0+8?=
 =?us-ascii?Q?T3d80KsNANvZTFS32fqGRAiJB3Kad7teXnJ6fDv4NMrq/lJuUeozQXuiDqNm?=
 =?us-ascii?Q?vke11CcoXZTiTB4/Hq07uZdhsC7xUWpFD06MapN6TZ2P3ZR92vbH4f5G8gMa?=
 =?us-ascii?Q?ZG+KgIxyoSwPUgSQS38w+gXuBasBcGdgMHpihyC8M7vWbzTx2MHx+gDjgXOK?=
 =?us-ascii?Q?lxqQ9XfW+JqkFlX1dpW63J7rZh5HQ6spOmcOp4PzqZuzfj9oj8iYA8/7UFvP?=
 =?us-ascii?Q?8LKGkFeorOkjS2ghNkJ7w0ZJHtP32N2IdhCKFkdTQn/9cRm9jdNf73Qnx0pu?=
 =?us-ascii?Q?TQwTbvKg9W0reIpHGI5xQWKppq8JWXZv6T/BYp9V/pPn71lHCtVduymA8SiV?=
 =?us-ascii?Q?BllE8PUwMx7xfrxMIEyF5SayowdygsDS/gAKUUwEJ657PP66PLCQK9wXn9jo?=
 =?us-ascii?Q?DRIowCGRFl3N0750XxoKctPBvOvRwTz31E4dIe4Hq/yE11wX9xN+VSzfY789?=
 =?us-ascii?Q?+90BDasGS7Nl7Z/X+OuV/NnGy/nbnzprRtDPoVCOcD+vx4b0DrIXR4B73bjT?=
 =?us-ascii?Q?SeYsyyX5WiInjdv/t2/HHe2fPSZ80MhtFUXpUlDHmS8m5cxZ1n3N78rtT7qk?=
 =?us-ascii?Q?fzAQ1DTzCcozAaVUhfhMlAIKKyPshKcZyNRo3vXX7DvSfddamwYDm4HMSAMp?=
 =?us-ascii?Q?VksPAl1oCeSFwjVn+yffsmgt6CMd8ghWRF913VA2o/2MWheWdMEKT2B81uyB?=
 =?us-ascii?Q?CYzHGqTO0S5l1RPp8rCqscF2RksC2sPhSay4KFl/bGMUx8VrIbeAO/gEZFEI?=
 =?us-ascii?Q?iKDGXe4CprWbBRfXOjQAG1Utz+lICcYUbMURAF5mV+WLO8rRm1Wg4d4WrgXL?=
 =?us-ascii?Q?IHRZqrbOPn5/1q6UyVsWGl1ecdMCKQkuzS/IKe20pXokZupbvvfnkYFbcY0q?=
 =?us-ascii?Q?ppZhZeo+hT0hiL8ZRCcVp3fjPF7XPvfd/wm9BFx1JKAQVLTFoad/GnEnjNfN?=
 =?us-ascii?Q?ceuIbyvP2NI2l0LIvGeGvbf2UWEn4gzI/AM/96KZliNZQ+yxcQVhbRLE/sPF?=
 =?us-ascii?Q?VqdP8KbH6+5ZiMeXytM6Gr2kDNcNcRak2/4ifXewiy1AwRCP6OOch5HpgEOd?=
 =?us-ascii?Q?pYuK2B2HdcnAKfGnHqVmTU3fdiPyi2RKwLoe3ecRHnKzOh/UjhvwxUcCEA6K?=
 =?us-ascii?Q?1dsbnfmTE8Ss0xMyGzrrG5eTmAxP36P6rmnr7NDbbC5iXpyotfoQzdomu7ei?=
 =?us-ascii?Q?vV0k//hEVUPrqyvKuckvKRndWGkQ+kefJCCDTBkoAvxlCSJ3v8LPwbZ4hmg+?=
 =?us-ascii?Q?kA5eveC0tisLRc0OOS/Jo4xNOh6r/Qiogkspi2BqwxRzzS76TcPA5jJcR75X?=
 =?us-ascii?Q?BR4PbIYTrlagnis6TB5wI5VKj/pIKsuZ/PgibbSQ/DQlpuzHfeZBtkWI+eFb?=
 =?us-ascii?Q?CEv4jUu1F/ggufO6xQKx2Zv5zeZsKisTziXXZoJb/yU+mQK+QYpR?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b6ae2ff-33e7-45a0-1f29-08df564b44b1
X-MS-Exchange-CrossTenant-AuthSource: TY6PR01MB791272.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:22:18.5796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L/PUXSPqWK0+VYJCwHS/e0G2DoPS5cp9RncTUNY990D2z7u8fMAebqaG8wPbDfDYHxCOFPGts/CozExP90dqTmsTjWLrRALyGPuOEHJB7huvpOZhOjzErHAaCo14OK/x
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11453


Hi shengjiu

Thank you for your patch

> -       return snd_soc_get_dlc(args, dlc);
> +       ret = snd_soc_get_dlc(args, dlc);
> +       if (ret) {
> +               of_node_put(args->np);
> +               args->np = NULL;
> +       }

Hmm...

I don't think snd_soc_get_dlc() is using of_node_get() inside ?
And, do we need to clear args->np in error case ?
What is the problem ?

Thank you for your help !!

Best regards
---
Kuninori Morimoto
