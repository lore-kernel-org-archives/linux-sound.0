Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212080;
	b=nmoI6YYK5jk8OYHJQoxC7/EnKSaq9a9FITpYIqNTHbUZHsxjtYi4Kxt1lUvx1gd87Yja
	 60qWcu9LEvIfomUKreCcPsE0wq7OA1JwRaix6R1o5PJMkL2Y7QHE6FHNDkNoyUW6JKzI2
	 P7Z+4v9999OI+GQKf7KygxBPyuudgI82qLZQWqy9v5ekhCA+bVf6npHjWCJgY1Zj7rTYI
	 w5fN5z61/nQ7p99a5dGk5GhcmUF0IFkdnfiK0wOA9NkCKHIJKTM8sgYu4hVSYvZ706uC/
	 ij0KB0ZLma/1lM9p76QqcFz6QRXdlEQGI8vmtn8PlxdfpV86ozeRHq24DWLn3MWG/eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212080;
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
	bh=jSPlqnZ78/OsXctQZYxGQoOXQ31iNq4Ltby9BFxAnOE=;
	b=V9xl1c6GkZmUKGDcCbD5A6yEyF2Oxes3hYl3m0Q1bdMAWNnilkGt0Q1FNxJnj0ODjUY/
	 CYpKuQoDDpJ8XuOzLn3EPLnSC0h7/Xympd6E8z1HGQoOu7FU3/1eku4vDG4+Uc6K3UKky
	 2lOgPJT9war4TOCx5K36QCGnBznV3pS/YR6XMy3X6aUzEi8KB7u8jeEhZSSUoQ6B38JER
	 CQJbSNooHVwgh+6G3QqOXghdCXcExJ4SNWMkBvot4Vas9R4VxoCbksdSwf/8sx8nvfX+6
	 OQuncHRs5MffXxq/7ZwdPS+llXgZdDaJRBWYxV+WmCUj9RlVXb/c49boEP1LiM1fkQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Rg4qrOiM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.32
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011032.outbound.protection.outlook.com [52.101.125.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6357E606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6357E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Rg4qrOiM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rlFRrtiDCTFc/Ys/S+rmOyo2NkkuOpEGBwrxDY/1uGOFAjMYYvbSSXAdJMNwwIZ+HVMG5kmM6k/tmykFhf/FwRfgeY0uoGUmSYl0pkt4xJUOeepfkKmXFG+5dNPWgAYb9YqnAshPm4ztilz5ss3UAU1n2dTTVSiImWR+EI/uHkPa2F9iQlCaKaACKKeQt5DZl4hiv2gOMMI2j6xGViqhhciv9nUBJMth3KqRaN5JWI7/9tTtAJe3SWsC+nki4OlPFKUqrcDCYHT28MrMAmpJF5XqPSaE3v+q+Cbtkxyo9rG2pxggA75k2rYi08vUAUXAmo3VonpRQ9GzeZz4tJvkGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jSPlqnZ78/OsXctQZYxGQoOXQ31iNq4Ltby9BFxAnOE=;
 b=NNplZaMZOecEVjstnlEOD00Pe3CWYCcPDQgZJ7X3Jw9b3JF81rdnQvt6IJ2KUWxISHOK08UuTgMHV/RQFK80TnsBiP9WgdLxAE0WdnuLl8L/Dwcq/wA+Y4yLCPQrh2KEEjDGZIcWx+yExEnT8ZpaL9pQDt0XFWVbjNKkyApawVtZZd7vK6TypofCiUAkSjpt40Ne/swjvuR/PYdRAinl2tQU06+yziKde61Qn2QgGAEjNWTCsIAO0TaJJ8DdZP6s3VO3CFvQIXpqgUTCkpxsbfuIXp2hBZJk35dOdF9BBjmKfT5EFb8nh10uHA1c17qshu7KqnrRLYYagLm+F5eprg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jSPlqnZ78/OsXctQZYxGQoOXQ31iNq4Ltby9BFxAnOE=;
 b=Rg4qrOiMI+37b0fKdAuAvJMDnyiCdEfdAweB6z2JTFwRqeGrRYa/UzqChNNHwULb9OtvzQPvDm1sdTgZ/g55ien7qPtdwNWOm6YpZk98Mw9WBrjw1gXNEBquI4QizHmqHmPA8YOgvxe4cAt3Ar443S7bVSUJFNUHqrBiu+QZbiA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:34 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:34 +0000
Message-ID: <87bj6obq6u.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 17/23] ASoC: soc-card: move snd_soc_of_parse_pin_switches() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:33 +0000
X-ClientProxiedBy: OS3P301CA0030.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:21f::16) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: da4ba692-1123-4f37-18f5-08df5982684c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	H3DlZa5O4okR+YmPTE/Oe5u1U6BM34/RcCcjKwTaG6HKwOR9VGsLryUgZseOzlvkSEuoCxarDawhCErWm8nVImdkwCaii411hvRrmbQA/2m8LYL2JpjIG2mCWdrIYatv3t3TGd9jYIIHDVbNW/TllFrs0CLsyLF3XRjyzyHEvkcjs99hzYwfWejsSh9TpEuVzeDglVRnKL8xxumzYOAHxsOCh9Yhflp6ZCBUkTitfELpuW6TOj0g+HT5USAEV2BQSiZVsNdeOXdPsE8SCjy0bQ4cJ9BGRCVQTq7dsEyitUjE9lMPT20Ez7sPBCZFcMb+oQnQqaAJAdncqX8gRU2DzrnkD7WNCrhXef+Zo0PNDv5D2yBOAdGCTzC9zSSKj143qBLPhF+dJRP0m030Uj7W9QRlQ2DfE7Ihoo5/mKVUcdnyOnLi+ZSwZpg5lo6lkgHh2yjYUp6W/LEuiTAhKDU39gKuKJxmLj+JYVBo+p/EuqchCVmtWiUpItIeXoIy1IGiS6EjzWeISuUWXUKixcQuiVWjdqWP3DHZOkF5XUGd0D4JO8pIgCAQOHWXXz4KMNLGisfcD+FGtRq1ehr01SkeZf3nqIWnoM0uRR4cZie7LZ0EjfMOdPG1TZpnsyghK00yCyPJCTMlrBs51m9gmtxWkZrO44OB3M8waYzmudc3DVcjgIWJWGmOUk/jSBV14aWB6aaxfYsoLqr5wG9rCyYqYjbv9Y8uW2x/O6bgUbzUYkQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rh5EOsUvwY9lvw4ST/HeKWygS09UmzC8cC59Jv8ty8NPp7cesAsHEK2mmIfn?=
 =?us-ascii?Q?GURZeGjd2e3ccZ39F2mBE4X0C2+VMBLcn8pVwS/KSanwid6rBPhmFd2Em9WI?=
 =?us-ascii?Q?MnsI6QfXfyVMK4q2X9fTdvHswYf75uNq2qPp8NZQezWxMcK5iFkbvoKzVmkt?=
 =?us-ascii?Q?FeKQCWXM7WyNasSTOlLjzVW+yZb0OuiAZGKnlajaMOwrcAS2lymhyv0rlKZR?=
 =?us-ascii?Q?moa4shcdC6+2zLqPipqp2gCOpeX2DHs+RdUb0w+/hg3T6IzD61sVLhSf5XeI?=
 =?us-ascii?Q?pggaLo6jKnbJvoXnAYysxYUIuz50gOR6t0CZT4f9SYmwPvVfKrH6Bw2KKD5j?=
 =?us-ascii?Q?Ro/FDuqWdn+m6Mww0eqkdB8mYhtbO1JMQHjTIcEU+uxipC98dpYJdKx1BwIi?=
 =?us-ascii?Q?sEnz20RipblPeyeLvrPHfBS0WIxuLnfQsUOsU7YWbtYLyNfJG/NKUuKq0ha2?=
 =?us-ascii?Q?HaqKGlT01j2qb9CaSsBO2sT1IMiADRefUKfdNVZ0hyssdNO+UURtKG3ymdGe?=
 =?us-ascii?Q?/sWZapTG+T4PswXMjhv7u03pTkAOPB9cXV7jbcS0LqMroSMEVM9nFQjrO9G1?=
 =?us-ascii?Q?mbWAo7CJlxKo+NX4zESvfuVDs16Uf/owRnpl5UwHzed4RY3CiaJ9fS1BAiA+?=
 =?us-ascii?Q?L/yhVnHTOlXAo0CcIcr3PZadP+IRcgJK3IcK/iaLZ8aaQ/FSaC5CE4eT3dNk?=
 =?us-ascii?Q?0/cOSDv/f5KF7r0oJb4jlcxkDMbCcQ3ul8PSmuLuIw1ZS57bc6ggirNSQ6mb?=
 =?us-ascii?Q?50jpC/YwkBkZLEIeU2WTlgyp7+XQHpOrvU2xQHc8Vt1ShqMpWcXlI/3wG6e1?=
 =?us-ascii?Q?sBWNsZTOGYvxwHzzC9MBA6gfzV0CbkY7QRHp2Fr03Y0IC/6XV5vPl3A0llK3?=
 =?us-ascii?Q?IrqkYu8XP0dXf9Z6+8wc2SmOfPT9GTfsbGN9s5VczvAFjZMqPBlvIAfv/cX5?=
 =?us-ascii?Q?Uo8eZ1v4/6hvrDgzOKLAqplrUNsW34z1MxPwvK2GfR2aHejh6B6TVwh4rWRd?=
 =?us-ascii?Q?Id39HhJmbMDpHQRcku68nwNAgsWuohOPavHwLnX47YWOGpPh5LQfQnUtUlt1?=
 =?us-ascii?Q?f07P3ku8+sQLB4Pk9p9wLfiU3W9eyIEsxrB9ryMQt8uCNw7uHek6pb4kVx7T?=
 =?us-ascii?Q?i9q4TuqwcETVCMDbNvuXcBx/NBh/b00lkG7QC31Q/OHY95Xy/xTJhV7X99FM?=
 =?us-ascii?Q?3AGthE0c4+fwoVMZWyQsYanfZSXmqpGHjU+VEVdKapnedWrRIoagbnQOVPoa?=
 =?us-ascii?Q?SAwn3tiri9ESbQ2SWx8Wdiriz0ZbvXZC76GLwtFwRnW4fW/McxzqFcprdKXL?=
 =?us-ascii?Q?u2N0JItUgV4PNDWXcAdipVkIJN6CvdOvkETfDbDaqTVzjIq/idkB/jCOm6rK?=
 =?us-ascii?Q?VzaBQnRA3xX/eVLoXM8kK7iIK8UM+DYXXR6HAwiMSUyCZWR7OXe9Y19rjKqT?=
 =?us-ascii?Q?PSLFEUu4D30sDJ/0EGDU9qpB663IkHBeJJ0/AePMcPf2oFzBiTmXSkZrp5Ml?=
 =?us-ascii?Q?EX4Iam9VUjVlHPymVDOeMTTm9SbkZ938cumcPI3ntKyl2sAn63Uhto9ezGjU?=
 =?us-ascii?Q?/ti7jHCdVCcqxVPiYUtvkyOPJWAgR2isOvrpEQHnGtjeYXy4wJNhnpbss9g4?=
 =?us-ascii?Q?8vl80AVfmbr1mlUWXU0crGw2jamr3F7VmmkQsfBQstfKq7CKu1dU8NU1r+e2?=
 =?us-ascii?Q?+T3mkiRKO2LaXxDK8G5StR4bI6r+REvHlyguT7wfHzsYcGOrWvTY/8I0eBXP?=
 =?us-ascii?Q?tsD1QsA2Zwos7S2i7Og9g5DHRctqEl1bYCteZNcpqW+lPltUDt7Y?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da4ba692-1123-4f37-18f5-08df5982684c
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:34.1073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NUk7ACs9C4VessoE5dR6lWhOngsESXw3nqsKrQzZYEIjjpwOM/KALXzMLqXAXGfkDvaXI8156uUwLP0qpYMgADo9jbCBaZKJhr4ovZVRhf01bx2qn8rFmCoOCeJ9eXqf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_pin_switches() to soc-card.c

