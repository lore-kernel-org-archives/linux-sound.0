Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813320;
	b=D7QZut47TdQzCMTYmkfqKfVUVxAOjs8afuzpiIYVXoCw2/t4AMeKOLoHI5+NbCHA7PFq
	 GjVPrlCoekLEnqzeItMBYY+PvAnBIRNqvNwndW/L54aohiaFLz2o0J0oY2S3PNaM0atwM
	 ZKFSR+4RfSbucsXn2rG90HAWciZJAW2Daz8yz/HoQNTy1LAmcvLyNi+VkcjiT7onTMrUf
	 h2pywscn7wBt+TdgW6fk+0x0uZsi7YZD24nR+9dyec0YkaedMb7A6zQwTEPjR3zJQAKdG
	 lmzSN3+rbfeNb5TJaB+b2sgUhcx0eFZjWyWE21qMIDYVjlOUgKwpVKc3ZRLB5Cxfy4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813320;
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
	bh=B9GkOzbZxJ78sa5zyLQrEY4RpPtFSq3vjC1vqCUhPTU=;
	b=QbF/+/jiidTgAqwKeTiowy2p77OUF8VbXOPDGmg3yjB55MQbZ2N+2dBNoPxkmKFNntOa
	 /HR3KiHuZUzjPlI1BQQKR8Dzo2p/MLpaBn94/7MVeqPn5i+qT31LXUMoBjcQGjuduc4X8
	 eGF8uhL0bpnsTXBpyVId5l5dHcogJuegLEwXPc4kyrRRu/lKvDBP54Bnhno3gjRAptLcO
	 n731h40QbbqhWUWu63zc+e7eV/BXAPi+oUh0Wz2618T6BKunph1lI4xuTNU1vew5653C3
	 J1eNhktzbynDJRxbax3V74qEEazDXzrLGrzqIgiJ28mds5JHJJIR1nK5G73fkncnZsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PTrAZepZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.66
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010066.outbound.protection.outlook.com [52.101.229.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449F2606A6AF
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449F2606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PTrAZepZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y5Oy2PBSb29Ejy4EQZohhufW6v0Xq19yh6aUun2hIa43/E8/L5V+l9fUVTEaY9QQXtvGmmzlIJFyWy1hhws03mKqaLnG49D7wLwfaSWVrTwR8EbOrZGWTDwVS3pYPM4SBw1B1+hO7RtYxgnXYSvKH8BZSNTTiY/Z+WSfyXOPKO80GN/XJ5jL895iiGNxwDAjQB8wT6wOETRUcPSt3DfVyip5kfY18xJpYm8WuoODkpqQNyQUYjJxrUTinIcQRUSOsyvO+4QcR+zk6J9z/Xq7Mc7mIZ8+WvY0/MrW9jDIHNQRLHzZYB4iRS1XPNi1NVAdSHahijIuqT9HvQwuNy3WJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B9GkOzbZxJ78sa5zyLQrEY4RpPtFSq3vjC1vqCUhPTU=;
 b=qOWTxUKh/0iewW7fzXcffm1Nlb/M3DBOjg8Pun4gUH2vTiambDuulB7xT1ClpMmuYfy0JpnAs3LVQKy5a/3v084gGFMlJNDNv+Ff35hUcZzAUS/HTHEEJurdGt8thcJEIQ43iZ9jm3itcGbcy+b0PK8HCHHBMVtU/7FYvrU7rgdGlJudzCaxxxesTJzA3k3Gqwt7d8p1zz5rRLzdkRadfq5y/BFeZh1fQO5t788vnHIjQDO8YOHGijZgcGUNU7y9sXsHWzJ8hoE4dDmukXJ8dzUciMqoj9CWHrzIs3R1lRg1+SADoicI6l/8nOVTuUT3maL02/cBzChpMzyTSA1t/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B9GkOzbZxJ78sa5zyLQrEY4RpPtFSq3vjC1vqCUhPTU=;
 b=PTrAZepZHDMFuMlb3dnqLSIprsuEY3tnRIYvgxI/0uRg6fte4TpaMJtKAQwLFq7H4cyceJoUEv6vysFIan7NbrKA+cUFs/7Ld57eQY9CMpqWh9i9nWieznujjcc4m9KWv/E/OWP0fwma9sgbWywUdKA2FO0MZ/Tw+/kQXfIvwvw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB311074.jpnprd01.prod.outlook.com
 (2603:1096:604:547::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 00:35:18 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:35:17 +0000
Message-ID: <875wwnbhdn.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 21/26] ASoC: soc-card: add snd_soc_card_driver_fixup_dai_links_platform_name()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 00:35:17 +0000
X-ClientProxiedBy: TY6PR01CA0002.jpnprd01.prod.outlook.com
 (2603:1096:405:3bc::9) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 103195dc-a526-422a-2f05-08df5efa4933
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|22082099003|38350700014|18002099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261102130727099003|261026121527099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	OPMTwgwbiNu54kNfM0VcBxaz+muqkAS/C/fbPnbuDuxUSqVvaJVhxHkhN76BqhCJDsHtFcGizcm6l7s7MP3l1dwZDR5+kQyWnFNYLHPEaCNBj0B+CjjR5KA9qiGjycUCdqcihLYiqOrzbE8W7nES7yIIbxXz91gm3vIXxH/AexksTjaag8VTYrpObSiyfakDxU3gF0vFKKZCIkugKO2dI9T6Vg954Qs+9j3mmI9FXmdjg6JBC7jsQcQO5IXSSe2GZmZ1c1OjdJZoAFrBbywAeoVwBLaNs3uovcfJamir0zdvDIbNG+99i7CkPrgeFEvmBN3dJSvdEode1g+YIRUDmMVO/imOtHlGPqzHbdGHPCVTCzR2nlZQ1TYNjMIa0G5tSirt0Bb9/7XbyLT3n3UT8U/dHpAC+IGD1czUQeu0VZSKjjIVNAKLFmqVyx/vzPBWwyMlu9IClZgLh5iXTF9GfyRivvRilnnaIRGHZ82p1J59nQkm/SmlBZk8f1qetnpfVxOMXFAbxx/Yw9szgn5hUYhEzX/Oav7sm5jqApUBT73B6KuNmNDU7WNeeO6f10yBtVpIcPB+IgifDbyn7Ppq1wXBjZfWnwBGlwEal8PkmKRG/F9I1T8OnIaWvSwFJYOz3+NZv3HQdMLXbXmcQHWpBqDr7a7wYANBC5P44oqRZXUI5JLKzh9NGA26RLDWVc4sSVcZlpPIPWSxA2xvM/T9P0/natAIGVIKtISlbhUkfDQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(22082099003)(38350700014)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261102130727099003)(261026121527099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?scCwyvcZJPQ/ioCxvfW/rcGhtJsvAHbvq7OWl7VRri6g+G4/6HS3S+vmL8Mj?=
 =?us-ascii?Q?gp9OaeQsBigi9qCIsxTUrW0xxZNiXCCbkPIW9zNuYWajuTGu0Tx2U9i4M0+M?=
 =?us-ascii?Q?h9Du1kl2hs25WAjmeVmeo0XUoBoo2nobteMl1j6BDGZ0mkgEzXdOy87RUpyA?=
 =?us-ascii?Q?+v3N7U6c867yq9gTXYtF2shH2SgxkSKPuWXSeEqN11UULd37gr8rVN9uhu6J?=
 =?us-ascii?Q?atEc79BaE30RkiQsOYRZhZNF5yicyBfaRfcJHaGHCdePZcxLKm5oFCuSYvP/?=
 =?us-ascii?Q?B+QiM7HfEc0fvxOSUDj6cX8NesSCywB6V9gt4fACKoqX554Slt0qwSTJUs5e?=
 =?us-ascii?Q?01FrMI5QErgNaMWG6S/xdRJnknznAEXmYH96md7XdXCittJzzzKongvK5GU2?=
 =?us-ascii?Q?mJy0Rz+YtVwgRVQRDIFd2G6DBAQ34Dpe7LVWwLUfH5nD8/gCTLbcrVULP4ki?=
 =?us-ascii?Q?Grm9WbmFMEFUJOxBX4ESKA5TXV1vUmEq38cgbGPqgQ0jd9sogoyYq6mYrb2O?=
 =?us-ascii?Q?pOIvt5NCrFjj1VLYrxk57XowqUJbhYI6CXa0o2quj9MydS8BGwjZxmZWilOK?=
 =?us-ascii?Q?H+aOCJAVaVU8Sx1cq+Tkgv31+cJQN2Zlf9+9tSeDuNlZ21nCe2rv9aDist0Q?=
 =?us-ascii?Q?XmStjVRlNuZKHldzPkFLaKmnALdJFvEU6sM7fy0crpf0FfNgWI6BO8VnkYAW?=
 =?us-ascii?Q?qIZ0DxHv+ieUOnMZMDYj4LJL0P45nbRs4xrvx/TOmFlLtOtvy3Pt9ED3UqmP?=
 =?us-ascii?Q?2wuo17/2A5iUSe4izESSwhaAEkVVO2y7MLCLzkieXxmFDXOOihh6dbUkYL8B?=
 =?us-ascii?Q?pJPTCrT9TzZ9DmjuwWLnjDuKZyscUUqOFJ/J0+bsjdY2ICLZJ7Di70dQt5ax?=
 =?us-ascii?Q?fgsAHxIMWpGQn3wUSUywXLau1T138CcfYPM9gUWIttUq8DHYjkNpMc+o0p05?=
 =?us-ascii?Q?LsPCUzsOnBkmv+OHSKjjid0MikrgVlZjYUNjMnINiUUTxCsWjcM4LTptMs/U?=
 =?us-ascii?Q?3+JROhMHLN4sysODfdxxQFKTUA3CRbTNJRyvk6Kny+XV9l9yaxPxt63S0YPj?=
 =?us-ascii?Q?Wrxm2tPS0Ubgzv/IDM+2iKNz+nfpBMPDuYJFO93aBBiZeN1+BH2HqbQ8Py2e?=
 =?us-ascii?Q?loiN8mS40Bg1vU6r3hyN3Ly8RvpOsi9GiexVIhO+EzpDFa2Gox/+mUBU36kq?=
 =?us-ascii?Q?/fK4OnK5JXfK0My6B5mD3ahoVj66/Fj/jalR+ljoAxVXecnQ+R7RY/Ah1E47?=
 =?us-ascii?Q?JmPWCFUYKBF9jSGwRD9t7DleHWCk42AO4yvY4KPqE82sI5AGyRy0uyMzH0Jm?=
 =?us-ascii?Q?iXu0bUcR3fyqxHFEYWz9jU4w6fXbNtjNF1ogFasdbcGBQJtO4gOOT5vuuyBD?=
 =?us-ascii?Q?hwvVHfUHIsQbKTnFR0EWV7lO5gLmSw/ZqRnXuySNF3Sx2bUwRpKlAt1YVVwD?=
 =?us-ascii?Q?X12omsZMGh1K7kViaM5sckaSC9X1qgontssy5P1/7OAYEQxDBoHOkRr0+LTT?=
 =?us-ascii?Q?P2ZRq5Z/dGOWzUumBUl5SZZ2yYP4UPIg2T+hSEbJ21DGvGcgIK1daT6Skl9M?=
 =?us-ascii?Q?m5GeJeHj7++meOU+1Ot1Ghr9HrfuiJvMP/KSFyUzog1uGJsqhDEWzwCgk7sQ?=
 =?us-ascii?Q?u7MTqPD1QEmValUKKGli1vNJG38+taeeR1mmHxRkcv+mvHdYVEjF9lT7jQ6K?=
 =?us-ascii?Q?OhRuMJOC2uphizup6aThL8pB5CrVi6nsL6d8XlJt6pti7JWqQ4rC4B9rtA/P?=
 =?us-ascii?Q?ObHsRCFnARhTOZKKW5/Sc9CJmPQdgdyCfDoIYOStoUne9p9MYajs?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 103195dc-a526-422a-2f05-08df5efa4933
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:35:17.3466
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1kcYkhqj1KonHvA0Jy4KFNl0PxpryXZvWFmg12E9g2Gl3WH6L5o/ojcgB01vsDfWo8N2FHeq6Ml36wL8Gje+Nf3Vpzp1hdJextNsTY/A5+dKvxZyG8h85bedC8Jt8RN0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB311074

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B). (A) will be removed when
all drivers were switched to (B).

