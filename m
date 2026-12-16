Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394955;
	b=kcwV6sjbIRWtx49ViJn1u76wD2HXVCddFEV0xErhswOJzE7GC/sosyIWs7AqoKqeTEEl
	 KxW1hnfbM1Mm9aJdIgX5PM6EDCVYtcFg/KaD1zi8bd8PaNR6xkIRdLIHF+L8gz4c+dlBz
	 +HvghkYUhg510agOHkyh6fa9Bjgt0q6MfY8EF47qAvlbaOD1ZRAvf2Ja3RmgL16fnpBgp
	 XtLTCOliFeZzlg2LG1W5lbignfo80U2TXx5Z2EPSby0xcHHq2RDKX6liSG/D6NRfaJyL8
	 A8k061Hy77/9lH3nWLIzAx2SZOAc+YMk2hPZSD5GSIvFHqIwj/DyMIYXVj8qNwoOWCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394955;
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
	bh=6BmHAp8PIeBfv0wM5uEEPOc0v3AwfNYqPjDUeHn6A1I=;
	b=Hb2NJqWz4v710DJAHY1BZS7lNMhbYqJQULSZuvIni8BNOJz362ftfgHNrCg5dLQHJ56K
	 0eFD2jXe993Pb2DPQg04X+gY4NkcHJ1nhlB4RHGS82fQfcz4Fgmsd9lyXtsX50CZPRxLD
	 hGTdefnej21eSrfmVJ8BBQX2VDPLbKFjqfLzSP4rTRUkAVIqOJDRhmKSVPMFE84zO5pD5
	 Nuvwrn2ohN0gZlIqhlF6Zk5lXc/8cJsWbUXJvATzXmOLOPW54YioAPTJCZjAM8UiWAfuN
	 5o42fYF3iOVOf8GV8hLgiwjN8zZoZoVHI/UWStR4Uv4EBoNQLvWYtFGZn6VnpmaJXSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CwYX783i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010033.outbound.protection.outlook.com [52.101.229.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B6E606A32C
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B6E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CwYX783i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xGymkM/fHUwF1RZcQS2lymkbbofMFD4cEc6Kl1Mdfl8xHhfp5jEtQW0b1JFbIJ7vJfRECQegzhiiEvtkf73JVDvXiY9dn+xYFGXlOO4aq3HFZhYhffOoQonwkPy+cpkUVdEtcEjFqQ3AvucBALFw62zbwgNPglKte8LU+jM89fwzplGLzPN95Wtef3B0wWqreq86Rx88OvN7yJVNl58QyqQUbkpZ7WCZuBIIQcJks8AA3LVAkPiAmzEN0Q6Hjetijilc7RNADNw7m0yNW3rYNsg4xelrkxZokH/C00fgUgzD8A+ux2/HIQyKFTOvL9TlrJ9ReuEokGGKVwCWzjfduA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6BmHAp8PIeBfv0wM5uEEPOc0v3AwfNYqPjDUeHn6A1I=;
 b=j1FbnKVQ10AMQGJL13Rf37voW97nR3aiwzfuBQKBQsouigNY0Izu6mGv9IZHHqkAK5z37okelrX4OmqqO0uap30Ffyn9VmA/YYFhzQoyobV5NxPU/+5c2t/GeMJdpmMFjgJs8Z/jkb8PhgliR8QRr21lPc/nxjLgj3leepjYtlSRWpQGS+dVqq2Zb5KxyAtGKPp9YErfKmIplvA6GONBNa3hUkmHjAJ/Z/JSuZk9/QyuTMfWwNOiihBzjuYI+oN1PRBcmkZspSEfWVFpXQx6kDymQq5C83y7tv3hCfZ+pjqYmYTpIddp2aO9H/qhyP5azFyccfpzHxVbH2jK5xTuiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6BmHAp8PIeBfv0wM5uEEPOc0v3AwfNYqPjDUeHn6A1I=;
 b=CwYX783iucis0GIKCU0ONhwY2bsaPNNMeiRN+D0ijh4OCBllXZKZpLFeFXlmBein6/IRjBF6G2DFBIlPstDyEUruRWFdzje+r4NQ3nMIniiZH7FwuBzDOY9U4rRbE4Hk0auGsXsp4lRSvY3kclpYzStGKoypKuRV0UUTPvxcZPU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:22:32 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:22:32 +0000
Message-ID: <8733rxzwfr.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 20/26] ASoC: soc-card: add snd_soc_card_driver_of_parse_ignore_suspend_widgets()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:22:32 +0000
X-ClientProxiedBy: OS7P286CA0028.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:26d::13) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 26a91632-37fb-4d55-0ce8-08df5b2c346b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PrfPtqGPAh9Rax65wASvUkfbpQrC8o7Se9nDwvgfOy20bXnazhddTdiX5b6Sifqmk0RF5v3PAz4MyLSBeLZQlwuu8BbE7DEHO1AVhpmtTh1omqD68K77DNAnFDOIkVHW9gHzln36PU/8/aOqBuATKuv8PLF4axoVmlLpYVllMikA4QZ3gdNMC5gkkvOqCFh1rzyGpdJH9rZ1WGJmR50VMgCnUyX05ytTNAD+UM93SN3BCxFCgVSQzhcdOYFi8CwXZVU6QvI2Aow9QzZcbeR4rzOKkHTizo3EyVgYEfD3mPlbHhe8WhJ0o/jn8fgGY0gbWs75PcnbHYfE8XM8qYQh0ORu7N1r+vsumWC30Tx0xFObdhnsbC9M8BA/8Xkn/Q9fwDvH4B44kFaMxoENLFK5hYp98uoBQrB3feRsNU9acrfqlcr6uNaGRAXRekxw5/kPfEPqmHwuPgATYspbfHrIXv3p+NkMBsblwcIBK82BiijuNLvVa2GbDhNzDZb1YCwOkWCSwtRhhYHBv+uIQ9NWIh4XrhDTJqLKZuz6Lw8QGXf6u8xqugC5wdMU9MVYim7ZDtXhIM12d1VnNopY+MlXbzvVq+XXSApCzdBaf0xVgFBGW3O9p2iat6balwqGM5Ydikx4pPm65HfSK86FirFkBHlxS8GzEcBt3wPA2LqYo0zXysJL7cV+NW4HM34qSrlzGTTqdl5EZ9qnRU/8fr8NoEge8vW8BFnlhIL8H394vWo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?10vM4VR/FPLPcyXvlhyE6S70tzVDs/bI5th8kBb34WUt3pzpaIzdrcb70ye9?=
 =?us-ascii?Q?QyvP31EoN3ND+JYecXHr14ld054oimwZWrqI20uGtdVEkkY8QNwqvrusr5tB?=
 =?us-ascii?Q?Zx84GbsTnJ1vqHpn6+jIuHBQuPe44N4rTj7JyC7t10vysh0wshS75qtBAsFi?=
 =?us-ascii?Q?RXP316i9S7qATKxpfB6SGt8d9QvHt2nVEziLXpC0giF3sBeQrSG9S6EStvNB?=
 =?us-ascii?Q?wDiCa5Hr5hh9On2sxeF8DHA9S60Dlq1tg6Zg3H9qE5lnl7RIsy4kqhGfRgAZ?=
 =?us-ascii?Q?G5zOYRdPMzQKeSNHVmMbEEkhF/cSc1bvVTpjXNh6EVbYlm9vKjb/FBpQC3JD?=
 =?us-ascii?Q?FxsP56xeO431TFdzQprf//1wMFVMvDzY1b8fzenJHDUKGIBWQg/w0kKZJCDv?=
 =?us-ascii?Q?LzwTw6z7d8hNvpWOrCn0fqJg0MK3V5rxYxBPF2WUTI2BOuotG0bA/9xTwOsO?=
 =?us-ascii?Q?skA7Erct9BXPRfkAGMdXP3+dPzas6i/88yV7MiB9ZTZRSMMI15eRd3liwyYc?=
 =?us-ascii?Q?yKiqcxbsE145jt8JP0CzlztNjV4JB3ied+hHIU8fznKo8gDViLTPDm44KJRl?=
 =?us-ascii?Q?1qOAk+8+ZfmCPbXob4C3paKYZPJX8y0r8x4Ebacr1RWFrPv69RMUOUNBM+Dh?=
 =?us-ascii?Q?lvGoWRrNb0lBWAuDALhysP1dkoFzHC2SrRMRq+dKN57fU2zFo1KO8lLev31U?=
 =?us-ascii?Q?UUGMNDWnFJaB80j9OZ4kdRJaPOxhswyinr1WFdr11dCwTt015LV38wD5CJ8t?=
 =?us-ascii?Q?2nIBDll1F9C/nvjo4/58CyzZb5RLFHKPcq2xpDrIuRUmRgTA7dVmtBPpWWcA?=
 =?us-ascii?Q?JngC2Ad8rn1DyoWqJ7FaLPapdkcnUO71RzdPkGbeL50BcRKII5GCM5Mv8QWz?=
 =?us-ascii?Q?/YG03IgCO6GV43iSKlrbIs3BOCOPxyu9+ZdyPeXptQkTL7odQaohr8Jwaz/H?=
 =?us-ascii?Q?10d21zlCZLqa4qzk/fFjgO+t6fRuT6LT6ur0MdIKBCgJJD6AzNrELPGMMURI?=
 =?us-ascii?Q?fBf6Y16h4XBmEjhdFTi3DwZVY5+BH0+DJbSk8TEFqdfXq+MSTBvFGTMjfn1F?=
 =?us-ascii?Q?NBzc2tDtTduEjer5Ct35Mrb0Qz2BvQ6UJNTCMPCrvVtepm3rliobp4vfqBiJ?=
 =?us-ascii?Q?2xczDcaWiDievjaCvgnAza7JsFqIWhkf4L6mjgyMcCuylu37WDpYPHnPCdnJ?=
 =?us-ascii?Q?oIKeAkdC4LrslwtvlfWfHNmys4P7htEfjswrTSflCoB24oKhRnN/De2nm2w0?=
 =?us-ascii?Q?Y1Ue3/hFBwj15wZI5vq6Kf2aoWCGBORvQlcsEPH+96U+PsWCtbkZr5tFHPma?=
 =?us-ascii?Q?kBuIwmy4bFHRwhqHQ4qKKrdtx94VFc+MI/8koKn9SAzd1PHQiYqtINV+Wbwj?=
 =?us-ascii?Q?sTXL2nFigso4lnNmKGPOyltLmAB55IUOmbrvwK+iwH3KHumlfY2zqE1F7m/a?=
 =?us-ascii?Q?t17DHDD2B8sHUj+dLXyyKsjtmrOYzp05UOzN0EbEibYQNJRZPWlTtM28d5us?=
 =?us-ascii?Q?7MgnIbuBoH1mPhyXlE0EgyFikEve5261NMKyZYdI0mutYf52Du9cEwtlI4IU?=
 =?us-ascii?Q?z9Sg1Kmuw7eQ28RCUIpzN142946mGsjDsijYHKKuTTuYZBT2hdP53XEyIdja?=
 =?us-ascii?Q?1zpTnu1wB2/QzPOS4GZnKp1CnVSzxhRc4CHsLocMqT9Eeb3T7Np3aVWU2ZcM?=
 =?us-ascii?Q?LbpIlRNnKASxtsLmLn6L2vUk7rRRF4wG3PG3usELC9qZQWI5FgpB51IwG07I?=
 =?us-ascii?Q?GAlwx9Qum1txDVR5QiGdXOi/Xz0V9PnTZoNpe0O5Pt4GPVpv10DC?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26a91632-37fb-4d55-0ce8-08df5b2c346b
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:22:32.6636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iw7xnPJ1bIB0JbkPfVHCvXEljjBPUOmNUYryhV/T6HVy9w2NNR+vmDoxTOelb9JMMsw1vk6frMuSio+BJae9wALWKtjeE/oO99/zxf1B5l50/I+aeDYgdd6iBh98SSqK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

