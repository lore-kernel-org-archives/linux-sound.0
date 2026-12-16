Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394866;
	b=pX4K2WNW3orXD4nuXTjGqokx5b5GgyyyA7W2v3KXLvYTzz+iCsCfO4NGYZYcxZmKuNlZ
	 2JqUHkmRlwwLkgjljElYPOc6iDxZ8fo9pAtJ2HOsnopLqrLb7czN2GuUbgcppM1wwigxn
	 bEosU7fiG+YJRBYiCZgAed7Gb0F9mPFbSvzTERlLnhUMpLxCCQfv82QGTgYdKELAozcjX
	 bJvMMtEtR6QNi4lTzGqVADrrVPbW+ya7W1q1Pp6a+E5K5t3l7RqcIJJgA+aVkoVZ9AzkE
	 SDVzWeoKsNOqGR/bhnM/betC98LteQFqlgJKxE1bGhHDeVDeKbCq0yAk5Fc2yuMcdHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394866;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:Date:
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
	bh=GLyEYzn/X1weo/ZmHafouWbxMMmQc+OBkj0h4VdpVME=;
	b=CSo8mk8WL5/5JZmLyfTdPBLAByg8mfffC1gP32JZe06xQlCcV25KuKPmlEqeVe/2E3PU
	 KbR6IlATqG8pidVsrQ0r75CSvCc8iDyrbyooIzUigF21P+BbVRbeRflv4dv/w1p85h4oU
	 dvMg6iewG5stl2mhBk/06pyaoLdpw7t91+t7k45gdfyXvNRa/9lpObXlMn11ZCsZ49k97
	 gNZNwiFMRZAfnato/plV2JYscQZqmtQT/lnIxZBLc2nbX8uPW7rOpts44A/tCVrRrTibW
	 gJHdHLHCcEcpWOlRqW6mp/OlRasx3CFluDTbrdh5nK56j+a9dA+ObUmv2aiZVXsX/fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gRTJ5NCw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.53
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010053.outbound.protection.outlook.com [52.101.229.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7778C606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7778C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gRTJ5NCw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D3KeDqwTCfVzelLlN3kpC01lRuP31BYuMZ9YuGu+KLTec1CcuwzXJITgbDvQ3GMbfJZYGKOIGDSjcSx2EgayFvIyrNlhemSbaKZXc4h0Q+MeyQbzTzpIhFAf7ZqDb6iMYQQAjCtT13zcOgP/bydvTtgVSab2QWLfhJ19LDwNeV5daFchkyEsk/heZ/Oc2aed/dyDQ901OfdLF0qBU39DL+NHchK4wG4ovQ20XRtdgAq06zdd2nUGJUt1xifvowPQpGkMP7+3FG/DeLT0HbmEm+C6o9FXHzBFz5WgjP3p/FIHq2Cabw5Aynfqf2n2Q1phqlUwD8pY8R/nlDe/6Kxj8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GLyEYzn/X1weo/ZmHafouWbxMMmQc+OBkj0h4VdpVME=;
 b=keVN2ir9zSMMryK5RJb8QoNqCZGUkrwVm2eeNs1ZNEYe3fdKDlhzlAU5xN0qe3VkqeXFkI3VwcohVf4LVo2dAE1EGd01+QHqXhnE3lU+n49wJuNB7NslBzgxJCG2UjYhRwCJIlZNBxKa4bpqev2O14IS0VB1A1j4lbjAHWDtGcxfwSlihgsDpAhNfXcQYUppNUeIhQmdKH5BHNP2C1Un8U+d74BGJQ+G1/6THFErsQ675hPIufduTg5xHzia3pgZoR9TIRrG7oPPhosztr6uQ88aSltL48i+3msGrFMd4av4bCXQk4XgopInQuIApIzqSRkLArmaQF23BjFUjCD3nQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GLyEYzn/X1weo/ZmHafouWbxMMmQc+OBkj0h4VdpVME=;
 b=gRTJ5NCwgIWNJeSqMUzthhuN9u4YyqtTsJJjcuXlQFfzwihUgzlLfSFWy6qEdFta0HbB8s43H+hrZEiNGTZg2UV9+NsAcCkVoxE1TqyEx5iJpt2ycQZyz9t/7IMk6RS+f2tYhbt167EW8OO01lu0GGzZXFpc0VGGZXFWRBDGP/Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:03 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:03 +0000
Message-ID: <87ik0tzwi9.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 09/26] ASoC: soc-card: add soc_card_to_dapm_stats()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:03 +0000
X-ClientProxiedBy: TY6P286CA0006.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::15) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB16925:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f38629d-6419-4010-bd70-08df5b2bff40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261026121527099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VJQ2DybAXHREnEvhSo59tsO1KNNpTNACXA2yhaEfdoI+Vrxk5x0Zayj/Gp8VsEsJLjmxQK/QOBDI74eRiQ5rUhYg2dMfw3KtQhMxICQ/70gO42Ex3/BHeMZomaqi5sdXWGlIXxUntlbdTsIUiCclXKwA8Ex7fO7mmdlJCz0qIcZ/dTb/qJVycZxl0Tv5OpaB+c3yAbAyQ7CAY4Vq+O4DD0eQscBzwfoi9eIcn+Nkc8cuPCf2L2KV3ZXqGBXy9LU8wuLijvThJzCYuS7mVVBImeD8CzKkvPyeyC9y2ZV2mKW/lWtDFM5XypTqanpFMLgcXycLqSultSUi48zNq6OrKSFJjqlz/SpqcDhBpRf+enOBkfDDD+SXu1c61L7uTbq33kATZUade18eP3rA8ppbPMbMhiuFw3l4eR0fP6IHSqNQNr69KLr1DHyPqA2AyVmNr3txM5TlYKSv/ss10iv4R6LJ8hDpwWBG6Hji27wSpduR1FQ/G1qLByYTVUNqZ7jnHp9nBM/l3TDGLQS49sgU46BoNu5bx38c1TA0JWIJvzOCWteRC4jzfQvkHrdpq9hmMqPVhH+bX5gngGlt8C/qxa7PnwMhwGTA0kdqa0NCrg515vnRZDW+J9ajjuqw/uoc9ekVidci4DOWq2i24KmypTqO81MrK4OJJf+5Em2J8ayTYxyP2NLQwDTUZ8thnVZBapPbZL5PYR4Q28y97IfNncUbHLpFY6KTtWj+qTZAPS0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O8qU8cyxbWVKi+2XklMQ4O3hwKJE+sA9b2mJjm0RRAn5NlxCHd/FqIt2BdXY?=
 =?us-ascii?Q?chsJG4it3t5bYoWDF63e5zLeogu3ljMr79AetVpcOfkL8FRoIJeku0Ne+Del?=
 =?us-ascii?Q?NqmnYTlxlIoe68tzbIV4FJ9VNfWNtxJQSEZquvHLTsXpTkZYNlTVqAV3wt+T?=
 =?us-ascii?Q?eQLp4CQlpO62Hws/WWe3Bpl8ZorpyzAYut3ABDk/GyXR31c29mAu/IMECyou?=
 =?us-ascii?Q?dFRjwIo7saeItlpYkuDVDe68gbcF9w8jevgtiAQLsvJlIj5P/Xu6WNh4jYYe?=
 =?us-ascii?Q?60wJDEMJy1NRR3eSay3v/6HQWd5F5S7HCM7Txd5K+8u7K/q/JF6iKraPA34e?=
 =?us-ascii?Q?EFnyoOhbVk9rDvH5BjKNZwa208y2K5vgb667Z0DfSdxG+g+VAUgWVQu9ZKCo?=
 =?us-ascii?Q?ZRg2kOFXol7dncDwT9ORW/64HHqkujIA9IdB3C172cNjFphiwIc6IsgOySZV?=
 =?us-ascii?Q?ek6WLLBuC2wH1MFaqm8fE/Jad8iLKsz6+PNOHCHUL1WFJ2uF/GNV8MCwcOrd?=
 =?us-ascii?Q?KqrfcWvQEF/2WD8M/ZrfxoEOfy7Qzo18Ji7l3ABws9++u/UilJXufgCXr5P3?=
 =?us-ascii?Q?E+KYB93rCOA7eWF+tI6olyP+wga0Q+OEYD9eLdqLaxddXR6CP0RqnbEhP9pJ?=
 =?us-ascii?Q?RpgVxUTrGujVzwJ3R3qItmh9sCJZHM9Iy86GEbktZzkmy/eOFw9IAIrIfVDK?=
 =?us-ascii?Q?7AWYK42ej8p0K/H1oZTZGSWRjqf8U6lsqo9uI+mHPG5l1oOQ480DjZsh7Ex4?=
 =?us-ascii?Q?klnYqjz2fSAh9+gf6Ijbr6Wpi0Oe8Zfo9hHzQm6WzoK7Ege0+CeBlLhXNkS9?=
 =?us-ascii?Q?ly1btrEVAlANFItds1lHGKoQMioY/+t62dS4f88o/zhtTvmoveJDMRF8Xfg7?=
 =?us-ascii?Q?tL8U25yeMCqPEXkNK1bWlQqCSb0HyeJOz6LThuCDNX4n972ILWOnS929bwTA?=
 =?us-ascii?Q?NbEwRZOlVrz1F5UF+4bZRy5CrWZgA+Dw7HgGRkQDs0jV44j3odSuNyfMLtGX?=
 =?us-ascii?Q?y7JclU0/OIzDuuyAPNwyYCKIQ2eq5BtzTfXkDphpXQG7Jd5y41zln0KVaB+O?=
 =?us-ascii?Q?vyKkUx65FR5pvuXYnfD+LvtZbBNZzgGH5hU60F2RFVqd//5RM/pHGABjtt7a?=
 =?us-ascii?Q?tp8YPiKvQAry28eyXMCaD733Fg5OuBxrqvtBAEMWlpm+12/NVh3Gw7oDq7+O?=
 =?us-ascii?Q?HEik5/T8iH8D0CihXb0WjTlw6/bzVRHidKP4zzGZ6pEKMD28Ai9cOyTWKSam?=
 =?us-ascii?Q?sH8oADal5KXgnMItYnzCk+aXBZ3XdhMmvtbK1kN6ZQwGxIg8JW+twMmhOqG2?=
 =?us-ascii?Q?q0zkz1WY9hsb5Yhiu1FqtT8wDZtZWiET8kw0ZWO8Tjtr9rtzsR8yyVFGARxv?=
 =?us-ascii?Q?9rixQ7+w8Vb/GeI82OgcqtBkFU0l1Yi+DdnF/NnZNymjCjbQILVlOJRg04kH?=
 =?us-ascii?Q?Bo+5go0PezTkfIZNQ7CPShXW6TmP2twgVIw/zezwWfot1JuIxYJYUrgudeSc?=
 =?us-ascii?Q?uZczTZ7Ll4+kjr42wxVmuZxF9ZnPLUmzI3y15C8ZYB8ZZjDWdvNzQJwT7oHK?=
 =?us-ascii?Q?TVITjdqPQNZeeigRLLY5j3bqpdRd0b/4+2EMgPy5y9s6GLXMPnRqUugClrws?=
 =?us-ascii?Q?cB8DUCj8NRd6GCN4DxQh4nBKL7pxBba0u8bTSa1llabIJGbTmvpUlqz9U/CP?=
 =?us-ascii?Q?i+KlFBSSGFCPaP3YXbxuFGbw1L6dOIu3Y7QTz3+Kp6I+AKmAR+Yb1iguFZRP?=
 =?us-ascii?Q?b/L7L3vT2R/BcO1keh7uDdiJMYZ6RKsIC0gK8tr3KUl/P93RRCOx?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f38629d-6419-4010-bd70-08df5b2bff40
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:03.4737
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3aX7nTJZsRqHUwKkS/lNqDrWyMX2gSjI9lA2hH3QKP49lPAi3zvjTt6IM05oU3PwtQYgONOSGXIXngCxmOZVIl5ZSDNK2ObXykbrgb5JeqMvXrT1F11GCo9b5SOFyg1s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds soc_card_to_dapm_stats()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 782bf64fa2312..f582dd53e391f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -96,6 +96,7 @@ struct snd_card *snd_soc_card_to_snd_card(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
+struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index a3ee297e2927d..26e870bea3bce 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -33,6 +33,11 @@ struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
 
+struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_card *card)
+{
+	return &card->dapm_stats;
+}
+
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data)
 {
 	card->priv = data;
-- 
2.53.0

