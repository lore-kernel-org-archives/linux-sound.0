Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212082;
	b=YnhENlBZk/7iUEwwOpIVAT4K9spL/C+wT7SaIUo5u8NVGJo/bZZpRscaRH7sM/nCCxhD
	 yRFFZyQHZx1Ko8M7f7V5ckd+2HWgZtn2PL6o0i7j3658bbXVpab+Wpo9RqcNSBTp3T3i1
	 N3xIZTdcjmzE4iMJtRwt+LIROJNucCrK4SJqaZ6R9P0vL1cb1E4PuRYctiKesAKmAYQgC
	 oqGUe0m5CtLBTygsPa0+JGB+rg0c80j2kUfKBtrHVBT99f62TRYhJ3KtoKA6cLoUCzrMl
	 ZTZ9IW6fzLUpYOm6LgdnIFhVVav8BQlULPCX7I/viSa0k1+WXDXhhARLSyifBGCVxJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212082;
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
	bh=sKhjWWv07ICMRFmikmBrYzbA2BLK+VfmPxrZrJJenr4=;
	b=uaagGPtNGmXvp/FS7lpu1O6B+GZRsVR4B7Bur6uDrzKIaKkhMKyVYHb8/fEDj3y/YNq2
	 9R2Ed5MyHjIvIzXBTKrJFVJ5+59Lzz2d+NU1uqGMOPICDQRD+++T/Tc0s7PoZWgRXPvOy
	 v/tT/aFx3f+ysr2dGBgPdHdPbSK3H8UJ0KtzQk/ZG3GzU3YEWBImthLhhImK7jzGEu3uW
	 jLGLhNObfLAjsGY4V8wDzjddIIuffzfM9wY61yCR7CGQLbmY2ezoeGPA5IzbHlsBMuALx
	 tCzuGLf9z5A8I79sWQXCuk+IUUcwu7yIRXxmC8dPXoX8+cN5QC/kWlv09qCh9NO2Z/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YRnP5wnq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.65
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010065.outbound.protection.outlook.com [52.101.229.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62926606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62926606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YRnP5wnq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tVSita2B2oSXLf3PyDZAShZL58QsaafbvNVykkhNAYopnKrwKzZGm//h9gbkq0ECdybLeXoAO1g+b77n8UG7SUrx88jUBToo89K8kehfcSZB74NxQ3XDDcx4yCMTx4z5HbEOPGbKIQTG7JpEutuC34hZ590DvJIQqCri2Ov9CqiVkpJvvcUAOmXIkSmlaJWvjcrNYOaCYyY8mdvLlZUgiTid9IEJgj+hUxLhcr8VMTWGtcdQyBM3Ev+cw2SsJ2szBwN4dJ7ZGL+T9wIAK0o3+Fi8ThL2TyH9QunCkYTLboHc21HfrT+t0ApYeGYD7msep2m2i31jmPF4YXg8IR4CFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sKhjWWv07ICMRFmikmBrYzbA2BLK+VfmPxrZrJJenr4=;
 b=yM1gR/DrOdH+xr+wm4pz7DYknUjp0Z3o/G8yaLqNVavopQBVav/4uVYkFBoTjEB8Crv+hawjB8viHnR/ffbREuGimXHheAPQF+yWMEK03/nqQjbJDNcOdgca3kN3+xBnYi+urNpHnkE3FVbMHaHe/LTgN1R5KQrMG3YKG6NMNa9YYLsRPiB8fC8nY7jZkVuWvEnzexMY68uhhygC+rrXQoTi5G4B5X6fhxdvP4w9UlQaWSpnNq3wJTcsA5CAP69MV/rwbVUZJDj7w33EFI/fjnfaeNvqHZw2GZeVdYzL5cKL0MjG625a0MaCbSed6wpmPiDsLs5objsz2ZIDacO9oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sKhjWWv07ICMRFmikmBrYzbA2BLK+VfmPxrZrJJenr4=;
 b=YRnP5wnqJ+hO5TJwSsBV9z8jsD1MPQjRthF3dIz6gz2otr7bdClddcPo6MVxqFHkHA1PFrNU4Y/07a3Y9S6/bihiC7TpA5GVT3BKFdP5LML3MerhNY2hh0UcNUINMPMqwS+2ykBdioZowhvlutf222/krDMms1F4jI+HvB38/Ow=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:38 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:38 +0000
Message-ID: <87a4m8bq6p.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 18/23] ASoC: soc-card: move snd_soc_of_parse_audio_routing() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:38 +0000
X-ClientProxiedBy: OS7PR01CA0005.jpnprd01.prod.outlook.com
 (2603:1096:604:251::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5e8b7678-22d8-49ad-a133-08df59826adf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	yxHRRAG1gZDXRfqViTsb4Axw/JPlmVPXL/Ji1d7dAXU/HOt54kJswFd9Pk7U0AGYeQu1E+00Cytfr6xUNdhdAOM5ifZtRc3vc2u9nhoNrFhjRs4NHUfz+BUl1xlgw8WEYmxRehZOgK4dABtUmg4LtmqI8QafMu2f3+Sf9Qo83B6Id7fQ+he/XojYK256UXjI1dIzsawmno51/DMRVzmtGe1Wz2mxddIi55zLmqK/p99lnY3KIThmQy4tADo77MqNvn8j5foa80JhiPT5uC9K7cryYrj0H1IEcWksauhJt/YoYWqmv5wszJ+gSSK0cYnzbqhoDF05j8D67j1bASSDUY63pU+L+XPhykSsBYmiHVr/gwDkPg+9zOyGdNWKJ4VSMF+Hn0b3vpCbIrbf/Dv1kFIiyaSpSwbJMCtFXoneAa1ZTTQEXykxy4lwFO8m/TSRscfQR5oFn3vwVdSq4epANBDfjkpjXRZyGs74HwEPkq/d9HOcKnZlIcoPcJ42FQrWzIJJnOqZ9EjvcKIaluXuHPpkOBkubSMAlMLHX74tYzG45W2p770rPQcM4WLIguHy+9NU6H5Ne3lviKb8kxLaN/wJF3fLOOggQAjV85l1cBGjfSHCZ2Oymta8y7iOaHGn5jN1+sFja4945WDoHgY5vUw31Yk8nt8KeNFikm5y5jM75+Tf0uUNMdVs0qnJNPtG4WcdNX2Nl35It0KwHPCmdMAAx/FmFzSoZ7mfWVTvZX0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yzP+r+yaPmJGRF9Hvr/7vTLef4d0jTb00ZDyFOwzY/qFMSKLFVlp6+xKuyOX?=
 =?us-ascii?Q?DyLyCotSvWnu/1d8tj+yjgUx9QSEkXzf6A+o1NcaTql6lEgTHRNyDe+nAOIM?=
 =?us-ascii?Q?+EtxIUhahWPR4BXyLJ/8MiFPj/XJSslqWb4IHWN7gNkdWp6NoVyeCZcgSslQ?=
 =?us-ascii?Q?2LmlOOhidBh1L1fTkULjmNDt/aEKxHK47S3eByk6GEfGROmhS/MdLFqprMHQ?=
 =?us-ascii?Q?QMeh0Vr/MqEjsDgQbapNGD49Rrvi4I8uyazpW2S2iRkOBsD3xsRlzqNixtmP?=
 =?us-ascii?Q?uVWpSi6EH0jyh5xICj10ZGlpaMWTYbTltU7lxqUDNpdqJKNJA9pAnMMGpWSv?=
 =?us-ascii?Q?RdjLLAuAUtn3wI0kLCo8xAPyWrORRU2AnGn8RSr3dFy5G2rayyLtGLpAgI62?=
 =?us-ascii?Q?yG7WLvnKTUGhevNBzdCagouyEokUpkqZV9GuOd2faBEvdQRo429LqF84LkkR?=
 =?us-ascii?Q?iy98+qd4iFeApPt74G8oJVrkWDPPVnC//q6+8IMcRJLMUO/s/JbyACg9YQ/r?=
 =?us-ascii?Q?7wAtn1jGS26KH4HV9zjeYsrPwU0wD4zBcvT7eIBBGwRDm0HR9BfDh1/U+SnO?=
 =?us-ascii?Q?oUqIY7Cg/Jw1noeGxSApNfgsjRXweT3dj1qvcN3Vy3+JA+MSA4fVi7X4TqiY?=
 =?us-ascii?Q?y6fZaaboQ4lEq5V3zYc2YJbkAyEBSavbdwWUSIPPSOq52jJk7NbG5Edu725/?=
 =?us-ascii?Q?8q/83czUAhKP4O8fkkAYHF8flnEGdb579FqV1PnCPz0BntgVzv7+yQVnjlaf?=
 =?us-ascii?Q?eF1jo4xN+AxOX9Xl9jVT/97pC+crqmb4byI9wAgGe8CkXUzRTqCY5O8ofLJ5?=
 =?us-ascii?Q?PI0wNVFVRsnRtAnAkwDDy7j0MO4bfEUJjGaxuU+SLBacKeKStrx97j1F7pyB?=
 =?us-ascii?Q?Cs0JsY7LGwjBEq7f7ZrS0lI+e0op9xv8LCTdxXYVvq/RszoXY1ilFfsi5yN7?=
 =?us-ascii?Q?lVmZtux89FRxrxgwSHCe0oUdgvijmzi9LhjqT/vZSktAB1T13u5alBTPQbfJ?=
 =?us-ascii?Q?4xkRhiHUJTPaXgasIEyWGZD87I+n8gqDLWCekuNW0x9Z588B2HWKWwfN1pAl?=
 =?us-ascii?Q?5vNNzEGudT1GSlYYV2NNpN2wltxQRLo1dS68hAWLfIegBs8bJsS6O/0rJs0h?=
 =?us-ascii?Q?Zpw2E4unP2LQpu1K94mbwGlW68GJ/+l61xg+u/VR//+8Y17V19Yj0U6BPAMP?=
 =?us-ascii?Q?KM+tHWOOx11krHqB7Mzpvc0tW9N+eMUmnvF70y11zoYxbYc9zAvysi3jgZKK?=
 =?us-ascii?Q?wlNQ+nWwq48InqmMsLyDg9EE4Ht2znUq2YO5Eb7sVvqG9Jdep2iuSqpAy75n?=
 =?us-ascii?Q?W699XzVek02eLSrFPhPJNnr7q6xdU3pHoWEeU9+VE6dD0us66zFDbuPtXO9H?=
 =?us-ascii?Q?W8nsnetGmmMW4ZTkW5TFbvsHw5oFS74q9t4rLGMtUtBaInTV/T6X3/+MKZij?=
 =?us-ascii?Q?jwYZAPpsCtthYtU8Z6/Cvswza3yyGZeF7ajzSKd2wS6ujLaL7jHk8Z9hvAnY?=
 =?us-ascii?Q?YmdZ7X4y7I1pTYRp1CcAhWkEEkQ+H3/vn0UNAxdpvrDkSUYjll09JqBjRKs2?=
 =?us-ascii?Q?WOVtfsLCLNYKUY0HwJWq5bzWGWYX9AvWAHHqfydq3SxO+SDJkTdWpp5FbwlV?=
 =?us-ascii?Q?eehAeGwlAS/qVwuEcDCInsnlMzOOgnnSJwWJ6h/Rmm2n+GQbRQEu1OMfmh0+?=
 =?us-ascii?Q?3tfnVvMsOuMXo64AVK9wQCH83B/n72qm2IuZLYAcjMOetFJ2jZGaB1sshTP3?=
 =?us-ascii?Q?L1N2xpREhF0Ye9+9IPIr6hj+pPMeykVmKxdPYEbQvnZXjf/6X5AP?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e8b7678-22d8-49ad-a133-08df59826adf
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:38.4239
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SbFRbHWA7vQewGZW2p/Rrdu7xKzPnXrrfRwBgAaQJXBcghV/NBU13hkWqFe1e7AIG+f/Lo86gEx8423CXDKnsU9lWEM8n2hezoBuL7O6+Tb+FtKbWgPS8ROXsOHPX8CW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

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
index 16710d99b55f2..5f9b2c40198f3 100644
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

