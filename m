Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394851;
	b=5NYHMxJR0UOn9TiWPWn45xIIw+K+4smeLxtDvDmYEufhwecttyIPm26xFdeZeBOnY16x
	 jIu3JBfQEOT6oYN16fPYqvH9dfxa9AblevTxH89Ne0U1t96BAtp0WP6PEzlPqDp9uQGEC
	 jSK/OdZQvAJNVK3LGP/OEZICAY1u2p9X1evzQGauVW+sJv/vcFaIKkcSrEKBD2DJ1mbFB
	 LAC+DfqffFK4bEaBohhtwBB4Y14aXQ2pR1AGpswgdlgNFmJ6vgPZc3vt0w78IILNZt6GD
	 Z8KmJVDl2znMKFAdGH0frncWuw5XSk5O/NFIa8GaNNIdvHxFC29mdwfa6Tm32SWarfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394851;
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
	bh=MLeVVeevBvVnxynZxJTU8GogXD2158U7nKcr35OwECM=;
	b=jEa0qY3Klzt0X4ofOaMBh2TZmGdu7LeCUz5uqmaPCXH1erFpVNgagFxi5dABnEvv/xEH
	 aO95YfkrN4iHVa25sK0MhPx3gXijG4V6XMg/EWHUe+K5UVqCb0LBMtdvSyG5VwGOe4bqh
	 7+x3wNY6uYCRrAHX0bC2wcAJwRr1u5PrRZozUwsMlDk+zYUzSYVjGiE/Q75BHT5rWDzmV
	 jE4TYeOSCZM8Z7Vkm0UtoKaCJefRp5lFaxOeYjM74IfS/yXeexDKwtsjnZMfQjCeATnKo
	 qCUi2F4isLUeEsqbZ2q/CRDVY8/di+XQYOuIUj5p3MNGOtrcv33Lfh3G/71gft6iPtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aME5HGLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.39
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011039.outbound.protection.outlook.com [52.101.125.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB51D606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB51D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=aME5HGLi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vzZJD0o8VHafUEu8jOI4gYfHH9QtfKeurj1L6eZo/26300tQKoJEidjpH3AJlHLbEuV09Hxs7s8uLUoxnaUQVAtDv6i6M8jv8mtVjWLoK4cEL28AcqyeguJoUHL0iBmidiJh03thCKTQk7uRoigmtIrWWHpIqo+SESmcUKqCyYLcAp+nxK4lpeaosEDHdxerlSSpigjl8lfBaAOhXbU4ZOdf5L+LwUjG5CKtntGGQxdvHwrhKQuQMA4Rz2ACXU25EUkjXjAJq/npLkCMMUU6ZHtnAIXaMElhB7LTGygenbeizSDv0VwkBMN5v1kXkvGE2QxvOcJCI0cSbHyos6xkdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MLeVVeevBvVnxynZxJTU8GogXD2158U7nKcr35OwECM=;
 b=pNJGpuTE6fWAyBuKQsyi5B2MWhWi/qIrEtnIoEM3OCmUN3WDCijBySOqnpriYobJpjGePK8AJntLpfsW4oIbMKHRwAj0MQcswCqHahvVuzAyt0/A28ezjzgZnwYcJ+vQIIijINq4rzs+kUtT7dB48Ne4fYxKfUQzjn0rGJjX6ORma69Ep24ma5tSUBL/Eo+u5wB8rnYqwA1Ih/n0J76b6H/N1e7WmLa0mx4Tm9zq6dYiUwRY34xgpkcpzbZcaeW07RHSKVIvTfsP2E5lZSk0K9cS4RSmXNJjsAO74TA8esfXz/7TL5P6/cjbN1vxi9eZyZuMnCAeScwh3Lxu9CihFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MLeVVeevBvVnxynZxJTU8GogXD2158U7nKcr35OwECM=;
 b=aME5HGLiHYAEq33693suwnVEjWXEl4np+MBbUvjMmQdTB4KnKAnpdXH4DAE8KMhZwukSSuP5Q64gzEs0y1nuDkBLMMraEWqHHsx7pe8VbwQYlgrXU6K9RM/jAbljXrdew0WLOWDY/f4BtnlmKqer/DSxIbNSBFVIvle/yIfofns=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:47 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:47 +0000
Message-ID: <87o6alzwip.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 05/26] ASoC: soc-card: add soc_card_to_num_rtd()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:47 +0000
X-ClientProxiedBy: TYCP286CA0297.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a16ecb7d-9198-4931-cde0-08df5b2bf58b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	i2exhHCiqMFpwlFSZnyJy5PRmwBIvf3mg8+MIZJL1DAAfwlg4QLvZVvOLGdxzMkUdGPQ30AzihEqb4ADfdB6dEOnArlx+1OVEijmOqSG1V4Nppvl/5b+0xa/eKGGTbxNISWkF53TjXXIrkR/FmKZ09/Ad0Ze0XTe6tna5aYG3/0gv4uDpXmrrxLdx1+yg05YKtCpk0qnXQ/gkXFBmp6YVRm89aKgwtr2f8/1Hr4m6B/14SEGkezez8OFVtjhEv1T99Dx920pugCNrdbBrJ3uG8qXEBZZCJX/pwIZcl6FWDYlvOqaULabhebf8smu++j+PbLnJ8rIV1ijKv+itkTX7+zHk8CoLUv8bs7R7bidXeUxJCx3VOwB0+G/yzrYBXrvRT2B+Ig3oFCqzjdgSI0dv0fQpcqqFFhyQJarDI9/Qzms0S1eM3UrOB6xM0t0QqCMTFo+ZiuDLm2d+ek59ugjCaAZVOIcxd5N/ZU6gKxB7adYs3GgrNV/RDf2mhsRc84J6gn7BWA3o5TBhFRCErLTFfU/iH226h2pLjqfakES5gVmOwcy+kzxY2jFS2NOLGpL5eGN+Jcm9z7piaXcgRKouZIWpiap+XWQoz7Dw/lhF11NKsLZpEZG3M1sLY6wsAyjq94hYks8+qJl7TAn0qGwIlJD48VWzStw8Dit/y5W0IWNaBy7mQOYJGZ/e47SgUG2K4IgdtGMoqccCBdufhgJcFXoLWOj1s3ImjRqjiNPkmc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?g/2HIr+G73vBVPHvGRkFFl1KNVbX5vuSkwbJnPjdX2263vWV/gg9q0MOKm08?=
 =?us-ascii?Q?nkTxdrRVzpYIOx6oifC3S+W9hv4vaoAAwdshY9mJehNwlha8kZUsI6tNB9Wz?=
 =?us-ascii?Q?JwfVfnujUzrHwZQ9sdxACbuIfjn1cRIQRLfHsAiqvysRlzMuLBjHwQ93jPkD?=
 =?us-ascii?Q?7QIGP0iaWYRVy3uTqXkjuexzPuGjKo7jc0Hke3QR8iZDQYe7WbEUz/xLt5Dz?=
 =?us-ascii?Q?ErsgaxTJINrrQbYkJG6R81FPNq0JJDgqgye9W9Ksafd/npBbMbbGkmSBeNIy?=
 =?us-ascii?Q?YGwZhJBhCvyFoz3VxeKpw+UKtlYjBGkjCkjMHHHRQw5OzFLY5sJML8QfmBQl?=
 =?us-ascii?Q?WzyGPYea4i60CbZyQUvZwmuUwwjstgI+lG6hV2fifGZLAXXKqICplId4zQs+?=
 =?us-ascii?Q?9rDwTYIkp7MrSPCrxVVqwHKdPtnXRtTgNsYlPLZ7cjaW1/HC9nctxeHGa+iE?=
 =?us-ascii?Q?JAqezvcIWmbPLHe2oZ15npumvngAyzLpmwE4qak6AXRL0+N2H5SoBeU4aO1t?=
 =?us-ascii?Q?63bmjObGY/7NqndvT6nWuaVE6Y8zJQNmW08z8RFp4prZW8oo66PNUZh6lnnd?=
 =?us-ascii?Q?MWUwXN+il5Rxn+LdQTLxNBRWJ9j85xJqkIxIk4+cmU++ytGNmYFXepzVezCf?=
 =?us-ascii?Q?cwzYJuSxcghoKcjX1nsrdf9jICKWlg5IODfs+Bk3OQcE8MYpjnBSmRV2O8Jo?=
 =?us-ascii?Q?eX3FhrPBmE4YuSEr7Oz2MRJYN0ba837558r8J4tUj1j4ehmKp207pR0AUYkU?=
 =?us-ascii?Q?NTr0ryJHNWVJ0QxTdaP8DUsXwuH7AnCZ+QHzQpaRNgoIMOeCfAeyyTb8YW8e?=
 =?us-ascii?Q?oJxT9+mAiNX4zWprJk4hxVBdHnLztBestm+Wdx9J3Iqo7/Os0aznZ6OmNA4V?=
 =?us-ascii?Q?RyMrt3v6t+Bju8wlpXS4oJh/YQQ7WcJAkCjsu0zYp1JMsaSy/sgYMgv1kcNu?=
 =?us-ascii?Q?UgFI2TAKcHf0uWU/7Eale8RwdVejYQAmaZ18EMAxX/nsCHoEGBfYJigdgZ4T?=
 =?us-ascii?Q?r+1zzL6/RFb2oH2byvsea1HDHOepIhVN40qthusUwnN68v4fvKt4yaQBMRNw?=
 =?us-ascii?Q?fl3TWnb54e5YgRxRF89UCzcj/AQmke35nsUEgPfPU/jjrdXE9OQ63/oTexJG?=
 =?us-ascii?Q?h+b8Pt+d1qfFC2zWnBu8z1y8o6UbIbQgzqhUhl1pLknFNium5uHBT8XA7rZ1?=
 =?us-ascii?Q?v6tIlXG59YXR1SO+J1cG5H5MtCpTJ6khYLqe7aJVUuSKoLfMXIHLIkY+qrEM?=
 =?us-ascii?Q?WSp21VOLxbJEbcYEjgALplwp03ChSIjR7gmjYhb3ExLpyNVX2I1hsw7KtSXA?=
 =?us-ascii?Q?WIYCxcgxEYrFxWXy8gnY7QbwX8lNDT+GRMVAMLd9v1FaMkCJIGCBxmL/GtTZ?=
 =?us-ascii?Q?aQ9YJNecnvRBtbJ+rsPMbZHOVDJHc7vOAmCYRnmOGmeqZdgbd43Zqnpa7kF3?=
 =?us-ascii?Q?NNiOzZX2A+adBOS8ge6hRPU2brSDVoy5EVKrN84kqfNMYTYAJx7RzIVWuTHo?=
 =?us-ascii?Q?XnSjd4ZourTMUcMODEDq4/CG+vdF/qt/LITYA1g1mCsHdKpVRHswwnRj2Etv?=
 =?us-ascii?Q?+8xxbeEb66NYm+5VPN/eznrDSSzBx7OhKN498BZPJfJMTqvGbRW9TQpNQyYH?=
 =?us-ascii?Q?i9xerVQWUEM5jEwIKomcLDGpdkcmMS5Qa9M5s2N+Jy3OKIbNk2fiI3m+tWhs?=
 =?us-ascii?Q?yZJi/qaR2zTE2U5x0vpqt8Wqq/zbqpR4eTaIroRAJ83iofzt1k5r1100nTfY?=
 =?us-ascii?Q?nVmhizzU+UslwlMBlqMmHfszmjBrckw=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a16ecb7d-9198-4931-cde0-08df5b2bf58b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:47.1859
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0p1muH7+oFl5efAT5iBISmvF+tb2BDHs+pJz5VwloD51IKcEIyc3oRMJWE9fMvv99/jZ9WGGxxXkyn6WJBd52UnWefM2SfjMbHJsjd4ZdGueSMamgmgfL60+Hf9EXudk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

This patch adds soc_card_to_num_rtd() to get card->num_rtd.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 2 ++
 sound/soc/soc-card.c     | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 5f31b33dba5ed..388c65e1237e6 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -90,6 +90,8 @@ void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
+int snd_soc_card_to_num_rtd(struct snd_soc_card *card);
+
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5f4ffbff1c7be..94dfd6c63cd04 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -60,6 +60,12 @@ struct snd_soc_pcm_runtime *snd_soc_card_to_rtd(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_rtd);
 
+int snd_soc_card_to_num_rtd(struct snd_soc_card *card)
+{
+	return card->num_rtd;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_num_rtd);
+
 int snd_soc_card_connect_rtd(struct snd_soc_card *card, struct snd_soc_pcm_runtime *rtd)
 {
 	list_add_tail(&rtd->rtd_list, &card->rtd_list_head);
-- 
2.53.0

