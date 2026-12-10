Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880794;
	b=lKJ2EIWWsIzhG9K/c4htl0u7GyWFlLutWNUS0tuHp9By/XmUVr3OL0Q2wmoiie8UFlLr
	 TB2iYYEwhowYVcoB3/XVlz6zoLLnw8n+cWVlYq69tmqNIJTKLZQnmB+naofq4q/8gzBE5
	 7eQ3JRGVx+d3aTZcPfNehvwcEbnOEYbentSYoBHge56otGlbtGJF8ifGdouN7UWE8Vs6G
	 7kvceHK5WfOKUDDXTwX+P5ks31VERKiacsehgSxMaVlIkTiBOytCgQc7h3qcaNkXJ/fRm
	 j1HbyDYa1Uwn/20FDxejCspSLtCjrgnB2q1m4gLsoLoOzTlcwTRmdciYuwi3djTjwDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880794;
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
	bh=GJrxGPq6oVFFZOZWJR6Huf5gJkKVePdK+I60cxoJyKU=;
	b=0fDyOr7Nsh1apPB/8rpJlT5wir1kY9xC6/UF5H+MNHXoYGqQRRZET2JawxsYU3IZbA+U
	 y4q8fH3/4GHGfxjIMd0Gug2/oVYiwH9ZvK6DlHsNpAC29J3Ybki8iam6V3Q0sNAt3UhnL
	 KRcAMIA0DDBth8jJHEZBF4iQ1KxnraCtxAT2jVgTN1DLN6qS9cpnYWH5HsHDfeY7FPWR2
	 xtfM5NFBrEYz4itEH9VnMUCv2mJpy6UyohCtr/7RB4sS3PvVOunsq7s0rQ7XAnwvOvVOp
	 yn7eGHA6oCy7kZuyv/Kw2Eqvw6Nsa1CxlCJHFc1y+xggYkMxv9u3e3rKhltrHfhpRdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Q2dunR80;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.10
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010010.outbound.protection.outlook.com [52.101.228.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F11606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Q2dunR80
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yVkYE4sN3gpCjYg98BaXQ2W4rNxKseYAihBB78Er/TwH+6rjZVnOoKi/h/lHiv0SGLXWUrnEnTXo/S6spy5zrAQVBDZhtpQsUIlFxt+mBs+L1FlcD39/rvBeCAKwfmhbPEhZl3Zp9W1l5nJ6I2jLpvFXAnaif9abaucet7mJPtsm9CCnj6vtJR60UHp6W6qw3crwLFnGB0a92OLu7V2R5/BqnyVqgFnM1KRAK06sITkBICytrEzoyci78VzHE1Kf0cKlRVpw23Vhpr2IHTpyXHVK1Xx2Rgdr3r/ipW1H2SdfDdjvD97Jxf0/ChkbaMoidcGKrU3wyXxy+TXpzPzkiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJrxGPq6oVFFZOZWJR6Huf5gJkKVePdK+I60cxoJyKU=;
 b=BHmrgcdQiz5134NZ6HyvKNyHJ6LZPoGqAJSN0p88ZkXl6OYt/OdbrgQMD0b/Hoa69Mfyds9CimNeO/BonadL/J2ResTF86s3HxAX16yVinfsMwbM2jtPsbUQWrLQhFlz0QSO5c6XTNGpOKC6hFRS1KAcmnWwmHcUIXGOIF/8ruiOMknxoTwQGbPpLL9lARIkmJ87GHvPqbD3TCZEf4O1GCIygNgv+B5/2k/OoaN4mPYdAFxYWCVxgdImJIyiJxiJ27X/WVFvidyFfAZVmkz8YZwT+n8V704C9t61WeHD5JDhzoFEBi6g+csWt8VSls5PL/jNFJUqqW1gDwJE82XqhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GJrxGPq6oVFFZOZWJR6Huf5gJkKVePdK+I60cxoJyKU=;
 b=Q2dunR803l/Vjq598ig+8wsIeND4j5AJIq+cHwwnqfxTTY8oWBuWyI1NG6Njp6LDXxaaYji6Ig2qoYNoE5gebcp50DH7iWh3VoLlRIta50Sw9y93i+JGK/exW5+9gWnxLZSnWgDpcY3ceQX0LuM0V9FkL8ZAofrGj+WPSofjI6I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:33:11 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:33:11 +0000
Message-ID: <878q1x4s4o.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 17/23] ASoC: soc-card: move snd_soc_of_parse_audio_routing() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:33:11 +0000
X-ClientProxiedBy: TY4P286CA0037.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b2::11) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d436ba84-c089-4455-e76c-08df567f14a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZUJg0YDtfnTAfXFwhEoXokkEepxj9ScvaVZdp4KJH6szy97L1We/w5h4MG0oyQNGNOd78frDFJLZTjxd+KyJwQ84O23QUpyOfX0bIKYn1fJ8G15+R2ko4ZcLRVzpwdR6hjaRvFezvHnUyIFEZ/mzN/YIG1ya1En1/5nt7SBcNz4weiisXyHKzO2uV8+IBrx/VgS7TMF7d1+Ve8QQEkgoDLlNixxuMOQkZvEja1n/Uhxvk9Nrz7LRCzhlqIHz20YmMGjEK/ivl/WlspUVrKxJ3j9GAYuOrarlbDjioDaTKQKjgsVZ0wefZinJw1cD1/DBC6wNvJZc/Qv37MV8J1Km8Kcq0gskIjovTqv+/lcLy/+VOpcAbenl0nPGak0nX1ip8FWkeBLuDoVGqSlP8orybizhYZD2yV/2iDcFxZTt6EJyLfNgfJlZSIoXgmX+o7J36sheK+Q5FEwkkmwrNQI9didMUGrEIR32Wx3rPCWQtW5zbUbl9KrKMncFeTGif/AlhY2u7EKE8nvVTWAAaeQoZrFZysJ3voLM7V5m9zt9vfhkuCytJzyt+kCtoECdHtzkSxqWhXl5QLCGWYxuKdVLDlhpbJXsgSUvNPJ/byKcclLJH/RHrtCNLXN44bKlMRPkZYkV6Uy36knYs79rkSrvP49c72j5KKcHxRcPP05BT6g2tzYBOD9repJwtPkqPhitXpb6Kw+2Y/1/8B/FbuPhkpsKPP2/+AW1XJSLKOopjF4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kH16IFiE9r5G1qHhUcjIygoR5GeLMPVcD2LyiTjjKcPmBI693ao+t1+ntYJI?=
 =?us-ascii?Q?EzGIuFHT3RzGOEpB6RVe+aFoonSh+awHP4hbLMI+mySrYWjLEBLKOW5a0dgN?=
 =?us-ascii?Q?s1heYBNSymXkH/ZdomARVWR7PudXOQvT46g7qF8RfVSaGFD/8/V+aYEwL1bm?=
 =?us-ascii?Q?63vL7vCw5PRZRYReQndJq+TZVy205kT0HTothWCWIDjZM2O3UBO3D+ShYwGW?=
 =?us-ascii?Q?rlHisMAw08dcspyq7N3N0iI6+B61uxl9Nz959+b+JK1AtBf152s2b/IDZAXL?=
 =?us-ascii?Q?7THi9XYYiIW0RRSQ1/SsMsGQ3hJQmee+Sivx34HMPMp5FVAqzVI3iQt0qWPq?=
 =?us-ascii?Q?owlwdNlJwBuCK0eeTdb7KCVKS/bR8nq8yzwVB77ntKTPd/1RWMS7Laf5xFIe?=
 =?us-ascii?Q?EQ6jWp/jB3fFi4od/nQ1zo8kCBawkl2ZZedcwPQxrEzrTQwHuA8ZkjQD0Ix6?=
 =?us-ascii?Q?gTE7qetvHLH/m94dOJVzrBD1JhBIO9esCL7bHrqiVpsA5b1WxGTeT8cp4Kw6?=
 =?us-ascii?Q?iyYWNaBl3g/C4u5uhHZqZgaoHGPDhpWFHWEYXqLTYbzzRdwqSP6sPYl5jpUW?=
 =?us-ascii?Q?IzJz28fg7V+XHhXT1GBJvPUIqO/Md8njQeEj42EEzHXk1/+Kl8mpVmFWkSLA?=
 =?us-ascii?Q?DvAcviO2m4Z5vNlLDlNb1YoEfAAFUw4+UiHoRhA6e/UYNNP+ufMFEA/QxQTx?=
 =?us-ascii?Q?fqb+CBUc0+rKgsunpvNpAlmh4HHHKXBmecq+P8qb1OXqMJX9oh//ILS3VRQK?=
 =?us-ascii?Q?SwsScMZlfkP+yFQN9JYw8H5iK9NDvxeUCGspj9xU8MgooPAC+BEQUHVnxbQT?=
 =?us-ascii?Q?Y5hoz/xdDPxCayinKvAoKdGRI00kTEVzX5WprgCFtiYELK1w4CJ6E6HjbM3o?=
 =?us-ascii?Q?5tAFzbJou+0+Z3jlkHaxNjESAG4tnYZFBocGaPRfLLMxzBwAL9s+33ZAUuxu?=
 =?us-ascii?Q?Op9M+9YrgTF/JWp0g5MTI/YkH5aZvb8prQ7/4wFDlN15ILGgg73SMLOM7EAi?=
 =?us-ascii?Q?kZljacPSbjFJLCB9LwWZVlOGprOn/u2AOK68UrIzL6PfyiT529Wh85GZAaRO?=
 =?us-ascii?Q?0HsaY0jFYK1SnnceAScBjLX24zsI3tZB5M5bDi/PSDgvGekXUFMcw55v+2kR?=
 =?us-ascii?Q?VbVDdWGR1msXcn4xqjocewiFUTczkfpjFCpb4fU7tmktGAtWdKXJELGnyrtz?=
 =?us-ascii?Q?RW/tJ9UeXu+hoA4HdBbAc7ra+c1VmDMxf6WhBdkWyH0kgpVJ3XDEfZr28U7R?=
 =?us-ascii?Q?jswauUq3zesfva9EXvaewp04wXAfCIp6BlyHkgeF+gGacgHIZHuUshaQK4pf?=
 =?us-ascii?Q?GGhB2rMA42ObV0ZEO0sTAMMSAzeKhdGcds6yamH9EUp7SP6dIrDBtizswSEo?=
 =?us-ascii?Q?AnLt67UPrS1c4RnkTndmsrDXnjUy1VokXXTfyoLucOv7l1qpRbKvQnXPVV7g?=
 =?us-ascii?Q?e2MsxCUqp9hq7+TC3pKJsAoPkwgVx23dNtrNlu/HHAZZEMPvRnn3SSco0Q/g?=
 =?us-ascii?Q?64AvCTNBWm0ccjpY3Eb1pmiR1FeMGD2nWWGsjZcwiEysWlOV2LFnhAMJgH3K?=
 =?us-ascii?Q?rE1atkAq25UPnXeVzouZe4XNiFgfYirRFnel4NU/6+OSr+jFH+qHJDn1FoqR?=
 =?us-ascii?Q?AoNpfKdHKk04VFyTv0u2xXzaGzOwDZ+wxr/+l79rSH8mmzotC1ofUXnZyV5t?=
 =?us-ascii?Q?tHPYKkDWpI2IZFgSfvPZqswzZGR4M7KUcwQJ8Gk9/5nxNGVbKHD0WgRsSrEJ?=
 =?us-ascii?Q?4WzBNBDbuJpYNeftQnW89X1hCowF5XZzFlV7+zJzjLMeDzPOxSXa?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d436ba84-c089-4455-e76c-08df567f14a9
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:33:11.8287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i+wW3IdZz3Rr8hwOcYWLRXkuorNn9GYcgXlrmq0xGjfO6QIj4gZr/U7bY86/99PBTQ4cKwuAoly9PhRXPJ7XSN8iI/tdz4HXTDjDl4vFmbwFl5AmSDO2dcdpQOgXNHdr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_audio_routing() to soc-card.c

