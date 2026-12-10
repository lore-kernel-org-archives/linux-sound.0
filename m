Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880757;
	b=GqQjGgyflupphmvKLJlybJbV8nURXsLc9SYsblJz3/H5FdV8Oi7VOcYPDgChHDvj6b/f
	 3SoInUPJrMHvR1CJsfkJ4wQI54WRRXluNN0njG8D97zUedBhAg/B94qiJy/nYIg2m+kxt
	 vgPzV3s1o32+5GMKGE7aLzF6xcfkocbT9XlNHpgbtKIqy/IrYIH8Sd8NO23K5tqinZM56
	 O/Cko5hiMRFeaSquilANv81P4RwMYWZtHS+R6uD+DtRPPO46zuZhN6kurBcGqUuDdcpcf
	 I75qd980c1vqEquy/ptTkZgs7OO1I+13S499kAU+bgRnxQ7zQD3SE+DFvdt4oSEk/RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880757;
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
	bh=wwpblDCZmBYFI7CSwP1C3dzIlAn3+QbdVaiqerGOsSY=;
	b=oeR83poqa3KMA3YbsAcQ+G2hXf2IIK2vNzcL17aSSb189d3WRDgUts/njtL3XRHchVFT
	 hmpuWUK/Ie9dqh6cM1lqj8oVg/Q32JbRFOBO+7FbL92YfSjmhXgmDgnVT/BQLUS4rQZgF
	 45ZH79HrPvN55yI+8EXwfMrOtONLJ4DAJE7BdNp1YrgQZywkZ/ih+Yco+g+pcj3yFcfvk
	 RR5qsogh2808JTC582z4iWmpPOusVhoLW5iE0U04HKGZnJoiP1R2PzGd7NYidxBC0Y82j
	 DboCAMhB6fB7frCuQaJ9C9m3WW/Ko6rN9Z8Kit34g1WLteQBam8MMvJotephxkWpQdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gkHjgssy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010007.outbound.protection.outlook.com [52.101.229.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31F6606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gkHjgssy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J12TrBmqLASg3vki26MO7BwazjIA/X/oVpp3J9tJstWqArKsjhtpYUMaU1GNrF/hZ8bGo03p1NY88BlpYpe7kQHD3ZDSjjoM0bZLrwqgBY8L/tQBeORTPPIbYhnZGRue+MByN/NScjtqdM5kzpAaTVoLJ1ZeGN/twA0FLfLegyI9vEQ2h5mACGiHl9SLPHVijWbfm0eB/+fRyb0CNkIRJcqNNOqBzdGKOmzSh3QEDzYkdxcA6QfPsxiw4/4c/CLa8IIKpkNQCbHfR2BMhCYvUHBbSH//tVvuWnFA0NfS5qfIk7ZadhUb+x80rm7MOx2G+kzqB0TL+UFHc+wb4kJiPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wwpblDCZmBYFI7CSwP1C3dzIlAn3+QbdVaiqerGOsSY=;
 b=cx+NA0QibMOSatxH/1EBdgAz2jkTyYb+OFUG2mk1gvwdcvHSuhOFH5Z+VIS/CKE6Cprw9NieQ7J9i0XH3r5HESjn7gEEZkx0ccwmOBGh2Zi20ELrUB2dG/yTlt1LqgnqKeMEYK8KzHN+eFbRLh5DvMywZACvnNTD5nDQ+wUp24mvnJNORDbbC5O3l+WmRvyEAe1TmEu5dtytJ9KZPNL1fSNgxitJKdCyzIUkRAkXqKFoLuDN8PVnVIpnIW2jQDmsRIr6YK2/sj+N8EmfdtrfhFU+kxKwif82bD3jAuuIKd6IEdUgHsONpZPQ/qGAQtpcC/UOzPgtLvmTmwRKdI7ejQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wwpblDCZmBYFI7CSwP1C3dzIlAn3+QbdVaiqerGOsSY=;
 b=gkHjgssyaycBpnq19J8obLNjoKQZobeu6mLOgGK6fhXqEdRHsmk5pokP/fe0f3udpv/863gfqs+eOVhYXPPBF46GSO7k0GfxBKkO9ABNQ1uNbGIXbf38Cdb7d4YseKFDmIoMiEwWQkImpp1lKEdQO4gSU9RL+9QE66meSOGbgBs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:34 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:30 +0000
Message-ID: <87pkv94s5u.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 05/23] ASoC: soc-card: move snd_soc_card_dpcm_mutex_xxx() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:30 +0000
X-ClientProxiedBy: TYCP286CA0354.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYRPR01MB15469:EE_
X-MS-Office365-Filtering-Correlation-Id: 71fcb48e-e0a4-4e77-1176-08df567efbd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EgjWK0msSuc8tGFcZADUwLSz10fsFS4CVUmTmC6j/bwBlAbCPzZTyKq0jqT+gGwt6tYyoPz7eFN9xeWmmGkEVNIuAqaRAGBZzK8gCe7fW+EaKaIQHQV2WCxV0WoYgZ9aZVX9CUOAvUFfHc8JV5ZmkqMrQq2R+OBZCpCwx3LGY2JCTsxKhdVtjcKmnYlvit02PKZO0EeWZfwo2nAcpcfQ7JCmcTIFSrSvcotSl2yjudu44yChjTRNOhDwC+ApxNsijuS1zo7BtofkfPzQ/6u6fflbhMaDQ5RUjw7vAoBrqY3qkmEygHOEy5Z0Icu7JDK8M4UG53/IcQ4pc+YwGws/3Pl8ZxAwR/bfATM+gKCXF9uF/UbmIJqykytSj4vCekfqPp7PMTCvO9zv+EdTdVVt6qCD8yHr8Q401++0eazTbgnfzThZb/4p9ubEtXTH+F8Y52L13VltKandVQ+CKWKVZpFSZrd3Vyeud9hJAE6xromKcgMPZDo+lCmoH3tEpcRciwYSDBgNyhmk0/P/sh51jD4RsB+E22X/aTnlwIAEV1vi8X168C+xVpwPODcL2tXNPLBC7mzwCsxQwffCH2uoCV6zCJqMxS4BWqB+cL3eUb+gufc/pe/p+p9X6RfzrAnK+CZTbS9BiBo3l3j2Advy1ZHHWkYweydueDKyYT6bTRlt4LoVBS7idGgDWCq+MKV66I//lsJonhMLGTGImta6RoS+U8DUVFJqAo4iqRCiW/U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QxgSvnjpRO6Q21xlsJ2KtsxTg/2mNna/VcDnjkGdzRRvVpwSJMhFsPOegy9t?=
 =?us-ascii?Q?e2TJdsSZN1OpM6gZ+fRTxQcXnqnsBKfo3HmDqdg9F5cgrDd+WaM3DfuDzqse?=
 =?us-ascii?Q?U6vmVe9W1/hChG43L4M79kotPB4qK8BXTmCz/d3fNFDxDDw/IThvJ8X8hEa5?=
 =?us-ascii?Q?Ex5zR4W8Zw3QCUaSpdIHAkXQxBm+E/zem8h29YIxojUieLBvxqOwoCHQ1gKd?=
 =?us-ascii?Q?0VRfWQNDKFmWo4El3vI5LTk8NrM0Y4rBdhtCdrp7hbfnMn/MGezge0xf3qzz?=
 =?us-ascii?Q?YffM9hklXgf3IYT/5O5wIUa8TJLWADosRosjbAywMeFqghnv1d1EpUS+HRy9?=
 =?us-ascii?Q?kxL9HViEA2pvONtlbx8CzKaitU9DcF5GPJEhpHdpAUUhVivjV9tW+sS+t/05?=
 =?us-ascii?Q?sV/3r3DTP8zxppEZ4U0m3gMMj4aiKpz2GxJUmBDRAz9MlzTeeAjkEsJFjMPM?=
 =?us-ascii?Q?f2h5gWsQJIh0elOdn2YZ8d6+4R8QBa20Db1ZdxN824e9Lsw9NPxMOuEoA/2+?=
 =?us-ascii?Q?B1TR/gVN8TCxi/G92YEaEtTq7gkv5nN69XZRYmhXUFmht40+ZoP90NGjWQu3?=
 =?us-ascii?Q?MhN+duMxCkzj53sTZTU/s+YkjjWIqkg61vVLMu5Sh3jRrQT46rwKZAzKwI2S?=
 =?us-ascii?Q?vny4CUwfRs2eKi+VskhYaXshXrcZ6bgueuQXCQCVj2bUyRD23RjM+RuRgpv0?=
 =?us-ascii?Q?lYAWC3BEJiA1ZVx1dCb4L/Yel/C9Z5LprjHCL0CEoBiXFEQnt106k+2NUFsA?=
 =?us-ascii?Q?75AMXT5RO7TFajbbsC7roX6fNOAj6oBwdKxkKEGbAb3j77kvOM6EexkMuKWP?=
 =?us-ascii?Q?KGAEyN08hG3RPt5mjvQiR1QGSP7M/ifEEcEwvWvfh9KTTr2U0LU2h/XJFpiT?=
 =?us-ascii?Q?VjPOg47K/t0b21Xf/n0Tz5LGdXgQv/L+W0yBx26WMW34YJVk2mreWTQjrZuk?=
 =?us-ascii?Q?7us4z1ved604HtldAMzqLOlJAfzsM4fWAvuRKNvg1xReYeNWOOMzq5drXGQs?=
 =?us-ascii?Q?8CdjVT0Dw0DypgI4N2xX8ALjtZDvNTqP1VrvEIdpArN2fhqMFlRlysSlhp0y?=
 =?us-ascii?Q?/65P36onpfgMk76FebbC2XNtfL82Gr8uz8eqiCpEygWsWUFj+V0+VmN08+D5?=
 =?us-ascii?Q?biQ+1IaHT4JGbNBZXfLGhc8yMkf1BIcGdNE1p7L1XjeitgwmDuA6TcJW08QG?=
 =?us-ascii?Q?/8ZZspPdJfytiLK8BXL5MvlZrGO6O94+sfS901H4Xv7ZssXZmYs61nT1x7ku?=
 =?us-ascii?Q?vZ2e6cx8MQ/TYHzqOknRgPkfRoeA2HKVWEOxNx3HwqbOvoxvJY9DH9V0ERgW?=
 =?us-ascii?Q?m183PKvwrGJp7FdD7CPQ4zK/fcgXMigrWbw3z2191tvkEpZDFU/kytjRLEdN?=
 =?us-ascii?Q?43lTycFWSSiYjcYBpfWteGJGF/37ACWT5KuktbH/c9XLfvZnMDDi9aynuvkp?=
 =?us-ascii?Q?TizHbEpuJVnOwAOlk6SzdeM/tMAZ0sM9/lMo2L0Z9UP0VE8R2Qa6LeC1RC2g?=
 =?us-ascii?Q?9Evo44s6i5evkPEobJC2SShU4WXftVnLqiqdutz0z218ZOCqPgVZSehdgiE/?=
 =?us-ascii?Q?yJlqWq5CgeKRchQx6wkzvTBWIF+ZwiI2Lpqibvai/zuBPIHpQ+nYDgG+Zb0Y?=
 =?us-ascii?Q?EDLudnfFvZh57PQGL+BjZWcKNcjU3ybKfZXvplicDPusnHCPcitCU9YGJ4KF?=
 =?us-ascii?Q?yRvqfyXnYyUH92XKNhs72wEJeQS8yi/jK4Ng8aWPVZw591T/fl73eWKAp/aZ?=
 =?us-ascii?Q?L1JwXjBFcdTX2f9ZvWANdZ6WIYf4MiAf2O8DUizIyqnm0mGtV7Hp?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71fcb48e-e0a4-4e77-1176-08df567efbd5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:30.1466
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wbIdgTX7Sf6zR1gmizYpTb4y/EtnL6BaIkSHoKiGh5vEweY10CiqgIcndf0o1iiTvxYcff5KgK1dldOvgWdWmyv475DiWtFTdScxBI48LXGxXTUyV0973Qh/k18pnpbI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_dapm_mutex_xxx() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc.h      | 45 ----------------------------------------
 sound/soc/soc-card.c     | 15 ++++++++++++++
 sound/soc/soc-internal.h | 33 +++++++++++++++++++++++++++++
 3 files changed, 48 insertions(+), 45 deletions(-)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index d33c19bc404c5..d30f7ac61b7d5 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1421,51 +1421,6 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 	struct snd_soc_card * :		snd_soc_card_dapm_mutex_assert_held, \
 	struct snd_soc_dapm_context * :	_snd_soc_dapm_mutex_assert_held_d)(x)
 
