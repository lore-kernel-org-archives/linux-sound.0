Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796880757;
	b=gPRUdugKcCkfPI9pFVPhcV7wJkzceOV7M8lU7yrgyUdVyxN1jWQpuzdXqOUzIk36fYVP
	 7sqnwapF+gIQVaco34q7ppnK28BthtqfSgjtp9m8JRsWbF29dfyI7we5syty71U+L3JWq
	 c6nceR8p35JNyif4GD/l0v0q/FIYBNiF4DJyqDgT/MBHsHjjpfARX4fwwVPjK+mZMTF+h
	 j+7IYD+niIL6b/N1IcGa74MlXfagnHPPvTPBPH22jHGP0/07ZgoG1118650Sehczec7MA
	 GNRlrWVA16OFF6UPbhvBP+SopsOiqonnoJWeFygkCInQZzCEggHpnTfA5j3kort/plA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880757;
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
	bh=oI5hDs5ONWOtUa7KbG0hbZ9KU7MdCi/IdgJOGU47jsQ=;
	b=OCWHCZej0H+RwXPRtT5WRtUHNjnvh1MkhGDb2gx2S7d7ToStjcgx6xeVvbhPOqDYzzod
	 1vEZ6nH0SYoS/p0XTKWsr1pYA2MK0nnoiIAyZzWmxPMxjLi6CChTdUqrU5Chk8UNGLK6A
	 b4KJvpc0UfvcuOo11QSLa74ebF2YnoYnK4/YfSAnP8Nwv4pyqc+6w53fttfe6xck7WwqZ
	 pyUVkkI7A7nwI+ms/FEaGbRNdJxfs+wsWbzHbDjFNjcDaS3/OKhhOPvaqHKLnWQclFmfS
	 pbfMp4BGwBXJQmzNFFc/dDfbpQm3wdA9bQz3OO73ybABWE6smoqYBJEIKOnRvsT3A8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BAQCNMNQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010007.outbound.protection.outlook.com [52.101.229.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B45606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B45606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BAQCNMNQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZvDBcY2bOfKih9yXVx9poNE5MdifhEGhiUgkQlm8Cg5umVerjrmS4fKJynVSCRsLOB7PEiombB4opWde3ilxtNQX8X8K9c/iTFK2RQbSlve7E1MwTq3berCuWoNcMi+inrnCFIDyjfSSbcfSeYDS2DK4nPH2blsPBVilgraFx+ZUIxTLQN4aDc2qajbFGYAE5oSWwUiWFqQOYyQUDk0td5PyH3ahXCMIjeWBeoJJe2aF5IZlCopY2exDGMI3jk7TQE6SA95bwCoud1FEgZBc5nGJ4MMCexHmU8ABuJaabz3+iTgUB4BVINfEysgWhRb3VO0mdThBFHCd7rcM2c8WFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oI5hDs5ONWOtUa7KbG0hbZ9KU7MdCi/IdgJOGU47jsQ=;
 b=ti/oEW9uwWX3JGaEGkzQmdbf8vPZT8u0xTCkCYEK+eo4J2xi4u1/gryZKd7rxCfSLgkrpczLZKNnRE7ws9Z/98V1XNYUTN+Vypr7bAS59I1O+QO212ZVJr06TY7H5Xfu+i5Jy9EYrXVGRXMtgkKqp3Y9Om1jCEsQ02k+pHyh0WV6AngpP+2IOOK5m0YAeutOBbR4RxZ/D4neetx+ZJ3guXrzcD0IoZphqDq5t9Bsu/XszeWRVvP/CuKnyGMyFS480+0GrzuDnPKFiQsvx93Nge/Xg2vQOlcsdNX4E6OoWHUPMPXA7JRJXhKZDK27//1MKFY8l5T9FftQn4lSIhJBNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oI5hDs5ONWOtUa7KbG0hbZ9KU7MdCi/IdgJOGU47jsQ=;
 b=BAQCNMNQ/alsPhVKcuuKoZw/W1XGvZk/kLgbQikGk6pz3dvKKh2uXjU5VJMRhN6TgHpxsR4AqaCmTUEcffsM/qapZirwLsZNdXkGgZx+LxznPq6p9miAevntlomjfy6Rd+vclSXeRQgXMPKdc44xyZHnY9yQm3dTqYnyDABogn8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB15469.jpnprd01.prod.outlook.com
 (2603:1096:405:284::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:32:34 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 05:32:34 +0000
Message-ID: <87o6at4s5q.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 06/23] ASoC: soc-card: move snd_soc_card_is_instantiated() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
References: <87wlph4s6p.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Thu, 10 Dec 2026 05:32:33 +0000
X-ClientProxiedBy: TYCP286CA0347.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::7) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 14e4ee98-4a5c-4305-6fbb-08df567efddb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|52116014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|38350700014|22082099003|18002099003|260925021311599003|260925021911599003|261102130727099003|260925022911599003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	451rSWuC3va9muxSdt0Fx2+TSQFipEWi/kSgMPt6iYDLLI3cf4i56nDes7ZjBxh46HB7iKhDxBHwEO+y0Ef6zc1w5d5ajPbcFPeR3+7WE/0MJpq+x3aOPs2/e8N3VGpVwqY/JJr/XghExWYstscFTYeE3mCWrfZ+T6R8vere5kVnv2NzXO+d4afsxEnClIQDiA+Pvp40ZWR8KbiMjRhwO+QRTZcNki2ApTUk1RO8qxm7RC0qGx0zGITFJMgvjBdb7e0L/ZfYyM5yLj/vxgnxCZAh9Lpwj/3Mid+8RSH7q74MkkS2TO+r2j5lTmlnIbBYQtwZfRyDPtYopVhe5Lf2wdqw9yyCLb4t6Tylrk1ZZ1k26RJf0Ada8hpLjTzDWA9tHeIwfZLpvMUZjgh32EWUeDHdsTAf/Va8tGcwt9NJx4VkeQlV6ZLDu+bRAkUM9d48icsWXyCUCcc/xF2of27AekI2tjbyWBplDzQRaJsJASJGYNvGLpbzCKWPmyM3ygQ1SbrYHgWGd4ON5Z8g4+csd+qYwfgrTSVUoZ4WAgbGX8GDj96a4OtdcrywRsFxe3QrC463Z82cMe/0UFn98KP8AfrfbqQMB4Iss3gTYdn6GsUKptG3Bqv6fjIYr968gYRSPXVA4NY2PKSVpgAFDqXswB0xjp1Fv1fw71utO1CWNABojKArhu9RaYnZt5GE1IKpipluhqZhxCR2khi0IhnnB5xtEnMDMLXD/G8WUF/6kpU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(52116014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(38350700014)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(261102130727099003)(260925022911599003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SU5OWZGAbwn8H6CHDChZxNZdMeuNVhcdTbaiIjb1vlthiSj/+almvx1hJhNb?=
 =?us-ascii?Q?+HfYvQfwwpx1YYKIKdvSL+65SdRG/otG0mtk6gdBaVoSPYY7bnyrXinm9Ogb?=
 =?us-ascii?Q?2EhkcCxaFouGcJQaKB4yC3lpHFlU1uuVYqu9BeMtJwH+XtbKhFrFkBJC66fS?=
 =?us-ascii?Q?GENmKHYpHaNdTmvd8RcIhLCiYmVFkaDGDTjMT+sHZrIWSGn0n8iaqKnSs0RZ?=
 =?us-ascii?Q?AkNGcx1Q34pPyrlFSY7LHV6wdk0Xzd6+JNNJBrqRXyGhtoeDJUDn5M+0l6M9?=
 =?us-ascii?Q?nGnP+HHDYYdGAky+UXQRWFkxGPMinmwdcW2Di/DKzazTVBDA3KRMFaSm3cf7?=
 =?us-ascii?Q?CGNw48GyIE43+Gru2inEe8y01FMXGpCC/Nk9KkZt1jm0FFYjGJ9ma2IbPb7l?=
 =?us-ascii?Q?tJa6knyP+EFV1FSjh2EDR1GoUFxlaXyuI6X6sOW1/74PvdT15zUq6GXHgz7n?=
 =?us-ascii?Q?ahTOWTBMNvVMMYv+RpZ1AddaCZjdU9vm3fEAqRjKaHIdSLvMsn3po5K+vjLA?=
 =?us-ascii?Q?I/BrpkzpX2go38DP+tqC1PYmUS+eFn7vjBp19N5VsDv/Lmx6vxN9PqkbWHPB?=
 =?us-ascii?Q?ZZtOoRTShbMe1gG2sR3X9Nq68RdQZ6l8CmBkf9D2J3u6QS3U6gJd46a//d8K?=
 =?us-ascii?Q?E2EzG5DTk9Wh0iJjwgjJklywfCXwGnEHIgQM62Z95+xDU+8gz93t8sOkHc+S?=
 =?us-ascii?Q?auI0SgkS0TE7CukersrTSORsZBOqpAOn2kTveo1qHjrWYjGYGW13eEzniSRv?=
 =?us-ascii?Q?eHpAMFlnaRdX+IYpHcgntNalCqovVNm63evAp9z0vl56MXRdBhUntYD9aQV5?=
 =?us-ascii?Q?oD9lgdWxKrtgpQCC/qmBD1hqu2u+wnWj+5st8yLiG/pl6yxh0EffEph/MLQL?=
 =?us-ascii?Q?1uL9lQtoxhFP1VYXGUTZYUNGvIEf1kuZ/Whincfq+5zHontf8pCbV4wh9RoN?=
 =?us-ascii?Q?iX4LkwE6BlsyvRlpmp+9gNOsGL+0e43fkhZKZJ77YBWH5sBg73Dzn2WE/7e0?=
 =?us-ascii?Q?yAC9wcekI4oD9AHMEsSVMaUeOkCuVGUYw/vD9sgIkP+Ia2e+r1d5SlCR/HAU?=
 =?us-ascii?Q?1QqP2yxL+PpRzed2Ya0MS58Td8KdHGuSCQqFHC2OjlB+PKoUHLSirM9sZUhg?=
 =?us-ascii?Q?Ns+rd4cPdH0UTP5u97rF8prmijCwzbs5QvL4PvHvLI+ym3TEFBUPM1mJBON9?=
 =?us-ascii?Q?fknUlY5jfDShzfNOUcqsjktC60CBlME1xsaAmv1NDQxoKs6oZezWDrCVkAtj?=
 =?us-ascii?Q?lTJ8yu114yUJLPN4eSb1ijYZFhJA9hagr/b/ufcCnOuVLiTN3u+g5XwvvXtV?=
 =?us-ascii?Q?lPGDNvFO/MTP/X3CDz1iDASZACvnONpRwjAkx/V/wddwqC9U1UEfj9zU8hk8?=
 =?us-ascii?Q?hx+V7gSb0KV3mQSCpxocMQ3EKrpomjY8Q7A4eVCaLlJHmTGwVLzcu1KFhlg7?=
 =?us-ascii?Q?XNI+Fw+TXMO43jHfRFwgW+o/IQWt/SWSMo4cPjrgc2TG2yp4TVQxxMunMRFX?=
 =?us-ascii?Q?YWfMiHtJq8pKyyZMtGu9RZwpJIFwQzyVyTZiBSbPreRXGPPJUVTq/mxl0HB2?=
 =?us-ascii?Q?weRQd7l4qdODUEwR7JwVa8QxJhpD1j/LIxXUTDx18bVGgnIMsRlKuDHiqff5?=
 =?us-ascii?Q?OLpOIQt2o+vEVSZIir3vIS94KmAkmyUNX+Z//w/pqcwU9LDZKIi1XEGB27v6?=
 =?us-ascii?Q?gsRSzqwhagkReaJA2nzyxqBGYiu3QNsmrIkoJi2m//FHiK9IgSc3Bv/dPZ9r?=
 =?us-ascii?Q?QlWWswwtrGK8nsVEmxFkscQN+zIDig8cJ3SW6qUABeMGqKR4o7jw?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14e4ee98-4a5c-4305-6fbb-08df567efddb
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:32:33.5258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vcdnP+4zMPQl6H92rhAppcQSpbQFEnn3T+ihsnNKLjEhyZ+UetN7v55pcurocS+QvktjUDaZincR3RdAGe7bNQoXQztkYdGx3RfdMdnmq0a+cIpgbW6trlAseOssvXhf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15469

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_is_instantiated() to soc-card.c

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h | 2 ++
 include/sound/soc.h      | 5 -----
 sound/soc/soc-card.c     | 6 ++++++
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index ed65663b274a7..08b4422934312 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -116,4 +116,6 @@ void snd_soc_card_dapm_mutex_lock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
+int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index d30f7ac61b7d5..2dec156448cc8 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1097,11 +1097,6 @@ struct snd_soc_card {
 	list_for_each_entry_safe(w, _w, &card->widget_list_head, widget_list)
 
 
-static inline int snd_soc_card_is_instantiated(struct snd_soc_card *card)
-{
-	return card && card->instantiated;
-}
-
 static inline struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
 {
 	return card->dapm;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 99eef2187c949..9e7ec7abf34e4 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1185,3 +1185,9 @@ void snd_soc_card_dpcm_mutex_assert_held(struct snd_soc_card *card)
 {
 	lockdep_assert_held(&card->pcm_mutex);
 }
+
+int snd_soc_card_is_instantiated(struct snd_soc_card *card)
+{
+	return card && card->instantiated;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
-- 
2.53.0