It renames function name
	- snd_soc_of_parse_audio_routing()
	+ snd_soc_card_of_parse_audio_routing()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 49 +++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 50 ----------------------------------------
 4 files changed, 51 insertions(+), 52 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 9ba94c0b4f78f..7218e455f23f1 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -51,6 +51,7 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 3fd6d34568f4b..1c47811e4be19 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1287,8 +1287,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 				   struct device_node *of_node,
 				   const char *propname);
 
-int snd_soc_of_parse_audio_routing(struct snd_soc_card *card,
-				   const char *propname);
 int snd_soc_of_parse_aux_devs(struct snd_soc_card *card, const char *propname);
 int snd_soc_of_parse_ignore_suspend_widgets(struct snd_soc_card *card, const char *propname);
 
@@ -1415,6 +1413,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
 #define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
 #define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
+#define snd_soc_of_parse_audio_routing			snd_soc_card_of_parse_audio_routing
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index a8bef362c3d1f..9fd513a9c2998 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1488,3 +1488,52 @@ int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *pr
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_pin_switches);
+
+int snd_soc_card_of_parse_audio_routing(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np = card->dev->of_node;
+	int num_routes;
+	struct snd_soc_dapm_route *routes;
+	int i;
+
+	num_routes = of_property_count_strings(np, propname);
+	if (num_routes < 0 || num_routes & 1) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' does not exist or its length is not even\n",
+			propname);
+		return -EINVAL;
+	}
+	num_routes /= 2;
+
+	routes = devm_kzalloc_objs(card->dev, *routes, num_routes);
+	if (!routes) {
+		dev_err(card->dev,
+			"ASoC: Could not allocate DAPM route table\n");
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_routes; i++) {
+		int ret = of_property_read_string_index(np, propname,
+							2 * i, &routes[i].sink);
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' index %d could not be read: %d\n",
+				propname, 2 * i, ret);
+			return -EINVAL;
+		}
+		ret = of_property_read_string_index(np, propname,
+						    (2 * i) + 1, &routes[i].source);
+		if (ret) {
+			dev_err(card->dev,
+				"ASoC: Property '%s' index %d could not be read: %d\n",
+				propname, (2 * i) + 1, ret);
+			return -EINVAL;
+		}
+	}
+
+	card->num_of_dapm_routes = num_routes;
+	card->of_dapm_routes = routes;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_audio_routing);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 8b41d9225b122..b969deb50b7f6 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1377,56 +1377,6 @@ void snd_soc_of_parse_node_prefix(struct device_node *np,
 }
 EXPORT_SYMBOL_GPL(snd_soc_of_parse_node_prefix);
 
