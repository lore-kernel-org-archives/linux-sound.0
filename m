Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880726;
	b=UGSx34c0Tj/IeT3q1Yk8ANEyrVcMZwSdn/H83oPGfkNtda3DqOhA2YalTSw2YN13m5j4
	 GGq3yL/sGcpaTvFs2hB6s1nRby4A3JDqZR0MWsCr9LluD2Dqayur1Rohv3WZfKwIHHjdX
	 mUNG57PUslFm39Qgqy8IcscfukimCMISRQnXLYS6Hmab4ez+mWFVb4NBcMdptBw99Gyvd
	 EqwX2sMU1TDHUzwpBDsUkionqCLiW8vxBOFDZZ9ZxlwXn8CfzAk84twHKWv3F3rkWw7E7
	 MrJTwLLzBxEay67LY5i0FUa09yzll+Hp/7v6XliQOndfNA5V2uS46fSSjoTYZtSII4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880726;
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
	bh=eR/RUiqYW0SegDE1jEB8XbU/4LN5ouAzYHR3/NcKgTQ=;
	b=jy/ueBLTWX8dyCL+Y071RNTyfE4vVMJZHJ4GiTHcG6uHU76TuqmSw7nKezn1ySkflRp+
	 ltc8/1Qq1+0LHIDlMX8cIZyhasV0LcK0vykywUlmBENm0UBJTJ7TFJhijAPf3ETePmIzt
	 A8PQqmJXaGN28LEUwL7DzvEqh6Ayn/sP4KUbtblm+v0OiWwl2vPJx7pL+HdlCJxGODvsJ
	 dTUStTs1zZsie3ZU9J8EKmuPiBTP9nvbvevjcD1H2ZfNV2URNTslHDs0sSuHfpoB5J5MH
	 Jk3df2EV5cxVQPM3dIfexS8ZbIVWus68aUImQp+LYUOOeIRwldK1yooPPz2e9Tofo0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YDY9PAoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010041.outbound.protection.outlook.com [52.101.229.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61088606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61088606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YDY9PAoI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Io8Ks8T31dhQV2nMPIMdw2ebIE0jJ+LnqIcLRPgRfU6y+cpF4VkKfytHUF6E3gMJv5FGyN5jHdKV2CKAYHkCmYrU3qjrqc6PURSv8ikhnjE8hkpgpFmD62oROT1jW4SmuVxEuqkjR/vMn6FW9FCHCkaE1g9du7eHrc3qjHlbcIXNDOeJKdY4s01yx7TDZxYPXiBy0wthz88gAjTfK258iIwiTo803Hunh8jF7Uo8ndti0ZhglxtdZ4+AQOnFRXGti+HiCpyjm/xpQtFoKtw38wcSlrFzXeL26oaE532DxdeMkDqvt14y4xdev+jAQ6GuKPw3ql2kO7KCHp62UrtrVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eR/RUiqYW0SegDE1jEB8XbU/4LN5ouAzYHR3/NcKgTQ=;
 b=ZqS5927gzN8Yu3XLFEHYhBvWQ9+RGjlrhIOP+GpLnEYcudZAJbp1DrX9O17sWTA2mZFlmNkGqRhIkg7UcDMYPeX8sT7rV5YZhYKCrbahnwR1cX+eSZBFmRF1m39WIpccMSahxXVBL4zKJB3uj9TLGbrH+f4KH8R3UjrpMq4ou9a9nTjWJ+1C6fIfU/x7K8ZFBtdV6NV71kc5+rk89LLddLQQHOh+DHrNCP8fLVrs7RiOcRrvZyySH++4tFH9lH2cNs0+M5SEFSkQPM7nW95WOYeTodFW+b1Gb7JCEoZdntASL57sicS86badlnU7vs9fcCMd5I3tTzJlfF6LtnO0Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eR/RUiqYW0SegDE1jEB8XbU/4LN5ouAzYHR3/NcKgTQ=;
 b=YDY9PAoIBJtKgKAUluyKU08CCoUO2OW7j+YhdcOKPmRMh+uc1b2mq5XSNmT75mDW4P3Qt5SOjZLDzO2czzr3dXRdRKQuigyoFULoEBfkj/LAwD+6GMEzqe7NTVbC/iQ9ofu1f0d+GXNY35hbKsr3ya/gDYWfWWiJnJ8vEcPzKM4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:31:58 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:31:58 +0000
Message-ID: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: [PATCH 00/23] ASoC: move Card functions v2
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:31:58 +0000
X-ClientProxiedBy: TY4P286CA0117.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6053f3de-2529-4929-c6ee-08df567ee917
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|38350700014|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rknidCcvFuap6km8uolLYm8gnatMsjysU512oSCg8oxNKVL+CqUpOaZuXl3hBxE8bOJr3jUyKKi/NDMigqlA4a3R45+d8vMyTnsGF8giB8oKVUZFXX5xZF1T4RRP801nCuVpQ0CHd89mOGrP4fni5DRKySVufTxTmFBLgv+jr1+fyAdrrwelkDfPZAhzJIzKOAaNB2rZhEY8Ns4xSBH+ctVdY7AoH4c63JgX1v5MJzX9xusp4jpXhI8uDonl7mde2fBM4uWIU7Nj6aNJO+3A1ex2VmZGO0tQTj5yoOpEoJSv2v8E77TyvlOazAzkH3dkNxFHX/HDfxcZk85/yhwVzNWikGQ/BX4YK++RUX74D2olb6b+eUl5sGPjfXyxopTP1VFxOSlyyngM4C9qqsc9OTNRief1mYWXONbTW4mzukhaWdNTZapl8lVCA9BGfT/FS02BgyVQDVsLNhBxLYBJadR0zNtkOWEPrQCjG0q6FLcIPEcxkXtk6wmCK3l4Y0B+s72dtCdtqDf2TIURRHXIhm41G5uoqqHeGaRmfFx+O64H0qfQoZX3oweBSqqaL2P+J+spIOQqrrix9Adm7I/iegGkdj0XAAVQEeqOORNcOW/xIXDw96GyRU7HCkT6c6f2LrNekAAspKKY93KW0EW04KSqp7uxMws5oVrkLLee5rHVCCBfNRxCyeg1/cDMIMA0CfXVh4VCBCrg56CJ4RtPGw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ygdFY2DTmQL9w0eHCz9zaIjhGWnEmkoziM2gBwPYFGdW9ROAOaQ3lPBxI2CG?=
 =?us-ascii?Q?6AMJX3AgKPSsONQgMqbGJj6F83SaDAHK7khpV+P+t8tafgrUIqQKZzA1ucMy?=
 =?us-ascii?Q?GAiT76S0+Jg53ultpZlKQZWsHtQx1sGs7PBq/a9LsUdmDY+vFxqfXBvjr/hE?=
 =?us-ascii?Q?D7/eaSQd/l9OdeXDIISUexdd0TlXfYU1kaMC/DZoF6RB4oTISx83JvdM5aPW?=
 =?us-ascii?Q?WVcSFKe3wax7d1nXWe33fujGk2UbTSHffg34C7j1/l3tIVI7vWS58jJhxwta?=
 =?us-ascii?Q?PZsGabh3p+42gSFbLmyJ0Exhx/4uiL24lis005csZTtDwl+L8LolnVJb6I48?=
 =?us-ascii?Q?ZvLaDvnZhWYyGwdmEes5qEGXo3oIX+8xpRvWvvny4ld8/GtbtX1CURTyIxxH?=
 =?us-ascii?Q?N25HJKn54V/zJyc7RnJ9mhBSDXvIum9hU//3Ch5jf9b7Z3Wp61p/Qb3SlDuR?=
 =?us-ascii?Q?BNS1D0BlFRwuQGpivdQjOkQcTmBIRb/6WOYS8XvuuYEE29fBOOxLgZWnm4I4?=
 =?us-ascii?Q?VRDeuA2c2/xe/vhiFxYA2K70oTh7uLhYrnD42JV9K5oo/QtDXWTZPBMG9O45?=
 =?us-ascii?Q?oXHspmFOemeRZHJQmxL2UqVuO1b+edPXNHVuJ8rYd4z6R8F0rHrmtexqwXAx?=
 =?us-ascii?Q?4T5wBNX461GTs1pPXSIL18+HBvdw4JxN/5BiApu8hiGVf+31NurfljCgI2TM?=
 =?us-ascii?Q?WNzguW5IuYxCA/bCwXKVnQljHtiLQCIQFqj8w1xoG5JD03emn3bRqubI4bmW?=
 =?us-ascii?Q?EPgAe3KuHkHDB1i0p2B7+yUGWl/3DSCS+7e7YepOP5PqWCA92HR3vcTd1NW+?=
 =?us-ascii?Q?np//meY3qe/8mgyTEReLujiw+3KHtWeFJ5CWlKmo3HFFKUnWL/behH+4fHMj?=
 =?us-ascii?Q?VjJBhwz36QOyNCSs/9fOp3xi116KRc/Mktq7kcXQNwFYO/Id4TMugcwbep1r?=
 =?us-ascii?Q?SNqOgx4oniDKhxqCk7vVuGx8eyNfMIcUdy0PSmpF+buTlTPKbs0SgwAR5jp7?=
 =?us-ascii?Q?q9ckUEt8M2nlgE9ZCpjWVC/J3n7K/IE2PJW9qRQF0WMNlqI97IeWXbXROgYc?=
 =?us-ascii?Q?cO/CCq5jZq1a+yFzM+RIRFR4iTtgXR/fVcS/KQWOuE8mCF489xv/+KJaqSHY?=
 =?us-ascii?Q?TNHnwZAZlaWieSMin3SC77knr2Q120UDesHOLGOMYVRjrPiHUxWWvF9+131i?=
 =?us-ascii?Q?y0jiWyb87h7Kf6BK69tp9YEHEvHCdTvXMSu16yCTAYvguJxnML4gXAK5vIIN?=
 =?us-ascii?Q?BMTUV/o4WQC1fpYcoQZ+Y8ywJvQv+wJedQLbcwM8wNj7NE36Xhfws2iB2TBZ?=
 =?us-ascii?Q?3n7UvGJv3AybMnSr5GXkbKYN0ueG2W+32iMFuK2/VMGgRWebbYuDTrys4Hr8?=
 =?us-ascii?Q?g/eSc/b6GKA8EFjb8wY+ielr3fwmQUrKtESHJjeEr12/dYMNzqEpDq72katD?=
 =?us-ascii?Q?snUrtkChSRuElca5LS7viWvV9dZ1/8bjUMhpPsDbkGj8Z/v4sDolb+i+q9iP?=
 =?us-ascii?Q?M9cAEc6eyeKE+sXqh6pFOe+wGv4QwvqFhjkB3mdnrtcNUVAOLxERWIUxcySX?=
 =?us-ascii?Q?BpD7Y2iZw4TIX5koYBHIMXViQx25A/hDPC3q5MDbeXc/SD0vbWor8F+tF1bw?=
 =?us-ascii?Q?/3Rf6bGuwlhpkgepsLAVG6HlwSPv5cR2ctCXqtOfMkvAMmhJIFB3DVX02EzK?=
 =?us-ascii?Q?fux3AUVlRIXhW2pvu+I+laMC+tLiI2Ywin0sY4zDqNJsPLl4akr5oXesO+Vw?=
 =?us-ascii?Q?uATWSIhFtNhThLMnqrzPQWOoGNNzdVQ3y2AOE89JVJvfV9aD8ryr?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6053f3de-2529-4929-c6ee-08df567ee917
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:31:58.7259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jc+w4gxzNlY6m9dIAUo2V7JpABitRWjVg4pQYAFXB+rJN7YnJcNO99EeVVSL0h3vdObJ/lthU/WbO7hX6qlUaghBT+/hpJrf0x2imKkCAj2jXniwbrYSFS+kNwzvFdX1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469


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
[o] move Card functions v2
[ ] add new Card functions
[ ] adjust Test
[ ] use new Card register
[ ] use new functions on all drivers
[ ] Capsule DAI/Component/Card

Kuninori Morimoto (23):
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
  ASoC: soc-card: move guard() for snd_soc_card_bind_call()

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
 sound/soc/samsung/bells.c                     |  12 +-
 sound/soc/soc-card.c                          | 523 +++++++++++++++++-
 sound/soc/soc-component.c                     |  49 ++
 sound/soc/soc-core.c                          | 365 +-----------
 sound/soc/soc-dai.c                           |   1 +
 sound/soc/soc-devres.c                        |  25 -
 sound/soc/soc-internal.h                      |  44 +-
 sound/soc/soc-topology.c                      |  20 +-
 18 files changed, 765 insertions(+), 659 deletions(-)
 delete mode 100644 sound/soc/soc-devres.c

-- 
2.53.0

