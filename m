Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813277;
	b=3CZQXB+V5rbdFZs17k8aqI8KTUYTKaqzXSqDKQmm2kdiMH9r0U8SeKvlG0N7DQ0xl2ca
	 jyYFxAof4bmGYqOc49hoUED8/4bZi8HRIRs/H054ue1zpwMmp+635jl7HnQNGHOONNY0Q
	 zRztJDXpca5phiAt51fVlrsVIWYS9RoBjhx6T9lp/h6gst+yn/paYi1BzbWSZLDY43g+I
	 dHQnGDNMZlfTufWSSGF0xa+/WxNm5q4AiDgne2ZIq1zYAd0yC6Hqtky57QveYlDDItxux
	 xWiyvENNFBKxNjrZhtrhv1U2SNCVAwXromWgz8AzyWhY9LRe49zVa82xcuyv1OHau2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:
	 Subject:User-Agent:To:Cc:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:Date:X-ClientProxiedBy:MIME-Version:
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
	bh=aCkvXIIQsjTugCoYXbsuBV8qsfece8Pay4dLtcg6mFI=;
	b=EG1t3pn480lsNHtqLb1xEOQIkJ10npa3wjHJAkOnxpevBppUOSmHtYmRiVM2t9xzTCYQ
	 YqgFLaXuUv1/6P0M61PSmELY3viODKLxACDSefZim6ZkfqpUBVFbblFxjBoLCXqW/YIsg
	 kbVr27TkeJ8c5Y0YLZZ29Pyi+3nMcNyyjkRWcwGOLGelxs5aXfpSC0a5Kq5IyCooMU+HX
	 LTgcbhHGHk4zNoDSiw+QO4i4825zFfZts2c/tfk93x1/VPMHqr/Lnr8xAoscfLtsGLrHL
	 ze/WbZScLIQ9kOj1Z5eaTD7osZGsyH0Qavs4Wh8DrVV1S7yC0YoHN59PDUfv1oFU91g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=djeeuj8d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.23
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010023.outbound.protection.outlook.com [52.101.228.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7A3606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=djeeuj8d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mzftCGFXoAPavcXDwpnCpsiaHwDjaKpb//ZX09s+nOo8WL9MBtUmBppibzK/PkacXDAH36cuyVpSEBzg9PAKgnporg9cJCAWwZr5x4ua2QfuXH0v4gBYJP0d80Tyk7khpPpultmb//U3WKjopVrt2VIdRxtE9UrWWOv6R4pbgoO/CEo8W+8GlgJyoQxOBHIDNVoRR3PTxhbO5Pem3XZ9/GnU+fiFSE7hQynr7oVLlZtlPI/++onoxD2g0oEIObV3ya8TngBMoUkETk4wXMFH+UCKM83GiH0FNcnx7CLSzOZ9YR/4MwkayFmwrTDlZwCDB5E658Cr9Wr5Em2FMTjx+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aCkvXIIQsjTugCoYXbsuBV8qsfece8Pay4dLtcg6mFI=;
 b=oZO0xuNEDxdQ2nqfhq9pE6ok82CP2oRtgtsPISTj8/p8ZkDDj9FW7yuCcXNP0YyWzVLW7uBbw+mBWmpBsJ+05tFiKPVN+YGlBNIwBqW7riLrGx/KpfBy1Lmh0yw6Na9/PIDsb+WVf7QS7xd2VN/wCn99iz2p7UjjPtDiBcZAme+4Sh3aFpTjtSUB6pScWmYxbBjBn5qj7paG2W/65AacMDwifYv/7S7unqSJSnzWc7r8crlucS6wV864dpwlZKfbXM8toI3gegaW2TEtZuyc1hvLToMAtQ9mMJcZsCCBoSpoQHyMEI9Z16afg4v1iKiOKXgCaGUq1/vbr2PinGdRWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aCkvXIIQsjTugCoYXbsuBV8qsfece8Pay4dLtcg6mFI=;
 b=djeeuj8dpjjZR8WDfNhI79vmcZLT6ty8RPXiXyHIwKc8pz0Gafh8CQrknwdTRaRtc7B0Dr1BPN6CNeRwN7jtLNOY5uiQpxO9jvSjNU8VLWx7KRirZovl1k/1VEqQLRME4T0uG3S26tRirF5L0paWmyqP5MSsdXwkCMwba3ePGYQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:35 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:34 +0000
Message-ID: <87ld5jbhet.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 10/26] ASoC: soc-card: add snd_soc_card_{set_}{xxx_name}()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:34:34 +0000
X-ClientProxiedBy: TYCP286CA0200.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::6) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYWPR01MB9678:EE_
X-MS-Office365-Filtering-Correlation-Id: 22521dda-9bb6-49f8-61cb-08df5efa2fe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|261102130727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ysifXCfgFHZ2ut3nYasvtxNNa3ix1wym2oT1aoEzF14rtLA7z2Mnilh6nvqS6AZ5wUgX8fD1dHvWr/utmCQky6cKpChQbHm/b7tR4H25H1bZjtucKwxqcfnJ9IkhpTAUqk0z181XjWH75+nvhFnDSi7FXJkfCcXhnSEv31NBbnI9HS9h4mKXeuaC0n0Lv9vLuLSfVOh9KMrcMJ3qjYCxJ2I8NzAO4dvCHe+m0c3jE8NDfLIBMo/1WFiTgV1A23LpljqqlV/m3ObI4XlnnT6Iy877hXL+Qn5wih83j7JkW+QoTUzuhjjJ1B1KUkgPoOGrf/EY+NHftG6/ft23OwjD7NiCAYsr0vOeGze+auEJ6TIEWtjYgKxlWzyHIW0do1Agd6oZ+ymLwqBg/y/3ZLsTD1GIkiXH4S9uAsQgONiOQp6uaWz2b5NQPn9JNyihLkKW5IRXDKlyunB4xgYBpCkbfILDUDrXMoZ4lBi0OLpSf5JFH7X2YW2UlXwQsexSUCZ7TqWpHFCGk3nughSv5WfGVG8ko0maMKBK118VGLt86NVdQ47excFBVUtRoldxdPrhglyXsP1/3LPfHpbKPo5gwpUpvhiR/HihkenhqylUKJjA75+8pQrfE4qz1QKG+wlFh2+rI5vLZwoKeZ3sH+h6CSO0w2UR+ceV7MDObGUc7OVv07IlukCbU1B2Mp9Xv26342XhujygGhovNgvW/Rcnv+ILwm//Ob/S452zq7/VKsQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(261102130727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?xYesR8ZRr93e510tYhje1Wm/ttJEkvkxTSCbcejbmRg1hV6z2NdQUo3CBH?=
 =?iso-8859-2?Q?5Aqu28eC4J3flKrwUSUFxKaI1xohFDro588UGkL1FFoXh5VQjTtHPRANnm?=
 =?iso-8859-2?Q?7sPfmShIfcKRgYuMLaA9TwNsR4yX0oQv2Irphcc1WTV3LMRWwAZIepwUlr?=
 =?iso-8859-2?Q?yR+/SRElh+JfC5Rob7nQLUuwZbxqxuxTTclAQwF3UW+inC6LeXXJTqcf7V?=
 =?iso-8859-2?Q?Zg80H60ODqx+BcAvl4iWOF/yYAnp6t308i5VAjx7i0u6Z8JbzBO4fGh0Zk?=
 =?iso-8859-2?Q?VZqNMu/swoX/VqjiqNv08yjxDAU7kEfm/pGG72pmoH8NbEm5PQwEvvnnbc?=
 =?iso-8859-2?Q?YPIoJ/CvUo3BtUl6N3240LTh4DM/fM7ZbfPGSNYB4ZhGfuzkcavjT/jyH6?=
 =?iso-8859-2?Q?/es4zcmhkFbJ4inHWt6zf3lsRm2IdTayVTXkE9NZGK3Gy/NhuYUZP1JSUD?=
 =?iso-8859-2?Q?T7b+3yN+7xFJwuEwkm/R3s8NL9acuz8dKNg7Eei+3wcBF/NOx4VoZygTzy?=
 =?iso-8859-2?Q?OKLBDXbs+w0AWko+bV9fsGiYoNeuuIYtYvT+GNv2YdLSFETYZUJWlYY3CH?=
 =?iso-8859-2?Q?Upu7xoXgb+MYFjx7byG/XnlPXsucRN4tTZQD4NIK/85V5rTNV3eOtz/ddE?=
 =?iso-8859-2?Q?nWZPBM1A9J0c4eYVjGcpVFPvE3dDOsoVm85QpoZ9/uKCqlKk6aTcbH1U7Y?=
 =?iso-8859-2?Q?rrV5mJgH4DdsnSlZgxpCvoWBLjCE7mSShaLN0NnUxWNQUUURDh0iU+cLx9?=
 =?iso-8859-2?Q?MCMFofk0S0plZblqJo1iYNOOig1OMh2aCTeUteGOYzSNK1rSkxPKvpY/1A?=
 =?iso-8859-2?Q?31ejN1nGvMbbWccTbdmALRobUZU32aMjY5ubWQmxRCEtu8el9At+nbE+Uk?=
 =?iso-8859-2?Q?T7IgjV377px+Axzvj9l/DlcvjGo2FQpT7No8vh57YCREKecm8KvpYtIMcA?=
 =?iso-8859-2?Q?zYEIkxIKBS4+UVMUM/GJ0BjfXNfAmGEtVV6AGXfmVq7WCbQ5MGcvrwePtb?=
 =?iso-8859-2?Q?rx54Im+vF/iVMxenJO9V8b95HK4vZgklBtwmMZwzsCKjYmpNIoKJz5rpBW?=
 =?iso-8859-2?Q?wbYtF+WAsd4LN8rImbSN/T7LkrdFfgIdvOX8H6pwfHuBASsQklVWxfo2dw?=
 =?iso-8859-2?Q?FIyInHoGdDi4rh+jMXmXG+FmMQwt5K/1iV1M64gW4/SYKEZ+MAQTPykdpd?=
 =?iso-8859-2?Q?4S466YEcmdqH8bC2+xJL48NBerIVLWYTs3Y3DWheZ436vFcvGT4SSGfVT+?=
 =?iso-8859-2?Q?San0k9xNWRrD5Yvz1HsRpG8pjnObg+UMCHQT+JHdoGDnFJOO1IMas6BOMn?=
 =?iso-8859-2?Q?3QwCegT0Iry9wOjkf955Pbrh+efWM8VHvebJkKCPSlZW42klYJb2iEr8bf?=
 =?iso-8859-2?Q?RGwVkRKC8GlPETTEHL7VjAJRwgfPeUeaK2pQibbSiLOPA2XkKMqxUSDEsn?=
 =?iso-8859-2?Q?is8M8nhIp3oEGbUPHQQki+cRcRv0KibZ7/pYVspCi5k+xZHF9eRThlyc3F?=
 =?iso-8859-2?Q?a4f/cdfCCeAnYles6C6cQJgin5MeZvd5o4JY1lwnpqk661XCv+V/nX7Rwy?=
 =?iso-8859-2?Q?S5Wgn0D5oUq0HMIQvBFVeQO6gqDnBpVWAQWfrUESWAroL3qMbe2bxFYIwb?=
 =?iso-8859-2?Q?dTxSu4yr8xCkPKqeVXPb81mpy5drFAZ6yldRYPOGFoFNPVzgwstjV5m4G0?=
 =?iso-8859-2?Q?Lx/pkiCs4ntXtPegg2T6i2BcNEsNXolhTdjK2kHa0GdjtEE6Vifk3dnrOV?=
 =?iso-8859-2?Q?u43hyTXkVuyjPyaE0eLlGZy7cpJjTe1Fv7StS5BuSKlZL5YomeZKUO8bcL?=
 =?iso-8859-2?Q?MHQu0NphmPUI3W7vsiJrwkyweOoVrgkHw4dEjBrHVIcnQdtTV/2d?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22521dda-9bb6-49f8-61cb-08df5efa2fe2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:34.8996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uqYp7ZM7kjTW1dl7sp2mZpVa2m/hz8UsJXTDIlqjVVzZ+IWIbDX0NAZUoOUfC7NknNRbXO9yy2YwONuks+c83IAN80rONH0e3Pee+8sVjGI4BjsufLq4YDvQpIl+lx9A
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Add snd_soc_card_{set_}{name/long_name/components/topology_shortname}()

