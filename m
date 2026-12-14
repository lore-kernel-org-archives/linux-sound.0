Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212097;
	b=oLIH5cr87dwA7xXUjD8dVMS1tqg95O0FFad7p1wSSZ/vQKabwwPE7TrNDSqTjX/SEIdS
	 aHBzndyctCGTOJQ0fKTuTXoM3kjPcUCVp9lkSY64P8Am2Nr7eZlROWTbjxa1irDs43ExB
	 jJdV8DiMiHimEUlf8cXaTBMDiZZTZeZnXtWWuN6mROGO711GtHX0PFrWdEg7Y3P+/iM2F
	 klX9Ine1ONLvYTbFciNldhX4vt9cK5uzVAbaTHEWPt/irevCKwXmWJMgRnfp1a6LE+muP
	 LjF31UDAVxaNnDwVtvq9rvMyNrrTuBI1UlSqHiK9JBtP89JObPzUs6QclAOlysx3TFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212097;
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
	bh=Ov66U6GCpr1Vjq3a1/wtt2OH7Bh40WDKV/8ZLbRfuUQ=;
	b=lJkqYXl5kIfQJvwJ76D9A7naDCpSU862ceZ+C0yCPa1NZ/wxxx4U2hptVU5cYjChaxu5
	 MpVy18IXJwJc4jLHSdQuMhbNVe9oIxWftUSyr/EculcZhZr77yGPhh+TFxdQTKfh1+b6F
	 +vhATskJB+orI+8tqFziUwr7NmlcncEGpRjVBTRcETdUiQXPvOtl0WVsPnvO+odeHiRGN
	 cVRNoIGLqn5AGJDTkFb8FGUg5nQcD/CHWNuYMPnoTdcTto/1xY3F7AdkMmo0iKdgch48K
	 4DeuYI2vzrLkzaxToUUU2+PmF559Eb52OlQ0D5JJtnkFvnIhk9DgqpUbnd8xBHpVO6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Lu9Lmw2t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.40
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010040.outbound.protection.outlook.com [52.101.229.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F841606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F841606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Lu9Lmw2t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cWp+EfvV5PBn++VfSOXW+YtPHmcNXJ7AKgmL9oFl7qjq9QAIMruk/6omW9u15EoF0Gz6cmEEQNKa5mU9tMnY7+hlhIzQU2e5AnqaPFSlF05RjqSp9RXPdb4jsHx6hmOUB8hGVzBGqKL8Wo30YIoQ/T82fSUtgiEjA32Y5GZQQ1tcr/DzZ/DcYMvX46OeCu4RU4+Ij2JFKekPOoDApg+Hsn8maELY52imW2keyIu0BczhzZEDDv2XlUwWxdHzZUpwH+50aSCbjK081yqZwCfdqlq1EHRNbum+R/dJ2fcgIDm2FogGf/ICTE3RHL5cQCPDUlk5AjZCzuNqSwJ4ftgDsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ov66U6GCpr1Vjq3a1/wtt2OH7Bh40WDKV/8ZLbRfuUQ=;
 b=Jw3nYtcSiFXZUGNSeW1XvRM6ShiVzNmjBI3RE4frFggXy6MafxRRjI2pmQItlbpUQL1y/MGMr6hUm/efI/VeX8Bo4lfotqRdBvSMNs+8n3+IngTxElJJTnQwjuK0FguddPKVgW0OhySh9B1gIy6S/CbkcgDAKnKH2brCh/Fd0Xo0MqhJvUmqsB+T7i302n+k00Jtyfb12BtW1k9cD0VeqX8T/IrZr3qTaTfeI0Lty2qwmlbO24Ha/ajLN7V6JU9Cqn+Jle7PslpO9ijlBTGus6XeUNa3dpZTzJBTewx4Z4TLKexHSNkj1Vozk4JepkOqiPuzwT3y0k9IQC9O3BBobQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ov66U6GCpr1Vjq3a1/wtt2OH7Bh40WDKV/8ZLbRfuUQ=;
 b=Lu9Lmw2t/yySusZzLq7Kq97T855tZ2njyWcrDonvee/9XRJbNDlcrG1ifZ+1I+jF/GIcWITvLixNlgNkdbH/p+vsOWMHZJd+TdQb3S+XApGGyq7uK4yQFNZcGgFgCXOkya9TLs5QGVyqB1DFGaUxjOaJwWT3HFBx/uoU0w7Ozgg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:53 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:50 +0000
Message-ID: <875wwwbq6d.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 21/23] ASoC: soc-card: move snd_soc_fixup_dai_links_platform_name() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:50 +0000
X-ClientProxiedBy: TY4P301CA0115.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::16) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9290:EE_
X-MS-Office365-Filtering-Correlation-Id: c097f54e-d74a-48eb-970e-08df5982722e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	d1PqUpuocjFYfe8xzt6pCol3mp2B6ovGeGwkbbCCgWZzKd3+mUgbmzoDDPcalCXobsQeHYrJXcxenGsYcvaiRMmkZwp8jc7AC9+FcMl4PvGh9JnDwjD9cqTvOoNhWFskdJapJeyvh3dewfiKzqJSo9gCvfue1GcRKiDEge7knB0pzOok7CYBO+aaiPAhipgc1wKX7sAekdpMy45IBQS1yJv9pj5gm3l77fppdj8Wy0KoOjAiibnkLMn/YSzWKz8AhhSXsAA33Ji+Nlt3mpMwi2TmAMopkA5ab2PR1V5hR2LIpwNIvgOE0Yjy8sgmAkEOdUzHOs3PmKUpGNTTc64Jp0tvqV1zVXuA/RuDTSgAiijkGBASccvbufUd/MoKzGKqirtIjqsQqgNaxPvDUoyb5EvQXTCiQm9nplAy3wPfqeNKMLfUSd4Kq7QFDsPcnz0CdAuaVSxGFkYGFfAPjPkf71CRP5uVba1Am15GUkQUzymXMX9yGx+fj15Y+4CTwvCZMOP5EvjILcLVxhmlGG4kr77oaaN1xyfmm4t/qptYI2na+dLIXkgv1UYRcg01ywbBTu3GDQ4toB8Opa+OIZq0Y7LKlCuixFEzryizculDwM2K2XhKoVpZRMHrZV8eplo7PfqmFnJPU8efQHnyo2b5lwtOXYVubvWwTemOdHYnTunS+xCeub0u6hNrhJCL3FZqUBme1OwDldj8D2krPMsx5bDJ31exgUvgNvzcQYia8/c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?F7V600B7wsQZ4lR/Y0qC/mLvmBOYeR8IjiKf6+T6pSxY3TPb3zXkjfvYEaBg?=
 =?us-ascii?Q?0OgrW3WXRrLWlhdRzR1flecdwG+GfPvZJsD2JocGU+1YuO6MbtiDwCXQzNoc?=
 =?us-ascii?Q?++3W32yFkwBsOYjq1A9KNxC5Pg4am5NIzX6qJSfJPfe6YooJpicYOwDebDRl?=
 =?us-ascii?Q?UMPz7Ue3oUSAwA71RwsJ5JB1q1L5Y3vc1R9Xx5zjrM4yPo2lrKwoI4dz9juX?=
 =?us-ascii?Q?4coOGlQpP64BmVYUQWlcs/Md1HhYGZeToJDBEYAZt4LsYY1oIk2oobhB/244?=
 =?us-ascii?Q?e+BDuI4gWXRZgrNJQSkEqcIPgCq6JxVjPrbgoxSe+4hIqEj8HxpXb6bwsVXz?=
 =?us-ascii?Q?bT/96PcNNKQFqUVKN+RYcmgBsRpGKd6qO3mlSMrIZDqk7QvOIJ5UvLK68dnf?=
 =?us-ascii?Q?HTrCfrHvLx6kCLiZ87S9uoB5jJvw/c8USt8H6FGyT0CBSZ/1/v/Z4aWd1Klm?=
 =?us-ascii?Q?7o1VFhoavUKVaiX/cVXWWMX87wJCOSwHIpW4QEdK5X1lUC3WTwJZQzqiCao+?=
 =?us-ascii?Q?pfGta3iPcVY64NfM/J6bVClOJaVIgW7jiHO1cNGr7PTwVjvgzWrAb5k7bK1i?=
 =?us-ascii?Q?usp92dVgXuSpuIu1yvjgQXCNgYRh5xDA+m/BqJiJtGgS3JWZJw0zvGo4l1Yy?=
 =?us-ascii?Q?GBmfLgukID62X9viDyCzHc95wxkM9zaf5+5sjUTtfPKB2Ht+8Rlr6M+LufcX?=
 =?us-ascii?Q?gQZI9nbw0s9YnCuRc4uBay4Ru9gF0gjHIf13dcBsBsk3tU48XIqaSjXJgt9U?=
 =?us-ascii?Q?t7WicRbFj9g9n8S/ppV8a11C57ipxO/Jjv3ELgtYSeB2WT1MalY6j2kvhHK6?=
 =?us-ascii?Q?0msyFw+cbZ3YpcsB60ZAN9qMwRMa9hn+jGVg5lXlfooFXGvZP2bBVtYFGzPR?=
 =?us-ascii?Q?iTZhkNI64TVUxDgALXy5xDrtH+wY+2EnncSAGBj1uehe71vY0PZjnE1btR+o?=
 =?us-ascii?Q?0eYyJvX4IorRZBwu7jaoZMHC2l2rA5P/jONalr8jQRrQHZByx536eG2KeMpb?=
 =?us-ascii?Q?gEZ4+VU4i8V1PkYvJm9rIfPF3vk5ibj6NP7T76324Ued43H0fYaAX36TpKYB?=
 =?us-ascii?Q?p4ZOsCpl5JfXbur6GNTcfo9rHM+tD6g/UqPMgziLJbgN4SMCmhG8D1wkjHFU?=
 =?us-ascii?Q?dnaq2Er8J+xoY3TVQIsIthH+HuwIuWCdOSX9y/74r9njE967PaY2PuzgqG2W?=
 =?us-ascii?Q?29Ts51IcU4WWQvd2Hp8qVTXNt1lNF6CpKuEEntXrewPomCyuLrSTQRIOdVJE?=
 =?us-ascii?Q?VPNmkwcqhYajYDJKL3SLCunOUIp99o0pTH7u96PwjtwuUaWhQszv1YYTuJSW?=
 =?us-ascii?Q?0EJ8VCZM/FxVEvcJV9FVuIA20tpLAcC8QA3TwqfYG6EGyDYJ2Qx4FChPs3uT?=
 =?us-ascii?Q?olREDyqbsGhP9HPrnc8b7neCKkz09XNGhGKFXyiF9Pf/59hkqlBA0ehxkx43?=
 =?us-ascii?Q?7P4nNEJR4zc6xdg08Ht9VW7BRwe+nR/37UNfAguCudohy/QQyM11oLzKvX3e?=
 =?us-ascii?Q?o5x2I2+dHFR+6+YGFJAG4s1EFCBsFmeWgJbaQKj82jx60Opn1SFVrs0vwvsV?=
 =?us-ascii?Q?1punu+J+Mzx35TucdKbC6WCixcUplH62dSs2uBhcRG2mkinfCPRy6ISbYqa6?=
 =?us-ascii?Q?g6XQ09vk5ZEK94EVbLUFafXVzpi+CQaW5i6UwgiAMjWkl21Qrp8MX2A2SaX2?=
 =?us-ascii?Q?zfROzFPp7nh7vlMeJi/aoyHPq2JvLHDcIn/UWTohvZt+YbzdVNJPkbNLHA5m?=
 =?us-ascii?Q?mxgR0luBLf3JeZsUIZYJnpH7aHtMQt/E3BydVwsWtaS2JPDRW2ht?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c097f54e-d74a-48eb-970e-08df5982722e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:50.6806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +G2oVE7aZ2L+XNubz8oPe/EQ0jtLRqd8d3+nQto1aaBBoHLhhgxfOb+lOyGjVLI2VcB9phBsbPYWSvzkFzNOXCGT5ujYFj6MSAgPvsPi3Ab2P9gbJpIIuAyb3RC7+EtV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_fixup_dai_links_platform_name() to soc-card.c

