Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092204;
	b=Hvl5pdwMNgTHE824SFMV7x/LNoAbfAkA617yfTOXmiJHKcqGmgNnh9KJDD1GisZOb8KO
	 b5/FcUlT5x4m66hZs64u1MaGER9zOO6S8lSO7Qq4YIvzklL0zeDX8e+ZR49kJ9YUdlvh3
	 Er6hOpltojfLK7HUAYEHayjffoJAd/rgl7dD2tqxxyZ4/V+vPDMeqK0bgQXIYKfjx0lhc
	 SdbmwZT4eeWwE6Jh0YykS2/Td8AkOjRNXZw7VH/J4ng7GhejGgU1qabkhsqxpUg3zBuP7
	 dSWfU1je/+1VA6G0LZD3mxnt/MxZA8zhTWGCYFKqO1vGmqwFIcNcpSfwFrPD6VptY0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092204;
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
	bh=zxGLbFaTdoWeDL/Ulz8eqcTdpxXLgFO1rpdokM94g+8=;
	b=rfhGd7QzRaG6wfY3bgNjFljvbhKKHHCnnZmKNDtN6fRz2v5YOXNSYkNVyXOizDs3RRLE
	 79+il83vVUlH8aB8ROkROiXmhXpdVhVXk8Dik71kfklaqn195gN07V/4e1PujsPVn5Dia
	 zV9G9XPC7hrwVkjT8khLQx0PA9fDhqsHusjT+9iHnJTfT5ldJZIWkFA5xZMn/xPCMIxpu
	 q8lqVkEwSe5hNAIWBzvgeM9HnCIb9vlYFfVKk3f2EZRLB8zRBck256yAM5ooEUPiz2ZLV
	 W6O/HRnC5UHqhBJPblhPJawqinWjflg4WZy8RCPqd6x/NMsfq9zr/csTvs2bVo235yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fSXmCmqK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.48
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010048.outbound.protection.outlook.com [52.101.229.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4C6606A327
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fSXmCmqK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I/f2P6J98z+NkbnRqG1NiLTvIwQ2MzAnRF4drH76LZsWBg0vSpcfN5mluRl6Wq8ebdQwODZvOhSL+aWBJHYum/4HbKjpG0h8mfXkCeXbBaYED56QcmJ4NlDHLdWZqV0slh6vJPAnnVePqBMFctTCOViTbiM2ISGkotrBaKC2S5z9QiNA1qf2MWv3/Zo3uLDtLJt3RwvF4BnFblObU+DVyAliJ4brskGThV6HAwHisjZ9GPKDuT79TlNXSmfMxa5W+LziALEdGAjk0UUQ3Yoico+1yDVId8SYTVUW9nR/46JYpEEuEF5THp7iC0fFpcphhJb62YLln5aSzosuiDEL8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zxGLbFaTdoWeDL/Ulz8eqcTdpxXLgFO1rpdokM94g+8=;
 b=S/vo3KecT6m2nJ0ssCJOPQFIvl2mTksMeC8fsQSpu2Y3PTkRqy1MF0K5kW23BoPuIi3c3kAZNrsya4O5hb1RPrhQ502/l5JViv8nabgXLK/nqUCBZZzzIfFO2Ta0vq5Iij5VAdu3hLECwov9Cn2MM11PH+JLKqA1XcAbtmNRj5uboNWV0V5jpjRaBBF64IObPZnDFLPBmUu2kO9IhRkTalJBSC7lKPkv2V6T7dBUq8TYa9JztfiZPKdfVJIyQkowwkGGe3kyFa5ryFu7Rvolrq2QugHaRTYnxR+6he6TVvahCges4uAx4GxfVrqf77VwKkXNXWiMkDWAXZr/lL3qKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zxGLbFaTdoWeDL/Ulz8eqcTdpxXLgFO1rpdokM94g+8=;
 b=fSXmCmqKEEherCSxCaoLe/945dvuJwfbYEwSon+hoeWQRvVbJLa8jPzNSbRhS64vbqeU9BBQfs3gP345PX0yfv4Qd+QU9jOESbn9wl48SHc5y+oAmyvXcQPTQVItOwUmvICSNVlXQhEithG8txPLkNEE0xIeaOCj8E528actVCU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OSOPR01MB899393.jpnprd01.prod.outlook.com
 (2603:1096:604:519::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:00 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:00 +0000
Message-ID: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: [PATCH v2 00/11] ASoC: rename DAI/Component list name
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Tue, 1 Dec 2026 02:30:00 +0000
X-ClientProxiedBy: TYZPR01CA0014.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OSOPR01MB899393:EE_
X-MS-Office365-Filtering-Correlation-Id: 739ea70c-aff8-43db-bc35-08df4f52ff80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	hK16sFaI3Us1vkrB0gmPIw7treHz7IBza3puWBE6npbk7S1HzoIDZlYI7pbESVxDiLKpRdQ1p2fpQRmDVMgH9rc+AXIHI9uBHlhOAX3BWiYRhkjMV6NCRrfojaGIVXjYd+Y2F7chY/CDG4+zJsC3hgLtTiyBEDF1EdLDmyYgUawpFYqWDpNEkqUjgYWPsGWOA0svZfEG+nwc76N0kZCzZoMLAFAl5JQj7sDoi1OjjIuROuacUsdT2T9ZnvJa9O3Z1/qQEEMRlu7+DOaMUdDUgSDL6YBQRUiPEWkWNIvW+D/uzr280VH9tTa/BF04uju+jT5F4XKyiFWn2sS+xbTutpr1qjwNLwdxOpMiaYmFwFHH1yFp+JGrlBHpVSv46oXfZtthnmt8tKfImNdYVy8LKv+/reBSHyjx3ByaD9OmTAxf9TPulUEQnwArBG4d9vPBHybk4GtaBL1osvRlO5tyjjrWU8Jp8uCMODuTb/WAy5EotpaWiMmnZe8y9V6i188k9zxH1YX+R3pXviKyP9rQ2zl/LNQ/AluIaLHxP+PjXc36YBfae2zCsMRgYAAjShm0bgmmHjyNk4c+HiS4Xc1GaTGAW39xT+VQ/kYRKzH+dwi7qR+5STXApM0GLYxStyS8fXVBlpIA7p+/MM9DNK2PnyXOYMNk4J2I9sw0cSJfqXw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cY3j0sOKtNFeVvegm41dqJB49KvV84xRnL6rqt7L2csrUyS8/0FDhV3IjuJ0?=
 =?us-ascii?Q?Ylut2A3OVkk3d9p5L8TZ0HsyiODU/wao7s2es3JdnE+tbRCgJvSgDZKREDVB?=
 =?us-ascii?Q?Q8HDFkrwP1+XR73mM4Q6B6Pww36QunydMj1xFargCLk7v9vLu9apv5vTYBZb?=
 =?us-ascii?Q?UADv1j0sxgAfPciNCG9WzAY1fHhVuPIQAaBSh5oD1ahRJqfAJDdmQG+yWJwe?=
 =?us-ascii?Q?kaFu2++i86VypwwU0dgg/i3e6ZdBfdc90Is5oScSbBbtxWFlsgjTT8zP6AnP?=
 =?us-ascii?Q?vMu8nA834wkxc7mTZ9YDE2q/4NftelWyRjFn1yb/BYcdnqqfCozM7EanO4NX?=
 =?us-ascii?Q?JtB5uklmwH8m/LPoVTakyszoNqDSrixlnDNNgU02/FkFCjfHbMzm7/+l+Fuy?=
 =?us-ascii?Q?8SOPwsupgkiJ8dyqdjZjFkg3g8WCevKxhS3GuDz72kBBHiOn9QklVSOIkYqW?=
 =?us-ascii?Q?tKI51kr0admB9bpPMZfbTQ1xFtC7GSlPgrAcEs61MIG8WVnZBJluIc/7O+AK?=
 =?us-ascii?Q?Y/29j6RUA9Cug2rZPe16hlQ5dUCFdissnu9rQEFjhU3pxfn7GPd69XI6pSFw?=
 =?us-ascii?Q?MvZUk9KEXkHSthE7humbG4pBJ7SCTnkqYkm8YkbJwuc9GIstyfAPOg+mLFWY?=
 =?us-ascii?Q?tOB1FWq9d7L1cuYJZE0Ti/98NEbo5AZBhbNbJcIbCkv0IdE/Q8cckLFg0xfb?=
 =?us-ascii?Q?WVefAmMyZy3wuvz61T1geNV6cPBOyIHjQIPdMFSQ/KepdZd4jmRsHxpbCtt0?=
 =?us-ascii?Q?wjXg58trUGa5aoSScLIUqijLhz2hmkQCsbiZStcR7kYzD1OFrSoGPoNSKXRz?=
 =?us-ascii?Q?LvCDEBq2ZPNQ09XLxS9neDO+q19KOeepS334TYzHb8WKIfaqQV3wEiy7ZGlc?=
 =?us-ascii?Q?caSePq6Hxa9pzr/zwZxlM6mT7Tqu3XQeMe2Q0P1RQiRjgVsk60hngLGdsjkD?=
 =?us-ascii?Q?pPMsFeD99SQ+ABiP3LdD0NJ2ZKFz019EJyz8OSUgsgLFNXUq9GuQI+O2/AWR?=
 =?us-ascii?Q?sJqujuqGPd2k9yHqgAKuKBeGLTTlzo4bJp71E/KWocJa6KSYH+O58cqVaxSl?=
 =?us-ascii?Q?R0bB7pROtTDPU3WqNuxNZmngM6Oi+at6IZyVOOZ1Ywik6d7sNpoebU0+1ZxH?=
 =?us-ascii?Q?Tg/u5P9nWkw7B+Z7fQN2TjC1MGTVixupfh4K9C8yjbibeEbhtibL/9yqbS+l?=
 =?us-ascii?Q?8F7mkBSAyk6P2E2HsSkwaF/x7GXAso7ruABcJEW9iTHPhPhUWyrg+nfJ3Hjo?=
 =?us-ascii?Q?t3qhckLCKdqO739WCNzav0q+zYUMJ299wFA5wd78GFD6pTWFhfGqoZ/2okUk?=
 =?us-ascii?Q?Ur8mmcF0f2rntl6x+83KOxEXf3Hq+NNTQkvsOGn9UbFhVGPddjWp4oKoM/EO?=
 =?us-ascii?Q?jjXz3CcmSDZidZrkFkkSgK+GWRPEh32VX0l4dmMXoWlHM4uiZLNxiPkk6d/H?=
 =?us-ascii?Q?F3BXR6SGDyTLXRYy8QnO4WMae8DQZ1MoAI4YqncphYtJN0N1I8WlFQ794Yb1?=
 =?us-ascii?Q?I3MRLGGMlu6tJ5YTEEpjrj0EvcQGn3NYUtY8rLKWim0Yy0wi7WnDLd/X/+7E?=
 =?us-ascii?Q?FGzJAvqKhTKzh7UKv2O8a01LnFJhV4fsegVF6FUpuRKHw3bzX+uFaVePfNw0?=
 =?us-ascii?Q?qy5X7OKGZTT0YdKwWc5Oy7L9gG/F3Axv2RNaV9ahj95hHs0c0EmULXkEJ5CU?=
 =?us-ascii?Q?w6cWJWMXLYxtxOelNRJmOLI9AfdUOYSj2CsU3EgANdiaJvtwMcifR68KTwZe?=
 =?us-ascii?Q?nTmOWd/rQOOLPXlZvQUhjHdD39ItIiFH80CMqY0F1g3f9BBb1Xo5?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 739ea70c-aff8-43db-bc35-08df4f52ff80
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:00.3759
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i5GoBN2jm5LmM+W2QR9Yx9haKMkeO1xeHiavh/f49fKCfLVACSzvemWycOGDYHuLa7Q7tsecU1pqGfCC1Mba4snLcJH5vJrGYh6Xu+MgFOuDB2JDDwCLoDuMKRucqr7b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB899393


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
[o] rename DAI/Component list name
[ ] move Card functions v2
[ ] add new Card functions
[ ] adjust Test
[ ] use new Card register
[ ] use new functions on all drivers
[ ] Capsule DAI/Component/Card

Link: https://lore.kernel.org/r/87v75jqh7j.wl-kuninori.morimoto.gx@renesas.com

v1 -> v2
	- add Reviewed-by from Alvin
	- tidyup git-log "darty" -> "dirty" [11/11]
	- based on latest asoc/for-7.5 branch

Kuninori Morimoto (11):
  ASoC: soc-dai: rename list to dai_list
  ASoC: soc-component: rename card_aux_list to aux_list
  ASoC: soc-component: rename list to component_total_list
  ASoC: soc-component: rename card_list to component_list
  ASoC: soc-core: rename list to rtd_list
  ASoC: soc-core: rename list to unbound_list
  ASoC: soc-dapm: rename list to dobj_list
  ASoC: soc-dapm: rename list to widget_list
  ASoC: soc-dapm: rename list to path_list
  ASoC: soc-dapm: rename list to dapm_list
  ASoC: soc-dapm: rename dirty to dapm_dirty_list

 drivers/staging/greybus/audio_helper.c   | 10 +++---
 include/sound/soc-component.h            | 34 +++++++++----------
 include/sound/soc-dai.h                  |  6 ++--
 include/sound/soc-dapm.h                 |  6 ++--
 include/sound/soc-topology.h             |  2 +-
 include/sound/soc.h                      | 34 +++++++++----------
 sound/soc/codecs/wm8960.c                |  2 +-
 sound/soc/fsl/fsl-asoc-card.c            |  4 +--
 sound/soc/fsl/imx-rpmsg.c                |  4 +--
 sound/soc/intel/atom/sst-atom-controls.c |  4 +--
 sound/soc/soc-card.c                     | 16 ++++-----
 sound/soc/soc-component.c                | 28 ++++++++--------
 sound/soc/soc-core.c                     | 22 ++++++-------
 sound/soc/soc-dai.c                      | 14 ++++----
 sound/soc/soc-dapm.c                     | 38 ++++++++++-----------
 sound/soc/soc-internal.h                 |  4 +--
 sound/soc/soc-topology.c                 | 42 ++++++++++++------------
 17 files changed, 134 insertions(+), 136 deletions(-)

-- 
2.53.0

