Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394854;
	b=iKfqC0slhPQuvnqvCNiiKqI7cZz0/Cf+VKHjlxyDOyBKj9nru/j/inUYGCMB14vCG4N5
	 eaXgy6iTX4H0EZu6Bu14mqe3k/nR2o6j4/9Z3uRP8TM/q5+bV5sURJvrMj6sm222a3KVQ
	 bNSnKNI+0uYzPCYWkjwWFrIUbI8gpn8PsR958TlrWa86sJCbsCQroOARe9oQ4vq11H58B
	 09+o59fTLMQMzLKZDZLSnltQ6K4mE5bvnGxism1PAHc1q3MF8be4WKZI84g5mYPEljmBo
	 VUf+VzmLgEev6IRS8HUn+9kRieOVvl5hj+x5mL/0czsWpctyv+cKOgpHhoS4oTsQnHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394854;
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
	bh=JjM0m/5rnA6C7hus1JLEnz6cr/rQKnZIX9Y+8S9CD7E=;
	b=KKwx0VaCKiHuuIlFG4uSegQxheErOuNikUiSV+vKUm2XB3t9IVh2HqRtNCSDsYCF7D5L
	 9I6AKG1x0rAQqvB1TWnAeRYexJPA7TAjBBRbFFFJbeKN/Iv+D6lBSuu7R2LF6eLGBEcws
	 FAWo/rYWOZLa93BlYhN1lVoVg5BVM7rEuAXLeXqySnS0mtSh0mfnTyzv1LU/6NbQ5Otji
	 x6Tso8hvXXkB0pwZgHdpPU0OBNpypC8n+2mvCuQB8gj1mcDehj8hTlNnlRdoMOtI3yNJz
	 8eOxpx0+8M6cmdKKZxRMzMNfQGwXZKueesPR26K2f8EbJrpi1DvqnNNdxL0Oy7M5DEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IX6nmuk4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.46
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011046.outbound.protection.outlook.com [40.107.74.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FBB606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IX6nmuk4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p+ZDK6+SE9jHbggBFaZ0cuytXjWRYXiEiLro9lwdwOpLmFHhHeG50k8bkI0vV1QquIxmIINW0Q/d+whp8sdcz/W8G+ZIKdfKzMrMhgPfUnBRuInAaB4t33Q57i43cVpQiZa4KEW1bIkdRnNszkzDN3g8OT9oFZeUxvx61rk5Yj1qRIWQEfZalehKkqKQo4sy1hR+J8pe7N9XGdKE/QdH3K0BV627g7QCDOT1POjUFFLGPLe01TOYKYQOo7n+bOyyzOisl1GAlU9m2bH7+ZMExFAxRNTwAvHzJqReARH+5m9ysOEA31DCCoVSfFPmpOJ2T5JU39TWOXO5MJ22Qj1Lcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JjM0m/5rnA6C7hus1JLEnz6cr/rQKnZIX9Y+8S9CD7E=;
 b=sI/BRwlE5MRlzlttnQ/vEy/p1myzBCXtkHOEHHLQnydiAZkZiMKnvkCAZeJzsyVsSMuJpK/UaaVtcQ1b8N/qjXDzYI/hI0G6w6LxLE9gnPUJFcQZ6hfzYY3LsXcH9WkrbSD+pVGfVu3jqRcjZtnRUqWptqrGemHPy9fQLeQk3FtMPhalyJl3vZ19X2FDuQr1BVN5BsT0I+Zo2GIsD2RmIwBkm9HSOwZAP+5QdOm0wpVayXlCQuYPtXfq+pSotrhKVXOrtlUOvKyy1oPJE/RarxHVfgQ+t9O05b3jyYb/yq73BLtueofzcxb3wpFN3yCGMWzD7lRRBaO8u8tqUrOHJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JjM0m/5rnA6C7hus1JLEnz6cr/rQKnZIX9Y+8S9CD7E=;
 b=IX6nmuk4ERQSOpXSBjYFGi4dD5gk7xo/2g9iqzMMsK5U1YGOp6IIm3d7DjrPg7rJKWjRjEfe2zBoA7MueQkF8pbM1Iy+e+uXwO17pJd3r8oYoxdFBPTd6wJP54Yp1Kqxq6EYE38wsi+hYTSj1qG13f8Pn7jdOSGQxi2zq2nKQos=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:51 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:51 +0000
Message-ID: <87mrq5zwik.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 06/26] ASoC: soc-card: add soc_card_to_dev()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:51 +0000
X-ClientProxiedBy: TYCP286CA0298.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB16862:EE_
X-MS-Office365-Filtering-Correlation-Id: d1032a49-9b66-45da-057a-08df5b2bf85a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YxS5gSpPulq8bgm+ErHM84rUbu/MsaETJ0EopUsG2E/LqXT1F+W/K07RqKDlL93waI6iqtqoWCGh2sqjLgxAhsEpdZl7vCFMEAUeFfPdsUtAbzfn9dGcmY8/rrnOhXkb/kRH71Al2AqaaNz4mFGNuuZLBYxwXauOH7yUb3xQt3wc60qbCtGsL5/98kGQqcr/RU/EwL6OoyoOIMEFQq11Q1wmQYDlIX6H+9brpm0xrV0Ad/48z5V6nYl57h+7E4s20vmjuAaPxvjfwPW/niZJhEhCFpoPRuZ1UI4LFLWY6ZTfKUAAPrqUf4+AxF0yjmxlF5xcGy5yqUS/GIJJcEN8zWdY4n2IVZ8LKVIhEraeW3RqjQ9IAAHkEHI+p4u/lpx5MCN/m+AkAChu8i4smLdb/Ek5y0Z3f2wnD21y9bGppB7SZ4IetfKNaoLdEljpofglP8A/lRFiDB0ecYCjFfKftts36b7sWXcmOxAMgXp/gpQp3EUFqPkyfdqb0MCuzxcKIdgooPfp7S5++cAjTwq6rG0QHqcaR4gJP4YayF4Vfd5HI59edbTeunh5Pzo9XugYBEoKbUT8iaI8P9bikREsQr0U/EB2EG6sWrQ9lObNEjgkBGZ8aVBPldPU7tKhdtm0+VPznGv2f7ox75BCJif53I3GHkBqLD808uEMJR2LnHMSf4AZPoRv8fTRHV/YHlySdZA7HBbtil55W3z9V1FHEnJe6nBak0ONnWQMadaNCeQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wk8l8f4I9Uk3LJCQ0irV3KHJoG0yD+85zR4/WsTwNdzSYh8f0AxMsPsJjgwA?=
 =?us-ascii?Q?oXBYlkLWESta4ru+cyagjv08qWg7Of7M0OXLyq3a7kDPkxNW11PoOH4HyZvV?=
 =?us-ascii?Q?/6uxvzpzYDvE65JArInJIUjT3kCgZUHPiLUvmIjAba8ym4fuTiwDtnIv5EbE?=
 =?us-ascii?Q?bY95iy6s6QAR25FtM0TgGEuSgYCI/PNwP3KkD8w5FfJyZO2zBg+E1evoybRb?=
 =?us-ascii?Q?fXMkzOkEg0urn7msKpaR8fmo1XdgSj5qVRAJ4yxW5OGp5ZMdhY30HiBwIBfw?=
 =?us-ascii?Q?BIidOYTyX9T7sMz1iQju7Z6soUmaKNQ7WzlntD0m6pyKu0vhkjFZZKylzbzF?=
 =?us-ascii?Q?LIk8l5J/+sp0vHY0JNY9YlugjMS4UAfxwNZPiXg+3ne9fCRqRV5DQgD+ulQy?=
 =?us-ascii?Q?A9lz3mfj95SpSvQPXHkQSXhQJPNvjjB9G09ARd/jRCBy4fQeVCk7FqudEONE?=
 =?us-ascii?Q?xHnIa6v239IMkASEgw8ETRI2C2h7rG96URPnF4NjDZDbQoCb/GOz9jmS9o6Q?=
 =?us-ascii?Q?GPboCVMr6ocvay3AE6igaMj7tvsh2r3qOjrOcTo0KgyEgmHbGH8foongycMW?=
 =?us-ascii?Q?M61GKjRkgg/sn8fAY9wIwdfax2m1FXzfE2WM65skm5exlKjjj6aDIsqdmy4s?=
 =?us-ascii?Q?jTVTBnIIOlg7uRgXN5yuOeFGfA4HQjaifjsIZmiH3K1Zgzhwzkq4fyKM9tvX?=
 =?us-ascii?Q?V7FLmzCH7MAmX87yTNUUn9d1ygWGbLX1P7+mJhhX5axdUc5gKNZT/73gmcxV?=
 =?us-ascii?Q?cpgsVKvHq2qsDFsIf+tt5WGai82URpwtwTPN4lnakV6UVUQiXxhBRZqzkXoK?=
 =?us-ascii?Q?TSKm8yLrt0T83qhRd9K3mcLSU/Sd/g5EY8VomXJkD2KCfGFWkZ34Wud+VZU8?=
 =?us-ascii?Q?IIift40Jp41y5hCOHSiscm6p/PMyd+SgKiFcpqsLqNnWrL/ntDbafSHR6HbE?=
 =?us-ascii?Q?Ada6c9IcmCsDrcd37Rl841pDWnhLdt4g3IVpgllRYt8TrbgdMkOWeUKZANfu?=
 =?us-ascii?Q?7e/a4/4EcMM7wbQM4X64HyOjm/24V1ZAr+1lDU9sLuv2q6Jd6PNLdvntzNas?=
 =?us-ascii?Q?mvUaxXYNnku6bqoaknU+82Da6JnfmpZyRnzATHQsuT1InqU+jcxMBSXb4A9T?=
 =?us-ascii?Q?BeTkTJHn+HwL32D3rdyT63xHR2Mrgy592DRJk48c9mqyDZXaYSdo+9WTsOKk?=
 =?us-ascii?Q?JkcYX/Ui2Z96MWO6m5v6xEL7h4zDrtzLwLFSRblxxnWR/U08EYXbAzw6sIZe?=
 =?us-ascii?Q?ly6AWQO3KU7sABfGLcxHgzJpNiOSyktpNhjJXdyF4gJJJZPmve6qE/F/O3eq?=
 =?us-ascii?Q?jj5LCq2wGlXf8dxH4xBTHwBixGRCFh4dkABRCmoOxcRk6FZUriuL52328ETD?=
 =?us-ascii?Q?ALCnq9qYsuJsxy9fag9Cx56B1IJ51KJQ/OQRdfAfMGy1yCGAtD2HLPNqiD/N?=
 =?us-ascii?Q?WISbqPZI39ajO9imxObce60hOEyVswwd4714XekXN+gChbsCnRTdU8bycGo/?=
 =?us-ascii?Q?yoMjlCtnGpWqbMdJcmqBStkIMVoEjoHyByqZj2NP3EVffLYB2XtXQ1VRC2AJ?=
 =?us-ascii?Q?mDxLh1jLMpB1/NUgL95ZF0o47lvMqfWyNkdtDwWQZH0XY2wW/0XEKaHUNd0a?=
 =?us-ascii?Q?jCeNK4xba5Va8wBXejaa4QF8uYxqXSfV7iqYMdlmN/Hw8WeYU6jmBvel737k?=
 =?us-ascii?Q?ed0zlmT9pgtblwgKwVlnCmPHL/YUfZaBWY5yFDZQ0whe6B0q6Zn++Vm0OROn?=
 =?us-ascii?Q?Dnv1qRoe9yerKkVZPhAKlve7foaKk5g=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1032a49-9b66-45da-057a-08df5b2bf85a
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:51.8983
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YgaKeMcPB+hy31HrJn47N1bL3wQJFIrJbybURHaTpIhA0+Z44Uyd1xWimoAvb0y/+1J5MOFAVhv7JneKt46xFKnsVXFC11GQStUfWF/1pz/C5rZV/JWILCCOI+omEz1e
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

This patch adds soc_card_to_dev() to get card->dev.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 1 +
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 388c65e1237e6..ea986af218189 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,7 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
+struct device *snd_soc_card_to_dev(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 94dfd6c63cd04..328052561b8a8 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -45,6 +45,12 @@ void *snd_soc_card_to_priv(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
 
+struct device *snd_soc_card_to_dev(struct snd_soc_card *card)
+{
+	return card->dev;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_dev);
+
 struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 						struct snd_soc_dai_link *dai_link)
 {
-- 
2.53.0

