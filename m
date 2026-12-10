Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880766;
	b=0sMdiol8wF+FXXq5J5v3dRKBb3y2Q/lqPz1mVmBgecjCaquQ/zhg49LSLEr5xs/WyLL/
	 IBXd2S8Qlg42Z5exY+dRpTITKS/3M0iSPFnUDJL6cAFFHK7mNQjNwfT5jHWXuN1x66h+b
	 TXgwXHPXxYFfhkZtd6wCoSNb5U5xx4O841Rx879fEhfa1ejDy0RzjdiWLu/QcotruIIWF
	 hFqD3kReNjRHLbU7XRcSz593ziRA2vBIKl8Bukqupee9Y1TxDBcm+TBfT4yhxDPp0nU2j
	 UOZKMuVeJwEUOkytWLGyZlv3IC8SCEuNybEyB3oYRJBRHnkuODv3pu659Kh3YL3Maiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880766;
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
	bh=8epydPyneV/oF7mqqH83UOkGMtQLo7SRzwRzEkYO5xw=;
	b=iVwPLx7ooj9vBkCNPb2FTNql3JahN8W6YKn4S+VxS6oFt2dIzJjTC6JoUxD7bfApTnaN
	 uIIlnNWRe5VTIdgfJAQ+muV+oKjMWpEDC/PDIusKfgjtqX6D4ntCwp1a2NTuB40mzk5xn
	 Z31FFYme7Q7ikaZZR4psA2b0yUktbFoDt+OJBmV2fimsR+y3Irhlo7sTkij6sHYnde8ND
	 xlDM02WCYapC/SIOQPJtUcw8l+sgsPYkcmJGzLqRiJL9AjO6liVJjSC7CxNbfnr+l6/Gy
	 utG/Xb/fQ13jy8n2FKpgI8RwostKmkZg3HBmWrwcuMRVmaS+Vlxfj5zUTjomBtJ8LgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wfj1nqZz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.50
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010050.outbound.protection.outlook.com [52.101.228.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989DA606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wfj1nqZz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwQV1n5zCol33wKP7dyrz6prg/yzXwawEJ2Ji5oz338rWroJ2v4CBZb4LqsX7gHhiAp0Tk4g6UkF06cIzGK8YIjww/qf5Ct7rSaBTybDkVl2khNmnCoCKogIsERX9L8RNF4naZ/j1NkytVjmbmH76Mz/6uAl6wtFx3kvTPoobxtJPMEpbDG5/Cv/19nQJhXfQgrCx2nnK/y4nEnkMmyuvdI/+XKTJZsb1sFp5w4+JfEJ68FiRH58DtSoe0pykopUdfNTVv34GF1Ic9UXRJoeMY2Ljh+KFwPxpqRNvQfGygjSYdkyYqPxA9t+8iE0G1enmF2T+HRcpYh7i57FCb35og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8epydPyneV/oF7mqqH83UOkGMtQLo7SRzwRzEkYO5xw=;
 b=TQjzl60xQ0ase1NZGVL66b72hc8S8urdDnxSe68iyXi5AdBuRTaJbHDFtpAK47gOfYNy7AeVJ9ReJjK5Jtq/C45GU6yxYtupc78hoSGM9GPZu99FiP29zwcxRn8uWTcWRV9ySA/ohIXQaGMXCjCwnCcWXe0SCVJLK1yBioEgYF1ErsOFtUMqTNk4c66eP6cZzEbS5yv1UpOFFB09ovbRX+tBdt8e2nC7qw4/aJ0ia3aWL6qn+Y4pUrpAIdkMGwwtsaruRs9p8nEWnQSZmbbKWBpMikmnWhZ52Ho5boQ22tbkSvEMIvKBhTwb0UzWWRbnbUkAMBdTpnWTbTs6PAoaQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8epydPyneV/oF7mqqH83UOkGMtQLo7SRzwRzEkYO5xw=;
 b=Wfj1nqZztPfDxIICphiHoRMYFsKrzvQo30DvrheGjPgCljcpzcP3a+pPRpg12q+Kytu7NHvLHnyly39W4evTPm5N/Su4i8TFQpsC9mGJ4zND6mrxGAx8M3tGIN2mwidME9vao7aHRV+dy76zR7k9bOKD6V1do9ZleoJnZ6PPErs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:43 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:43 +0000
Message-ID: <87jylh4s5g.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 09/23] ASoC: soc-card: move snd_soc_card_{set/get}_pci_ssid() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:43 +0000
X-ClientProxiedBy: TY6P301CA0007.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3be::17) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: bf8efa43-b9ed-4184-6397-08df567f03f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|261102130727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	o8jIbIWAXUJRykcKzRtqC7F42dksBIxM7Aj4UdyQ/n9mNoddTI614i0yTQBQNMpLQG2EB3718rfSKHX9k04CDYvOgO2hEUSZerY1QtyX7Z9z9BH3zuWz/VXwe+eIsQyg8J0H8B2CuxCDsV6GvL9eAPJM+9zRJ5j0Fu/t9LG4d3zYVVcVcd56cst6OI0hY2dfba7BF2DRrf3vPCQzehEyLkCbbIeADHtzhLkrq2Qi7IEWnBoGezVt1Cdcio30ZF7rRI7Pq6Z0FiWgZTHppkR1cnjv9T7T6jImdfmn55J7uT3PR3/Bip2cNtuqQJAj3tlIyr8JA8YKY0ptS0gbRXap2LraLzc6DDINgxBqUtVeQE8r99LmOMBYKZ3fG2b1tvaJS7xQSPdhQehYOtDiv9ca5qXq+tqps1cidzewr0FcGW2OXAzziWFim5dNkuuoE13mJVeclhIVPYVxh83OHuDIUBjaD68B0dlxcMZN4U0W6TOBXmBOVEHIXMdr9HHH+bE2wuY0x3LeQAtrAh3sQobK9ChuFC+mzEFEbgsyjBwzgrrFfKxElmr8VujzOwPmLYs61t28LV53P/oXmniawRy4Mn5lqg2I1VAaF1FbDxazWqkzKyuqeG7ktYq4TRUAHt7veL6QC6AUinqO/RxI9u/np4OnXuchVlXbKjkGjmyMp3el8xaq56mny40wn9SWnNS/U1aabkDWqBJ9IiTT8Nfky6NPi3fzc0biN1obUl6Cb/E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(261102130727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aDsmv0bdrwXINO+XBmhO3IjmO2Z5BW+4aNfizD1xwX8kjJvAK+TirX02Sr3Y?=
 =?us-ascii?Q?wb5923Eke4BIyk27SR3iW9xWxnzQuhd6zp+a7fPiMDNRl5zIHOHNSRZ3/+pf?=
 =?us-ascii?Q?r+n1MB0gikoTpK0qOcH+G2jomrIVWHLvyS7JYbsfZEXu240PH5c5zIO1DmKf?=
 =?us-ascii?Q?/umK2ZzlzMr6mCYtf/qecfd9iXOSZBRMk65aSAeDmqMIZ2ijkTnUj9oqlEky?=
 =?us-ascii?Q?/NV4ZJIQmpOXFz4zk8z3Mtil9fwbwJRFy9j9oRFwIea36qc6owQ58cS0yfi/?=
 =?us-ascii?Q?uS7ftBQyevdEYlcTuHIpybiqqfvM/1ds5tBDV8d1BoC8Q8T4TIgTDCJA2ZVu?=
 =?us-ascii?Q?pH2gAkGdJmNmsOLN5380gr/3W6cSu7fR++diJ+ORDYjSbCctJh27lYOikXcK?=
 =?us-ascii?Q?vmp5Vt+F3Y1VxvKE3ZX+0MHTzOZMXnQGQ4kWNmntI5uUai5ZpKdihS7sk1Ou?=
 =?us-ascii?Q?u27sv+dqqU7sUSMxbSl3trlVYUxAchj9448q/6qCpy6rcVejzdbuZ8/bxFf9?=
 =?us-ascii?Q?nLFAAUeaiR6wP2wvGk9sr538zqehjCGFKWGMalPISqv3WqaK2DsztRm0o9tL?=
 =?us-ascii?Q?+LfB89YZ3vSqzvWLprFNeCMMOJ2NZvDpJ5N4hHNDQsVbg//HriPOHJcY6M8n?=
 =?us-ascii?Q?hz5KaoU/Cvu+LQOeZ9jjQ6+at/qeu91tHyB4mtnPt947L0YRFiNsZstKh+mF?=
 =?us-ascii?Q?oraaK0uzM00VxGOTDyqZoWoaDHNeidispJcwtM+SwGe3KBl5eCY0HtcS09mP?=
 =?us-ascii?Q?K9Y78TuFKOlIZMcKtWr5If0VRZeiwNZCi7Wr0vybtax3sMmt17Hl/NA+r1Oq?=
 =?us-ascii?Q?c+da3lh0l3Ng25aIfgwhFI33IxaV/Vqdo5Mje2jykoGm4j54xkrKrP2HMuNM?=
 =?us-ascii?Q?oeySUtnC86MeKTx0UD11gVwMlbu3rGMNjE3d3IPsLCeobOQfMNSDFUDATFjW?=
 =?us-ascii?Q?0qA8uQtgzCkMGI2We7tBVwAYV7JsswtiUdMZdEUn07+vLFQ6tNe7N5dCkZMc?=
 =?us-ascii?Q?TYHeX7UKB6ygb9Xm7ZBFNrfVisunOypXESc5wFLmtBZhDtMvNLh6mPio1wBK?=
 =?us-ascii?Q?VohvDoYckiNYVV9IlnugVfgGDSa+LmN84QJXvxRUUrNo0FbUX4umnwl652cF?=
 =?us-ascii?Q?ll2Jf+lRqIW4pWrrXOcOjI08j3H1/wTDPSOm8jc+Lf9C4T+bb+r7JAuQM/00?=
 =?us-ascii?Q?dtJBWSb5UoHccTCSghjGALKYHqtnIVrSqiFZM5wesn/8jrra+DjDRLgOOOjo?=
 =?us-ascii?Q?aqSTz2JFec/NCGuTR6X+WtuzY+ytoWwoJctynscUafJADLKtP4RDb0xEHNHV?=
 =?us-ascii?Q?gmaG3N6qDHZ9jVXwrfMbQahzi05zaG2uJMv2y8D+T1XwviWYdYL79t8Kysib?=
 =?us-ascii?Q?chG9nbwQTt4ycji8UI29fOTpMcXDGOYYesccsUEKKGn68Ma82TGLWu1O7Y/S?=
 =?us-ascii?Q?YQyf3fw8edrINaBRqsPO0SaCAemvnZKsSffjuAPmXCyjRkZK04X4Bs5pEdWX?=
 =?us-ascii?Q?K7E2RskguvZoqJwzM8ozzbRDsx/NTy7RbxF7k4blgKx6Xsn+EUc19/QL5xNL?=
 =?us-ascii?Q?PV6sqkaPeMax0rYPIg8FIsntwNoTANcpLS97DgMcuPVJtmVp8o4eASixpvXn?=
 =?us-ascii?Q?OSkqsanuUfacH36qTb6ByYF7oddlNmtm1AzEjp09MYsuugwYjj45eODHYtjs?=
 =?us-ascii?Q?DmP3jagYm47Xtwt6xp4hR/1VaMKiSV1HRM6eZlbtYv9YUNJUoRq2l40axlY1?=
 =?us-ascii?Q?Xuo63IkmQTYc6og2oVKpzYNxI89b5zLHq6DgjHE9U2fRq0iV6jTA?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf8efa43-b9ed-4184-6397-08df567f03f1
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:43.7484
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MkIHxLy0IOgsGlhFU+Hobl6642g/TtSCVTO5kp1fFMVKegB66Kz+AbgLZkK5KRZLlwSiTO+C9WYS7pcVp0UzjyTXub5q5IFXOiTcA9/zDOSRAcw/Z92QBK4ZUsuFzk6I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_{set/get}_pci_ssid() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 27 ++++++---------------------
 sound/soc/soc-card.c     | 26 ++++++++++++++++++++++++++
 2 files changed, 32 insertions(+), 21 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 0a681c115edce..b9233e5dd37b5 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -49,27 +49,12 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 #ifdef CONFIG_PCI
-static inline void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
-					     unsigned short vendor,
-					     unsigned short device)
-{
-	card->pci_subsystem_vendor = vendor;
-	card->pci_subsystem_device = device;
-	card->pci_subsystem_set = true;
-}
-
-static inline int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
-					    unsigned short *vendor,
-					    unsigned short *device)
-{
-	if (!card->pci_subsystem_set)
-		return -ENOENT;
-
-	*vendor = card->pci_subsystem_vendor;
-	*device = card->pci_subsystem_device;
-
-	return 0;
-}
+void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
+			       unsigned short vendor,
+			       unsigned short device);
+int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
+			      unsigned short *vendor,
+			      unsigned short *device);
 #else /* !CONFIG_PCI */
 static inline void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 					     unsigned short vendor,
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 1c2665801b752..e79e8e61a60ab 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1209,3 +1209,29 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 	return card && card->instantiated;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
+
+#ifdef CONFIG_PCI
+void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
+			       unsigned short vendor,
+			       unsigned short device)
+{
+	card->pci_subsystem_vendor = vendor;
+	card->pci_subsystem_device = device;
+	card->pci_subsystem_set = true;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_set_pci_ssid);
+
+int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
+			      unsigned short *vendor,
+			      unsigned short *device)
+{
+	if (!card->pci_subsystem_set)
+		return -ENOENT;
+
+	*vendor = card->pci_subsystem_vendor;
+	*device = card->pci_subsystem_device;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_get_pci_ssid);
+#endif /* CONFIG_PCI */
-- 
2.53.0

