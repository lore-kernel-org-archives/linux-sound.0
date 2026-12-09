Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860505;
	b=JlzF8W6eEJj9wW4D6wzluWTx/VW9Wz+pCpihgdJPKaMSlRUemHmUtfd7pV2M0GNGs2QA
	 1pjoWGNwe6sWxjp8HstSmsDRhaITS20HO0YBTuocMu3dqn3tsJABTY8Ev0fSJqjHwJAIc
	 QilLRL3ahucfu/2dn5WzMJ1sgOfL1ZPr3+TOj22OOJIDboEspcvGS0qDV30LhOXX6EjW9
	 dsfcZDJzja9gi8WLv2E5rjgQq2P3Dp5XbkF2qpbavNDARfVlOJmEMHb44kgQ4N7/+tlul
	 K3rzSSLGHg4+02eVjaXumjdiS6HWjTNEAtYRMHPO0w2icg7U2S7D7aSyMt+Q7gMX7bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860505;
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
	bh=SZCsKGoacaQ1Jd8WezjIWQsf+vQfP5+KK6KIlIBWmJQ=;
	b=IK4Kg7/anA3zWhzB+W4iOflCKeVfZncHQ47AdqC+sijMANLBdZXqUyf422bIWY1ynRZK
	 FeD8rzc898wk6YqrFKPCOORNuvrBcg+b2CHnmDiPWmTlsa8ESdhwFEMHlc+6BwgSolvaI
	 EO+7Lhlv1RU1QxpWxO16d2y2si2knDOBts6FYqiWrGKxXR20IzPPJJd7q7NW48QjpbtrT
	 40C9bOWgvqcNxMRV7miaQrzc+VImiVGOQO7s/WqQAiPbY80wtKudiu1E6rlLDGyCirBzL
	 3Opc5cDfOJgKAEy2aNU9r/Q+yvAtHPTyt66f1Lb884AFzpu+hX2eljTifQHVgUfe+Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nd2oCSS9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.55
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010055.outbound.protection.outlook.com [52.101.228.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3BB606A325
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 23:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3BB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nd2oCSS9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BvHz9Zr79HuwoWvIIC4g2RmdSi+OQezXVnaqEOzdH3ijEy51RdadTVOj+hG5TfNY0D42nUI5zWSGz6thik2rJ7YU1qT6c7m8AWUsuhQC+Vsj0Z9ChKKKi+dHtv2LTP+vrFBK03zns99luSQWWvg8/EADhtgSPmYQdU9MEZ+pWUUToQEpxMTm2G959AC9wFYrPCZyciGENkX4aXvNaeCCgTHvfDyftb4bHoDWyH3Ew4gPuGTLW+dg6NDTH0eDEZbkqGYbTWLa/Ol/xFwD4E69ZCiA3hciONpOV/2CBiUjvbMS7TwWjX3kjLjj+rL41msSQyKODleQt0hWROmi9PGiOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SZCsKGoacaQ1Jd8WezjIWQsf+vQfP5+KK6KIlIBWmJQ=;
 b=CZO35awk+vLBluD43++EvlsDXbg2EKGHRZMo+/QJlpOJwdZQNdoaUD0kKRLn7UUUD7B+qexm88cQopBTv1WuI7xuZB1GuwT2ezlAFGFgMR0ocOv+VsXFzgWTOKJuEMBAtoAe1OhPsJoL2dIkllQL/QPQsJkUxXUxDUxcRkwT/H+zpnlkjEgEXHY/Wk8/EXEciS8kOxRSGUz1qX2aI73nIhJmDRQG1ee2wBlB3hmEJgQSjnqRxLU8ZuViKmlq9SWnllrLBUQrSaPPRiMVoEz6XMBSx0wDju2kUI/QW4HO67yFJKftF5P/7YwMjHcpI/tjVIBg+Cy+JoCbMbpmIBHCAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SZCsKGoacaQ1Jd8WezjIWQsf+vQfP5+KK6KIlIBWmJQ=;
 b=nd2oCSS9dv93QmqkUNcDySw6ZOyYa9H1XIWz4U1XBXNFfjYUGRk9lurTzFvIenWmSMEgYk46R9eQcXYYCn5AnbAfIHyEfpbwkgTH69/XnvWcZx01UuxlFnzZK6diGIKIJv/JyfYpxy0feU9gwVTYsnVuGQGAgMSMWkQrePoOG5I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TY4PR01MB17054.jpnprd01.prod.outlook.com
 (2603:1096:405:332::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 23:55:02 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 23:55:02 +0000
Message-ID: <871p7q57sa.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: shengjiu.wang@oss.nxp.com
Cc: broonie@kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: Re: [PATCH 2/2] ASoC: soc-core: Release the phandle reference after DAI name lookup
In-Reply-To: <20261209095751.2459995-3-shengjiu.wang@oss.nxp.com>
References: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
	<20261209095751.2459995-3-shengjiu.wang@oss.nxp.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 9 Dec 2026 23:55:01 +0000
X-ClientProxiedBy: OS3P286CA0043.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:1f5::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3344b2c4-0fb6-4635-5035-08df564fd702
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|261022105027099003|56012099006|261028144727099003|261026140227099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	StPunnb5Ccth8kbtx8G2SXr7zXlUGFtKlqZV9Qn7PvhP4rUSwZm1+HksfGxxNzDtiAP4F+kciWmbsTMYeDUGIgKowwqqDs2XWDrXy0wtnITfA2fnVnroQOFejkI7Uhv2nWkEk6bsbO3vvFQmoliRcbrnuIhzYw3WplV6DohGW0UjgLvFty3eFvDndLidPnpX9pOkPgo2GabaP5NySsxGhD3NQeZP+JbDVEaTEZ+OavrubIy/rsBfvJ6LXeKfu5j8NdKNP1pT7qETCs/8XaguQogESwgrLysXZXcN+yZLkky4PLV/qFsuHO2/+FPSljoIUtoE40jykYH1acoTKFid9S9ubhpr2ubL8OgWoXIrYTYoMY9XdYXcXOEGbkb9O3H04VH3QQB8UnVWhaybQMzylkWEnqgqAu9HUUhSF24QDJ8ZDZYOtBGYattTYlIBIlHDrhDRrRWqLWGbNCflohT0GkpYfV+2ghTHDyE/BMjQ6pwNVgR7XDT+VkZEikN8tV6W22TygEcEmYzTvlneVksorTkfyR2IMugCtbRbfIQQNMtK3GmLNd2Suxk/sxOmk5u+YwLErYcjLs/GDNKU9N/tVfP1qVVGoyiLEa66waDJO6KczAeG4DOgrdknyzWRRSb/pOyBOImMNk0grrbVBIsbEIsUME62t6WYmzKMbiTTeIQ0E8S++mGZUReDqKpX6+gTFSavZyoUpu/MBgyYQT7o0w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(261022105027099003)(56012099006)(261028144727099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mpsJVuItDR5ZSlHqTzmsE1PPXlVH456VScspGdTsEJ6IpnM+ZSw3tJMD57LX?=
 =?us-ascii?Q?NDDD0FeP7sLQbiAkEvfb0JbeE8+Sgote+lQ2qZETvA5KxFX4/sQSK2JuGoOa?=
 =?us-ascii?Q?pU+2QAnZoyrDNmR1D+rD3XDUKEia4rEE76m0s6p92oy3EHRw1QFRrDkPsQat?=
 =?us-ascii?Q?9JqMf2YDGXKCcjyTF2P9Tnol6M0qZ7A9pj+X5pnGPJTspJvVr0rXK9jHzgIh?=
 =?us-ascii?Q?DIZcMxD+Gr7f6MxMMsxcwq8zLC55yC48+UoE0I04f+3c9sq+RGlY5TarV8gI?=
 =?us-ascii?Q?sTT14CP+cPDWagd9QC/e2pZ39UnmANH6i5LPbwJziwJySaRHCk8fx+8XaxRf?=
 =?us-ascii?Q?FwcJ7VOcPBEqkTq2CRZnlK8j+B4Eq9hCGFqpstKfJHTcIvqvP55tvPdwxB5T?=
 =?us-ascii?Q?/HSDuDidnoPkQk+PzGgIZNJ8/KaLBmeIECZEDVOHDDSIsdWsroFA5Y0uJDmU?=
 =?us-ascii?Q?/ted+1KGho6aJCDccL/Mb/8h/OMdXuxM7s9wsLET4dhz57PgR9FfSyKZbxi4?=
 =?us-ascii?Q?2Y1L8uPZA1oRSGgnNzRIMxHVQV5Su9uR3YPOxduG2q2CAZeLsKknZlDkxJB7?=
 =?us-ascii?Q?qFsW/eBI5/cspqaZrlDugiChAEKZtb48YOLVsV+8g7y2GqejpMaoi37L6qji?=
 =?us-ascii?Q?40d+0v5IkDUB0biPNM1ALGwrcMtzzwtNhV04sM1nyW6XN76aoaw3soaQb/kz?=
 =?us-ascii?Q?fJTqRS0BuvjC+Mq6Bdke3Ctg9z0aqodxcWUuDCuOexXVBqHmhNwnHmXaC7AS?=
 =?us-ascii?Q?83tFcEw0Bi8lrz0WqI5gLO8TdoHiAYFssIkgJpI4/QBph7fod6ItXctqYlgS?=
 =?us-ascii?Q?EZemGC/ZqXyKy6gQ6CXqQ+HLqKB1Z+/GIY22adjfVA6UtP+wfnM24pa5TNAy?=
 =?us-ascii?Q?/Px6C9nWi70N7DIfEpaJ5F8+xbCq4zc1141gwmC6BsdmtdIGlvh5mw2cBadB?=
 =?us-ascii?Q?nk6MyBOU2SqRgIkixjdd1xFU3NtivNRwKdwo1t/l7nhzssHWlKJXBLTtfd/K?=
 =?us-ascii?Q?x9QCXPotZlhD8pSlypw1dMr4SgAmZ8j+Wb8IwgOD9RM+H4ZVmpXSMdzYOSJR?=
 =?us-ascii?Q?XMix3x3Xk5OZ5kWwq+H+2wlDs6DL4KY8JZCWbWOjm0V9wHnH9lnLl2fODtJ8?=
 =?us-ascii?Q?uNbdh+bnfesrJ/EG/N9tvMyghynPwrZG1H6maqqsJ71YxQPWC9optj5qZDNa?=
 =?us-ascii?Q?GK9Z8U8XrCBYlFbbBu6w8W65UOsVSLQIt0pFOfEASaE47xmDfZVaIW8y/6F8?=
 =?us-ascii?Q?rB8unKGfZ2cjP7AGRp3xmuMN7k2S2C/Y2Nz542ID7psIy+QJ7pCLNsfAQ9rq?=
 =?us-ascii?Q?T7+NgTUtS4p3kCiJDE1oFKt84+N5XTw6LUZppYeHLFK0tEwisMGC3gB9r5r1?=
 =?us-ascii?Q?xpLXJPQnWfQW90NoN+tgXkW5x/N6p9VdQKLIoPiPIP20ViXOMGRCLKnwcMBU?=
 =?us-ascii?Q?u9uiD8bSNAdhK9RK5FhEzXKBLBVD1ycRwRaW0xVDD3w7pi/x59hLDwRpEJWb?=
 =?us-ascii?Q?iDhkKNYWD8Y4fmemSOhiMxxTcciKKE6RSRvqZZyGoxJVbxNT+OhSNrIBlQY6?=
 =?us-ascii?Q?iZuM805B53/vLlH8NQj+QjvRje2jwDdwjillE5FrJxrwDKLOEVvEFP4ypdka?=
 =?us-ascii?Q?hvH53rXTsY4hWTHX8JS1qWPyKyKMl65aSDKYKT+/rsT1hoYd5cEGrXbo/urQ?=
 =?us-ascii?Q?G6CmA3e/u9QYNAn1ghmsd1TLQ5wen0Mdiym1mk8zWj1lbVH0WjnccYoltjgG?=
 =?us-ascii?Q?wqFv2AX5WD31KfBZJNO8P/EyZq9DJzA=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3344b2c4-0fb6-4635-5035-08df564fd702
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:55:02.0960
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q2FCIOPmUo2YgngPl0fRKM9QjO8jtNOgKotODqsB53+2taQKtAjHkxNE2UXE+L2r8pIHUNeIJeu0G2Bf5FnjIYygQaGnrvSbmpHRXQ5+x1s2BJDJLIjYwgTZOFzp9qpz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17054


Hi

> From: Shengjiu Wang <shengjiu.wang@nxp.com>
> 
> snd_soc_of_get_dai_name() calls snd_soc_of_get_dlc(), which stores the
> sound-dai phandle reference in a temporary link component on success.
> The name-only wrapper returns the DAI name and discards the component
> without releasing the node reference.
> 
> Put the node after copying the borrowed name. Leave failed lookups to
> the lower-level helper, which releases the reference on failure.
> 
> Fixes: 05722a0ce6fb ("ASoC: soc-core.c: add snd_soc_{of_}get_dlc()")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---

Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Thank you for your help !!

Best regards
---
Kuninori Morimoto