-int snd_soc_of_parse_audio_routing(struct snd_soc_card *card,
-				   const char *propname)
-{
-	struct device_node *np = card->dev->of_node;
-	int num_routes;
-	struct snd_soc_dapm_route *routes;
-	int i;
-
-	num_routes = of_property_count_strings(np, propname);
-	if (num_routes < 0 || num_routes & 1) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' does not exist or its length is not even\n",
-			propname);
-		return -EINVAL;
-	}
-	num_routes /= 2;
-
-	routes = devm_kzalloc_objs(card->dev, *routes, num_routes);
-	if (!routes) {
-		dev_err(card->dev,
-			"ASoC: Could not allocate DAPM route table\n");
-		return -ENOMEM;
-	}
-
-	for (i = 0; i < num_routes; i++) {
-		int ret = of_property_read_string_index(np, propname,
-							2 * i, &routes[i].sink);
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' index %d could not be read: %d\n",
-				propname, 2 * i, ret);
-			return -EINVAL;
-		}
-		ret = of_property_read_string_index(np, propname,
-			(2 * i) + 1, &routes[i].source);
-		if (ret) {
-			dev_err(card->dev,
-				"ASoC: Property '%s' index %d could not be read: %d\n",
-				propname, (2 * i) + 1, ret);
-			return -EINVAL;
-		}
-	}
-
-	card->num_of_dapm_routes = num_routes;
-	card->of_dapm_routes = routes;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_audio_routing);
-
 int snd_soc_of_parse_aux_devs(struct snd_soc_card *card, const char *propname)
 {
 	struct device_node *node = card->dev->of_node;
-- 
2.53.0

