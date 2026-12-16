Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797394881;
	b=z9Y7KBuiSGUgEAq1Cq/4WKokF85hWnNdUGst9/jXfIaR9zEuc19xO/WUh5Osd/Hs4yx6
	 mbsmqfiELzK1AJ7DMCIb2EhzFB0GCEBdYUUUVZws+yyxcFGZyef137pKa90gKVYq1A8wo
	 Dr9YXegDUdhpr00E1RKugg2+TkZRgiM+w3GPzsMaRcz2a69zHjXROP/MOzafzIREnlJrb
	 JLqmT9kGuUG8Ef1t+IFAsme5Qj//E/osSQln/XU/voiZOu2rgTZj886pnmhmf4RIS8bBT
	 o57KkTXXVU6YBS36xE3oWzVmwHhDi3hAl3YhjXXOkvhoxHeNHv/bfkrVYDHaBZfevaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394881;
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
	bh=hi5TgMjmrhKMIj/ZqwQnvNW9kyUhxmVmnekl2Fz3TIc=;
	b=mCt6NOUHIOlswsjOPB2AMmLwAohtJhoxbCiIzWLF/9r12c8Iwl/Zp9lWXiqoccTDIitt
	 sNKKHPrSwzPy71upV04Nl0ktwnjrPVDtjXv2UzMOtw6RVe6UmYLcEnmfZr79NcJC06I1j
	 yfysA9/ckN1HnwfmmwZXl0grueuTCSjyWZFggx0mz0OmsqEmKv+E+L7/1KXz7wDZJx/eo
	 MXk4Zt5yMVMKmwaLQg4GCn4gYy2aIjTguPbwSxTzR/rwTSuJmFg4DQtfCPvCXP7FcgHXC
	 OJmbGzjOoiinjxexA081odTxdOjl2N/GbzsvksmdtUWk4hTMmCVo6g75Xz+JJrpF9PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=c8hBAenZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.11
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010011.outbound.protection.outlook.com [52.101.229.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F2E606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=c8hBAenZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3HHe8ZaRHrh9B5jZiwCbRJURYLtrqKViD6Xn1t29c9Kh/KajY+I8EBjt44pskTAJrvmD4+rz4OV+NAwOnK/MP9W5JsDsbxfxk9jD0cCwM5rXre1tyW8IXxwOdrMeU7QEPP+wghTif/Sbixc0M2wpmWtegMyANSz6Ip4zpHuTIUYkk8u0mHJ9ufDfB/DeeLlCg3yEZABy2G4tdW6LVJvcVA7/V4zfOq5NQyAGvMe/SA0lZw7kzqK8oiNahdKAhjttVxXy6VoIJywDvFRvT5Q0pnKgLsAq1urmcmrbSq8B9+42dZN0IVkR30Gy+BHYlGaG5TdNzof0ql6jjbIOALabQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hi5TgMjmrhKMIj/ZqwQnvNW9kyUhxmVmnekl2Fz3TIc=;
 b=dLiF5uzmnYlwFkqRKX4ib+4T9K7nAr9KcQkvPYLrjHvuRYnypDOUsWixGBiobi+mtZGcd0JRY3FsVp7pZnUZd5VpwjWKLqYjCUPT7zXQRYEvI6ChIHxRZz+oBWfSGaGz60W8SfVsGALKFV4UbZU1lyf79/SWVAySA5wk1AlAPETBLNpozfXIR8S60GYiKL3cT2V3mILJMa08ABIC6qz9UBcnmwSYBrBWB/F9C0hhZhIIXjijzWq5MUKg3qEPLRybJ/Kfa0qV41DN3UtDI/jJJLuKtnuszJZsQ6m957MWZuzAw9pG3eI/5Da4SNJWhKeuf12kq9Gv8l8U/4o3cS2Rzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hi5TgMjmrhKMIj/ZqwQnvNW9kyUhxmVmnekl2Fz3TIc=;
 b=c8hBAenZRxWtBLQN4OdYto6jwmxiFivzJ23ssAxJYnZU/qqBW0zLY6+pntyefzKTkquiK8LKaNIoy0edSQf3ZHKenQh1mcp1/NSLm4ej6aHb7+uTGefrJ0VNXLv3oo3n2wkRdeg0Th1l50RCFysScKEyih2tFlHs4ysfC46YvF8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYRPR01MB16862.jpnprd01.prod.outlook.com
 (2603:1096:405:13a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 04:21:19 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:21:19 +0000
Message-ID: <87cxr1zwhs.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH 13/26] ASoC: soc-card: add snd_soc_card_[un]register()
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Wed, 16 Dec 2026 04:21:19 +0000
X-ClientProxiedBy: TYCP286CA0169.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::12) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e2292ada-4ed9-4019-8fc8-08df5b2c08cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|38350700014|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ftyv7QkRVYAMnx5mKYbtuqQWbHqsFfOK+kOPn1CaSPHoLiVETUGg5hGGNuLqwYFWw/bySJFuP33iLBQPFnhGEzRY4SQQ71c0kHwK1Hx7L3ut3Wfmz1YIWOr0OyN9opZitvMRRHEAiVX+CuvpRkDvmDJDevUN4Hyv5wniIs57teAA1al24LxC743xFi8r2QW7adkCXH7bUx8MGL3fv0TmHKjLG0A0KLan0pvCkCfUR/tAEPA2nzxsAOs/gdRLYT5cnLYjnHZsc9Y3HNv4ca+jbxgchqQkVlTQA8Im0B+B/CQU0KHlb6TjOIJggupYXQV3ipUbfopRQ395TJhxzEi/GDjc/zhlgNVoBzC85ZdzMy9ZZxiucj5oAT1qesplUqJN7wWvNtLtvUD7GYrnxMhFbZ0ffahbgZRG1Ism1/79K+CgsWb9x6ETYJ6k4HHKM99gAQRsNoF/52h1BLMBq1GyemQxYcvLnO35GknPCE0q+vslVDLnezdmHz/RqKoznmzGs23DQEZVfoDmIcTcCe9LpZBesk3TPrtJnZ0MxSvkGeLPRk4M+qlqUlRvvgV/FeKM53CWi4wffsMNd54a+VSJmNWKjyp4iaGQybe8YDf6vQ49SR9p2FMZfirOYLCsP5KuSpmjjdDmu9hvgCVsEiVvZRcHD63IgpF9YBTSVpDZQYCH92KJkge8nyME3NG9A7c9VcjST0BbdZKksqx6VqE7IzbdVK83xqyZ/g9Eatoq0FQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(38350700014)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0zfKqxn6Ux3Z/ZNg7y8DjnSgNv+Tjh6xlthIiXZqJf5tjROiWKlXzdambq/l?=
 =?us-ascii?Q?gxtVQFmKgHtZKKO4exCqojyVsmG/VRezzG5fj/x14o/B5BsFB6ST9KVuJFgb?=
 =?us-ascii?Q?Heth6Wxzff4Ny2t3BKaxgimV+HeBYOPtHFRWdy7XVo19XEZaZenluI+ce3LC?=
 =?us-ascii?Q?UKd0NwlimnoovOpgJUI5iCuDzHhGHVcjFDAvk4rVzVaBmcBttLdCsmlXpC19?=
 =?us-ascii?Q?Kqariz6HUbbWuJQ7/KS2LuXsth5YLnfwDIwiIz6Ss2/1EOufqok3vcCascPa?=
 =?us-ascii?Q?mTgpEMVQLHTwulgoX8jUbxkitBzKkYSvd+TnoHQgiPQjSJqdjq/XFkV95Ez0?=
 =?us-ascii?Q?8JPPhAUd+LsYTToh03vwY1OdzM4b5OO8c4PQllzaJ8c2u2oLFbGDGdXXe8P4?=
 =?us-ascii?Q?MSsAPlW0f+IX9U7mkIYdccdXpLG0cUnyQYBuPrsLhoolAeB+9lgm0crujl7A?=
 =?us-ascii?Q?nho5Pj0SQBSyGVNY3FYkxsP2yZLmucflC2eEXH/zizLDXGHdYLN/aV8h9E8t?=
 =?us-ascii?Q?mpL0MNx/jr26V1GxQpsZFAIuGONMCud+/+mSk1Uw3KS++jpsIKW+++Zh2ua9?=
 =?us-ascii?Q?CmZLtYtcIXMg4hvGY6X/lwDiuLc6lDBPUNko2su3qbGHcYXysD9X/9Di/dWw?=
 =?us-ascii?Q?lu269+1+wIgo4Di2cd/VtHp+QRXBpeD3LRAAT/zoByam5htC5Ec7fKDhup5t?=
 =?us-ascii?Q?PZxb11o5X3OCLp6pbUgylqSwtFK79tXzU/vhIpFK4qTeSzrximxPUDvYOHAr?=
 =?us-ascii?Q?hW9GNFQbS96kbBBCmhq05YDCd1Rb3DLsYqqoRk5t/ITuZQh3gELYOvn2uIMt?=
 =?us-ascii?Q?eub1iyZFfzqmENeJ0OGpqPbtwlpM5jQq25sYW3N0Q59m62BzubSaW3pvbtWF?=
 =?us-ascii?Q?5FpDlGMTqJf9yX1Ejcq4w6z7MoqROESFc+sVK1lOanu1FTrT/ZXYNcd+DTjX?=
 =?us-ascii?Q?EsnQOnFIhkUAGZs2epwgDFGp27J4EmT7l07hOxsu0HIgDTsLsFxOhhzuCmLY?=
 =?us-ascii?Q?AdP2zkkD228yFgqjowVrvDpi2fVWNKc01/umtJuvrSWUBMwubZCPnu6STBD9?=
 =?us-ascii?Q?R9mlfPs0E0iTljkTU+28iysBCoNCXUh8v40xcxy1N7MFOFiTLHdCs8muv55/?=
 =?us-ascii?Q?mRU56zw4VynkLuZPeMFLxvUIZghxfY/VPkKv486UItX/yYD6GQjNTO1lx0yf?=
 =?us-ascii?Q?vio6ZQR9TxvvO5Cp3Ez/6lY97acq6YUHv+WezsWbTqAgnS97AL+OBw4HAp7z?=
 =?us-ascii?Q?87T0luvlRDyRPpALI8DL6hD68z+TlfPIV7wcVU0++KoYgTd7Pq/IurVbW5uv?=
 =?us-ascii?Q?3bVkQUH2/L/qGxnlLshE0UAc/6hzmzEmYlBI5W83Wj5VzKkHfq2EdzP8vqDr?=
 =?us-ascii?Q?u0T7yWZ7xQ6SF3ufk50/qIY2pmKSfZn4PpVKJUY2a+AELcudiNBePNz7z3/z?=
 =?us-ascii?Q?4fw37QzOJOzMYBV45rFQf2rBzaKQdHE/+GHvuomAv00fnTpKn7SLf6Ew7zIs?=
 =?us-ascii?Q?3g8LlidaLz4swmZTT8/oHvQEENDiYcOlBZI8tehkeZN4SKk/JhoRp2Jfb//m?=
 =?us-ascii?Q?tdIbyLvkgdCyRPlUHzIVEokuM7uBczsz6yC1pUFLZE3+DUQ7oJilGSCTC91D?=
 =?us-ascii?Q?OeF8pmSccbccYwPgn3Ff4b+VeZQn61jCMn0tlklmjV4QdXYt6q+zrGZxwkVX?=
 =?us-ascii?Q?LowS4kHfxsl62L6U7RIJ9+cWRzFmABW+aXu0khgYTOavGkGNN5sdZiNcDUyg?=
 =?us-ascii?Q?cKzT1cuDOvJeS/UhGkkTdN6j2Ky1klCXoL5GFeudBFh7Nr2pBSgX?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2292ada-4ed9-4019-8fc8-08df5b2c08cc
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:21:19.5179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KBMJEoYe7/+B+1SyNj76uX18EWmoiR8W+DbeEXRuUUUmb+9OX6NOCUwKO5O8cS7lH9olDyOLSknop6rTZ1YMfHh6lancqW8z4bIJrw+RccrjxWUuqFPkcf68fB6b9fbU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16862

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Component/DAI has driver, but Card doesn't. We uses Card driver
when register it in new style. Adds new snd_soc_card_[un]register().