It renames function name
	- snd_soc_of_parse_pin_switches()
	+ snd_soc_card_of_parse_pin_switches()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  2 +-
 sound/soc/soc-card.c     | 48 ++++++++++++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 48 ----------------------------------------
 4 files changed, 50 insertions(+), 49 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 029bca841ead5..9ba94c0b4f78f 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -50,6 +50,7 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
 int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a9c2748e90c92..3fd6d34568f4b 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1274,7 +1274,6 @@ static inline unsigned int snd_soc_enum_item_to_val(const struct soc_enum *e,
 int snd_soc_util_init(void);
 void snd_soc_util_exit(void);
 
-int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop);
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
 			     unsigned int *mask);
@@ -1415,6 +1414,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
 #define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
 #define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
+#define snd_soc_of_parse_pin_switches			snd_soc_card_of_parse_pin_switches
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 554361c14d4b9..16710d99b55f2 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1440,3 +1440,51 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_name);
+
+int snd_soc_card_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
+{
+	const unsigned int nb_controls_max = 16;
+	const char **strings, *control_name;
+	struct snd_kcontrol_new *controls;
+	struct device *dev = card->dev;
+	unsigned int i, nb_controls;
+	int ret;
+
+	if (!of_property_present(dev->of_node, prop))
+		return 0;
+
+	strings = devm_kzalloc_objs(dev, *strings, nb_controls_max);
+	if (!strings)
+		return -ENOMEM;
+
+	ret = of_property_read_string_array(dev->of_node, prop,
+					    strings, nb_controls_max);
+	if (ret < 0)
+		return ret;
+
+	nb_controls = (unsigned int)ret;
+
+	controls = devm_kzalloc_objs(dev, *controls, nb_controls);
+	if (!controls)
+		return -ENOMEM;
+
+	for (i = 0; i < nb_controls; i++) {
+		control_name = devm_kasprintf(dev, GFP_KERNEL,
+					      "%s Switch", strings[i]);
+		if (!control_name)
+			return -ENOMEM;
+
+		controls[i].iface = SNDRV_CTL_ELEM_IFACE_MIXER;
+		controls[i].name = control_name;
+		controls[i].info = snd_soc_dapm_info_pin_switch;
+		controls[i].get = snd_soc_dapm_get_pin_switch;
+		controls[i].put = snd_soc_dapm_put_pin_switch;
+		controls[i].private_value = (unsigned long)strings[i];
+	}
+
+	card->controls = controls;
+	card->num_controls = nb_controls;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_pin_switches);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 3c74756e46d6f..8b41d9225b122 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1301,54 +1301,6 @@ char *snd_soc_fmt_multiple_name(struct device *dev, struct snd_soc_dai_driver *d
 	return devm_kstrdup(dev, dai_drv->name, GFP_KERNEL);
 }
 