Current "topology_shortname" is not const. Let's makes it const.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-card.h |  9 +++++++++
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 25 +++++++++++++++++++++++++
 3 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index e2033a36b597b..2452ff9dc194f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -13,6 +13,15 @@ enum snd_soc_card_subclass {
 	SND_SOC_CARD_CLASS_RUNTIME	=3D 1,
 };
=20
+const char *snd_soc_card_name(struct snd_soc_card *card);
+const char *snd_soc_card_long_name(struct snd_soc_card *card);
+const char *snd_soc_card_components(struct snd_soc_card *card);
+const char *snd_soc_card_topology_shortname(struct snd_soc_card *card);
+void snd_soc_card_set_name(struct snd_soc_card *card, const char *name);
+void snd_soc_card_set_long_name(struct snd_soc_card *card, const char *lon=
g_name);
+void snd_soc_card_set_components(struct snd_soc_card *card, const char *co=
mponents);
+void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, const =
char *topology_shortname);
+
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *ca=
rd);
=20
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bf..cad2e2675aeed 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -943,6 +943,7 @@ struct snd_soc_card {
 	const char *long_name;
 	const char *driver_name;
 	const char *components;
+	const char *topology_shortname;
=20
 #ifdef CONFIG_PCI
 	/*
@@ -954,8 +955,6 @@ struct snd_soc_card {
 	bool pci_subsystem_set;
 #endif /* CONFIG_PCI */
=20
-	char *topology_shortname;
-
 	struct device *dev;
 	struct snd_card *snd_card;
 	struct module *owner;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 88267ed689a3d..d94dcffa07f0a 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -50,6 +50,31 @@ void *snd_soc_card_to_priv(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
=20
+#define SND_SOC_CARD_NAME(name)					\
+const char *snd_soc_card_##name(struct snd_soc_card *card)	\
+{								\
+	return card->name;					\
+}								\
+EXPORT_SYMBOL_GPL(snd_soc_card_##name);				\
+								\
+void snd_soc_card_set_##name(struct snd_soc_card *card,		\
+			     const char *name)			\
+{								\
+	card->name =3D name;					\
+}								\
+EXPORT_SYMBOL_GPL(snd_soc_card_set_##name);
+
+/*
+ * snd_soc_card_name(),			snd_soc_card_set_name()
+ * snd_soc_card_long_name(),		snd_soc_card_set_long_name()
+ * snd_soc_card_components(),		snd_soc_card_set_components()
+ * snd_soc_card_topology_shortname(),	snd_soc_card_set_topology_shortname(=
)
+ */
+SND_SOC_CARD_NAME(name)
+SND_SOC_CARD_NAME(long_name)
+SND_SOC_CARD_NAME(components)
+SND_SOC_CARD_NAME(topology_shortname)
+
 struct device *snd_soc_card_to_dev(struct snd_soc_card *card)
 {
 	return card->dev;
--=20
2.53.0

