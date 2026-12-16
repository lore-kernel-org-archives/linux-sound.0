Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394985;
	b=DBOVwI6sS/fFF/EyavQL6gY46n10LnpP/pdiJFuqfZ99aLJSfivpKPYZ8o2VoaqmRgff
	 BXr/S1ZvrmzZRabu2xoONWvgaa2Q8szObZzkh6pu7yZfh/1OWe2EjuMWxPMaVmPYQLWJ3
	 kByxUFW3SZ9VZmzrqUDfBsBxB+ebXYYfofumPIQdxOjKVEtnoma0j+mKNrsWne+LkoY16
	 aKleWWqFw31MgYHJShO/40R5/I5YgZgYBZ/sOwGHuQzaNvmfle7W+JpSY2CKwVWXRwWYr
	 ceckZgAQ29MOoJ7KQOC8XTMC6uRL4cx9oPbMLD6+gLp9qc/IshmlmspdQW3Ib1jQJPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394985;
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
	bh=xF/B9+VUtJbX78J6Bu9r+dm5ZqFgKGahwLuYIRzoMdg=;
	b=4CyTryhtt266lIsNTf9rhbpkZSsTKVSUyNzioOKvREw1SRcNbrizykufRyM48HdSQ7PI
	 Trk01YLas9M5jAeF0dsRr2Vymtn/gDzDgBB0bOfHuBTtihzMDXg+8zAssAxg9TmNbSTEm
	 5+0l3KFQX6EbYaYTyKmUw+ozRUzAO8MMId0RZOheGFLPkbn9hD/7mhJeWxwlVO07+OFve
	 Us11y7pfTFsHz40RgYA2La+l5cYIWQB53+JA9FYS+XiVwSp+FcbWKqp2r74SU3O2SAc9b
	 gvwIPOJBY4Svhytpuveq29iHlgdQBXXtmJQ+RuRBjwEmckJMHjE4Em0GIz5QvOB3cVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DgXHF+CA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.46
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010046.outbound.protection.outlook.com [52.101.229.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE46606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DgXHF+CA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V+aCbRNc3e/o8BXNNCW+6+DEht0CV79D+urBxdmF606M5Ic3aoRk32tJXNo2JghQhbGcgOcv4GVgdYkNskNlrYdpT7uTUGmv1uuv+foMedrEWxuBQVbVSzGwc875B8V1iQqoPWaUwYxzi7mHosMeaasw6AURMuhZ2vG0yN2YZeuIzWOM/0dVlt7JT18iE8GjeLflxDJUlEbZUBZVG6Z5k8y43x6k128m1vZX+GyOrO5SDquc44FoQWxrDCuPSFTpwoBYWeiQM8CDBAJEN3v2g5NYv7O1YpChnz8GzhLRd9eVGeHVFdn+fj8RKlf1U/xENcB0qvAa/UQpSo1r+y4+Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xF/B9+VUtJbX78J6Bu9r+dm5ZqFgKGahwLuYIRzoMdg=;
 b=PQ1ZWIE4RMfXUvFO0JmeAqNXboUzLnGF3AvA3Sk4OHz17th+rUrPAXTBbmYoRoBwdYsCUBlNro1UVbW7+7R5rciLYZPAq+AEhaASA8+1Is1tszgioCa0hVb4xqPd1TyioF7DgDcXw0iYVuFopxd4Uln4fw6dWVuh5Afl3cEC3hxwjUop6JkQE7+BRvQY+5ponPydoWDDpcp8lWNLn85fLDOGAmMgWJMGjtneLmFKLKl5t9+iLiC/n8G8NeMNqE9WtARfieU3fO1b9q38/WEqDK/HDc5qzvq30Ma1IDD5HOO5SAa45sF8GRMmlIAgpc5qvPQTNTFawF2SmPK+KoHDag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xF/B9+VUtJbX78J6Bu9r+dm5ZqFgKGahwLuYIRzoMdg=;
 b=DgXHF+CAQ+T45cHvWZ0IBji8Nx1iLrQ3kXuTxcezbdpV8gTU3+k75KyVi8FS1DhDzNdjxYj9+kpaba87pmb1ywMZlTNKkV3NSOIoBikS4nxswFbFROcSyO73OyN/jIAnsjxd7hr1M2Txj4uAr92Qs5tPMI9prm4rEg5rlDqMGIo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:23:03 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:23:03 +0000
Message-ID: <87y09pyhuh.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 23/26] ASoC: soc-card: tidyup for_each_card_auxs()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:23:03 +0000
X-ClientProxiedBy: OS7PR01CA0057.jpnprd01.prod.outlook.com
 (2603:1096:604:254::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a527a022-3829-43ae-3e5f-08df5b2c46a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	s+jvH6+5JrMj7U8JU+VsBb87usI8JTyRS7hgeoX4sHMmr7SiJjDT2Tg7Qojzz0HRvaOS0Gkl5XxSNzfJj3/gY1MSy6K70obXPmQeFFtoqfABrG1xIalIuMrOVMneM+RqJ7dAmX+/xQgCT3/MMUDZ2Dhlj7RWrTwffNZvCNAmXru6/ppaCNYxdJNJ+g+UK+jzr/aAPHUnxa/+mmpC80YJLAx5gbhqjSeqyuMjdFFygqv73jsBW4kgjirIm8ZM3ldDqHKqbFxfOXRA1FnVPTV+OJDcWuQ4h+Y5Vn4/Z6eF2AzLoWKCXVwg2Op+yEkHmFdbWe0JIWAIIwesPgz4ARszhzioI5B/LPnaCMG7OzOPPKtB10u4k45Gyr6n4CgLbi1wJbhPV3ZhvajqyvnmFDw23EeM2ED5UJfSj9NvdQme3c5N6ySfVVD92j9xaO3maz08/sAjHYSubU2pVaEnecLrd+Y0emCHIM+veWq5TV69durkNdEKcQFtVZV3P1/GbiAdT6t3WLK+xmQXaSIOFVBrXUZg4AwQBxmGRPGxeAM4XPBhNhc7HAvgpDfOyCrOmk7wct/0QZ33+ZHJaGZZdzgTa8RsiO/Ydv906zl7gSMIj2zz+Nm7Lqm/4saCG3AfzajloklshTg0sCylUsfKIzkDtxtSAdWUhGHqvI+l+lBJJjPZT2NNjwCmBmfaqo/fCmHSSqV6+R8qwy1wuOSYZzV4frhWHtVxsalSdRcIv6t3XNc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tFuSGQfCymeELF+38d3k+KAH6LlDnZu6W2jRO4hms9laImmx7lch3nUjYadL?=
 =?us-ascii?Q?b3sb8J2mqNNLAT/eXVyudiKUuyH7iWOwfFmuUj4EKXKnsMQWCkJBVlR8WxzE?=
 =?us-ascii?Q?MTV+ia1fu29KeFyhKtTQjdvDfigVlClEyGYbju3fNx8eVzej+DAQ8IjBdQPY?=
 =?us-ascii?Q?5ySXnkvRovUkwLbre6yFKzff8mWMqNwDaxB40YVPV+pMH3Sz4evpIn2EmLk1?=
 =?us-ascii?Q?l4pEnXX8uHpHfzDCO/tSQE/3BOIHbbcIFWIXNT64lXGVjeNe9eNYsHPjqxBc?=
 =?us-ascii?Q?yRrOTNbPGIgeBNX6VrlZ1J7o0Mc6uKBuHguTrI/AJfJZijWkX/ua/XMHMK7i?=
 =?us-ascii?Q?RVxlJn/uPh104nGY+7fX6kW6v+h+46inEf5DXoGtD54qtdksZydJwz9or47C?=
 =?us-ascii?Q?lBgoFkYkOOzNNhwZRFsLz9qK+XkWCxoafXrEf88TYaAPXFJR8DR6g4+v02zI?=
 =?us-ascii?Q?eIBMQuBpEOkfgejQhR+QNfomsDDMXH7UtZ5kN4QNaYGgkwWdTAGLpQ5ZtT4o?=
 =?us-ascii?Q?2CZtI7meKXGZQay/fGewvJjERzWUepEu1ByfvWC+rH8kBF8VQ4FKJlscE1sX?=
 =?us-ascii?Q?DycbMakRsg+ynkloyOhhX3g6b+2x43fOO6Lq9GoETIdSLC9xFZhXAo/RMAhz?=
 =?us-ascii?Q?Se9NSv7V251o0E2FGmuF/p9Bb16CuPN2ROhLmCX1vYCd270QEwdByrvN224X?=
 =?us-ascii?Q?fvE06H8FxN4jAWCJbyq1vzYKZH0GiSvdt2cvfctth/cxmp5UXq5zwYtqpZxM?=
 =?us-ascii?Q?qyuLEWgXZ74mo7nHYTu8lzSFBH0YbBYNi4SbGhh/b/l3TPGdf/X5ea/jWIoM?=
 =?us-ascii?Q?fSVhV0pHXBCs37U2nAG5aNAPqsyOu5+HKUfMzJrwBcsfkmoUw6nquttSzJig?=
 =?us-ascii?Q?zkajyQefN+tf23eyl2yx5JgVIbaxCcziypzYMEhYffrMDLbWvnWudcmL07Gq?=
 =?us-ascii?Q?UeYbYuqdfz0gDzDYX1q8dyeNPa5qW/K+HgQKgJl98SD2xmByKiBlXB03m02o?=
 =?us-ascii?Q?OYQsytV/TpvTr5kMUBrd1dJpqNcMaFwXldL2cHW3ZOnhrwx212UVcpyucNCQ?=
 =?us-ascii?Q?w3lG5/9a+1soj0fQYM7RSDlXDY+AbpE7CTT3J05PqnEjYy9tD7prmNMmJuer?=
 =?us-ascii?Q?K4FUWxTGio6QhDZioUXgDL/c/EgCFOaRSNkBvGx/hJ4BbLM1VRqf10BmRsZS?=
 =?us-ascii?Q?mtN3gMhwLZd6QIQ+mPrC+Jnca+dCWpw1UIaRLUA8h5KW7cK+NW/Bxi375PoO?=
 =?us-ascii?Q?W+sFZGuK0Mabqyd7mKObSQw7D5Iw20vCLdqo1iDWmQ8fz1T7zCvkJ0Hef4Dw?=
 =?us-ascii?Q?mgObBNtTTUcWxvuZxXghHOk9ksHTA/KNe2iWxUK7olAeeIBY8r3G7UCqnU4d?=
 =?us-ascii?Q?ZOChl82jQitJiFzZpPHn7oANpwQyNpLhOqO+JynoVTbTA2sAavjxLuDSqdG4?=
 =?us-ascii?Q?yds0wy8PnHpaSUET284O50SX+pj/kmkOGEzH2rliFyLyj6ejkxVuq1sybREw?=
 =?us-ascii?Q?w9r0DksYw210hfadPOq8mIvwiPpsfwHyHuo1wv+LTAv2qHFKxNQbL5bzmJ84?=
 =?us-ascii?Q?uC6LRGivLdmIHNiJUrfS6xIWbr6edlJMKpCJfYiTA5qtedXc3wj72JedXS1t?=
 =?us-ascii?Q?5uK1S5MbLm374PSQq9MU+ecKM4Gz63XfVc0emeNnp6tUTYJrXiWZmmEE6ddo?=
 =?us-ascii?Q?AZDqv2Ro9zQ9YC0eM2P1P8QhALIhMgsM6P0vfcanqp3p+nhPnCq8JkqM3eJ2?=
 =?us-ascii?Q?SWWiiFYUvojeiwOu6Uxp5hLtD4czBPrYprnVPDtz9wwu8tXh++T+?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a527a022-3829-43ae-3e5f-08df5b2c46a0
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:23:03.4323
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sprvvtp7ZHQlsIaX4K1iQ/1O+2j8xmQH4DW4bSSiqs3jgkw8T8McnDrBe87H2uS6jdSB8sPyaAZ6MuwzCFT87x1z9Mzt4jFIe7jzwZ498KwF+/QGsTyEjC19rdVORDo8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Don't use card->xxx_list_head

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index e3033e9b333a8..a5dc31c97796c 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -246,10 +246,14 @@ SOC_CARD_LIST_HEAD_DEFINE(dapm_dirty);
 	list_for_each_entry_safe(rtd, _rtd, snd_soc_card_to_rtd_list_head(card), rtd_list)
 
 #define for_each_card_auxs(card, component)				\
-	list_for_each_entry(component, &card->aux_list_head, aux_list)
+	for (component = snd_soc_component_from_aux_list(snd_soc_card_to_aux_list_head(card)->next); \
+	     snd_soc_component_to_aux_list(component) != snd_soc_card_to_aux_list_head(card); \
+	     component = snd_soc_component_from_aux_list(snd_soc_component_to_aux_list(component)->next))
 #define for_each_card_auxs_safe(card, component, _comp)			\
-	list_for_each_entry_safe(component, _comp,			\
-				 &card->aux_list_head, aux_list)
+	for (component = snd_soc_component_from_aux_list(snd_soc_card_to_aux_list_head(card)->next), \
+	     _comp = snd_soc_component_from_aux_list(snd_soc_component_to_aux_list(component)->next); \
+	     snd_soc_component_to_aux_list(component) != snd_soc_card_to_aux_list_head(card); \
+	     component = _comp, _comp = snd_soc_component_from_aux_list(snd_soc_component_to_aux_list(component)->next))
 
 #define for_each_card_components(card, component)			\
 	list_for_each_entry(component, &(card)->component_list_head, component_list)
-- 
2.53.0

