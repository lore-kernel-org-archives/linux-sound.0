Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394869;
	b=4G09mi9oBFqSeQIrsUrPwb22tyE4vVv/h54/eMQtfQjQES+J3Z4Ei96m39utS5URY8VC
	 v+aQHArGgsDP32sI8uVaeQKgoCAxbynraEcxh4BLs/xMjrCY23OpghstB4/Li0z3OjYMY
	 gwns28xvxSsGuGNqb6MBP+Q81XKbFREYzPSybqewnYfvOOORfmkCiOkjdk6KflxM2wfU/
	 tvWXCxRV5Dsv/u1vVyNRa0ptCypsNfJckjEBeLS0WSdzUehCyjCTtB+v912HOsyRh/Bqg
	 4jGAHLbayBoN9cEukZefMHu2kjaITh/azkUqWPMcrhMaGxBaMJIItLelb+OLVv1gc3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394869;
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
	bh=n6kGoOoTWlYLj58Ie6q4CuWea87Tiv5l7CUZHV61XJo=;
	b=GcrPZTFdXoe//9VZqqNUoOy0aJ6QFn9R6d7TRMtndmavy+r7H8fD8xXyyEHFc6NsnBaq
	 DR10p3gCivqIA+IYYC+06K8MUjcRlhejtZljuENh3GltsIm6/FdxbVX7UYhwaPwwjhOua
	 dr+au6CNfNqenDrkCauwVzD4s2sxk0WTrie7RW3cfjQ07QS7WjJcCS9Z2CEBgHngSMduR
	 Q8YM68YbokbnSGd3ENmSWul/4ZQrh4C/9AAObQxNCGIZS7evJh/Mu2pYIpRXTjpKDeG1F
	 0kFKLP1EVfNfzmdiKUVFTl4qHMicoCHlglU3mV24pG/3ZBJNbJCM5mqWjJeOwdhayWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KTmn8Y9o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.62
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011062.outbound.protection.outlook.com [40.107.74.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0870606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0870606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KTmn8Y9o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W/kFXftpVgYCwAFz7UkxuToNjwosqjB3/+2nTGgxuPmomQWouAGFZ+ngI+0g1zip63mzRCwOwFkfw0/VxJnD3R9r3r8r+3pRq9bWOOsPE/FQB48uFK9Nz8Z7vyZXIZhzNRvssyl2ussQ8HuJY2dmGvuRifq5eCXlVjULxFPiLLTDlCZxhUKFdZRNWLRqPaciOx2vo35ZVwjTA3J7AIMFJPd+ltMv5BD4umJnM8Oo51viuq0Fwj8Nr1MMCjVAojT9qsqFKVuFjYfI8j2fQayv5RXfKZgNNY7HORAudWHzWs2X19BAFCFrL12qW/3j93skFmBRNnvRPizyud5NcwzjzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n6kGoOoTWlYLj58Ie6q4CuWea87Tiv5l7CUZHV61XJo=;
 b=h2a3cl5/Yc/t/tX8SRgHGfTWwdaBPv4OTTb7WRl49LTjLy1BGeeX5DTnL4d/IqWA3ICvhGr9q+4hLlv6c1EFFhzM8cf7WQqLFMCWR1WKNqTt2hIC9qhl3Kys7R+XD/6PlTpsivlMhR/lhHARvwsn0tVXLXAUfU6ft54AYj08FFBgj7d4lMOHrlh3TIBTFJmMg5PQyEK0J42/UCKEOu1rd1qcKQDTHuo9OAPn8/f9E6COkYDWfltW5MKW1UfgDzFCzNUikgvnogSgBuZV9r3x6Seh2H/y9su2cOE2wX+Tl6gayDX1q2DsV8h9fUO2Y2YRMYEvj+XnovYrKUWysV9JCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n6kGoOoTWlYLj58Ie6q4CuWea87Tiv5l7CUZHV61XJo=;
 b=KTmn8Y9okIYWWixryvGUu7FSiJSPqnkaKGmUOHVRKdRm0ugT47M99TjkFE7R++Q5rG0eeAdePF1GEoeAQLxicMi2E4Qc8SLDRDs0w45v3fA4adSoE0KrT177Xpyz4hY/55Aek28/7hpicGbq0pEs7SnaakgU8zUHxFWcyBg/W68=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:07 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:07 +0000
Message-ID: <87h5gdzwi5.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 10/26] ASoC: soc-card: add snd_soc_card_{set_}{xxx_name}()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:06 +0000
X-ClientProxiedBy: TYCP286CA0053.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b5::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 14bc131b-736c-4d7a-1b70-08df5b2c0168
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	D4XP7vEvb92A1bcqX3RcVaFYslR3ydWhmTt6TrY4p1vDKXTkQ1zaod25rWtqhIKtkpzHppbydj6siodV80qe5+RYR+TZOjIMq5CBKuHP05NcWsWKup8LNH5hp6e5f/cuGnCb+bjYP8nEIEMI8JcSLTy3CjJ9mpNTuBndiIZflEJxGI1hbCiuV+qKK7WT+V1mhxEjnzzmAtzLyJgrfZ0s+SLUSuf5dANT3ZXESLI5n6VgrphNY2wqZZdV5U5EkH/en1ALSSpZ+QHQqKxsaVAfFJ4TEVvV+UtZgHu40kfZgyBre+7bNKOiHkuEBsAtmBvBJU2oShKJUr7OOsDSaWVy7pLtikFpiYA7yTDxrLv04Zzb6sU8BCs1upFIp9kKgAHkE6FkDIKm0k7fC6eCXg/K+dZQZhL+YUH6PrMGYjguriND/Nf38PU+TBvGwz9QF2xDftMslFrH4l6CoA+7j3GWhINJU1Zf2hJF7mE4/keKZdLLDetLVmkmWqmW6ElUCpgh7FjLhvd6q80Vhhq3AUZyjKhkOUgXE6OBlWzkJc/uu9jkMZtnX/Ir0EuKHb7tvvAis6tVxu5j4QwzCQO/9s9gY2UUHitPpBznDVKvmpp1O7E0mQHfxA3jlHR/PKyRkd8ixE5+u3QNkkmnHBnxtWRa4g8xazwhG7Ox+FW2l+3r0cRSs8i4ItmmDrev3HLNMMmH4sR+2C2a2E92xwN6jSY7vct0MElsCun+7iTZmimGBsE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Rnif/szarOiAeagRn429AlADOvfDI1hEj3GWdhCqjb9yXoaoFs3hppqzuAjS?=
 =?us-ascii?Q?wUacdNSy3pBU6Lzou7Av4zFy+Dyb0J34f8vxh6h1fbbpXR9rVTHg2/u+O/kh?=
 =?us-ascii?Q?PW+En2JWNHNM9bY1Wy47ASHBWQBYN5KFCNofZ4OmbUGefF9O1JgLLkwRwHSU?=
 =?us-ascii?Q?+SxdeEbBoGy1+X3eBjQnnEom0lGFYHtuQQs4F5FyGf0ybDMv+S1CGd6wFkdc?=
 =?us-ascii?Q?xHlYHE3Y6i5WDsW/eSOBWFDB5suxfxCZcnUUJy2IRU6uAYuBKrHsEip+AVGy?=
 =?us-ascii?Q?YSmQzfiGFCZG5NJ3RePegNQT/L0qTP6XO9ZatT2eOt9IWbm3yUw1CZ/SMgKh?=
 =?us-ascii?Q?KemElBjBwcTS9mq5/sqk4yrU7dzBUPEkUfyIj+pm/qxBCOwk1HfwYBnJwtS7?=
 =?us-ascii?Q?duLCrGSNJx2uDG5TVdGR9rcviLitDE1EuOtwjE3ZF5V88+5BrtjsKPDP9HIS?=
 =?us-ascii?Q?u5OvCLJHuUVHA9dsyE/iS/cmTGT7fJqXllGIjY8XfbaHY5si0/VGSJpMj7RX?=
 =?us-ascii?Q?dPi9NaDz9A3yYeF4vzBV3PURCvmMJ6ae69xAsTQqREnSNmJzqqDBc8rGPdW6?=
 =?us-ascii?Q?6oRGUO0oFHddZPZ4Fn75qIc620ZFO+tBHExvLyEOv6Gaa3KQ3h4HSHUStx2G?=
 =?us-ascii?Q?NaZxz9N4udZVIkGIREsAVyds7zOfBvX0jryNG8x+eqR+GytS/Rt21cIMJgZ1?=
 =?us-ascii?Q?ic/dmb2bdrmVxzK0XAHNTUxM+a+VjJY1POC9sUKAJuc8OooIGhsvU5bwlulJ?=
 =?us-ascii?Q?KvgudGt9Yp+kr60AVgUEh+fZw+eY9STotzJbyVwO2K9P96pgZWl2jq8kdCan?=
 =?us-ascii?Q?OknfHUKWCD3yTLDlRvky6CqHuyJ7L7ce9Z+U6oJ3sArjoDR3zFnkf15rnuWu?=
 =?us-ascii?Q?FHyhAQ5CGB9Eh1tft6qJA/cEtWd7Yd3JtNuOHjqCn1xCa9iQEd3/Ysm1H4Y6?=
 =?us-ascii?Q?56mDTl4tIHyQJjL12kkNY59D98d8WVXIY+isLuTK0yxUAcxPPTr4PTVa1/ae?=
 =?us-ascii?Q?DuiI2SVIBTuHD9acr/yms3Q/kqzVlL8tGDwqlELAdGD/2EFET7uF/wAsZ4rI?=
 =?us-ascii?Q?KJ7JaF9TIpN92DAt7AUqTE65FWeJn8z/yJPy6S40IuKzY2C0A3WeiSBNGb2R?=
 =?us-ascii?Q?Q4fxVZwF6gsrd7qafJoe5uBxusB6AuHDT3kMfjZpMdsvWBCzmsXlWrCD6hmK?=
 =?us-ascii?Q?u8WZQebzaXnXBnhZkPwrH/ggnRqYZfKAhBIA1+NQrnS6WYU4Dmr4rjtjg81T?=
 =?us-ascii?Q?8MCirftKEjypYUYXCOKF/ODNeqkTwulpx9BPlGkc1u6OuEzEOaoCnEB24X/z?=
 =?us-ascii?Q?2nbWUDivghHb2AE2FjsSozCS824gDLcqzXV87UtvwFzq6Taq0kaSy+nTips6?=
 =?us-ascii?Q?y01hsDxk7DP4rS0IIx0A8muiqTu2OaGRu5y9yV4agXrL3KkFRsp4txgPjVU0?=
 =?us-ascii?Q?zATd/y3q505On3Igm/JDXWqZm+/MFRk+QrIUWiAEW4em40GuagJdMl7SN9rM?=
 =?us-ascii?Q?20SQC2EU3CVdpo401ffMXtAftr5sZj2klcx74RESUs4aXG9pu5cb7ZMnwLPD?=
 =?us-ascii?Q?mA0xePS4LyIeAGc+8lKAY4xhUxpAAx5hBqh5nJzo8ge0fAyhGeBuQS3FaF1n?=
 =?us-ascii?Q?Jxc2iXQI4K4MyJe6COAtoLDNVOBttW6UzHe9/sm8/zli8KStb2UW+LtSmL4J?=
 =?us-ascii?Q?mPYGBllqOJWTK9Scm35UMJH9KTSvllXAnEETL20wyd7TcBl2B3ymK/edC+45?=
 =?us-ascii?Q?0AOP7r5Tpp++CCx/R21aRRPjK4JZnVRlYKH0Rd5rLO3d5xVH4yZB?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14bc131b-736c-4d7a-1b70-08df5b2c0168
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:07.0822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9/MIGFE1aaWVAv5uEcjhvLd0UHtkZGBSOKuyztW4aDpn5odK8iPqpZ3fDxDntRGvKn/WiVa2Y+1RMHHVgXYGEDfZ8g+LcEI/YWJfXyQ00QNw+yH3R3u+yE8X3cBx+UMC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Add snd_soc_card_{set_}{name/long_name/components/topology_shortname}()

