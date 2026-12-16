Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394811;
	b=WeG3g9EYRrPGYP25IyaFtT08VX62kZ6ouJmwojm484nT0ZgstfkLQKBGhmjQyYyUH3nk
	 D57zeHEQZXKqlZ977GORHh2DkKEDQbjYqUsbr1ghF7s/tSNjCCHQdzgLk6385M2gykEyT
	 VNa3cV531y8pOId1j9N6j8QSVwhERtZ6n9YSz0MPI4XIkb9tp1LvFN4X3zS7//Cu63ink
	 xkq5808vsOaKHA/9DgjjnLu6JLS65tHIbxOds5EkBL6qMkFk+jDwDtKV3qd2WdcbgFLo6
	 8sIyO7G8hHQ0DavTbK/V50usX/T642HqC1ZJO1zaq0W8mRu7yy7QwFmLg7yti1NG9lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394811;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:To:Cc:
	 Subject:User-Agent:Content-Type:Date:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=erIaQe2me7D5Xc89lRcMCBsC6fIksjs0gke6BUcvrFw=;
	b=oPXQ8IDb1WolT5jaCFamFDE3pkV94P/9SRRKjPO/gXckX5lw3Trn4XxGSJIgJaiN2ALz
	 4L1aO5Y7rKJ1PWQ1xjdZ+ng+b2JHzEwsB9hJRjauQ/DlzK14YcmM+aOxaK50K8BXW5usz
	 pgwbAFZOkXC8JphpyPVVfvcPaVJceWJDm4hOOTopzy/IbL8akVAkIlN3abosc8xaQperT
	 Lseamv8bRLvQ1mP4sYMfPI+GfAsDA5ot4d57sJnnnqDNy855etDSD++kmForpagRUbxFh
	 zS5CxxMbZM0mKraO+WBKDJAbOhupOl5wocxK9io8Uf4M5WDq5KiO0mdDsouvA6G8qVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EW55Jrs8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.40
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011040.outbound.protection.outlook.com [52.101.125.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEBB606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EW55Jrs8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KIzNjXS0fGCNF6m0NwiV5ZBGCirR9Qb81O2VizoR74BWOFSBcGo0UJSacWLGtZwCYUlJoQFtVV6xTMp0XUzpfXL9eqwfDaKLtChQ0Sz1EfIU4q2KboQBOkfjfMt+AxbP1WnFIucg25Zmop6pB2K/oxZUlO06mv5G/Ckc2OF4fi8oZ7brHjWtESDW1GiUIuUTeY67bPFLIKpZIAF61ju4k5dNn+QnABUH3Mk/4A6ovvGwHxuUrVOnQXPiHKGRBb+Hk3n44n1kdz20PhKqsjAPMVsF8l5w31VLMsAlKPObR1xq4N9PM2lH1KpSpsersXS7jraego9vwAV4fC9kBXHbFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=erIaQe2me7D5Xc89lRcMCBsC6fIksjs0gke6BUcvrFw=;
 b=FtCo8SnjzyTBNvDrR0/1JhzuhsEiIT03tXRFRZGGm9wXrZVPzOXlLdqu514MyWBH28v0Sje3oOSeTsGWvFeHtf3kgfv999XTUx8JiHn3nGM8bOMWf8bWxZ6bcFhPdMG9fH9s1qsH1Z7T2aX9h8PcJexy5HbRtJGOuqFJfKoQO5NfGRIN8gyATev8H1fYAREAVVo8gR4yJ1eoSWDGk+DyHE+HiqiMMj4nJxXhxd289AlftyZQX1Wa/acJWlJ3BtVAAWlnfquYT002j7x33WEICPFoawmuQfUxhKWgVdKSDHJHDPoR2zUM7Gr1zZSOSDGoJP2SKj/oiwl61MlmD9UWrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=erIaQe2me7D5Xc89lRcMCBsC6fIksjs0gke6BUcvrFw=;
 b=EW55Jrs88LCc4ZeUpCcfO3tIdG2goN3jRgKztyyi5RftGtXbga8wdZNcSmeMinUsHws0D+rwqZOTv3BlS2rU/uvb0hcbNbdKb2hZfjd8nLaBkdGmHAO+L4UCB7oIolcHoyRfx5ERKaJphbix0grtCdQczGJD1Xy8bx0IEkZOcbQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:08 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:08 +0000
Message-ID: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: [PATCH 00/26] ASoC: add Card functions
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:08 +0000
X-ClientProxiedBy: TYCP286CA0233.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7::19) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d508dac6-7a71-42b4-99ba-08df5b2bde61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|38350700014|10067099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	FYRzIIrqCrvWNhdBRJeBHm7+DOo7GhVyxWfg9UtwJ/MfkKPRLDNoteHmT+frfs40KCjOyaZ+7sA4n4XPADAqL7OG9FJU4FMbk2+4m3RadGw4pd+SQ5s2a47DAHL5KrUOUFOJ9oRiYFX9ZWcuS44vOqUBYrplDcoz30VG36gjdnzEC/tajlrwxra+74r0zov0ptfrvSRf6yus4iw/FR9QFwSxfBx4ux4wcRjWHPYR9/BN4PEnsVhTA0WZK+g1Gp++g3nEwrmTUTCFGoSOz4mIa0xMJNbuxFJO2b7PKr/+M18/LDpYI6n3gc03TUjqtMVlnrRfEZPrObxTSTJS2VRJtirPjssWvt6GG0VmN2v6YhIHlTmbsj5puSe3HqZn0w4cnU7mgNkurbZWIH87aAveR4M+6WqNnOMvwS9iPrGKe9c+hcHgPAKtoOB1jYJWI2WVEOuW293wJ13DTU37mC5JaVLjbKOGqtvgDj/PsxNZLqZZM0oG7zrRfm3oWjgEFSNbdZjwFmfYqG7m3068DM98SovtrU7lBzNXdyRITA6UqgHteTtinEwYfaky/6nTaHPX9RUo5K9Bm6gwTFmrNWHg5ih1rsaQIl1Z2LzUzSdQs2i6AL7NyZiTCLk5UpSBylv+kacN8adograr1JjE7UtZUfmuwHV+AqmhtJy0HehMKRLP8nhl/Egk1mVFkKrYRO4cbuQMgyw2Sq8DL8X9BJP0gg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QEQ+6VrWs3j/a5JufwDNvzaxzloBP7XjKqbPdwlTlbxj5oGUCF0t3+ukiUwj?=
 =?us-ascii?Q?xFaqDYE7YkNQkP2pmrLOby5ACVViYLOtR52xyHsYwHVkSUr4dRxcs50gsduV?=
 =?us-ascii?Q?7a2eqy2AvJXlKelDYKUrTobiChvhTLWafMwu8ZzY5DB3vLnWvjV9FUy8sP3l?=
 =?us-ascii?Q?N3rLPBAHLYyMlSpZuJqESM04WBftZZWeEzFtux8dZs1zHm5o7PqU/slXMXvb?=
 =?us-ascii?Q?xpGl1V2QN8At/Ud8DS4ZxMCeTxw4vOC67K0hqXluODG6H87bUHtJR+rhLX0f?=
 =?us-ascii?Q?e1N6XJEtbx0g7bcbTtJogKAla0njSL+Zo/q3xQMfznIoRqJu+QW4XIUyOVbb?=
 =?us-ascii?Q?gUhfRKds8BKyTcI/jN8qft9gIQP6S6pjyHCYXdfnZcgQP+wpsBmIbgtElK2A?=
 =?us-ascii?Q?rLr+kejm3o599PwGUBGb2TmhbNrXQ9GvlBZA3kMA30awGmT1PFmH3z/IQTKJ?=
 =?us-ascii?Q?walfQZfOfrudf8m3+lJAI0dYtIWIcyOGZ0P44wv4WjhUjPyCVwvJjcTPjYOy?=
 =?us-ascii?Q?0QrlaNv8+DPM9SOsgTgT225aQ/4abuqldtoMCModlYCLMTrzR7bOMVjnmvQy?=
 =?us-ascii?Q?7cr4ZkMJnePUG2qHmGzztDe+sxtytFx6M8CKwBQPItwE8fS7WbVS/dMjsOpD?=
 =?us-ascii?Q?msFbe1phoWkS2IPV+S6pQMExq0O6DGAIihTqAK1trcWug7pFtXcRa4RvuYoN?=
 =?us-ascii?Q?qVRxA5eGzVRT+Q/W3z8KN0EZZ4Cfkn7pD5147p401Fpepsi9vwoDVfhwmM0A?=
 =?us-ascii?Q?do1+YBwdIco4arp6Ykh+EDscJwbF1F5/gVoIHSMtDbbDNSd7g34U4RZ7Yvu7?=
 =?us-ascii?Q?Ej96VvCg/kdZg83uGWJ4oH2xrcYD21nNEcyfS2Rtrj1DGgqaFt8wbiUcs27d?=
 =?us-ascii?Q?3xwJwBblCokdc1EQNyE0aEcOFHtsQDYs/0ZTKSuGQZWxcUNGxvyHC3UdJpQJ?=
 =?us-ascii?Q?M4e+WwqRYkLzVtvjjhB1798JSSTMHJHXgySlCcMIbhUxHBhGBlaRnl14Fqi2?=
 =?us-ascii?Q?+Lid6Bwr7MDpcwdxz8kYUsEJLHhGLavbZp1eZ0wl2X+QE/jS67Udo6Pgbk+0?=
 =?us-ascii?Q?LvRLvl6BfRvmRw7luGCgdpOGnQLUpcbaLyheGfavQlPfnAcybxwx6ZeOGTY0?=
 =?us-ascii?Q?LQbv6u2+2rRk+9K774lW1Qv3aRdoh8Z7SQBa4sYvtM1Q/P4qfebHPZxdScTx?=
 =?us-ascii?Q?X25rraQqcKuFjrai/VGDT0yTGnolzFnLxpqWnXCRS65noMt8gkqL7/ippB5j?=
 =?us-ascii?Q?AcKZqKVTd4IVIfja5pJb0r2CLX2LrM5G2lmV+bvJrfow5asssc1zRFwhy026?=
 =?us-ascii?Q?8APej6/aZjK8A9dwW0EpaJMpV+tuhiSwoNI2/QVqGlKMtORPifhusENHc1od?=
 =?us-ascii?Q?BSIK831iZxCiKoIpjDBQ6ISbPY96NtG9i59UC1K+vL2Ktikq7iMRrxhjlReq?=
 =?us-ascii?Q?euo42P/z8cb8sdvYo9seE2mdZED1ktheXMlSL/P1Nq5uWI0dDFxsofyoNoyi?=
 =?us-ascii?Q?nfghg0abe/R30uRWWig3i3pNBIbx68PkmxCMy8LN2MYH9PTzdqSu5rnQB8xh?=
 =?us-ascii?Q?Jhvu756s7w/5MpYfboDIVjvADsoLWpitmDPTSIVN5ewik2TH4LX4Bbm2ePHY?=
 =?us-ascii?Q?5bXP6h5P6rNW5Zkorf3d2+xuCmhENwGwEL4wA8w/7TqWPxVzyiW4hKNcnmO/?=
 =?us-ascii?Q?FYmElgq4bZ2OQp0lM0vP1ZYnSoAI053N86Wo8IlPpj7GHpWSMDayayYwBIWZ?=
 =?us-ascii?Q?0oVtv+MTpSczX6alj5QLwX8xARUgBKG27xaBitIMGOkWU26DH1U+?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d508dac6-7a71-42b4-99ba-08df5b2bde61
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:08.3507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ++8azwFPhiwTe04D8AishymbI0kZyinm/peJX7XmW3A5Je0cOMpsL/dU6ylI9UwzlSdO8Qv+ldgMGQlzceF7cMlZ3zE2uHHDlrilZ9Bfgd9fXLv1UIucmWGAg0pcCxYf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925