-/*
- *	PCM helper functions
- */
-static inline void _snd_soc_dpcm_mutex_lock_c(struct snd_soc_card *card)
-{
-	mutex_lock(&card->pcm_mutex);
-}
-
-static inline void _snd_soc_dpcm_mutex_unlock_c(struct snd_soc_card *card)
-{
-	mutex_unlock(&card->pcm_mutex);
-}
-
-static inline void _snd_soc_dpcm_mutex_assert_held_c(struct snd_soc_card *card)
-{
-	lockdep_assert_held(&card->pcm_mutex);
-}
-
-static inline void _snd_soc_dpcm_mutex_lock_r(struct snd_soc_pcm_runtime *rtd)
-{
-	_snd_soc_dpcm_mutex_lock_c(rtd->card);
-}
-
-static inline void _snd_soc_dpcm_mutex_unlock_r(struct snd_soc_pcm_runtime *rtd)
-{
-	_snd_soc_dpcm_mutex_unlock_c(rtd->card);
-}
-
-static inline void _snd_soc_dpcm_mutex_assert_held_r(struct snd_soc_pcm_runtime *rtd)
-{
-	_snd_soc_dpcm_mutex_assert_held_c(rtd->card);
-}
-
-#define snd_soc_dpcm_mutex_lock(x) _Generic((x),			\
-	 struct snd_soc_card * :	_snd_soc_dpcm_mutex_lock_c,	\
-	 struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_lock_r)(x)
-
-#define snd_soc_dpcm_mutex_unlock(x) _Generic((x),			\
-	 struct snd_soc_card * :	_snd_soc_dpcm_mutex_unlock_c,	\
-	 struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_unlock_r)(x)
-
-#define snd_soc_dpcm_mutex_assert_held(x) _Generic((x),		\
-	struct snd_soc_card * :		_snd_soc_dpcm_mutex_assert_held_c, \
-	struct snd_soc_pcm_runtime * :	_snd_soc_dpcm_mutex_assert_held_r)(x)
-
 #include <sound/soc-component.h>
 #include <sound/soc-jack.h>
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 3c9b9e652e62d..99eef2187c949 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1170,3 +1170,18 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card)
 	lockdep_assert_held(&card->dapm_mutex);
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_dapm_mutex_assert_held);
+
+void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card)
+{
+	mutex_lock(&card->pcm_mutex);
+}
+
+void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card)
+{
+	mutex_unlock(&card->pcm_mutex);
+}
+
+void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
+{
+	lockdep_assert_held(&card->pcm_mutex);
+}
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index bc2908c3b5d9f..86a107c1af4f5 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -40,6 +40,9 @@ int snd_soc_card_bind_call(struct snd_soc_card *card);
 void snd_soc_card_mutex_lock_root(struct snd_soc_card *card);
 void snd_soc_card_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_mutex_unlock(struct snd_soc_card *card);