Current new function is using existing register function for now.
It will be updated when all drivers are swtiched to new function.

Because we will confilict old/new snd_soc_register_card(),
it uses snd_soc_register_card2() for now. It will be replaced.

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  7 +++++
 include/sound/soc.h      |  3 +-
 sound/soc/soc-card.c     | 65 +++++++++++++++++++++++++++++++++++++---
 3 files changed, 70 insertions(+), 5 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 4f20a0452b4ca..03fea7a01d3b9 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -9,6 +9,9 @@
 #define __SOC_CARD_H
 
 struct snd_soc_card_driver {
+	const char *default_name;
+	const char *default_long_name;
+	const char *default_components;
 	const char *driver_name;
 
 	struct module *owner;
@@ -94,6 +97,10 @@ void snd_soc_card_set_components(struct snd_soc_card *card, const char *componen
 void snd_soc_card_set_topology_shortname(struct snd_soc_card *card, const char *topology_shortname);
 
 struct snd_soc_card *snd_soc_card_alloc(struct device *dev);
+int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver);
+/* RENAME ME */
+int snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver);
+void snd_soc_card_unregister(struct snd_soc_card *card);
 int devm_snd_soc_register_card(struct device *dev, struct snd_soc_card *card);
 
 int snd_soc_card_add_controls(struct snd_soc_card *soc_card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index da7c2fc539b21..a374018a59b79 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -957,6 +957,7 @@ struct snd_soc_card {
 
 	struct device *dev;
 	struct snd_card *snd_card;
+	struct snd_soc_card_driver *driver;
 	struct module *owner;					/* REMOVE ME (goto driver) */
 
 	struct mutex mutex;
@@ -1362,8 +1363,8 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_of_parse_aux_devs			snd_soc_card_of_parse_aux_devs
 #define snd_soc_of_parse_ignore_suspend_widgets		snd_soc_card_of_parse_ignore_suspend_widgets
 #define snd_soc_fixup_dai_links_platform_name		snd_soc_card_fixup_dai_links_platform_name
+#define snd_soc_unregister_card				snd_soc_card_unregister
 
 int snd_soc_register_card(struct snd_soc_card *card);
-void snd_soc_unregister_card(struct snd_soc_card *card);
 
 #endif
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 074ad16f127cd..7160e3b0151a2 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1353,6 +1353,7 @@ struct snd_soc_card *snd_soc_card_alloc(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_alloc);
 
+/* REMOVE ME */
 /**
  * snd_soc_register_card - Register a card with the ASoC core
  *
@@ -1390,13 +1391,69 @@ int snd_soc_register_card(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_register_card);
 
+int snd_soc_card_register(struct snd_soc_card *card, struct snd_soc_card_driver *driver)
+{
+	if (!card->name)
+		snd_soc_card_set_name(card, driver->default_name);
+	if (!card->long_name)
+		snd_soc_card_set_long_name(card, driver->default_long_name);
+	if (!card->components)
+		snd_soc_card_set_components(card, driver->default_components);
+
+	card->driver	= driver;
+
+	/*
+	 * REMOVE ME
+	 *
+	 * To keep compatible, use driver settings as-is for now.
+	 */
+	card->driver_name			= driver->driver_name;
+
+	card->dai_link				= driver->dai_link;
+	card->num_links				= driver->num_links;
+	card->codec_conf			= driver->codec_conf;
+	card->num_configs			= driver->num_configs;
+	card->aux_dev				= driver->aux_dev;
+	card->num_aux_devs			= driver->num_aux_devs;
+	card->controls				= driver->controls;
+	card->num_controls			= driver->num_controls;
+	card->dapm_widgets			= driver->dapm_widgets;
+	card->num_dapm_widgets			= driver->num_dapm_widgets;
+	card->dapm_routes			= driver->dapm_routes;
+	card->num_dapm_routes			= driver->num_dapm_routes;
+	card->of_dapm_widgets			= driver->of_dapm_widgets;
+	card->num_of_dapm_widgets		= driver->num_of_dapm_widgets;
+	card->of_dapm_routes			= driver->of_dapm_routes;
+	card->num_of_dapm_routes		= driver->num_of_dapm_routes;
+	card->of_ignore_suspend_widgets		= driver->of_ignore_suspend_widgets;
+	card->num_of_ignore_suspend_widgets	= driver->num_of_ignore_suspend_widgets;
+	card->fully_routed			= driver->fully_routed;
+	card->component_chaining		= driver->component_chaining;
+
+	return snd_soc_register_card(card);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_register);
+
+/* RENAME ME */
+int snd_soc_register_card2(struct device *dev, struct snd_soc_card_driver *driver)
+{
+	struct snd_soc_card *card;
+
+	card = snd_soc_card_alloc(dev);
+	if (!card)
+		return -ENOMEM;
+
+	return snd_soc_card_register(card, driver);
+}
+EXPORT_SYMBOL_GPL(snd_soc_register_card2);
+
 /**
- * snd_soc_unregister_card - Unregister a card with the ASoC core
+ * snd_soc_card_unregister - Unregister a card with the ASoC core
  *
  * @card: Card to unregister
  *
  */
-void snd_soc_unregister_card(struct snd_soc_card *card)
+void snd_soc_card_unregister(struct snd_soc_card *card)
 {
 	guard(mutex)(&client_mutex);
 
@@ -1404,7 +1461,7 @@ void snd_soc_unregister_card(struct snd_soc_card *card)
 
 	dev_dbg(card->dev, "ASoC: Unregistered card '%s'\n", card->name);
 }
-EXPORT_SYMBOL_GPL(snd_soc_unregister_card);
+EXPORT_SYMBOL_GPL(snd_soc_card_unregister);
 
 /**
  * devm_snd_soc_register_card - resource managed card registration
@@ -1523,7 +1580,7 @@ int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
 	/*
 	 * EINVAL means the property does not exist. This is fine providing
 	 * card->name was previously set, which is checked later in
-	 * snd_soc_register_card().
+	 * snd_soc_card_register().
 	 */
 	if (ret < 0 && ret != -EINVAL) {
 		dev_err(card->dev,
-- 
2.53.0

