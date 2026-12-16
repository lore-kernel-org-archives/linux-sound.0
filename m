Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394839;
	b=kPGjSO0EkaOvcMNhI3BY/uM9kfxTs++p0Ws3DCXfasa7nPdPcP0vFK7RJW+5KZXz/q2y
	 8KJj2jLh0gJ6Tyq8Cqyb2yBYj5rodjor+Odjjqbl/JfuoBtRCwJds6iBugScnpzkQIe5A
	 sehXP2/N6pBLr0KAYkLUT6hnyp+4Z+Exm0bzHqJ4nSKi5xpfcIFWgMd97sET634AHvYRi
	 IiMKKofwclZfdn9KZ2zTm9SR17LysfYayqvwOJMuu0N56beS/td91E7wr5WRuIqSS9aOd
	 twOSXEeWmbn7aBlQObwRudSesRULK/8owzzYxgfh8JUpd+egbxaaofGSwwQelDkmw0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394839;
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
	bh=RBySbOXZcbFaYlHStgtsjBJo1SoOhQ0NwK8rc2BGxD4=;
	b=zUfB12IHF4ikPRkFyFe2StWJs3jqszpAqMRa2RFH+wvN3/vnxz+ewWTk4wIdGL1X90ZE
	 Ix4cNaY8Jp8nZy5dEY3biiPDBsOAdKBifvT7evuBS5samP6S46fndV5ziGnfwvSMhslmD
	 uNVQztNgjJyKKjfK3O80E/vrepMXcMzj28UnnPEDdYJMwoyRRYHB9u4Xgf67EoTfy0hjM
	 0C2UOhPA2XLmjfJhrBzRENq9nPTy1g2ZOpsVBK0cPa9Kti1+WPRSYSTqFYTE6SIdtMS4F
	 I+w5L5of3z5e+l86PiGUAd5bmmneHRCyT16x4qOL4k/xHoyxDaSjdpKuidGg6djfo9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="h/qsokcG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.71
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011071.outbound.protection.outlook.com [52.101.125.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500F6606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=h/qsokcG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hUxcj+jwx4GiI4hy4M13S24vJox8rX78P2Yb7xF7r3si38la2bMZ+WAwBiFOcSSgEW1otTa6zByiLmSPuphQBITgy13oo/mVMdgjwOvQBqZFFaD2O+AY+F4UAbAPh7k+ZKyaam8k/fqGfYO4mpqK8KGJ2XXdQTg7PwHUmUihAEIdVGNifSL7+OlaypZkT0N3+9PMUv6vubytuILrhKW9225NN5tIATfNW2PO1Wu4zB8tY8exh38+Igbha41flsTDwhr44E9bCqb16xyD5IfKnOuxrEllgLDS5LQfsRnRWGYYlqd0H5Xtq5V5cuH+uh1dvKlmat3OqPuT4h/sjlBfYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RBySbOXZcbFaYlHStgtsjBJo1SoOhQ0NwK8rc2BGxD4=;
 b=tFfusp2r3bMcb2uotL6QBjtSGfJRNhgRoYp+f1Jx1uu8LbX1DJ627vxfICEzox0/rwtdAiDci2ri8dZDV6+9YlK9H722C4Q9dEFYvNa+1TB8LP8YCNOgH1r6TTGTO8f9fOm5plqRsxwnZo3tTjGvVN34lEI5IMCBSxSH5MC/Jwh0P2op45jSxWV+sRpSsKuqmnv7fUTKxZqvEwTj6Vv0WyCXpXXwe7WJhfFIHME+NORPc/VeqWRBpPE8GjX65blErMO4H2URctm5UopxdwCZjsji60a8nA6l8/IX3Q2Ld8jz9KViPrmEvTgFc/ul8PIYsfeAAY8r+KA8gwMpZeEwEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RBySbOXZcbFaYlHStgtsjBJo1SoOhQ0NwK8rc2BGxD4=;
 b=h/qsokcGpdq0P/5crjHVgRLhWHdjAGIQnIXqa5kbdwYA7IyzB5ygTxLqMOS42Wc7LeRIz0mcUkvPQWXfOlaWXvb3FuXF2ZWJxmCnVeJXNUgQ0rucf2KfAUA00cnJrzKnLwJKMGKjBztAjxbnXCjPvrrMof2ex2Yi23YhwWBUNxk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS7PR01MB16925.jpnprd01.prod.outlook.com
 (2603:1096:604:420::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:20:37 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:20:37 +0000
Message-ID: <87qzfhzwiy.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 03/26] ASoC: soc-card: add snd_soc_card_deferred_resume()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:20:37 +0000
X-ClientProxiedBy: TYWPR01CA0039.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::14) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS7PR01MB16925:EE_
X-MS-Office365-Filtering-Correlation-Id: 1276a8a5-5f18-4c25-916a-08df5b2befbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|22082099003|38350700014|10067099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	QhYroFbWn72JzczzDVfZf+bsbRA6sMh35l79UNHx5rSvd4hwFkcoWu0ZehndJltj6gNDpqrxW43V5En0RCZMvo2vglhfDHV/4LXTXFyJ4hJPbiYxYuadfu/u3udq91JqL+zlN4Z+xOw7xVFfQfxYKeAmAlsQbKRuRHEDLfZtrFvMEl0eNhKm9pTnEmIG3oNsIJh9hV3xMQ2IkAT7f7Y8zmjJqGEM5TnGTHewUQt6HC7ZSbySSky5D5CcBYg2Hz8JJzNwXZ7uGybMTrg4qFBXNj5VLccDNl/PtrqW8pMuCAxhKtRiuGQ5FOWja89mX+NDIxwGH2KVLmOr7+d9jqUGt35UNc1tQhdgzFHVzSd9+j6sEaJfrx9yQHipYBVGr+FM6GS7KwuD7z1u37Ch9yVZZ9FoS22n6aMzF/ujiP8eXplaNfp5P99pz+UxngCxyOWLz6KiXpHH55Pg3++FfDVj24pFEjJwB/E3KVa08PshNAuF86lMPa3G0gKX9X2GLlk0VEjM2bbs7ZBUY8Co97iuOB21Qb2Cd//YQn3kgKZTi5C77wZxhrBhTDq+F7iw/rUOlB3n+pyOV3c/BKXeZCTz/075YW7fYp5nuTSjo+l/VWpjEj059bIcLU3QYKYML0sE8weDecV8GkXfDf4NAKtlyWfU1EYMNF3Tadmu4Ss1BBTQqqPZAQhEkfgQKHFvh8lF+/tmY738+AZTCAp+d5hxe8+yx21KV0fvwxa5DKCO4yw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9GviIuJVsFYSByYza3pa2/A4iuEebN9i1ZvDC8refSobEfkDHDV/NQwXZOHi?=
 =?us-ascii?Q?76vF2Lgijaoqpjicjd6spnJvvX00EUVMJlbvU9bLBsrqKIPXfiNYPLL2EPDp?=
 =?us-ascii?Q?Rt5rBOfHyzK4ju+DHFLC891mkGSgzEdZgGq8nd4AFTWCSBe4WdOQdgpx3bXW?=
 =?us-ascii?Q?MEsaUTi2EHNHA63pZeGXRHpWfklyYTjSk6oIrgvoQtxEuUuUUC0UjUBSp1Zv?=
 =?us-ascii?Q?Xot2tNUhMkLXKZVuwmd7bcqfN0OuGqONuP1mZh72xMiqb8i+xmP0Olg/mUBK?=
 =?us-ascii?Q?sUeBIFqB7XjD6Wa4ONLIsd4t58fDXiNxzKzw05oeMfIJoot+T2Tv2aFDGPiA?=
 =?us-ascii?Q?LAU0+MzPTqDpWAt5eEG52fJx9AjzyoGyGLdDOOX09l1bUCQhrVrwXVcwYuf/?=
 =?us-ascii?Q?kWXAc5nf2gA7OD46vW8MU1ldWRXd0XXebXpKDNh36hx9in0JylNUxQP82E+u?=
 =?us-ascii?Q?Nh+IVzILUgiqQS/uh+nP9rb3Ln50MbK0HOLJ0n9vPGRLM1u6cI+kpzx+zSr+?=
 =?us-ascii?Q?St0Bh/6rb9jX2q7usJvgUtNItcAhnOdXfGTCL9R1J6oWZQzji7+wzIyw1up3?=
 =?us-ascii?Q?AJzHYHJDMFBDzt1DIcc0ycMXiuXoKwKNPm6WcDedfvir2okuq2EYDgWmL/F9?=
 =?us-ascii?Q?BPawN7ZhpK6XoUopB3RwtENm6RnPTDQ7itybJ/ZyTjSjisnRCf+vuNJjzxkk?=
 =?us-ascii?Q?1O5j8KS+eOBfwDTpVdaKbc2ttf6R8m8/1CG5qmetkimX8uLbFS0gbTPYs6kM?=
 =?us-ascii?Q?oZaIuKtk2+eFuqWtKtmTrreszN0xJhEmLJKe5PlAUqJ6WJjyl9L3gbmch0Sq?=
 =?us-ascii?Q?Gl2nisoGgruFNnpRkzeee1tiNXvT/Q5D24q86ZJMFO0ZltdMcFgu0p2bFeRe?=
 =?us-ascii?Q?o9YrT5YpeQ8qCIx/7LJiGZUCwTyZn/lNkYIBZt9YUShFmu6vXbAESg646CVr?=
 =?us-ascii?Q?rFd3vb9s1pWx6YK/85/AkiSMoWlkAkIIZXZJ2/ADw+pos/6FYY1+mHuowSvI?=
 =?us-ascii?Q?oHYrmnVzoVGK8mGk6MqxFhpbt4vWZQWIL840zuf7APvk/o3dre02gWBAVwN7?=
 =?us-ascii?Q?mxIxsWcFqnIHjNCVmiHWQL9QGuez2DINn/lO5rHVNRzfD5AGC4WmytyJmno0?=
 =?us-ascii?Q?rqgIrEYK3FurKppzUaN4Y2yKCYiSk3jm2gYUYTaWSdaNY3kEHmucTu9+exPE?=
 =?us-ascii?Q?Hs8z/8hKOrFE18pVzVFjO1Fq5xbbZisxrOmhlw03TzVlPOkXICzsrqC1dkc2?=
 =?us-ascii?Q?xenbDQ0eQyg4IlDHhSdM9/Nj5MNFuDaOZ8l+rmUKAa5bItml3atQkRC/JGA2?=
 =?us-ascii?Q?zE/PKCrzN7eUcoqskJPaa5E6y9spa2ft0VDU7JvcyjvYAJXYohRnarLkHUBQ?=
 =?us-ascii?Q?EBictyqCntk0KB7bwjWgW1z0cXvfx7pL3ZsqNn5RZb7x4338P4gP2dFNpeLi?=
 =?us-ascii?Q?QV12PCUrsNHTgq7VQs3JKnXMdrN7oLZcKsryY8AppCWKR0/fzwMSEyx0T42q?=
 =?us-ascii?Q?huU9RF9ovUaUUiD8bJOfOUeO6MKUr2TRpVZzk9Ucue9BPEp8p3b9olJ471vr?=
 =?us-ascii?Q?DupXSU/arhwqaGcfUdeyX6LsKQilQqhWwdErpF3QJhPCLX7qVmk+pzJur3i/?=
 =?us-ascii?Q?p03J3XFT6TtKceMDz2VQx7+fHOEUuQCaa1brkd+g4tIrwfRDfaoMOmvr9njW?=
 =?us-ascii?Q?8mRaVQqvolTY3bHLjL6/nwQrRkEJeibdFF3+hfwsirM4/pkUFYl/TBSaTAfY?=
 =?us-ascii?Q?3iv52zXSn4Vk9CPAo3t20rlrSVROvjM=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1276a8a5-5f18-4c25-916a-08df5b2befbe
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:20:37.4447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PvnF6cOxt0CoXBC5i8gDd1+qXNKUaqyF4aqHqeqqiaiIivDNb6Zv6XmMHG8NCmF/Zt18Y/hyXtMcy8CjVCjotRzw3GkVnGVuTlA6MWT981leSA3fh1APr6/zZbbFIfaT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16925

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds snd_soc_card_deferred_resume()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-card.c     | 6 ++++++
 sound/soc/soc-core.c     | 2 +-
 sound/soc/soc-internal.h | 3 +++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index b7dd669151459..c42fe8cc5af95 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -130,6 +130,12 @@ static void snd_soc_card_resume_init(struct snd_soc_card *card)
 	/* deferred resume work */
 	INIT_WORK(&card->deferred_resume_work, snd_soc_card_resume_deferred);
 }
+
+int snd_soc_card_deferred_resume(struct snd_soc_card *card)
+{
+	return schedule_work(&card->deferred_resume_work);
+}
+
 #else
 static inline void snd_soc_card_resume_init(struct snd_soc_card *card) { }
 #endif /* CONFIG_PM_SLEEP */
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3f1330e9749ac..45f9585812c40 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -557,7 +557,7 @@ int snd_soc_resume(struct device *dev)
 			pinctrl_pm_select_default_state(component->dev);
 
 	dev_dbg(dev, "ASoC: Scheduling resume work\n");
-	if (!schedule_work(&card->deferred_resume_work))
+	if (!snd_soc_card_deferred_resume(card))
 		dev_err(dev, "ASoC: resume work item may be lost\n");
 
 	return 0;
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 57d2e900d008c..4d25a7ea74c2d 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -42,6 +42,9 @@ void snd_soc_card_dpcm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card);
 void snd_soc_card_flush_all_delayed_work(struct snd_soc_card *card);
+#ifdef CONFIG_PM_SLEEP
+int snd_soc_card_deferred_resume(struct snd_soc_card *card);
+#endif
 
 /*
  * In soc-ops
-- 
2.53.0