-int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
-{
-	const unsigned int nb_controls_max = 16;
-	const char **strings, *control_name;
-	struct snd_kcontrol_new *controls;
-	struct device *dev = card->dev;
-	unsigned int i, nb_controls;
-	int ret;
-
-	if (!of_property_present(dev->of_node, prop))
-		return 0;
-
-	strings = devm_kzalloc_objs(dev, *strings, nb_controls_max);
-	if (!strings)
-		return -ENOMEM;
-
-	ret = of_property_read_string_array(dev->of_node, prop,
-					    strings, nb_controls_max);
-	if (ret < 0)
-		return ret;
-
-	nb_controls = (unsigned int)ret;
-
-	controls = devm_kzalloc_objs(dev, *controls, nb_controls);
-	if (!controls)
-		return -ENOMEM;
-
-	for (i = 0; i < nb_controls; i++) {
-		control_name = devm_kasprintf(dev, GFP_KERNEL,
-					      "%s Switch", strings[i]);
-		if (!control_name)
-			return -ENOMEM;
-
-		controls[i].iface = SNDRV_CTL_ELEM_IFACE_MIXER;
-		controls[i].name = control_name;
-		controls[i].info = snd_soc_dapm_info_pin_switch;
-		controls[i].get = snd_soc_dapm_get_pin_switch;
-		controls[i].put = snd_soc_dapm_put_pin_switch;
-		controls[i].private_value = (unsigned long)strings[i];
-	}
-
-	card->controls = controls;
-	card->num_controls = nb_controls;
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_pin_switches);
-
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
 			     unsigned int *mask)
-- 
2.53.0