+void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
+void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
+void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
 
 /*
  * In soc-ops
@@ -83,4 +86,34 @@ int snd_soc_component_device_link_add(struct snd_soc_component *component);
 	     snd_soc_component_to_component_total_list(component) != snd_soc_component_total_list_head();	\
 	     component = snd_soc_component_from_component_total_list(snd_soc_component_to_component_total_list(component)->next))
 
+/*
+ *	PCM helper functions
+ */
+static inline void snd_soc_dpcm_mutex_lock_r(struct snd_soc_pcm_runtime *rtd)
+{
+	snd_soc_card_dpcm_mutex_lock(rtd->card);
+}
+
+static inline void snd_soc_dpcm_mutex_unlock_r(struct snd_soc_pcm_runtime *rtd)
+{
+	snd_soc_card_dpcm_mutex_unlock(rtd->card);
+}
+
+static inline void snd_soc_dpcm_mutex_assert_held_r(struct snd_soc_pcm_runtime *rtd)
+{
+	snd_soc_card_dpcm_mutex_assert_held(rtd->card);
+}
+
+#define snd_soc_dpcm_mutex_lock(x) _Generic((x),		\
+struct snd_soc_card * :		snd_soc_card_dpcm_mutex_lock,	\
+struct snd_soc_pcm_runtime * :	snd_soc_dpcm_mutex_lock_r)(x)
+
+#define snd_soc_dpcm_mutex_unlock(x) _Generic((x),		\
+struct snd_soc_card * :		snd_soc_card_dpcm_mutex_unlock,	\
+struct snd_soc_pcm_runtime * :	snd_soc_dpcm_mutex_unlock_r)(x)
+
+#define snd_soc_dpcm_mutex_assert_held(x) _Generic((x),		\
+struct snd_soc_card * :		snd_soc_card_dpcm_mutex_assert_held, \
+struct snd_soc_pcm_runtime * :	snd_soc_dpcm_mutex_assert_held_r)(x)
+
 #endif /* __SOC_INTERNAL_H */
-- 
2.53.0