(A)	snd_soc_card_fixup_dai_links_platform_name()
(B)	snd_soc_card_driver_fixup_dai_links_platform_name()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  8 ++++----
 sound/soc/soc-card.c     | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 93dd3d44d2066..2fa564dd8293c 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,10 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-
-int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
-					       const char *platform_name);
-
 int snd_soc_card_driver_of_parse_simple_widgets(struct device *dev,
 						struct snd_soc_card_driver *card_driver,
 						const char *propname);
@@ -160,6 +156,9 @@ int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
 int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *dev,
 							struct snd_soc_card_driver *card_driver,
 							const char *propname);
+int snd_soc_card_driver_fixup_dai_links_platform_name(struct device *dev,
+						      struct snd_soc_card_driver *card_driver,
+						      const char *platform_name);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -274,5 +273,6 @@ int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *pr
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card, const char *platform_name);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 618be67374827..1e464752c04dc 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -2075,6 +2075,39 @@ int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, cons
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_ignore_suspend_widgets);
 
+int snd_soc_card_driver_fixup_dai_links_platform_name(struct device *dev,
+						      struct snd_soc_card_driver *card_driver,
+						      const char *platform_name)
+{
+	struct snd_soc_dai_link *dai_link;
+	const char *name;
+	int i;
+
+	if (!platform_name) /* nothing to do */
+		return 0;
+
+	/* set platform name for each dailink */
+	for_each_card_driver_prelinks(card_driver, i, dai_link) {
+		/* only single platform is supported for now */
+		if (dai_link->num_platforms != 1)
+			return -EINVAL;
+
+		if (!dai_link->platforms)
+			return -EINVAL;
+
+		name = devm_kstrdup(dev, platform_name, GFP_KERNEL);
+		if (!name)
+			return -ENOMEM;
+
+		/* only single platform is supported for now */
+		dai_link->platforms->name = name;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_fixup_dai_links_platform_name);
+
+/* REMOVE ME */
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 					       const char *platform_name)
 {
-- 
2.53.0

