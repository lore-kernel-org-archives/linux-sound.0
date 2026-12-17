Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468188;
	b=K/Dnj04uJgQEZIIu6+wVbMP1BL93gJT9tT50DvlG+sb9Crc9hND90KFXks9K/0NQd6vv
	 6eeunZq5Bbs7JagjdQxIL5BIHUGVJ0CSoMtQXgoOW72xJh7Agh1qK9u/W+9CznMRF6Xz7
	 UPhXE1O/7wVwJGaPG5BEZ+brEQF74ZAHg+ksASFk2qTVdPvb2wRBwKOf+dLF0b42VzAG3
	 HcJuoiTQ8SuMD9fPA0D5iMHmvCvfq2yFCkXsjV+HRAVWYZwFArTcjvwfnJJqtWNXX/XYn
	 t4570eZw6AM2wmWaXAuaxamz2YtiNOjTBf+fQWOPqYC/XKtQuvaGKUZD1eZzWAoyFyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468188;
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
	bh=qBow8jgTuLFhO65K1QY6K40kxXz+iL3oOtl4PFbWIvs=;
	b=D3CtUNsMpubE/fyF1LfTf9S121jBw/bagtuWj1D0sGODbiNUwRYMeNheuINFrl9DP7Pm
	 2ACtbqUcrdvo/vYqLBJX3FikXg8rDtJmWb6j524y+8ssj69Dt3a3O1IFq7Ophy4YoSs8e
	 VNRGuhQ8/jcv5SKRUJPhHcg3En3qLEyG0IGq94dq7LCEJjVfXEXoOQJN4rLUCTBU5qvZD
	 2ogajjP7hMWmuxSyEOYhJboj6P3jLSTiZA14xD/3i1qECr5f2SvOhTHUfBEjX6WTumSX8
	 /FWYlo79Kp7np8WdKY73xeU7qYUHlLL4AnavEA+KrkltjxpstJQXeh2pdfZPdnjGfgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=htmKyNhW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.62
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011062.outbound.protection.outlook.com [52.101.125.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC488606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC488606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=htmKyNhW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jY18vGAREng+GdeS5CZ63EuDBCQHnaP9Hgf2F+SaGZoOCYV+5LyEeCtCQcLvr9DZVkrCbJ68tMZHF9Y/3rask9pavZYAjsAinbgiYqv6gbATCl6MpEL069dcfeKcN6IWWGtEwI6t9lAj7HyaIJ4hoqnKQA+8S1IFH3LHEDIb1RHT5Iwj93vTLoVbDK4SqsX649Vc4xxdNzc2uWfwGgUg7qUCXVFZ3VEGyNIHY2o/tw92LKcz8mW7pdqb5i7AFrrqbirm8fwCNJmQl0AfM5N4WZHUvaL2skNUzvPQGQZ/ie3iC0Jmp4twVlEZptK6sSmLj4UY/V3GfMY3aZW62XMygg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qBow8jgTuLFhO65K1QY6K40kxXz+iL3oOtl4PFbWIvs=;
 b=iuQbbA8O4nvbaDNCOwqke6JwIaNiruhF9QNPEMR/SihVB2ZMipEbxIF2BOIqY5F38PAklgZTEZDOvR769cFIfPDYFPUekbyBQsTVhxMF1xz3yNl3ASvN4Z5mSVOVLxOksddX6c4h1ddeGOOqRHNQAEOOgLShmIrjDl8QJmtWGxhFiljB80AifW++r65HGOiDLUCM0lJGHTHyir1APTPZA0CXrch13cqNe2xXVcL3cKlMzsis1JIPWfbidSR8HV2fXhTwtbG62932WOriGDX8rFjxDhiiHVZSMKsUNe5DoD42OwQqoHJpYvlq6BvJI+bBXJeCOND99ev0cYF+JsKF4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qBow8jgTuLFhO65K1QY6K40kxXz+iL3oOtl4PFbWIvs=;
 b=htmKyNhWY2IVMMXpBiau2UaW2rkXLXmG+drmUAwt7xpqUR3/5akUsnziAwvS8N8JArHOQO1ZrwkMldQWcMdDCTf2jTxudPSvOJXx3si+JdYNaFd2ZWBls1K3bUlNzVpVdJn4ueh38FBvDAAZ9hc5EEsF+HnSrPqGH899rw9aGXc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB18180.jpnprd01.prod.outlook.com
 (2603:1096:604:4be::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 00:43:04 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 00:43:02 +0000
Message-ID: <87h5gclotl.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Alvin =?ISO-8859-2?Q?=A9ipraga?= <alvin.sipraga@analog.com>
Cc: Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH 09/26] ASoC: soc-card: add soc_card_to_dapm_stats()
In-Reply-To: <ayJ73RSkqQ-bPsxI@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
	<87ik0tzwi9.wl-kuninori.morimoto.gx@renesas.com>
	<ayJ73RSkqQ-bPsxI@analog.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 17 Dec 2026 00:43:02 +0000
X-ClientProxiedBy: TYCP286CA0117.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::15) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB18180:EE_
X-MS-Office365-Filtering-Correlation-Id: ad71d243-970b-4d66-3bbd-08df5bd6b4db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|52116014|366016|1800799024|18002099003|22082099003|38350700014|10067099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ltzPaHPuIvj1qQs/O0yQO3pbqcdNA9TRyRya5SrZ47a3CnsoOa6h/VLmyegNi47vsh+Whc8KFsExhMvPlA6yCGnMwj/ag3yIRjWK2Wla62yDjPPz2YXaml5PjzVNM0Jp5ZA8WIJXspBdIfoy8XOJ7E4wB+o8sMzDAWfc9DuZrd/u8XKduQg0prmOCh9XKgw6In++7BBzBSbPZa1isBMYZzwZ+7EP54vCv1T7mAQBEgb7peh2W0C4arLkqpGky5XCokMyijfcOWPeE4dVWkOHGPHSeW3fNVUPY8VLZUOWvSZ02sT2MhL1Fd3vmMvYoKn/PE5BgpR49MhbS91Qr2hutrUOddhRCrs3NfNSeuOFehNnGX2TxVk3AeE+H9Q922U1KFSyjoxnhnR7FSraPljYWjx8bwH/InvE/CWzGvAHFHT9U/XgNQ3JtpXlba2rAUR0JlHRdrvKTl9BixiHSyCgwwtLLV/sVG3izn/RCWJgW5t0Q1moAMZGAVSfW2rRVDQN+1Kwh8PXqTMbKFsjGXTtiyQDxt+k/EM1x6DrAvmnCLK1YeqJvxe3OHdT+hAVnHUmxbHfgaVysuyX8Bn4LkTJKWjraxygeEIdzM8ISis5TMReKVGF9HnsW7WCBubEF0lsA59nHTclLXYw2j3cz1pXm4d/jh1aLSHM1cf/qZ3PLaG8K7qopKWHMTAzQ1+qB1Fj+6tnyYBCjwrFCo9vBFnFcYUI5t1Fu735pJK7gznBKwI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(52116014)(366016)(1800799024)(18002099003)(22082099003)(38350700014)(10067099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8S2/XfuGRpc4DJJ+8AsUGkFvoMo/myja6Rry5MfsFDq7fM7DsC/ZIPNrRtoq?=
 =?us-ascii?Q?IPLyj+uLW52uYnqFAl8K7gIjKThzpInm8iD0JPQnZAK19PiqbGPcdH+XEVrx?=
 =?us-ascii?Q?bkrsbTDbRefq8efwKk+PqKCHT0wZVEKy//gXYG9+TUpfoVyhe3xhsQ/7zuY/?=
 =?us-ascii?Q?mBT7Q1r7HQ4FkajEZtzk+NJM1N4/2nfyawlf7mYlrWpH6YYlh/4vUbpkA24M?=
 =?us-ascii?Q?Ekz6tbun5EqJVXqWVQ7TXU/+k+zEgvl/Lx4EWVxrMHrAsqwb+CmGOuV+L+IS?=
 =?us-ascii?Q?hU2ygBbbMZqq9z5R4W54s2aeK35pfJ5DruDkryYtdCCvyU3IXmfrVO1J1u0v?=
 =?us-ascii?Q?z+9sIfTRbdK7YwE+LgUJpTz5Jy9Us8wnvxHbEwcJ7SQdQq4j9BwDF6W5qQ3t?=
 =?us-ascii?Q?fC/aCyovFmGk9/43E3h0alJ7LRD8Iimrag2Zn8OZFl8G3wN1pU+kY1UiPUcz?=
 =?us-ascii?Q?yMcPEFdZRUqOYVJ8WJN3Kvyj9nX50LSEBqpk7cYSVYzppEbb8a3UO661wiat?=
 =?us-ascii?Q?jogYeeps/Sz0GEc92/NVBIgjb+n7VEKelLynaYMfZjIQRGtu0ObFG5M9XcFV?=
 =?us-ascii?Q?xlf70v4SZnWQHr24nTruhvX+zRYWI/FXB/V2kk5CCtbHiNsc6cy7fHQ63PFw?=
 =?us-ascii?Q?IUp67C+1Ki0ovZgnWrOzaZwsf//+6YzcW6fmfn+/mowtiEeGYpqq3v2oG1Fe?=
 =?us-ascii?Q?gIfOQwmpmpMojmucYOnvikmXupT3S+PtJrTSqDehq/81hyugDO7iE+1HGjMy?=
 =?us-ascii?Q?wG2slAprpFAIz1vsAiLmFuHI1OfxW8rWojNgpfG8YyE32izvL4cf6JAlanB5?=
 =?us-ascii?Q?8ykx4RgS9TjiZhmX2XnNya9QhtNVJkZe8emEUA4fMKO/HWjBIyVQ9/8eD4qH?=
 =?us-ascii?Q?WXaTnRKeO9St0dj6nK2g9rBMs2URHi4RDZuJO+NlyIDO13dUcI3VUQ3GUwsT?=
 =?us-ascii?Q?RN4Ej1FnH/JyUYs9F8jyhbbSp/bHCG1DF8MlLCgGDXRFoSxq2TJQY+L2l1Yh?=
 =?us-ascii?Q?9Fb0PFwohOePSMVdDQdE0rIqpLW+3ZphhiFl7/KX3XyU8tWtcjAPmync3jYD?=
 =?us-ascii?Q?jYsrR9waHX9RGfqPtPxgIp/QKGEWLqjMtL7/dA8/n/pm1RyuLRtLBiI7POV7?=
 =?us-ascii?Q?FWNXEX/57nBuPcRb4vylR5TTUj7V4nYf9tlKY7Sot32FAcpsHXoiREx+aH6E?=
 =?us-ascii?Q?QCTD+4O4ID62h3ZetW5WNXlKDtAWN9xAZ7D6r35SFnWIv90cZJ9rsNXFToyY?=
 =?us-ascii?Q?hVkrJFFDAdZFsHzUq5rrlA0dqIwdE0q1c06ZFzDMuTUNIkHo0KOBmL26D7CL?=
 =?us-ascii?Q?K54bYtHa8fpv2hpKZh1zGfKw5a33mEB5aNYkZ6BdOO/Cv1y47UplBn6um8pG?=
 =?us-ascii?Q?G2Fh6zacOFY/PeNDL1HKYfO3GQStL6+9bkEI0Ch5GI4c7L60LC4EUX2LXbeC?=
 =?us-ascii?Q?cu1nNiUzd3oe/k9Zam4m+OJqrF3UYk+Pq66gRWc5q6B4HY/spdJ336O1TsEZ?=
 =?us-ascii?Q?kMPrKKoSqadQkL/gEPsxxc+G688Q/siXlnMy70jqlHgEWe+CnnEphQXINADT?=
 =?us-ascii?Q?ipOBsOTfw8WglYz1WUJpq400wbVb7Uw+Xi4OcdkWD2orce2/Hqb/Gi2JWnpr?=
 =?us-ascii?Q?u9fGFHuaFrDaGfDroWnJrDUrEC0YaFbgAqPHNTWvXITDhjzkoO+75lTPUdBR?=
 =?us-ascii?Q?YAIz9JFs12BNj8TnvkVnA/S+gEASOOKdj2bVVbdzejnteWIyndvJ2pE7Rqwv?=
 =?us-ascii?Q?Dn39l5D1AOE4ZNzjhMe5MXpG+dsQwcs0H3KHm5c5+fV/E8MiYTrs?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad71d243-970b-4d66-3bbd-08df5bd6b4db
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:43:02.6360
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jub6NsNlZct+nMQprv9LKDDGf+JnMADND7tdqNee9y/WvMe+TQ422BdM43VGpWwXXyXgN3Y47fk56v9wG/2XghwMX3QTNX//aezF4UFiPUhNn+wQz0aqabUZpnUmHxyT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB18180


Hi Alvin

Thank you for your review

> > struct snd_soc_card will be capsuled soon, its member will not be
> > able to access from non soc-card.c.
> > 
> > Adds soc_card_to_dapm_stats()
> 
> Typo? Should be:
> 
>    snd_^^^^^^^^^^^^^^^^^^^^^^() ?

Ah.. yes.
My original code didn't have snd_, but updated.
Will fix

Thank you for your help !!

Best regards
---
Kuninori Morimoto
