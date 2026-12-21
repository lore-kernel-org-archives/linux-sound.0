Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813270;
	b=HMJZecGQMaohSVzq4cFm0cFhHaUs3O2jz9Ifex3HdYA4TFhZeGyfUM9aD7GV9q/1Sshn
	 BVrd7udOH0gTlkwIJyHyDxmA4C+Lgx/iDQj98hmgjqKv+34SFEnnA8Qv2mDuGdQ4Akf5w
	 y4TfcOHildqRRrZz8Dd1x7Evusk1Jx5GRstpcXI9ScATS+oSMzSqVPkwuhyqnbAQkjS4n
	 SWActiGqAMVN3V+f/p6vBOmMZXXxmgggEzPa0mXl9eZeE3NRWo5UutxWA1hKQapKEqMEr
	 FHhWLnyeYBcLsK+deSX8rU0ecFywI+fyyEoLWTWzI/ix2yT7RjnxshQiv0+XFWxK/jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813270;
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
	bh=yyFeKEqfKNlfprwekDd8EmxfHVnwWRsXwtxNjvP4Ll4=;
	b=EQOxFPsfVWyFDOxE12wFWHYp8mtJjCIPo0CvqZm1ToiQwe8g7Ql/ZnFeUH/Z3y2rbWnv
	 407TakDERVaCFrOflNaJ+dHc9SMjwpA52vNjOe9A28VfeY4o9+52o7+8JD3bipfEU3Hde
	 miYkcCK9ObGyMyxGNFj9RlMzYEREqC85NzPbN97Zt9orPjpAIywVn6whRhs5BxXP/wYRM
	 gbOPxbUA3bcJefnGsP0EAYn8x+QyadXbCwC7SkYy90IY4zmodcBhgR2FEeDEiFGHxK3xP
	 rHmw5hHteXuG4uB1s0ET8GZBlsAzPd4MgJjUltIpm01vteU7QOUW5IgCK1ReO/Rudxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=kK0JBjay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.52
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010052.outbound.protection.outlook.com [52.101.229.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E789606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 00:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E789606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=kK0JBjay
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CcE7jDhkkaSv0EkbjRezhUmhbYjUfQ9nPyE4EEOgAV4n6q2Vb09CYUVVobf92e8THRxFPg2ZzBklIApmQuo0wJmr8tzFO5JgJzT8D+5d4ZZIL7RA0J2MOEnHSCSeX/jEeBK+PviF/lmycAknn+pfk/AUZxHOPd13kwhulMVVg1l8l8tdz7zUcT0O1oBligcHKRBTIYNRGPr+5ixQeI3dRaxWGgV39JGqUWFMRZ7/fJ1SfgEWmw5KnjghC05oVfF4XYyaB7rbnRVm2qQdZZhNpFHgTbhXQkcmskk/afl/pFvK7HMYckBnaeBbKYXqnnICtsx4RpxseLyEt5pMUffh4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yyFeKEqfKNlfprwekDd8EmxfHVnwWRsXwtxNjvP4Ll4=;
 b=uVIyDronXcelKope9lXQaQdZWeS5bLG8/NgBlkEH5c+9gn6cCbw33gkmCw3QE+ImCJxfKl/ic+JW4c6Eno3hmknvgscA9LjF6T4I5Vg/yWGSFvnRMWdFFF+Sf60MH1M/Ix70PgX+0YkrveCsjCbuB5BorIIdIWFtG+UynEwnMQELKKMy5UPy9PW2ST7oCpwmPUp97bRd5Hi9Hx0D6byTzJFk+bH0i50oQBg/8PPQ0CXrpMvlJmG7b4alMYjc9zuc8HeYtExbI+BwzaoV1nSvWI5MM1CSX8XKIHvffQaXOYQZMtRdjm7t1Fy4zmn4Z6kanBJgN0CrGqzwOP4c9pzcLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yyFeKEqfKNlfprwekDd8EmxfHVnwWRsXwtxNjvP4Ll4=;
 b=kK0JBjay5jaTgwqv1EjiLV1owDL+1H5Ch6+o5nNEHAUP5vKCJOe2mDjC2VCq9C8n3j/syAFlbIkjxLxYZLS1T59w6BhGx1ORz8PjxZ1oRHsM0ERhJ+k6oFyN/HlaeXDPZxlv6gSmFE1AI6LlaGQ3WDSLnL5AOAct3xXTk5kZXvM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYWPR01MB9678.jpnprd01.prod.outlook.com
 (2603:1096:400:230::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:34:27 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:34:27 +0000
Message-ID: <87o6afbhf1.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 08/26] ASoC: soc-card: add snd_soc_card_to_debugfs_root()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 00:34:27 +0000
X-ClientProxiedBy: TY4PR01CA0085.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::8) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 9928a8f3-8186-4a1a-02e3-08df5efa2b62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IAhJipSrTChQVXG+Vux1/lhvUvq3QlKijZhh+TbzEqEeGMoFEL8WHMRkkTdwMWmx9HpWqAvtgdO05qee/1M38k3CJ2Aw3nlu7uYtkjFBpREyAatIvxYTfvHlI7ScgJ0Xp+JR1Bn0NIKMHo4jmZBjvWmWFi0k6LUoyoKfJAz/6Zpbzui6tBaYus2JwUTcolzSdehB+Bwol8lWlNb9AhRWepZekqi1AzAeQL85Wo5iWSM+cO06TENDs/oAz7bfW6gFN2lB0V54Fmi8c+hFWqlFlyU1y/LzvOp8O62AwT/e5qZmlWtpmLbVCQ5C0gpPKp9BoS/LPC5aklz5EkQ+R+unMt7yluwhQGSfsdF2CFUyz35o1A1nIhGJUSpBaC196XAwCIRPUYBZKNKN4sOqTF1jhHx0XERatN5mwIZWhu+CmCGi8InVm4862zxBgS9OsVj+dhR/ho5VzYv7BBieLc3X4cjtkXI6RphPYrJJAlOH0P/DwxGJZjJXPYdzU9UukyNo1BEBW/g7gfq1D6oYb/ASfqGnotqrcPvb5fJCtTfwQ9qiF/glsNOUYyIjMLlkn9CTmNkTEszGu+Jh3P8i7y04XdA4kraDI2Iv3vrtC28EUGGRHhoO4N+AJvvjnZfrfn7xeYBxpZARDi05/Gq2bXEhQhPq5ZcB78sGj8EZP0hIFRO+/sqhEX9Lsx0AFntwIwqUCv2saeGelUhjnxdq7O2jIzGaxV7ItuZRJ7Z+eDh5zck=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-2?Q?ZaZyQF/azIBYt23bx4NOGuFLl2oChJVbOSSUq8GJwR9FY/I+le2aFxDGWC?=
 =?iso-8859-2?Q?NHXLkmrBjRw2K33LYGYNRJ3JrAR4ouu+xnLP9t+HRCQN6QqiWcuRQJ1Z0y?=
 =?iso-8859-2?Q?aRIJQF5BUzJ+H82NwDIxHQ7gRG6ZiWQ5ECY6W+Mf6LsDVdDGmQKu83gh/3?=
 =?iso-8859-2?Q?SqyrsX6uc+F459rd4+xC81Vpr6PhDjQfgCuem36WiBDfeOOYWZRNWRmGwx?=
 =?iso-8859-2?Q?t108mK09O+LIdsGKVa+N+P3X1UqFuZeORFrpgLr8TKceihX78SXXD57SJ9?=
 =?iso-8859-2?Q?dhDjigTSl6HYoufNTWFUyHt1oDUEYV9ETDtZPvZ57f3uTitA7EQ5FSkcfT?=
 =?iso-8859-2?Q?gRKqS6pO6u5rtaHEedrwAp7jiRXXRz5ij75TmloAtOiojabsd0V2KPSWR/?=
 =?iso-8859-2?Q?3tFJnQqIfIPzp/1BAV4MJj0ABF5oOLjeH4dWq7E971qQZcOu13YJgHjr1J?=
 =?iso-8859-2?Q?AM/hB6ymqrTIwUbSr+D6c+T/O8SHS82BAkyO82KLuS2RrP02AgsLU/2ZMT?=
 =?iso-8859-2?Q?Z2M2ioQWchGhHYynGs7DtSZTrAUVN/MNQf9gSh0xgGePWRLSgq7GQI3rQD?=
 =?iso-8859-2?Q?UG0p3nxzglLkep+ZdDWPQRnE3IPy6zTZtGZ4+50T3C9+xQgo3+o0i39Xok?=
 =?iso-8859-2?Q?Yhbop4yvw21qA6eyH3XWmWnprUidCD6T/5IC345xhvcm8gcJgIcvLGdOLR?=
 =?iso-8859-2?Q?OVzkZv8sBkNwszZiO7DIcgvq4RWuOmaItk2MwYMXBXO5iojRBpZL6EMwz/?=
 =?iso-8859-2?Q?iPjErVcgRbtd8s5WokuAASc+z8Qc65BuE/Dtx3wg4WOwfebNP4QVbUskFM?=
 =?iso-8859-2?Q?z1kgImALtYlkUF8Cc5ymGKy2qXd/BoKtPiEEF/EkmBPK2FAoMblPciTVKE?=
 =?iso-8859-2?Q?aNljBHk/WTH5LC63G2+5C/Ir0S0VFdcBIhT6R2GEwpE1KfJz/5mUp3ZQg0?=
 =?iso-8859-2?Q?SFX5As7K/xBpM0NF6Q0ott44Ivi8m2yFAuq1N++bY3h43PDyqT/TIvbHmM?=
 =?iso-8859-2?Q?S4w5ESJWGIRMcTs7k2uLrsfwcXac2d96xvFi4w4HqYBJD8FOh9E7RabniH?=
 =?iso-8859-2?Q?yjcIVLoSzpjcMTplGMGFvhey/mmBTzlfo7b4aIGnmg313qlGtyns8T2DNw?=
 =?iso-8859-2?Q?Z5adyVEU+GrKD0wFu1eY+TGV4ugfTRlgseOylB45LSYg14MZOjlGlkHw94?=
 =?iso-8859-2?Q?f3iHGacRBe1MwFxg7X8NTs1/mYfdPmQiFUhMOxBcSiEAHH3QF8ASjnFAAn?=
 =?iso-8859-2?Q?vSdlU9yoQ0wznNqgwDYTinX/W1BsSQ91YFszBNbsHhopRzSqVn6pHk1U+s?=
 =?iso-8859-2?Q?mcCxb9syxbAFhYPAaWGuspXN0jI1oNa6Y3NviVEXtorkrHHJx7DOlMP9Ff?=
 =?iso-8859-2?Q?iLU42dOZ6/lx2/Tx/wKvnf8zb0j3krKNaQslSmZAr9AKmKxrLwhTSNwVdF?=
 =?iso-8859-2?Q?GWzv2SyrAAzQcNuH8/nDBt5jRFDS4OUDQ9UWQdV6v7zS+D4e1G6Drdfdzo?=
 =?iso-8859-2?Q?vpdWQpB6fH6e7ielULcbQnMTGS6CzfGJRFFD/LkKEPiQqyAY6ugvC7SFor?=
 =?iso-8859-2?Q?YgXRxwjR9B3d8ZuGVBmn23tlWBqLWHaMVcNIV18b2EWU8XAEpdpp1k88Lv?=
 =?iso-8859-2?Q?4wyYbRghNlDn0nnyVjRa1f54VwRbnHd0L/t4kpyNi1VpmVaJgF5FWXw48X?=
 =?iso-8859-2?Q?Tkaw9eWToBgpvFQmBCUNTpy4sX3MLoL5sdlzeTjshv9yqSmUikau/RRk82?=
 =?iso-8859-2?Q?ApF9pPm4X6yBGwP58x7QlnxC2RghI7oMrPMgalXaoagkAF59BAnCSt3zVN?=
 =?iso-8859-2?Q?YJmrNe/4z+CaDs9FEt9Oyv7Vi5gF1f6TLZja+e4sBsyDXeMpeYfv?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9928a8f3-8186-4a1a-02e3-08df5efa2b62
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 00:34:27.4052
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +jc1UIGFkGpmEbBJR7OPpCGU+NHq+ao44lqs6RY0TwybeQmIDSVmqNWiB7KN7RLLy/szIM0TDeI/zuvqGdqRCe8EOVprUD19Dq1Y9E9P2AeWag35JoPowJrO75UAN3m9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9678

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Adds snd_soc_card_to_debugfs_root()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Reviewed-by: Alvin =A9ipraga <alvin.sipraga@analog.com>
---
 sound/soc/soc-card.c     | 5 +++++
 sound/soc/soc-internal.h | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 7f422517a4f0f..247d21ab53d31 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -86,6 +86,11 @@ int snd_soc_card_connect_rtd(struct snd_soc_card *card, =
struct snd_soc_pcm_runti
 }
=20
 #ifdef CONFIG_DEBUG_FS
+struct dentry *snd_soc_card_to_debugfs_root(struct snd_soc_card *card)
+{
+	return card->debugfs_card_root;
+}
+
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
 {
 	card->debugfs_card_root =3D debugfs_create_dir(card->name,
diff --git a/sound/soc/soc-internal.h b/sound/soc/soc-internal.h
index 0e1785d8d3eb8..8a0428c5fe1d5 100644
--- a/sound/soc/soc-internal.h
+++ b/sound/soc/soc-internal.h
@@ -46,6 +46,9 @@ int snd_soc_card_connect_rtd(struct snd_soc_card *card, s=
truct snd_soc_pcm_runti
 #ifdef CONFIG_PM_SLEEP
 int snd_soc_card_deferred_resume(struct snd_soc_card *card);
 #endif
+#ifdef CONFIG_DEBUG_FS
+struct dentry *snd_soc_card_to_debugfs_root(struct snd_soc_card *card);
+#endif
=20
 /*
  * In soc-ops
--=20
2.53.0

