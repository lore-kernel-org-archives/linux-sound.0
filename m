Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211899;
	b=xlA7TqSduTH8u/CHWmt4QMpbGumf+xNKvSE4S8XG83KqMxrWNFmmj/YWlj6gsEq4rVxm
	 oe9V+p1ncCKP26awXNmNgG7uZBRn/IxeyAfkyisc9H1ThlMRAPM26l5fok0tjH1/NEFKN
	 D9wc8TfFZ99i1oMpBP3Ps6Np4p9fK1VOxvtpwOZW5zAAkP+Y/WU/vvDpDtkZtdc/1Q1Wm
	 j4xYRIsVBKIfX9718UCd5sBIY7d/92lLTkFZJ3ksXvR0vkvdO8dNlks6B7RFsXysMDdbZ
	 RWSK9NrHZyD6/A0uSobVUhGR6sf8EowEXivGrTRFgr1158WyFM75mvAM19o98MGmpmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211899;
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
	bh=3lDFuUFJr8HgFWgqd6JbEivMegZc7qFaltaPWqo0IPE=;
	b=3eoGhoCcueA7KOe6cUxLdixbMEOEttgb1M7SoWAxVyzayjbXKN+x+nlMfraGZwi7dXIP
	 UxYO53+t5vjAz1JjDOInbOJM/litXU0xJA9vgEcRL3nRlShmWsJNbsmkFqMvj5I7FY5Du
	 FhVyENDfJ1e2qqNnfv2w7giBKafvN4Hrz9YW9KXZLKhihBwlw2wazHD6coRTj+jZ7E0s8
	 dKgpgDUBT8jbXDupXvXlttsYv1APnmzIoOh3KV5MIz+m6BmUAhhIhPI2PDXoWoQQ5DCoM
	 BKGorhsRI8Esa/xkHOoeeAglgdKKxqB8QRTHr8nU2oPrZcMfhR3KYIT+AwiFfdqJs6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=B4SdIRco;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.21
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010021.outbound.protection.outlook.com [52.101.229.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFBD606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=B4SdIRco
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ReKynA51d4rMDYuCJQPmE1zdakKz15dvvXBDvbD/2pFKp9ZfHfjrnHLi67dIruw0Ibf4b7oObeQwZKnnBc76HBA9+4BpBrooHqszSDbwxlprAoAGIu6nthkWYtdYnJZViKjGPZwhuz5/veODGvBvho+/yfMi9tJmT/Y70MMRvMdFZc9Nmw0VPAn8tc1OtSrxqDvbzjZndrc8XcaqmRJISVZ4N9nKLCcXm1nIuuGu4dY3CVvGfwW3aX+Y1pYO0DGXd/keumf4GH921tTKtoOnbgkvYCtiy4z8cQ/ectvJm85bbsO188kOXODIV+6vWaQseYLXzJDzOuOclYWtPlygbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3lDFuUFJr8HgFWgqd6JbEivMegZc7qFaltaPWqo0IPE=;
 b=cHW0stn2AwZDPgBGzAdHRCahY6Ns2dOEp49Qh7KVlIU4xRUSw8iE1zYGsbfKLF2ElBkN46b35jNe2FQBA258V4I+IXEVlvrxU1ekE9BlowHDqA/1tRkA5p8BxU1K5HFtWimahSVXeM7qHoas4iLs2kGP3oz91yp6R+lmPGZtvOFusEyrWQZgACsub8Hrs0pgUGkbuopQRo1gfbAL2ucDOH9TKzsW9RmuBcSPUIcjPOyX361pn2DWtzf2PTaMhZqOwrzaPH5jheahKCVqYR803m5t68qMfDQV0ZkzMGGnDdxkO+XE1YHhJMW74UtRdvtPbbrmq8p76lAMfuVawv9apA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3lDFuUFJr8HgFWgqd6JbEivMegZc7qFaltaPWqo0IPE=;
 b=B4SdIRcoOJEDRQEQsncLRbC9GaMHnLW/F3B+XmTz9BjLlnkr+KY3r4xTWhqc6P+UJVmrY0IAp936FjyLXe3U4infSL+hgSz9uyMYAAocAOd73/yzQ2mOGpG4zSyCcEKlqWDqFtu203JNy62Wj6JepdCOcC4+3hRyYSlnVFu78fY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB8126.jpnprd01.prod.outlook.com
 (2603:1096:400:100::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:31:32 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:31:32 +0000
Message-ID: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: [PATCH v2 00/23] ASoC: move Card functions v2
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:31:30 +0000
X-ClientProxiedBy: MW4PR04CA0214.namprd04.prod.outlook.com
 (2603:10b6:303:87::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB8126:EE_
X-MS-Office365-Filtering-Correlation-Id: ece7b676-754b-4c90-2c3f-08df5981fbdb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|6133799003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	4st4b7bVAOrnyzCfrMW5FBgH6nsEzIIKMESrv1cpNCd4R/G5QmIWFJ4tCLR/Uxz/oubck2Ycaxtc9a8PYHEImo3uW1PSmZ/l0lHq8G4csxSSNY2VPUvPc98ypgBhei89qQ4Mrxjv3ETRoQ/eMgStPgckAgak3hWo+bgnBuU/Tux/iRAqkAuZ3thpEHmqaCNwCg72e4L5ojNvaP8zin81sGVHuqWyXV+Uw9RQE6XdRbyvAypSIch7Y8o2a2Pk9WEm+5rLwWaBiy95p99FJ0BGgAJK+IBpuEkJD1evgKRaQuXVAYOzUenYkMGEQC2BgeaRIRBtuBMIOkjOO3MlvAv8V2Imcz0P+4Ei5/jKqV1diyEl00DM31u9mAIFRh5q1uR/RV6qZ29gbXjPfUkG2S+KSGHlyGn4vcxi2tEt1IYqydzwadPssKNhmE+qh7aXH2OuCF2SNaw2kBm6rIjPept2VnZkmAda+wgsHqowzcQ5LgsGU5yepSyC01Msv6q9JcU2gaUEfHtjI+hUyuGaMmYtdixEj0Gd+lkwClruk1eTEcMK44ZKcWb3M35d5ve5DRvJaLfl3o6RmpcMgQ7c2gWxaqF3UR2axC7gHzpYUpLoGxLdbhD9viTDh0Frv9afS+7MqHRxkE92SNf2KewC4hiKwVhhGnOQN6f91tg0FkiX9IN5rVv6WAvEM5u3ay/bYUhkobBGRJSg/44onbIdNjDQ+g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(6133799003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DvvA5+4RzeaAHbwKBAylHEQM/cs+zK7XIoqKGEOxKXveBBvWdOvAb3cwQwhL?=
 =?us-ascii?Q?BznLV8PaNaTfRVAlmUoeWkGwBCJU7gT7Gmv6NrK/CGxXg1HM+n/+vAn6nJa2?=
 =?us-ascii?Q?da1Ig7tr/rUheXr+A6LjYwK0Qgg6PJJfKIS3L9NamK7qCGoi5kFovMXG6g7Z?=
 =?us-ascii?Q?ZmiFY5pxTj8nc1ns8+REuOuuyGF21KsGyzqVl72WLzsMa1qlU2tnXgza0zJ+?=
 =?us-ascii?Q?uyO2IUOC7K4wY4glVfrkQE7NIP2ixfRBTu7sFErVSjFcZm3/muhL2PggYUyG?=
 =?us-ascii?Q?Ib0Pq7pvhg1y3Ne3aWcce+R2rExCYkym3UL3bIi4pEhY49GEGv3Aae5H2jYy?=
 =?us-ascii?Q?QDvNSk3SfvylBv8gsziYJSuw6POQIrQ4Y1rrfiTDpGgDMql72+R/Tbef1oMv?=
 =?us-ascii?Q?gksdKEXvpVDdDvX/yMWLrG7Mgq5sS60W1IbyalfTsYiey0BMG6/HDc6FDB3I?=
 =?us-ascii?Q?AC8V0Mb8ZY3VDJwVGLdvM2FTxZ9zO4x2wqEPo7sXXV36Ospe09RQ9MAGRh6B?=
 =?us-ascii?Q?IHvNF5svxZyrQaSVzN4iBofsE2b4kdQJO9EH3BAN7I5sKwBuyACQPENAkPAt?=
 =?us-ascii?Q?hXEnSeGq6mMFB5O4o4zh2Vu+EaTSEMG32utXp/+BcahGRfIbhD/wiz+3n3ag?=
 =?us-ascii?Q?ziUmdmmCh81FzWG2l5JM2ofR9FbEUSmWGbQ/W8dmtw+TmRo9dCKGGOL0pS1S?=
 =?us-ascii?Q?m7ertuVanNU78ySkDnLcY4N3juCdOG1X8eumxC4HCnaaCz+jjxj4HM8WAb5K?=
 =?us-ascii?Q?2Iz7EAFBrBxnvegTvmHaz3bCRPmc4tcBdLqOzhiaQvGm35wbhkGZM7pGj8Vs?=
 =?us-ascii?Q?MeeCk6FlyiS/jcXB0CItBe2sw8rORm+8q2V94j0HoVZszMKIqvCD7PvHlbf7?=
 =?us-ascii?Q?aIr9jDx7DDXD8UDlyl0o+LCzB0hzELS0Wdl4BAL/9KSE3UJC+3UAGpStgFYn?=
 =?us-ascii?Q?ZYQHBNuJwpdGwxOUDrT0jKV+CxHBDubRdk8GHZwKIXliIFtH7j01hHC77/cI?=
 =?us-ascii?Q?o9TatPcBG7DBXoEdf9t3xcJGN5Tb/nlXYdunRb8PGLASOG6DHvrUXkKfmch2?=
 =?us-ascii?Q?afyKeKmuYB7pKHwPrR0KnN/jK2//HvOsc82uuIqL0nSdQQr1q4imimBO7GZv?=
 =?us-ascii?Q?7BAcsw1UwF6ET+es9z/lxSUUF86qasHCgL0u1mTVoCrMp5/OMpJZQziOI9IS?=
 =?us-ascii?Q?/KraypSUYsh2dnBXkbQ0ialrp05jkL7czhpZite6+qOL6m+axtYhTCKN+lhW?=
 =?us-ascii?Q?7lZVwZmfO2cAQwAPtmT8kTxIU6G4cIB0T6lTLxC+fNZAnaExlKx8346OYe76?=
 =?us-ascii?Q?b2fHcByUiOMYiQMYxp9yUpZZA86nj06YNUlB37S4GXg/IFSgf/es2ktiVlqs?=
 =?us-ascii?Q?2fm6gPuMKTMENegk/064pt7aYLBQhiXGgpPslmOBoZVZwu+z4Uj6TYQBj2pa?=
 =?us-ascii?Q?WpqZ0sfc/tH7NIGwlTLh5zQ+PA+K1TNVThYkkTmWkDHPN+LqRf2WSLmSSFO4?=
 =?us-ascii?Q?KveHBOPMv9/i6P4B7E3aDcf9Z2ZVPX4/i7Vs4mu575TthfSGLlmlFHwPfUkj?=
 =?us-ascii?Q?ZLANylS3QTL3vj8bL7uYmtqS8b5bq7wYh83FSyo5fj9IzdcvHlN/bG0Xaqeh?=
 =?us-ascii?Q?kLgmsyq0+sO9Yqyj9RKCjMjZPhajddOnBK6OY7lUh+xZ5MauDz4A2uvkDUUb?=
 =?us-ascii?Q?04lJJwlY8zDEUxo0Oot5Kn01aJFjkp/nycKSFJSqVs6LIGfmCNKl+rEytMkq?=
 =?us-ascii?Q?lCi2GmzjxL3BY5ft4sV6Y4LhLTnlqGU=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ece7b676-754b-4c90-2c3f-08df5981fbdb
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:31:32.1687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LMHQFoG7RAt4uvft30TEOHxa1yCmU5drUqqizRyBDuH0ZFNsEg7Nfp4J4gWMOLIV45uWl0uFx5jtC5SOPz1tGb0MoVQjOa8JMwhv41G/TqK9i7p+AZMznaq+W48oi6JQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8126


Hi Mark

This is v2 patch-set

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
[o] move Card functions v2
[ ] add new Card functions
[ ] adjust Test
[ ] use new Card register
[ ] use new functions on all drivers
[ ] Capsule DAI/Component/Card

v1 -> v2
	- remove snd_soc_dpcm_mutex() from sound/soc/codecs/ma5311.c
	- tidyup COMPOENT to COMPONENT
	- tidyup git-log
	- remove unused function from soc-internal
	- makes snd_soc_card_bind_call() static
	- remove original [23/23] which was wrong
	- remove sound/soc/soc-devres.c from alsa-driver-api.rst

Kuninori Morimoto (23):
  ASoC: ma5311: don't use snd_soc_dpcm_mutex_lock()
  ASoC: soc-component: add soc_component_{to/from}_member()
  ASoC: soc-core: move snd_soc_fixup_dai_links_platform_name() to soc-core.c
  ASoC: soc-card: move snd_soc_card_mutex_xxx() to soc-card.c
  ASoC: soc-card: move snd_soc_card_dapm_mutex_xxx() to soc-card.c
  ASoC: soc-card: move snd_soc_card_dpcm_mutex_xxx() to soc-card.c
  ASoC: soc-card: move snd_soc_card_is_instantiated() to soc-card.c
  ASoC: soc-card: move snd_soc_card_to_dapm() to soc-card.c
  ASoC: soc-card: move snd_soc_card_{set/get}_drvdata() to soc-card.c
  ASoC: soc-card: move snd_soc_card_{set/get}_pci_ssid() to soc-card.c
  ASoC: soc-card: move snd_soc_card_get_codec_dai() to soc-card.c
  ASoC: soc-card: move snd_soc_get_pcm_runtime() to soc-card.c
  ASoC: soc-card: move soc_flush_all_delayed_work() to soc-card.c
  ASoC: soc-card: move snd_soc_[un]register_card() to soc-card.c
  ASoC: soc-card: move snd_soc_of_parse_audio_simple_widgets() to soc-card.c
  ASoC: soc-card: move snd_soc_of_parse_card_name() to soc-card.c
  ASoC: soc-card: move snd_soc_of_parse_pin_switches() to soc-card.c
  ASoC: soc-card: move snd_soc_of_parse_audio_routing() to soc-card.c
  ASoC: soc-card: move snd_soc_of_parse_aux_devs() to soc-card.c
  ASoC: soc-card: move snd_soc_of_parse_ignore_suspend_widgets() to soc-card.c
  ASoC: soc-card: move snd_soc_fixup_dai_links_platform_name() to soc-card.c
  ASoC: soc-card: move for_each_card_xxx() to soc-card.h
  ASoC: soc-card: move devm_snd_soc_register_card()

 .../sound/kernel-api/alsa-driver-api.rst      |   1 -
 include/sound/soc-card.h                      | 123 ++--
 include/sound/soc-component.h                 |  24 +-
 include/sound/soc.h                           | 184 +-----
 sound/soc/Makefile                            |   2 +-
 sound/soc/amd/acp/acp-legacy-mach.c           |   7 +-
 sound/soc/amd/acp/acp-mach-common.c           |  35 +-
 sound/soc/amd/acp/acp-mach.h                  |   2 +-
 sound/soc/amd/acp/acp-sof-mach.c              |   4 +-
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c |   2 +-
 sound/soc/atmel/sam9x5_wm8731.c               |   2 +-
 sound/soc/codecs/ma5311.c                     |   2 -
 sound/soc/samsung/bells.c                     |  12 +-
 sound/soc/soc-card.c                          | 523 +++++++++++++++++-
 sound/soc/soc-component.c                     |  49 ++
 sound/soc/soc-core.c                          | 365 +-----------
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-devres.c                        |  25 -
 sound/soc/soc-internal.h                      |  45 +-
 sound/soc/soc-topology.c                      |  20 +-
 20 files changed, 765 insertions(+), 663 deletions(-)
 delete mode 100644 sound/soc/soc-devres.c

-- 
2.53.0