soc-card already have (A) for Card, but card->xxx will be removed.
make same function for Card driver (B).

(A)	snd_soc_card_of_parse_ignore_suspend_widgets()
(B)	snd_soc_card_driver_of_parse_ignore_suspend_widgets()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  5 ++++-
 sound/soc/soc-card.c     | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index d300e299111c3..27eaf05ebb146 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -141,7 +141,6 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
-int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 int snd_soc_card_fixup_dai_links_platform_name(struct snd_soc_card *card,
 					       const char *platform_name);
@@ -158,6 +157,9 @@ int snd_soc_card_driver_of_parse_audio_routing(struct device *dev,
 int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
 					  struct snd_soc_card_driver *card_driver,
 					  const char *propname);
+int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *dev,
+							struct snd_soc_card_driver *card_driver,
+							const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
@@ -271,5 +273,6 @@ int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
 #endif /* __SOC_CARD_H */
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index a31f5e7934c75..572c86a38fb65 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1955,6 +1955,45 @@ int snd_soc_card_of_parse_aux_devs(struct snd_soc_card *card, const char *propna
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_aux_devs);
 
+int snd_soc_card_driver_of_parse_ignore_suspend_widgets(struct device *dev,
+							struct snd_soc_card_driver *card_driver,
+							const char *propname)
+{
+	struct device_node *np = dev->of_node;
+	int num_widgets;
+	const char **widgets;
+	int i;
+
+	num_widgets = of_property_count_strings(np, propname);
+	if (num_widgets < 0) {
+		dev_err(dev, "ASoC: Property '%s' does not exist\n", propname);
+		return -EINVAL;
+	}
+
+	widgets = devm_kcalloc(dev, num_widgets, sizeof(char *), GFP_KERNEL);
+	if (!widgets)
+		return -ENOMEM;
+
+	for (i = 0; i < num_widgets; i++) {
+		const char *name;
+		int ret = of_property_read_string_index(np, propname, i, &name);
+
+		if (ret) {
+			dev_err(dev, "ASoC: Property '%s' could not be read: %d\n",
+				propname, ret);
+			return -EINVAL;
+		}
+		widgets[i] = name;
+	}
+
+	card_driver->num_of_ignore_suspend_widgets	= num_widgets;
+	card_driver->of_ignore_suspend_widgets		= widgets;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_ignore_suspend_widgets);
+
+/* REMOVE ME */
 int snd_soc_card_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *np = card->dev->of_node;
-- 
2.53.0