Current "topology_shortname" is not const. Let's makes it const.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  9 +++++++++
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 25 +++++++++++++++++++++++++
 3 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index f582dd53e391f..ab5d2360b8cce 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -13,6 +13,15 @@ enum snd_soc_card_subclass {
 	SND_SOC_CARD_CLASS_RUNTIME	= 1,
 };
 
+const char *snd_soc_card_name(struct snd_soc_card *card);
+const char *snd_soc_card_long_name(struct snd_soc_card *card);
+const char *snd_soc_card_components(struct snd_soc_card *card);
+const char *snd_soc_card_topology_shortname(struct snd_soc_card *card);
+void snd_soc_card_set_name(struct snd_soc_card *card, const char *name);
+void snd_soc_card_set_long_name(struct snd_soc_card *card, const char *long_name);
+void snd_soc_card_set_components(struct snd_soc_card *card, const char *components);
+void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, const char *topology_shortname);
+
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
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
 
 #ifdef CONFIG_PCI
 	/*
@@ -954,8 +955,6 @@ struct snd_soc_card {
 	bool pci_subsystem_set;
 #endif /* CONFIG_PCI */
 
-	char *topology_shortname;
-
 	struct device *dev;
 	struct snd_card *snd_card;
 	struct module *owner;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 26e870bea3bce..0d82e176465ac 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -50,6 +50,31 @@ void *snd_soc_card_to_priv(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
 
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
+	card->name = name;					\
+}								\
+EXPORT_SYMBOL_GPL(snd_soc_card_set_##name);
+
+/*
+ * snd_soc_card_name(),			snd_soc_card_set_name()
+ * snd_soc_card_long_name(),		snd_soc_card_set_long_name()
+ * snd_soc_card_components(),		snd_soc_card_set_components()
+ * snd_soc_card_topology_shortname(),	snd_soc_card_set_topology_shortname()
+ */
+SND_SOC_CARD_NAME(name)
+SND_SOC_CARD_NAME(long_name)
+SND_SOC_CARD_NAME(components)
+SND_SOC_CARD_NAME(topology_shortname)
+
 struct device *snd_soc_card_to_dev(struct snd_soc_card *card)
 {
 	return card->dev;
-- 
2.53.0

