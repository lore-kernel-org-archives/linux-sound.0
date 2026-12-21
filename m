Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813221;
	b=RWc7s4t/uQDlBSVCgXA48kQ4XAuPAOeqgT0ExUjIW7giziJ9cU5mGnf9WEI8J6gr5w9u
	 xuYqM3ThuWpLRuvaiwGNFtvEMF+znCgiinVL16wFIxkTM5kJjvlmKgbNXc8wV6jxeProp
	 OnHmTLBOb1tYYIp1oZ6iK9bzr7GF2t9W5VOaAOodQhq1BA0rmn9zCL1jFO2h9Zm6y6Ubb
	 gZ35lRLtAeApziDiJBfrkYG2LgoOTHdFO8frTT9Lt1AXRJHN2hM0qwwAxM2+SpTPCzq8b
	 jHoJKm5pKrYPJr5u1DZsQQHlu7lN6WMAjlAILWMhhnud1guD1oMjel5JmH85UTY4j9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813221;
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
	bh=Cf1I9zYz/6L6r7NfxINBGK6TAqzA5QLDdtNf93zLaIQ=;
	b=5fA0G8r/3cE2k8KGudL/x0C4/7QKlWD+3afMz+QzAM3O6V6GBhrRQjpO4U9qad0JM9UA
	 68NPF7XSizS/rjgtkwRbFktMu5nMJ5X8ROAk8iG5rE4GIdGVSBHfyUyOEcLp8bCVJh1UO
	 iCo7zlC3Eig1sWCvw3Wok2eGsDa4SuyOIzcXzgjnaCHg8PVIca/2QY1TObpfd9Xn7qzpY
	 wxRHGVNJxICWvOJL6U+9+tbZlRJ9qGZnhA1Y5ocOp98ArqpvheriwFfX94xYfwrHo34Vv
	 YpJ5Vws4/a3P1Ll2fmmpC0Y3XkqzbHBGRdV0711nw0/XyzpmIs3VdkNJ0cScP32cjAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=e6ylxOxl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010022.outbound.protection.outlook.com [52.101.229.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC98606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=e6ylxOxl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QhDzEK0Z3Tad0LkSwvR/SXPGZWsCzR49fnmxmY7JZYiFJl+Yxua8KEI8E4NuPP6ehOHffB94IbJB2YLwQdyEgAds2AVRl9WYJEDKzi4Dxjo0CBF+163zokSXlmba+g4005yNX3ZuSVnOcacUnuV7ahpdb/4bbq2u58bgelGOyDICc2EcGx/I9MplzDRQsmIpWDtUPZNahm8B2SEWBmnD9YzJFlE0z4kgt9QuZLIAJ6fO6hda0LduPb6iAsWSFtQJpAq9YTOt+C7CHGNrBLPvcl4IWWw6fy/GXwAF262/S/VC1W/kke9LGlv9OJIayRVdigxngSiein9pmnzx61X6VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cf1I9zYz/6L6r7NfxINBGK6TAqzA5QLDdtNf93zLaIQ=;
 b=hhcSheL3pFn7xTsctyTqpS0YdFwdKXaUVeEjuzOBrlD1AWlSQwTng4X9GFgudobdY3NB+3QeYTlPg4+P8YQ4Ts1coQ7rG+vXuXBlRvnk7o/Etb4KlHENil0moVK32aNgDfndJWPPuLrenxYmknekOTOUeTY3dL6B/CXmiM1Pn9qdLDXY3lMFI9z9KsaxYmq+p94hMDe7Jj/HhUtVQn75AFfCIsr1Mgz378H2biTPQBU04IOGAgGMebmygzDPCW7Qh4/9djq3pEbVJlFRqIa/lxVLehGDsETUwHCa7YzZjSWOXGjNGUm6106LLFJ2vzPbrG9XD4QgqPWTuGTGfU8t0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cf1I9zYz/6L6r7NfxINBGK6TAqzA5QLDdtNf93zLaIQ=;
 b=e6ylxOxl0BtCvy1R0VYlWHHoafsMs37Cu0sMmaO/Cel3dwEEpKd9dl1+QVbd2Rr12gDHF3S2m+Yakw6E8bSlINdpuglH67KYXSFVg/htFT4akxO7IDHsFzyIDsby5PtKiADfnjhoG9MXwmkSf2vOk/xw5cILF2WhWlV2aF2H+78=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:33:37 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:33:37 +0000
Message-ID: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: [PATCH v2 00/26] ASoC: add Card functions
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:33:37 +0000
X-ClientProxiedBy: TYCP286CA0107.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB311074:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fa7bf85-b212-4a74-ed68-08df5efa0daf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|6133799003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	blreJsh+OE/d67kqHQOlYGrybimhN6gZncYS+YzA3sNEy8+l6kOdKibXw4RP95LHUxpSHs37sxrjbRQ/Idw4iP541iqTn+Be4w77UfVZSPnlXyjcRNeMD38mnrwybNfx5pXL0FdB/sWQoCdTE7DPtSG1Pz5mrwbwDRlZAJcbYuylkatlIotTS2ZDUyDFLqQDztA7LZ+eQCAGGTw0lC6+SlbZf2JWSWnKk/J/n2iJ0nOi/jbfY4uYsemPVIOf6ZzDcpzVx9IQr9EHVgolgCTz/i8dux6n4ScYJNsO8mjSoRs5HnatVxAW8A9Hshuj5DVa8uhX2ySB9ZvCzmpzqdBJEy4as/G6CRA3N0iSOdHYh10MC8k51l7nVelJTW3lZOZvwaENtxsdhi4pMwdw8I+25Y/biswKE/mLyR1pOBbsNi+eolfxsaTYqqizTS7eEk17B6NPeWHhMnXFSiEaPUhv2qs5MRUAi6IzW0pTxZYbJbxWFhY8t7Q8k1dULJ2a6JdWzosudceYr/Djysoa/VzhWQeEimqNMMBOSYxVQPAJ5O4PRO5YEMoLcUVBC24OkllO8r62WIIRuUI+wcu5R7ItCCOiTwM/ZIffKI8uImbq+yek/t3CwuSGP/Gz0iL1hcmm+DuIbZfXCbm8JvV5Vf3wVtW9ZKv1ZNw4LQS8NEzi3DQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(6133799003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JcnFYGAnNKDK+5ac3dgoy1i/Mi+D5kUiv97FCVm6QwAiE4DX5RZ5SBtwSHli?=
 =?us-ascii?Q?hDczugs1td9bpmTgOIV5dA1ylWgvjLWdq3HpHjtAfxc5t8FJhq0koT5K5IP7?=
 =?us-ascii?Q?xfkbnVVFJlUHdz4vMvlfj0sw55kA0gEpFtjpE75uVCvfuSglMtOez+Em+Ywk?=
 =?us-ascii?Q?sVzDTPPVlOwkWckGjuYVJtW+xsdk5m/l+v8JQjq6Er1p4jldiJ55clE8io8Y?=
 =?us-ascii?Q?ZSPgAdfx7cjfziy/7qwO6laIvvlhxUd15T1ol/mLtEwm3gZ5B3TqqOrO9bUt?=
 =?us-ascii?Q?aMDna3wowq1I5qRcJSoiQb2eL2zMLuy2yxw9/OBiTxV4/by0UAgS5uoB7xXQ?=
 =?us-ascii?Q?Fgl53X9rUSXChY4lMEYGR/QO3lRQTDKPz9+x3koscK1Jh8STMsDftO/Ms9b6?=
 =?us-ascii?Q?FOLIpp1mYfRsYA3VhSpyKpan/yWTEycvp+MIb7JMNGusa04KS7utUT1Nr7bT?=
 =?us-ascii?Q?jjHn/K6fa0Q2CNd9uSLPr1QL7K86F7Mbjjwc0+U2QyMKEa65EaP42a57+tQr?=
 =?us-ascii?Q?GFI6UAe4S1UdvxfqOuaDm5PFDKyQsRLFwpi+no+gyzJNfwvTjFZSkotOudPt?=
 =?us-ascii?Q?o6iGDxmiIVsYRSBz0/jHRhh2e/GYkNWZV/72iVYjwQPJn0CLJDM1pgsDUMoY?=
 =?us-ascii?Q?I40hyvKPxcDC2R3KGuqpUTcmN8HCmDqcPSASD0bgU8wZN539McE6+TjqkCCS?=
 =?us-ascii?Q?MUYAbKo09qpjy0CzxD2oHPeU7vBDJfkCJhqt15RShz11aoeLhmjOe7SGAnp/?=
 =?us-ascii?Q?pHTIt2xbIhfI0QrW6YEwEQ2hKxguWPGGZPpz/Sedu96VnP83seA5OPrcujkz?=
 =?us-ascii?Q?xojoTIg8XEoIMiIz9lrFnP8cTOB1482pesJWwjMAyInhH65Bd2+t4tt73SD+?=
 =?us-ascii?Q?3z1sTgOCZD20wdAsjrHBInDPzQLygPK9+ihWEwVBiaS2vi1jmrJZjNp5GT++?=
 =?us-ascii?Q?9Z1VQgJR84tFauGHCed6ugtxWdB8rS+hUxcNW5o6lIBrBhWUChqlwRyrRau9?=
 =?us-ascii?Q?j1yBpxszwGmdcAO26Pa8nReYpNvUruAE0zcXHI9YPiHY/vXxUIZMxwl13T84?=
 =?us-ascii?Q?v9gBriouZkz/37Grlx6xJDwIGh487O/iX1qTyVwnNLVOD00UTVj/u3gmc1mU?=
 =?us-ascii?Q?q4tAE3b4fj9glHYlNsT8D+5vCsk91xYK/NK9eSoXuoRZUKsDtC/erm2FOxZ/?=
 =?us-ascii?Q?sHk7SRTGvaC9UxtCwv2AOFtSUsQh98n/VA5GT7M52ZzbbaaVPJ9FervAAHcQ?=
 =?us-ascii?Q?acuAiJs6CqsxgefX/zqOfX7vpLVVDyrnRamaqZuciPw8cxQOrX3AxFdvoWIg?=
 =?us-ascii?Q?reOBNp/tfUqtLhzNJJ75qznTTwzkxaXR4gHiBz4qCp9htZ+Bn3qZqT6hZBNv?=
 =?us-ascii?Q?90iVUzdqFTBEkxR9/0lP7dL2EpLCQyIVFkd/NWZZXFMuqW+PyNnFCAYbxgEe?=
 =?us-ascii?Q?n19QarfOI6ZBnM/Kj4LSRP6+Zg6K7cVkgsz7keWZggddMa0ydT1KGRqjIwr5?=
 =?us-ascii?Q?CGS8NLUwsfJtRLKzfAIr3mcn0OPJE6zizqg0m+nUGvf+jHQrcfYZQABj9Qbc?=
 =?us-ascii?Q?vKQJ/9k1qtYYarnWLGfH5OJNOPknMbkcEM4pGUFmMuMFI6LCh+5e16LjzOrN?=
 =?us-ascii?Q?eNtX48mjhDE1lDf1+FlxkgfAMIRr3pjLa3s4W7vQ3cNsb/VFyU3xTDmSXqZS?=
 =?us-ascii?Q?U3j97INNBVn6c6xb/RJ9WeTfP5J90yb/ScjyVug+aP6hsUcIGyJ70dnUUcgL?=
 =?us-ascii?Q?7z296JgKpmYf3inm/2PD7Yfj10wwiEePOSSBBtsQU00zTaHSuyFK?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fa7bf85-b212-4a74-ed68-08df5efa0daf
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:33:37.6314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dhv4VpnRb9tinrYER/U9n+9PzlPBVovh2vbclXZuVifm4RgnANaf0thF7oemGFVYrqWPeCKl/Yqhsa6hUVVq7htajUfKBVB+XVqOdC9npB2CN9dhcJjp0Kn/aTVoXtMJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074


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
[x] move Card functions v2
[o] add new Card functions
[ ] adjust Test
[ ] use new Card register
[ ] use new functions on all drivers
[ ] Capsule DAI/Component/Card

v1 -> v2
	- Add Reviewed-by from Alvin
	- tidyup git-log / code comment which was pointed from sashiko
	- Add missing callbacks for card [13/26]
	- care of_node_put() on _of_parse_aux_devs() [19/26]

	* This doesn't share the code on of_parse_xx() with card/card_driver
	  because card side code will be removed soon. No need to share.

Link: https://lore.kernel.org/r/87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com

Kuninori Morimoto (26):
  ASoC: soc-card: makes snd_soc_card_bind_call() static
  ASoC: soc-card: add soc_card_{to/from}_member()
  ASoC: soc-card: add snd_soc_card_deferred_resume()
  ASoC: soc-card: add snd_soc_card_connect_rtd()
  ASoC: soc-card: add snd_soc_card_to_num_rtd()
  ASoC: soc-card: add snd_soc_card_to_dev()
  ASoC: soc-card: add snd_soc_card_to_snd_card()
  ASoC: soc-card: add snd_soc_card_to_debugfs_root()
  ASoC: soc-card: add snd_soc_card_to_dapm_stats()
  ASoC: soc-card: add snd_soc_card_{set_}{xxx_name}()
  ASoC: soc-card: add struct snd_soc_card_driver
  ASoC: soc-card: add struct snd_soc_card_alloc()
  ASoC: soc-card: add snd_soc_card_[un]register()
  ASoC: soc-card: add devm_snd_soc_card_register()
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

 include/sound/soc-card.h | 184 +++++++++++--
 include/sound/soc.h      |  96 +++----
 sound/soc/soc-card.c     | 556 ++++++++++++++++++++++++++++++++++++++-
 sound/soc/soc-core.c     |   7 +-
 sound/soc/soc-internal.h |   8 +-
 5 files changed, 758 insertions(+), 93 deletions(-)

-- 
2.53.0