It renames function name
	- snd_soc_fixup_dai_links_platform_name()
	+ snd_soc_card_fixup_dai_links_platform_name()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  3 +++
 include/sound/soc.h      |  4 +---
 sound/soc/soc-card.c     | 31 +++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 31 -------------------------------
 4 files changed, 35 insertions(+), 34 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index bb373ae488eee..be1ae37336d77 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -55,6 +55,9 @@ int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *p
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
+int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
+					       const char *platform_name);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 63a0c90daf40c..b747da7da0bca 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1343,9 +1343,6 @@ struct snd_soc_dai *snd_soc_find_dai_with_mutex(
 
 #include <sound/soc-dai.h>
 
-int snd_soc_fixup_dai_links_platform_name(struct snd_soc_card *card,
-					  const char *platform_name);
-
 #ifdef CONFIG_DEBUG_FS
 extern struct dentry *snd_soc_debugfs_root;
 #endif
@@ -1413,6 +1410,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
 #define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
 #define snd_soc_of_parse_ignore_suspend_widgets		snd_soc_card_of_parse_ignore_suspend_widgets
+#define snd_soc_fixup_dai_links_platform_name		snd_soc_card_fixup_dai_links_platform_name
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 751b2dd44b768..82da56de558fe 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1606,3 +1606,34 @@ int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, cons
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_ignore_suspend_widgets);
+
+int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
+					       const char *platform_name)
+{
+	struct snd_soc_dai_link *dai_link;
+	const char *name;
+	int i;
+
+	if (!platform_name) /* nothing to do */
+		return 0;
+
+	/* set platform name for each dailink */
+	for_each_card_prelinks(card, i, dai_link) {
+		/* only single platform is supported for now */
+		if (dai_link->num_platforms != 1)
+			return -EINVAL;
+
+		if (!dai_link->platforms)
+			return -EINVAL;
+
+		name = devm_kstrdup(card->dev, platform_name, GFP_KERNEL);
+		if (!name)
+			return -ENOMEM;
+
+		/* only single platform is supported for now */
+		dai_link->platforms->name = name;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_fixup_dai_links_platform_name);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 31910fb7e65a9..3f1330e9749ac 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1906,37 +1906,6 @@ int snd_soc_of_get_dai_link_cpus(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_get_dai_link_cpus);
 
-int snd_soc_fixup_dai_links_platform_name(struct snd_soc_card *card,
-					  const char *platform_name)
-{
-	struct snd_soc_dai_link *dai_link;
-	const char *name;
-	int i;
-
-	if (!platform_name) /* nothing to do */
-		return 0;
-
-	/* set platform name for each dailink */
-	for_each_card_prelinks(card, i, dai_link) {
-		/* only single platform is supported for now */
-		if (dai_link->num_platforms != 1)
-			return -EINVAL;
-
-		if (!dai_link->platforms)
-			return -EINVAL;
-
-		name = devm_kstrdup(card->dev, platform_name, GFP_KERNEL);
-		if (!name)
-			return -ENOMEM;
-
-		/* only single platform is supported for now */
-		dai_link->platforms->name = name;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_fixup_dai_links_platform_name);
-
 static int __init snd_soc_init(void)
 {
 	int ret;
-- 
2.53.0

