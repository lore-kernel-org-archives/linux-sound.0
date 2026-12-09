Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860448;
	b=UFlTccxP1PgA4zdgQT2VTj1h5m3bsLPdd8DWaQjXekvqOrb68YmYXne1Sj+28Aw0pmon
	 JEqma4VE9px68/r/T+RLHCQCu2X2R5ByaJ+3F9KE2T3HkIgYAU0uWEi+9G36GfUZRajhX
	 wktYz5pQsFOQaReF0M76glG9uKHwTjlNdOLGwXboLfPCbIluQqxnQEUX1udHZ4lvsA4Q4
	 FwJYDF+imaBKLSwOuNPSZXbdf5TeUdfRhMWy0LUq63/aKFIbkqlSnLYFX85AIYhTi1Jhs
	 qDht6kzQgFqk2ZxIjtDlX1ng5ncfghh+gyOAq0CmwtUcbe7EDUHx4RlOffTx8Gt4iKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860448;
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
	bh=y3GFpct2E/0UcNxAV6DwWZ252/PGdX9vgzEOF4IcsHk=;
	b=ugJ+81Pwp1CW49WMXfboj1FrPwUnchksJTfIndaPHBMGSu3kV7Egy82BrGtTX4y6v8rq
	 mRpoE8u/MPXSsPRakuWzOPwFH/CaYlv3nz7NT8YR5rQPtqR1M3jUSt0uce0O4nHbD98tT
	 TNywPnIIid46mkbtCCyDS0jsompkBfV+l2UrCjf7uBK7/ZlyIDlJsoWN2WTp9z3VReght
	 Xm2WnbPpf7hdXlyVTP6IZVTC5+aUlibZxmRoZVn7gN1sESIIVSI8ZAeeZa1Vhnb9D4xKX
	 J7bFc+iLDCvdaSqs8eRrHAV48MS98Ges2vS/iYaCksk4Y/8onyd43/9Qsei361WA+hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SaEoWETq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.11
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011011.outbound.protection.outlook.com [40.107.74.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACE3606A31A
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 23:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SaEoWETq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=umsnioxk+L8n03zRkKfSJTKF3lJr/jKZEGUrNck8ruOMsCVPYgEJx4taGTXaBGZoDZQG84xlupCeBkk9QW0RrUfFprGKBRW2OpTbJM3o3Tt983FnnXA3WbrH5T8DFjyKZqkVvh2fZvmM9w+K1OG2GB5p7hhtXPAGU4J54IkwojaGkfTbuqW2X0iFvAptd5eCwJgFLS7/TK7jxJbnxSgF7nKuhyWJSbexa7fB+ovnSSdGs/I8t9Nva7e/7YBnSqpV06mi54yjjs5+7Dfi5gJKTyej1pvAiMJ2xqFK3DiAZXz3hueRXf5t01M3LrVPqledMEVvXR18ksSj6CdkenyNfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y3GFpct2E/0UcNxAV6DwWZ252/PGdX9vgzEOF4IcsHk=;
 b=C8rw1fYwjiV3CrWWmRmOjDdvi+LLXGAOL7rWM23MfokHHxbV06uCMTHMiekz8+JQAx2H2LRsTYj26CmmigQHfgWPZvaS3EOfsDcyhkPBh0ouYdLYL7eba6x1EYEfqoJUSFWWlSjhzYolDBvZmqI1oF10+sWg8IvcIXiU7qtiKoPzkXoiKLgszDggBWD26JF8YvBzZZgbZFFPgBNGfewPRSr7HmrkaIrN+DkeMpzpP2KPylfq4XLBnipgTMRrW0absmpcg3FK10nCalJRtnYN0EBi7cMCjGMUV1KpWs7DxrHBYvLTxVjCKpQY7SFSAoAyz56L4fAfXXcJl0EgjiylcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y3GFpct2E/0UcNxAV6DwWZ252/PGdX9vgzEOF4IcsHk=;
 b=SaEoWETqTt2j9wa07BugxFw7NC+5OSwomjKSW3sfYk7LusMhavBC/88UFWPFw1eu7IRlcQG1Dr6Xj0GriDntt47/tup8cKZsncUz6m6SpTKxrGefDhqvYZKmpoV7j+EDyUL2//Cim0wwvJcTbNjGVwGRn7jmVCDgzEKiKnOCrMI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TY4PR01MB17054.jpnprd01.prod.outlook.com
 (2603:1096:405:332::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 23:54:03 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 23:54:03 +0000
Message-ID: <8733s657tx.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: shengjiu.wang@oss.nxp.com
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: Re: [PATCH 1/2] ASoC: soc-core: Drop the phandle reference if DAI lookup fails
In-Reply-To: <875wx259au.wl-kuninori.morimoto.gx@renesas.com>
References: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
	<20261209095751.2459995-2-shengjiu.wang@oss.nxp.com>
	<875wx259au.wl-kuninori.morimoto.gx@renesas.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 9 Dec 2026 23:54:03 +0000
X-ClientProxiedBy: TY4P301CA0016.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TY4PR01MB17054:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f7f3bac-c98c-4235-8e21-08df564fb3fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|261022105027099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	TPDT8oa4NZAgC3nPUAu4zVLkKAZkfq5PNSm8tTuDQK/+Lha8m+21ASdjxOXVHGdZ6+hvMLryFyGtlgxt1MlV1dJB2foZ9dbeaK43U5ro6b2MQQHXurlV8QVfFij0RAW6ew2rOJNn3Czw883vFZlWYIa4hY4NSeQqrxJ3Sn/9pCPnfXE9DHUKvAIYL3QpkhxtZPP2NCDhbcPElmuzAlptfIQDu1wyVyHbpUA//pVPQRyQo3MsdGxfRc+ohg4BP/KrEUwvIiSXqGLIjX7nH9JEUHBR1EMQY4kWpnsU0MsWX4W3tIrCQ5vwE1xZS2gWNpVMF8tzU8MUXfDVOiKEboMHsZ9Qwd9+XEscYI6+vNYCfZ00v86p64OCHzDahyq2bFMVn/yUWwPBGRnDBc+Fhr2VYagFpLiEY+AwzjTZ9Y7R5ieTW6zohetxEh1Tj5KBrENZBLdCljYH3hQ93rfHPi57tb2B28Cx23kY4l2i6wFrqouorUy+9huEj5rXMIHgX+xpwgPsLJSd1n3zJhzFVmiMchZgIVMX6vKddNsWwFt1HhSYf5ofiWoJnMz0KlGoRZxQWQMIDC21yRekgvXqFGdM2UoUXcI3x+NmVG6aSEwK78lk7XDCLENpaDZi4wvKs/mU13uHrepsEu5J61ke6tIPapsyn0COHnBEO/+3qMHyuVfjvfq4gsOHWVQ2jGD6V88Wt47wHGwPvWovt2h9lfc4eRh5SI3VBmON0XC0th+/cUI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(261022105027099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C8d1Ib3rsY1L4er7MZA6rZyQIglPqZo/ncJ5jKP3fHVGiTlZLoWgyolNN9iP?=
 =?us-ascii?Q?Z82kmzZFXc1X2ANpVTpeJCbvRFHCzGjc3e8wo9XPl9VQ+mbP0zFM5zA9SWqQ?=
 =?us-ascii?Q?XS+JW/HXEY/NfS+pRkmrAGrgOvURTVY0AB7KFboP9Y/P/+1O31217EwzZDcN?=
 =?us-ascii?Q?zaip6NxRoaYCMRI1J9EfOEostY3tiNqRw8f4PcOZWomESnuv9E8i76UvWwLC?=
 =?us-ascii?Q?REofcdHTnNo1wJ5tQjHKjYA95pBuRp+/9R0K/8z1WpbRUjqzxxN1TAsLXFwC?=
 =?us-ascii?Q?xI1FcGwSdcMgZc2DEf2ZwMxxRM7W1O4WYsG2PdLLDM0ZIsya19q/6XVVGXbV?=
 =?us-ascii?Q?0Pz+WpLaPO2262SwfjAmRcVhLs2o6XdRdRGnjCauj9PBieTC+UjfIeVS+l1h?=
 =?us-ascii?Q?k99BKOrGWbCb3X9QgGpC4Whm27VoVFWxCVoT+fX9pWzVgzGgeX3jAF/Np/wR?=
 =?us-ascii?Q?AvAwvSAVBi1vGLhsRrFWRnVPGYbqvmh8IeTzVG5zHVXNKTLhBtJaPCozhd7g?=
 =?us-ascii?Q?UyG2E0Oy2myBcYhIKo7izbe5QmnU4zDYKVN1gEvq0TqwffKLFu0uclj4gfxK?=
 =?us-ascii?Q?pM/awOP1MnARLWr8v1t2bcnACfupQsmATrQ90EaSnDP8gH4E6Lor7HKN7SHM?=
 =?us-ascii?Q?iN5Wi7ggi+YeKeQQLN3QygOApRN/b8//evLmuvFZoL4SK0fGG3Ocnt5SsnfL?=
 =?us-ascii?Q?KAIR3TVwQArE+yir7P3gTeEBAQUFUFNN31cy6vqBcmBJbclEB0tBm05bOYE9?=
 =?us-ascii?Q?hmp96D07N5BHIMQ6HCWByMwp3dqviH+Gjt7ttze822T3+h66pOPElJIdTuUy?=
 =?us-ascii?Q?/ok/siIN+3yU3HulCBtemmu+tLiC+p+4KXPS80PWEnXlPoDGFvXXfoV7P8Dh?=
 =?us-ascii?Q?5uDY9Xg4neNmz44FJmt9fApyRJwipkz3Fipurv26KDkQrNNWuISfnVEQoX9t?=
 =?us-ascii?Q?dRMfnkpeEAD3q9t15yNxhlO1h9j7zQz4Qb1xajcHRlOb3ilR7RSCfDrOtULn?=
 =?us-ascii?Q?dI3FNxVcUZdK8pUEDDw8p1xyBnFYx90BTt8hXKh82qeUjfzvbJNCPk5cba6r?=
 =?us-ascii?Q?V1XWIDPE4aWORjI8WwnqkUqtwoWqS+60iQIwKDBYpMBR0hTCu+n+JiwEsBbj?=
 =?us-ascii?Q?of4m19rGWL4FvASeZK6hi9e4hZShSJddylNnpHRWVvJFNklKGJWWmNtUbW6X?=
 =?us-ascii?Q?nwRu5MpaAqAbR71zm0FNW5T88+FGdDV/r9aKxqPv/O3usA5EQe/ueZYjG6I+?=
 =?us-ascii?Q?tK8JSyDCQWwwvo9YCQuI1RXn/agmfxb63EyQqCwdvzYnWhfX6cSxQbZ7GwMy?=
 =?us-ascii?Q?r0obhGuD4Q8Ut9BZGgl2AkMScyhXriWgRMrK8a2gFLbHT6cj/Zh/lTrfLWlq?=
 =?us-ascii?Q?vZN4SLarDLf4217rbXv2WbjYhx9xe91ukaCuLWYcopsgtIKgaVg/orxjI5g9?=
 =?us-ascii?Q?SLsLuvuhV95GJ+Ya8zXntmt/3lBhceMgfMqA650Ethad5XuV9GzfA5S5z9kx?=
 =?us-ascii?Q?zPxqcGeM5N39l6neaX6QMAEPA4elo5T5k71IqF16fEMvFaXRaftPVbeWM5MY?=
 =?us-ascii?Q?iZEPhhfNa1sATh2f3gJK5V042MqiUUEmdlchFCA8SAXXE20eol2NjQmcVwiG?=
 =?us-ascii?Q?cmB4/OeL3siZSnoPsZXfrp+RrQnbG0Dmm8jYnDUNJe7GSIw5u5vuATeBbZuJ?=
 =?us-ascii?Q?SePJ2obRDIkxuatLDoAq6mLRNHnemUscJw7LukuyuQ5lVVrbb7o2o4FnN+OP?=
 =?us-ascii?Q?/5M6i2w9pzNh24j/FbgPWN6QqEO5VfY=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f7f3bac-c98c-4235-8e21-08df564fb3fa
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:54:03.5353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T0KUBJUKIdM6NPJNCIub/D0nByV4NT7zv4VQPugtW/sDOqao45nyREnjRpSRAZUBuKIZgwtnRUOYj7A+o6SMSTk72DgKJOoQQrYa+6+N3tYfwSBnDtqWooajpvF5pLxq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17054


Hi shengjiu, again

> > -       return snd_soc_get_dlc(args, dlc);
> > +       ret = snd_soc_get_dlc(args, dlc);
> > +       if (ret) {
> > +               of_node_put(args->np);
> > +               args->np = NULL;
> > +       }
> 
> Hmm...
> 
> I don't think snd_soc_get_dlc() is using of_node_get() inside ?

Ah, it has 2 type of get_dlc() function with/without *_of_* :)
This put() is for of_parse_phandle_with_args().
Sorry for my noise

Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Thank you for your help !!

Best regards
---
Kuninori Morimoto
