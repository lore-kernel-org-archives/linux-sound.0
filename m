Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080188;
	b=qF7hCRbDjzaoIZIkESvdFemPkkX45HF5vj+J4udCX04kGWQlkKtG7lFHWHAmq6mHEXcv
	 dlV3PnJ4Ge6IiclRPphXmHajR2QPcJM4S6ZSU2qMuqwWoUGbFmWMPbMEXN3jJkACgWEH4
	 5YXwsQoVMq+SNRSh3FZ0s1/opZ7LnSCL1F+IOLqmjARPgAjrMHAMDqzbpuLeYZrVDkxIR
	 k1yJM/SjUbnCHtmLGhMCk0NcLz7qHgU6fju6XSPsISmEr3ymX7l0jLZrh8rHuqULWjOOJ
	 e0r0AfmGTdANWg8zMQdTMWN/9jf17xdOqvF/Cmaof1c7EheotxrrPETTDoTf/pg4ELA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080188;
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
	bh=veGkdrgwW3JybmnXohuEbbU4kw5dQROs4gYsxqrarQU=;
	b=QXEBpWTUQ7MtmYHB3AAY/c6kyJ95cYTAAcYLH5BElDZFqIhlwO0KNfvWVyVHtgCvf5jk
	 ukYdPiOF96079uPEOHgOemh9huKTCa5GGjZtDiT39sOeabYZIVJzl70NypiSTtfTGOL4n
	 YIpquLf3d1ydKxF6dJbPsLd+OWPryLGq+u2xKEi6DbDNTcSRgUqeK/Q3Cha9wWKKr+7El
	 ZMNnjvbaoVn45c8pXp+mEJRaLAwtvBmlC6aBpZwK0OYKvYGK4AmNmSrnN0ad4u+vSn8St
	 Afy7xhtIiY3lwE6rSvlHXnEsL2jSlyB57NoDGev8XhktNn+aM89VUWVV/SDjQRxq11w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=kvknYLbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.9
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011009.outbound.protection.outlook.com [40.107.74.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D307606A32C;
	Mon, 30 Nov 2026 23:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D307606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=kvknYLbV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zFR79pPCt1sQHyhnwFZW3Nzc5OWHwju4wNrWXofAveaU2fXu0wmgi9NJNom7+nKUKqs425HYO8zQpXltiKIxnt596yt8dQqGrYQGdQ04wxkfyyoBxqa4XjEDO5kro4BHPGnXcELSrCAjWvVqMGNjLsA3tzppUK7VF2H0ghvNtvd5Cljj2/jBcy8OkPQkOl8+OVo8fYF0DVqD4NXJw5Szvy7ADkOKMeB067jzR3hpu1VVqPzbJnkngz0T5MdiWlL4BSHr8iqgGCAxWGU5XP9I5WzE4IDnFTNodYrJnEAN6v9NrD5DzjXyYIBADG6ekapA1+dAg5VjvyNB1tE4aGHH8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=veGkdrgwW3JybmnXohuEbbU4kw5dQROs4gYsxqrarQU=;
 b=oVsVJLmiV9fcrribNcl54vEJXBDZAKCYR/zZMJ3HKn6CdDGI7wMLnKq7W9gbePvJxT1kOVxlUeJzr583NOpSkuwJSE5jE7udZWPx1abuOdQyWHGkxQa7w+XWXQV2A9GrRYoQGSkGmWUbpTeO1kil5Jy8O6zXGYtu5b059BveWvRgGbiMnPC5Snss6knOW8pcTb/NfG3LAoYuBKGT1MEXLc0eBHcnF8ipHlLR0c1dkmWjvzZstuVAdf/AU9UInoRoYD1AifZ/MrXAGARzNiOMQmQ2/v6zkJc+yh+yESJB/9y8GIQRez7W0M8i2FB41Eioik9+mkN7yvfLHwwW444RUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=veGkdrgwW3JybmnXohuEbbU4kw5dQROs4gYsxqrarQU=;
 b=kvknYLbVUUEqC/2GOX6lB7Zpy7Ur0gDs9ZvgCG05piSeX6CuGJpLo8FVRB98ucBSCO6y8LQZIpbqIs85xgd1U+iCRkxnjsckZR3OcUXrxDMLYp/3XR/1a58vXsJxEmbXTmYMyc4Lt/m+Who7cu0VbVluKgXg28ig4BN0miPoPRU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB996979.jpnprd01.prod.outlook.com
 (2603:1096:604:826::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 23:09:45 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 23:09:45 +0000
Message-ID: <8733shrk5j.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
In-Reply-To: <0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
	<20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
	<87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
	<0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 30 Nov 2026 23:09:44 +0000
X-ClientProxiedBy: OSTP286CA0040.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:224::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB996979:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b787af7-789c-4dfb-ea0e-08df4f3705d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|52116014|23010399003|38350700014|11063799006|56012099006|10067099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	F7xZ3cHLAKfp10jgbeBW8WzAtQvL9vDVU0pv0n0VcpiSyALnlU0l81b00lqWuzvzEcPmzkuBdy/r+cAbfwu+0Laq1EdGhrTtVWBqpVEm0N7EevT0sakXl/Kl1jlDvtMQE0soPaJt/CRMn8JTA5yK11RhvjD5C6VoqRNeJRzbQUxXlkfU0j+jZGKWg2aLJV6Kx1jvt6yZMBDT0dVO1QCTpRQHx9p4zeTnScsEbCVXYgkJJh3nNoLdwpHE+M5CaiA55EwkQthCp+/wNdoik6+NLPxYuwXaXwhMxgmzKCCmrK22sLg0LREy8Im3rCbhn5uj5rO9kqbi8Po8Gp/UZVB75g1sRimh4MJuiHXLaOY2TfL8AJNxqWuXYii262UyGqwfm18x2zACiJO8Jg8dZvLnwBM9wtasgPFQA5Uf19DdUJZRSlNZBoHOnJ7nScO+USrQDaDPyOsCT1W4cOkX7hL0kavCkXYvhOtqJAllqjx4+SQLxQLTcEJqFDJJ8gKPi1N5c39Wo4uoONs6aWx1ZcgOkxeK/aVyD0HjY0i4MViHMW3T/70Tn88gJ7CZvtyjy3RcaS2gDBfLR8zitlNsc0RVseu4UO+zdo8O8PNCeGMQEYWgiJyylfAwatBY/KKds4gyDpIhsmud2CR5m76zTo74df319D5CrGangKRXxqV0sjv1SRtg4BS3KdYTd10ODakpOdIws0oZ4lpKkjDYeoI2fqvmyODnnG7pfF00zHkjxhI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(52116014)(23010399003)(38350700014)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BLxY+olzcNuMMnye7XZNyGS+p77tnWktb5/3G9g+tjwNCtBILm/ls6ETZWZm?=
 =?us-ascii?Q?f0GCu41UKnIMYnrsqZ2F1nU2n6WcxLrZZ9Ys8HhjPeyQEyUSszbQqISLDwxa?=
 =?us-ascii?Q?HkQ8BkgSGMvn85fPe8pzM7U+j7KJUrmwi8bKjaVzGuaezxOsXtLZLZ9t2CjP?=
 =?us-ascii?Q?cBNaLRzIS2wI6YXQ4n65EbV5R/Lp6+RN8F6UXJIrvp0qGKk1AuiXpt3NzxLU?=
 =?us-ascii?Q?XHP7YkFUUOk2sXIVEWXA+LNpfEpN3ho3nu86k83QewygeTmctYJIcU8RnquY?=
 =?us-ascii?Q?1hfsA6C9tsn2UkXAbAfCJD9UiHQhEGufI7nhzPhh2s0bX+YymlpcqgLf2bHI?=
 =?us-ascii?Q?KGV2Xw/VQ5Fm3w4iNgtRKlRGQ5uofB/RbGh1d1P3Uw3cTToS/XdQxqm9totE?=
 =?us-ascii?Q?eKtaYtSJvJMBH2oTQPr0G0Vwhubqb11x+2lTM9J5Ka+Ao6aDUxk43B3AEDd/?=
 =?us-ascii?Q?GFrj/ChR8XFTmp/xrA/nKvQmZBUVYUmuu5mRMt/LH5mgxgOVZ2qysTsPz3mz?=
 =?us-ascii?Q?34KbH5JLgoosGMSCGpmuQBG1jC5tm2i/Mub/QkC+gZfbo5lPmG+765UBEiha?=
 =?us-ascii?Q?svcrl9hqiuJkR7VJXYQBhj+a5vPo63oDufvSR+u7St30l3Br0ER5wvZECrUb?=
 =?us-ascii?Q?wWMsejXi4fzBiEUfPdeUbOqQdw8BOSz1OxIiQ/6lIKbaCrQkamTARJgvvrxd?=
 =?us-ascii?Q?3Eg/sgtaKizJNb3PhYWgyaJjHayXXnRm/8J87w1qcvjc+5IMaw4cKEdEhLUf?=
 =?us-ascii?Q?NKWrOiBNiFDD3z/vv7XeE30UDEjvJaWh72Z07U0NY4fxEkFhzyAPDxX7EW2W?=
 =?us-ascii?Q?1+IeI7mQLGgoQlZ0hQWzQ6QcBcEeRBvKP3VBv71El1GrSz6reYMyjfoK/iTa?=
 =?us-ascii?Q?e6t3fvUrk/jsjFdQ9x36W/ngsxKvEfx3tdFCesR2YBF1hZFYpsgoaKBcOAoc?=
 =?us-ascii?Q?vUyv81wqmvtEfaUzyOkfsGR88Vk0jWRSBAttmMK/gEonZW3RlnhCcdg2GPaf?=
 =?us-ascii?Q?A7bjpWU09AuP1kVIUbqUyD82PrTcdQ9AXKE/dDvc/+V/Hqb7d1Sozrm+sYI/?=
 =?us-ascii?Q?1qeLkrNl2SzyK7wvQphzEEKfIrcJR9GFxjkD6LgyMso3fEpatU3t8AddceSO?=
 =?us-ascii?Q?IX8godSQGoorv6tNiEaXq/NWILa1BqhAYlF0afCmhEEO+0XzD2Z7Nvm8gskJ?=
 =?us-ascii?Q?SEurHta6HdQuAc6TLdjaoUOG2/dAe2gTBokF3RzZB6rEdJoxTSgII1cbCZop?=
 =?us-ascii?Q?BUBzPb/vRcbpoNCxTNKoBDliYhby24eIZfQu/n6aV6nATC3bqe2M8Anjr39b?=
 =?us-ascii?Q?2A5k4k5khm2PWHJaLm7UnD930p6yMyxrTSDpVJDK1Z2e4VO2VA97xScFOvIu?=
 =?us-ascii?Q?5N8HEAAPSgdVgBHu9K39zfTZcm/qr+jc3aHCZvNLCdayIsOukthnj/5PlN8e?=
 =?us-ascii?Q?BLAMGlPQK/2yT9WAD7EdnGG0jC7LNDgLllTjZyhk0r9CegTWTAfqwxnt6XE/?=
 =?us-ascii?Q?VH3bCuh5OmWUwZlqd1JiVdx762ttY1dZPFPjsudvpbmzS15cteas3aJVdTC9?=
 =?us-ascii?Q?Ra322aLKFy1JO16nncYIGIkBBrGwbeMNcAApMplHYc1N98AxmyvvSOJBn8vc?=
 =?us-ascii?Q?LoxfwTRlYVK4Hgvz+7KP593NI9r7qFEmiRO/UyMQAkVIAHbViVdeH3UuKyd+?=
 =?us-ascii?Q?xjyUNXqFkpf/Ce34gusQXNZVy8A7xRy5GoaO3ec9Hyi8dORqRe01lMj4Mc8Y?=
 =?us-ascii?Q?RPVmYut9+z0AvF0fZq7R4WNEZ0AneSw=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b787af7-789c-4dfb-ea0e-08df4f3705d1
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:09:45.0048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XAOgZR/f7Q4eCC0EuBlYk32bV8cE5Gq+pH0UIT/07OjmJP3WdLX9xD5SvA59magp82P0SUwrNuQiHi6nQOdfIZ52H/HcjdYlt1OJAFsCUPUUfXeGkJXC/sCa3Al8U3XI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB996979


Hi Srinivas

> > Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
> We have two choices
> 1. to keep updating MAX_DEFAULT_CH_MAP_SIZE, in my case for 18 it will
> increase .rodata by few bytes. I can get away with changing this for now.

I think this is enough. We can update it if some user need more maps.
I think it will indicate the message if not enough.

	"needs update default_connection_maps"


Thank you for your help !!

Best regards
---
Kuninori Morimoto