Hi Mark

I'm now posting ASoC Capsuling patches.
Current status, and this patch-set postion is below.
This patch-set renames each list name

x: done
o: This patch-set

[x] move DAI functions
[x] add new DAI functions
[x] move Component functions
[x] move Card functions
[x] add new Component functions
[x] rename DAI/Component list name
[x] move Card functions v2
[o] add new Card functions
[ ] adjust Test
[ ] use new Card register
[ ] use new functions on all drivers
[ ] Capsule DAI/Component/Card

Kuninori Morimoto (26):
  ASoC: soc-card: makes snd_soc_card_bind_call() static
  ASoC: soc-card: add soc_card_{to/from}_member()
  ASoC: soc-card: add snd_soc_card_deferred_resume()
  ASoC: soc-card: add snd_soc_card_connect_rtd()
  ASoC: soc-card: add soc_card_to_num_rtd()
  ASoC: soc-card: add soc_card_to_dev()
  ASoC: soc-card: add soc_card_to_snd_card()
  ASoC: soc-card: add snd_soc_card_to_debugfs_root()
  ASoC: soc-card: add soc_card_to_dapm_stats()
  ASoC: soc-card: add snd_soc_card_{set_}{xxx_name}()
  ASoC: soc-card: add struct snd_soc_card_driver
  ASoC: soc-card: add struct snd_soc_card_alloc()
  ASoC: soc-card: add snd_soc_card_[un]register()
  ASoC: soc-card: add devm_snd_soc_card_[un]register()
  ASoC: soc-card: add soc_card_to_driver()
  ASoC: soc-card: add snd_soc_card_driver_of_parse_simple_widgets()
  ASoC: soc-card: add snd_soc_card_driver_of_parse_pin_switches()
  ASoC: soc-card: add snd_soc_card_driver_of_parse_audio_routing()
  ASoC: soc-card: add snd_soc_card_driver_of_parse_aux_devs()
  ASoC: soc-card: add snd_soc_card_driver_of_parse_ignore_suspend_widgets()
  ASoC: soc-card: add snd_soc_card_driver_fixup_dai_links_platform_name()
  ASoC: soc-card: tidyup for_each_card_rtds()
  ASoC: soc-card: tidyup for_each_card_auxs()
  ASoC: soc-card: tidyup for_each_card_components()
  ASoC: soc-card: tidyup for_each_card_dapms()
  ASoC: soc-card: tidyup for_each_card_widgets()

 include/sound/soc-card.h | 184 ++++++++++++--
 include/sound/soc.h      |  96 +++-----
 sound/soc/soc-card.c     | 513 ++++++++++++++++++++++++++++++++++++++-
 sound/soc/soc-core.c     |   7 +-
 sound/soc/soc-internal.h |   8 +-
 5 files changed, 715 insertions(+), 93 deletions(-)

-- 
2.53.0

