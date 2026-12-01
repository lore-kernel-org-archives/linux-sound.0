Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092258;
	b=n3bqelCTByO10FhXO9DIN6oMk+oBp/vpqJ6mf9T8DG/MtVGHMXY9dg8Qn5En15ctln7V
	 RVCQCoQBzFwhXC/HY4BjniZndhw+JARHaFprkbMFw2UdEpbNcQK0UL+vQiqZ6gRy3+5Mq
	 1yeNxqkgH5w+o57SGAL2oF9rUWtUHqFyHayZaP8SahFqWwyrbT0K4n48H60fdg6JGUz2j
	 FO6AIUbLdM71tCbcZi9n6IoP33arIhUq/JM9ctIVIH0UJ2b8LuQKC8MnwmJJgYykb5fsS
	 EdhhyDDK0uryLj7zkE4kEs1LfN/lQi1DhonKwE+Mu7WD9wXU/noz3BFw/jj/Wk2H7Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092258;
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
	bh=lgZ9ZxkjmVLGWCTRY3xu//g3IvlFhOoKjv7MtfMukP8=;
	b=TNMPlr8TlENHEtXaD6LVA98+k1pKUcL/Cd+zKCB9J165wFHfpetFPogaCKbhq/GJpbd2
	 7obpWX0S3KS0pBsbDEZ8rmMAcq8kLJRGKzLQFNV9NFKbrF9Yd4bSAyh7EdWw+I1Fz5D1M
	 Wxc06hiWUgsYS3KV370f7jfOu/UyoiaFfu7TpbIkNtlvafqeQo28RKccMaZgN2OfDRfz6
	 1sDX/78XMq9azODf4/wK242dWxzPi8ymjD68t0eVWrUbhx5d309I4mjIPCcxDfiybHt1r
	 yXMSl2mA6B1zQPO4RQ1SfMe7H/YmoX2/xqv6EGpbGHEsm0xZ/BnQCQIITMrBrakTXSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=as+xxJ+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.65
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011065.outbound.protection.outlook.com [52.101.125.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0C4606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=as+xxJ+x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wBpWiQLiuRakLz74ThwFTPLbelFoM41RiaLHTRCZ/Nn6mV7yFLLqLtjv4LSTH5hlTsr3Zb3qa4XFCjHK3sO4IbLxfiYTjrS7Uhi2uRAYYN5ZId+RosKT1laehNC6oIAov58u8OxOTtgJm0qQCg6ZBXMvKkFcG3aWUtVFd6Ln9JFUney/o523QhXaMsOlL6xLS5NDV+UBANmwSTUwz47Iwyx8QqTatVmdyBmt3E4Ce1nezrMuPeGMQRPqK35runyPj6xhaJ8Pzg9Z2cSH7WGoSChoN6w74Pg986JM73laU8Ru5X0uy0MTGvw4NRbbxbmjKexrZJGje9bPKoi5gNrJjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lgZ9ZxkjmVLGWCTRY3xu//g3IvlFhOoKjv7MtfMukP8=;
 b=tfs10NpiQ8/zAmRupHyTYRTmgV1+UBwrCaB7S47bpcrw1czH3BusfuYW4mLzdgcJJfryQodrTWwaMre2u+tA0Ts2Ocz0D/m+Kt2qqzkTN1yjIJG3s5krjFOf+Qlf1p9Eubyw2U4u2CIYnwmteXlDdrgIhYVd+tK7eTpzbUM879jWFVGPdkoJqvzJY5dpZbk0bD6FK/gRV46OK177zH6EGkdTq13FR7gLy0WO7fSzEew2Z4iiY2DOM0QX2F06cMnOOz7UqF0euBEqUsPZ+6HELzNYdSTpq6PbBFfh+7Uj/ne7gWZKCDt4wvuIJU1B47MRz5D5a6Fuo0brf9PJCIsHmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lgZ9ZxkjmVLGWCTRY3xu//g3IvlFhOoKjv7MtfMukP8=;
 b=as+xxJ+x+1dNdzmFXj1+FZ1EfSYxXGsPfSjONxApv8yNQLK568aF0lmIh7UhAYljWlarXPhujqw7u7eTonsoBqE7Lk09dfdJ6QBVPuNF9MWZ5/xTJW6UtVdv8rJ3/OToNDrHPxt0JdXEbgfSJy5h4cupNBGJXO80iVwOr3Tli5o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9618.jpnprd01.prod.outlook.com
 (2603:1096:400:193::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:30:56 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:30:56 +0000
Message-ID: <87h5gxpw9s.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 07/11] ASoC: soc-dapm: rename list to dobj_list
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 02:30:55 +0000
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TYCPR01MB9618:EE_
X-MS-Office365-Filtering-Correlation-Id: a236d882-8933-46f4-ac03-08df4f5320a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|52116014|376014|38350700014|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	c+fzyAtE45h2xt+9K+V7zdYi+mTsCg4wNYRxuDIdsmwV0YW0RNsu1XQoMYWt7yCF9ERsEt3+cA6FACNX0fENYpLejfHLjwhKAIwTEY4UAv1gzQ6zWwZ+cSFDotQrP2odVmrcJcE9qz++7YGyQ6B3LHosANx4kgJz8UL3quQigaDj1bQSmXCEOCt04KeJyz58bKZoqKVDF2BnG7K3gBABPTwZ0mQn/JUcCfQueQpwGkQCE808fkEmnud9faknxp3EIGvwF/0Ic/hqQVs9cqZRHJB6G4Fhu9CkHaliGcbq8n24VIFZRW78jCPRge9E89S9+BcL33zPhM/OQ8cWzEqfF5qLUSuOBoXqCzo8v6S3uci8QZ7EkPbb8Uwnp5j2nGq26JRLvWil1Glc1ODiZqS6zp+n6w2ohm3cjD4+jlNUycTgYa7j4Z6nepLeB3Hu4sLUdxRq4INh/0jVXGz47Ae7Wa6bJthrV/xb5gnc/Tum5F8TU1VgKV+V57Q6Gid1UDV6I3r0MjmIYD3IRsIEJq7q442y4hVI3N7/DcvsTixIfRf2MoJt110xoXjs41AsCbTOVqEOH4mU29tv9/W3ragYhT7enVxyp2u/yx9DAR16VTXynruzX4dUiwUgPGB0t/FbLvs7NzqsJYd5YW0Yo8xkcdjDupY/5IQirVyX+qUaocyEqy6yjQbHsWp9kaHHudAEHO1GUxggb4NGkcs1Ovd0HZc7Q575fkgndW69ak3r6VM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?6ma1iYy+8lmB/29iF1PK/H0eoupdU6imyqzkSObdgFNBw5H55ysI1qGrQ5?=
 =?iso-8859-2?Q?bocti7xswyrOrUcxzyyiK98BqYLbg2rMlYqFVSrPM9IHQGcBxQ/0uiTaNo?=
 =?iso-8859-2?Q?KcUF5b/vTbNEit9jbwJVBy3ZdMbhVx2bvbvpPn1Dcvyiu7txcLZ2Nhp5U7?=
 =?iso-8859-2?Q?EAh1PeRlMrNEpsu+UxISI4CP0rG9JqKuzs+eRztTWIiFd50WiXRUh0zFbV?=
 =?iso-8859-2?Q?XqY5NRF7yXgspFvQHAWPelgQEvVhjB64jUO/vppWOGXmbc0V7xyDLrodeA?=
 =?iso-8859-2?Q?CEiQQD9J3yWf2JcAw3XWgzo1eOEqv8+vCk5C3DLT48iFHyG1RsFjU/sWgI?=
 =?iso-8859-2?Q?ah5ptT95Tsl0SPt5lZLEYoTrECaC2y1XCHltqe+3o22r0XGJ/Oc6Gzk7Pr?=
 =?iso-8859-2?Q?Xf2ZGJQnGFDh/MgiLB1m92ls4RWITCJQLRh7pkGnPm/HeU+GMbEcEebNCo?=
 =?iso-8859-2?Q?dOXZ/Df0AD4eHxGQNIJpZq2lPaFJANuXm3YLhWeFNkJDYZm1c7RulofL/G?=
 =?iso-8859-2?Q?3oVAFL/Hl7W8GV12wPhSuwhEuheetOUQ/2BguA5QiVXQSfsqE3Kty0p7Bh?=
 =?iso-8859-2?Q?uByhA1W8Ig20awREEns8i+5RHKJAFkY52t7aGw2WnV1JdJG6Dh7eOMtPl7?=
 =?iso-8859-2?Q?Nica3y90mbZfYhz5fuN2fB2SGVqcq2g9Qr8e6Xx73hShCT8s3DLgK++LqW?=
 =?iso-8859-2?Q?fwlkeaXRSQKrq8iyiM3IAdqzWela25rmY1X7RSEaqrDEcpiEU4+NDsAWBg?=
 =?iso-8859-2?Q?uZhVKls5AJyFZ/sTis0pqcNTijgXyRKFneqM2deth8YHv8sy1rYylErVJG?=
 =?iso-8859-2?Q?CqHznp5dD9AS3ypCpaB/v9aD/W0HofiS4qUzzIyPXmggDXFBTUHGx+EPay?=
 =?iso-8859-2?Q?pgxlcPTSYx3U2zkmCuBOw5mbTnPFqw9roOXpH/HddX8alro5Ihm+Ir6tGo?=
 =?iso-8859-2?Q?Gitv4HzOMPS53Hrv202bYlbA9DQfojEJltkFeOeuKs0p59ux9zuY2E2pfK?=
 =?iso-8859-2?Q?iGFs8v0V9ylqSw1/4J0fvsMo26WkRqBPKKxg9ucPNNKMbkkChjNInxZjS7?=
 =?iso-8859-2?Q?Ao3UEkEmW1EJ39Vu7wiJpjhWTiDhGg0XnKGN8b6VzV+mlRrPBH/8wBQJSe?=
 =?iso-8859-2?Q?fNNnNUv7WJgdj+JEwxGsHj62hBXftxxj1YoXAyWBOdVHYpgJ5l3z8EQRkd?=
 =?iso-8859-2?Q?wpuKInqqOFdkPg6jhDxoEsJNdvUMmU3EJ3w6afE5f8ecwYs6esdktcDESW?=
 =?iso-8859-2?Q?Lw/wm33Kbhdz/x939WE72R6kpCmurgBlPh3N82JuVVAENMAlxUZIT0knew?=
 =?iso-8859-2?Q?drgnbsngmIcofsRtRn4ucy2p92mK6WA7rxn4kDVITB22dQKbPC8y3ekAnW?=
 =?iso-8859-2?Q?W+WuFdjx9CnmscYw7rKXYmp0Lf586PgU9xR4NVhb89MhtCrZaO6pPqX4La?=
 =?iso-8859-2?Q?W1jvI/Jp+mgLaPu4FU+dkqlE3botQd2wGcQC+1TbQWQhZ7VBkWiitAGqGc?=
 =?iso-8859-2?Q?Vz8wFwtl9TR/OdQioJyRgWKmzanxbmJbYXePpakJ1wHhpkkYXY7maPUcKX?=
 =?iso-8859-2?Q?Y4Z+we0/mOq0YbLMVZPt1RL6dZLUC/WE1T65kEXaYBZgH9NEBanQc3zgAT?=
 =?iso-8859-2?Q?bXtpT8w7K+aBwrvKj/8njL3EXj61ILeiz5nHZ5JMZe249aPrmur1YXhiGd?=
 =?iso-8859-2?Q?hsCPcZgNof+uUfhF8f5OUEELXGAkaCnf+w1okVoIo7fXEcE/8RIwPhFGSf?=
 =?iso-8859-2?Q?D1WkVTmhat3aHW1DGrKj97hvCSKCjuw9LJAj5gTqNcjYVSibaGyiX1vkNq?=
 =?iso-8859-2?Q?WsBrXpdpE/UZs2vvaPQod0ec4u886BA55mxSgP9vLHhDhbOkVzj0?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a236d882-8933-46f4-ac03-08df4f5320a6
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:30:55.9807
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V+yAmS4iDzvZFbVtDg32nt506y+OwfzTMb/oy/w8u0mMvkKEH754F5eYpCkOfNYqiLcE8Bbiq7LgJzJmLUSZceEvej9wyCNZNRwiKmKd4INFC7TDleOrC9iWNjDXtltq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9618

Current DAPM is using "list" to connecting to "donj_list".

It is unclear and confusable naming. Let's rename it as
"dobj_list" and "dobj_list_head".

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 include/sound/soc-component.h |  5 ++---
 include/sound/soc-topology.h  |  2 +-
 sound/soc/soc-component.c     |  2 +-
 sound/soc/soc-topology.c      | 42 +++++++++++++++++------------------
 4 files changed, 25 insertions(+), 26 deletions(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index 875c532034652..cba4657b0882c 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -221,6 +221,8 @@ struct snd_soc_component {
 	struct list_head component_total_list;
 	struct list_head component_list;
 	struct list_head aux_list;		/* for auxiliary bound components */
+
+	struct list_head dobj_list_head;	/* attached dynamic objects */
 	struct list_head dai_list_head;
 	int num_dai;
=20
@@ -232,9 +234,6 @@ struct snd_soc_component {
=20
 	struct mutex io_mutex;
=20
-	/* attached dynamic objects */
-	struct list_head dobj_list;
-
 	/*
 	 * DO NOT use any of the fields below in drivers, they are temporary and
 	 * are going to be removed again soon. If you use them in driver code
diff --git a/include/sound/soc-topology.h b/include/sound/soc-topology.h
index cf5c9bd1037e2..c46cc2ac68d43 100644
--- a/include/sound/soc-topology.h
+++ b/include/sound/soc-topology.h
@@ -62,7 +62,7 @@ struct snd_soc_dobj_widget {
 struct snd_soc_dobj {
 	enum snd_soc_dobj_type type;
 	unsigned int index;	/* objects can belong in different groups */
-	struct list_head list;
+	struct list_head dobj_list;
 	int (*unload)(struct snd_soc_component *comp, struct snd_soc_dobj *dobj);
 	union {
 		struct snd_soc_dobj_control control;
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 10f9b61fef656..5dce8af9e7553 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -1783,7 +1783,7 @@ struct snd_soc_component *snd_soc_component_new(struc=
t device *dev, const char *
 	component->driver =3D driver;
=20
 	INIT_LIST_HEAD(&component->dai_list_head);
-	INIT_LIST_HEAD(&component->dobj_list);
+	INIT_LIST_HEAD(&component->dobj_list_head);
 	INIT_LIST_HEAD(&component->component_list);
 	INIT_LIST_HEAD(&component->aux_list);
 	INIT_LIST_HEAD(&component->component_total_list);
diff --git a/sound/soc/soc-topology.c b/sound/soc/soc-topology.c
index 7e53e84292205..8440438bea80a 100644
--- a/sound/soc/soc-topology.c
+++ b/sound/soc/soc-topology.c
@@ -358,7 +358,7 @@ static void soc_tplg_remove_kcontrol(struct snd_soc_com=
ponent *comp, struct snd_
 		dobj->unload(comp, dobj);
=20
 	snd_ctl_remove(card, dobj->control.kcontrol);
-	list_del(&dobj->list);
+	list_del(&dobj->dobj_list);
 }
=20
 /* remove a route */
@@ -371,7 +371,7 @@ static void soc_tplg_remove_route(struct snd_soc_compon=
ent *comp,
 	if (dobj->unload)
 		dobj->unload(comp, dobj);
=20
-	list_del(&dobj->list);
+	list_del(&dobj->dobj_list);
 }
=20
 /* remove a widget and it's kcontrols - routes must be removed first */
@@ -393,7 +393,7 @@ static void soc_tplg_remove_widget(struct snd_soc_compo=
nent *comp,
 		for (i =3D 0; i < w->num_kcontrols; i++)
 			snd_ctl_remove(card, w->kcontrols[i]);
=20
-	list_del(&dobj->list);
+	list_del(&dobj->dobj_list);
=20
 	/* widget w is freed by soc-dapm.c */
 }
@@ -416,7 +416,7 @@ static void soc_tplg_remove_dai(struct snd_soc_componen=
t *comp,
 		if (dai->driver =3D=3D dai_drv)
 			snd_soc_unregister_dai(dai);
=20
-	list_del(&dobj->list);
+	list_del(&dobj->dobj_list);
 }
=20
 /* remove link configurations */
@@ -432,7 +432,7 @@ static void soc_tplg_remove_link(struct snd_soc_compone=
nt *comp,
 	if (dobj->unload)
 		dobj->unload(comp, dobj);
=20
-	list_del(&dobj->list);
+	list_del(&dobj->dobj_list);
=20
 	/* Ignored links do not need to be removed, they are not added */
 	if (!link->ignore)
@@ -456,7 +456,7 @@ static void remove_backend_link(struct snd_soc_componen=
t *comp,
 	 * We however need to reset the dobj type to its initial values
 	 */
 	dobj->type =3D SND_SOC_DOBJ_NONE;
-	list_del(&dobj->list);
+	list_del(&dobj->dobj_list);
 }
=20
 /* bind a kcontrol to it's IO handlers */
@@ -890,7 +890,7 @@ static int soc_tplg_dbytes_create(struct soc_tplg *tplg=
, size_t size)
 	/* register dynamic object */
 	sbe =3D (struct soc_bytes_ext *)kc.private_value;
=20
-	INIT_LIST_HEAD(&sbe->dobj.list);
+	INIT_LIST_HEAD(&sbe->dobj.dobj_list);
 	sbe->dobj.type =3D SND_SOC_DOBJ_BYTES;
 	sbe->dobj.index =3D tplg->index;
 	if (tplg->ops)
@@ -901,7 +901,7 @@ static int soc_tplg_dbytes_create(struct soc_tplg *tplg=
, size_t size)
 	if (ret < 0)
 		return ret;
=20
-	list_add(&sbe->dobj.list, &tplg->comp->dobj_list);
+	list_add(&sbe->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	return ret;
 }
@@ -924,7 +924,7 @@ static int soc_tplg_dmixer_create(struct soc_tplg *tplg=
, size_t size)
 	/* register dynamic object */
 	sm =3D (struct soc_mixer_control *)kc.private_value;
=20
-	INIT_LIST_HEAD(&sm->dobj.list);
+	INIT_LIST_HEAD(&sm->dobj.dobj_list);
 	sm->dobj.type =3D SND_SOC_DOBJ_MIXER;
 	sm->dobj.index =3D tplg->index;
 	if (tplg->ops)
@@ -935,7 +935,7 @@ static int soc_tplg_dmixer_create(struct soc_tplg *tplg=
, size_t size)
 	if (ret < 0)
 		return ret;
=20
-	list_add(&sm->dobj.list, &tplg->comp->dobj_list);
+	list_add(&sm->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	return ret;
 }
@@ -958,7 +958,7 @@ static int soc_tplg_denum_create(struct soc_tplg *tplg,=
 size_t size)
 	/* register dynamic object */
 	se =3D (struct soc_enum *)kc.private_value;
=20
-	INIT_LIST_HEAD(&se->dobj.list);
+	INIT_LIST_HEAD(&se->dobj.dobj_list);
 	se->dobj.type =3D SND_SOC_DOBJ_ENUM;
 	se->dobj.index =3D tplg->index;
 	if (tplg->ops)
@@ -969,7 +969,7 @@ static int soc_tplg_denum_create(struct soc_tplg *tplg,=
 size_t size)
 	if (ret < 0)
 		return ret;
=20
-	list_add(&se->dobj.list, &tplg->comp->dobj_list);
+	list_add(&se->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	return ret;
 }
@@ -1077,12 +1077,12 @@ static int soc_tplg_dapm_graph_elems_load(struct so=
c_tplg *tplg,
 			}
 		}
=20
-		/* add route dobj to dobj_list */
+		/* add route dobj to dobj_list_head */
 		route->dobj.type =3D SND_SOC_DOBJ_GRAPH;
 		if (tplg->ops)
 			route->dobj.unload =3D tplg->ops->dapm_route_unload;
 		route->dobj.index =3D tplg->index;
-		list_add(&route->dobj.list, &tplg->comp->dobj_list);
+		list_add(&route->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 		ret =3D soc_tplg_add_route(tplg, route);
 		if (ret < 0) {
@@ -1238,7 +1238,7 @@ static int soc_tplg_dapm_widget_create(struct soc_tpl=
g *tplg,
 	if (tplg->ops)
 		widget->dobj.unload =3D tplg->ops->widget_unload;
 	widget->dobj.index =3D tplg->index;
-	list_add(&widget->dobj.list, &tplg->comp->dobj_list);
+	list_add(&widget->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	ret =3D soc_tplg_widget_ready(tplg, widget, w);
 	if (ret < 0)
@@ -1438,7 +1438,7 @@ static int soc_tplg_dai_create(struct soc_tplg *tplg,
 	dai_drv->dobj.type =3D SND_SOC_DOBJ_PCM;
 	if (tplg->ops)
 		dai_drv->dobj.unload =3D tplg->ops->dai_unload;
-	list_add(&dai_drv->dobj.list, &tplg->comp->dobj_list);
+	list_add(&dai_drv->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	/* register the DAI to the component */
 	dai =3D snd_soc_register_dai(tplg->comp, dai_drv, false);
@@ -1569,7 +1569,7 @@ static int soc_tplg_fe_link_create(struct soc_tplg *t=
plg,
 		goto err;
 	}
=20
-	list_add(&link->dobj.list, &tplg->comp->dobj_list);
+	list_add(&link->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	return 0;
 err:
@@ -1804,7 +1804,7 @@ static int soc_tplg_link_config(struct soc_tplg *tplg=
,
 	link->dobj.type =3D SND_SOC_DOBJ_BACKEND_LINK;
 	if (tplg->ops)
 		link->dobj.unload =3D tplg->ops->link_unload;
-	list_add(&link->dobj.list, &tplg->comp->dobj_list);
+	list_add(&link->dobj.dobj_list, &tplg->comp->dobj_list_head);
=20
 	return 0;
 }
@@ -2205,8 +2205,8 @@ int snd_soc_tplg_component_remove(struct snd_soc_comp=
onent *comp)
 	for (pass =3D SOC_TPLG_PASS_END; pass >=3D SOC_TPLG_PASS_START; pass--) {
=20
 		/* remove mixer controls */
-		list_for_each_entry_safe(dobj, next_dobj, &comp->dobj_list,
-			list) {
+		list_for_each_entry_safe(dobj, next_dobj, &comp->dobj_list_head,
+			dobj_list) {
=20
 			switch (dobj->type) {
 			case SND_SOC_DOBJ_BYTES:
@@ -2242,7 +2242,7 @@ int snd_soc_tplg_component_remove(struct snd_soc_comp=
onent *comp)
 	}
=20
 	/* let caller know if FW can be freed when no objects are left */
-	return !list_empty(&comp->dobj_list);
+	return !list_empty(&comp->dobj_list_head);
 }
 EXPORT_SYMBOL_GPL(snd_soc_tplg_component_remove);
=20
--=20
2.53.0

