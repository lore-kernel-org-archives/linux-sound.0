Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212072;
	b=HEJXmVPzP97GQmUmLVsivxKyYbR9wKJTN5lOD3LH50FcQ1FUQ2s4iDRN8XgFvqTvBnTy
	 zMbzGEI6k/HFBPoU5VH9C3/xF5NS/f0Fi/GZJUp8K46tPAoQ6aVtNmgR1B3wyoYZ5SbYI
	 /LWh17jTvcC5OieU5vBAWWWzjg05h23h2YnKyQcXey4PjxiblChIHSweXvISaprbTOLpI
	 rpbWPWE14qm8F00ACBYxm5V06Mhk68OPllgByBhmlWdYhRPXWzGSb+uU2L6mdF0ZNPPRa
	 N9x2p551vMXSv98jX8pnL91VEER67QIvNgedZBu9/TAjdtrC9ma8TluCvoL5eaMriHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212072;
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
	bh=XnfjcWPriz/aHzPr03mJbONjMhZl15Fucm36twXl2tg=;
	b=wss9gMAiSk0YTQvIykf01GUi3vHIBa3uZ93Gfokmo3kI+Y4GRwFNGHVtQ5WmygxklZS7
	 0308CdZUrJMhNrPFcey5knyq2PhW9WbGxgB27B1l+EfYq6ERCYkDGlDTeRVO86Blv7VgG
	 Qc0Cdwa4VGW9DhTdqWjIcoIo665t/VUvoboLpHg8eehK4RexuqVgkKcXhN7hRL5FF+bWo
	 Z1cS+QwvvEmv/WtanpwMmFsYzrSygj/yodMMybyB9hkzWAB7n+tqH2424iZ304vnNIQ90
	 3pRjp1LqPY1dP6vdEGlE1mKcNyaxRO4yAOW7hS1cbK6Hd5xasV55TltokB0SyePzgHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Q42pbDna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.7
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011007.outbound.protection.outlook.com [52.101.125.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55588606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55588606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Q42pbDna
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FedIfeyDRDRNjKnEVuEz+AHU2XtwH24EFRk3runON8AiMwKZhi0rZQtUylRBde9JyD0ZGrWdz7urvumcUg7gg8UNdQXq/6b4sh5yE/Con8f4fr7WAcJkRnzsm0b8EEycBN1zAUbtR6llZaweTdkWrAdbwcCW4wSB+8Hvw3alYmIfpWZrPX+tenZsLsbKXtjkWlq1fcoFbravrirU5noCh3ww2X5xyyOaEqlB/PX9KjPqIVVk+d4zHLc6Hoa9Ngeu4sZxUM3TLoru+IPqeqlJwQSeKhwWhqzo/6sMshhkXnbXNPhezt4tSjsnjkD92oeSoLgCPpaFLFqv0ZsAYc//Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XnfjcWPriz/aHzPr03mJbONjMhZl15Fucm36twXl2tg=;
 b=L6GOHz0nNWHpPGcnMFcJxCGHOqI+XQIpMqWG9VTeB7YiTFiZdY7PrgC70qMCXCqapum1UZQ8HSnS77nEV75fkrNGBPrKdjQpdohkFJ7Gef7RU4LgVyOSpY+BYwcOo8nenxldaXuTEC8xHBA8gf25bMoQ7c1M3Dj/ZG0fEJHYrRirgebKupUFZwA1zBVk/NqsfmNfJC6bzwqyaUXloef6y7dCDZXuEzSvyy51ZAKj8uoFSV60EbuaLuOfuB5e7xOXXBew926we77ky2GSLQy9LVDkU39h31votvTi32HYFZHI7yCEWkQL8nCRKcDCrXgJl320x5bJBqdOKqmfNSgRFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XnfjcWPriz/aHzPr03mJbONjMhZl15Fucm36twXl2tg=;
 b=Q42pbDna3Kbdnotcb2ATwftYpmdN0qJTQECY9TS9z8LpjeECYZtnc3Ry0uq69epLcWW4KEIY/PZoRVZzd+znXFw0vVWs8AZUhHZ24VDohXX0UJVFZznBy9XZ2JklQyDLOXaUGb+qXuhgTP3nNpwHAB/SMuIjROQRoAv/ArpVkHs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TYCPR01MB9290.jpnprd01.prod.outlook.com
 (2603:1096:400:196::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 01:34:29 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:34:29 +0000
Message-ID: <87cxr4bq6y.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 16/23] ASoC: soc-card: move snd_soc_of_parse_card_name() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:34:29 +0000
X-ClientProxiedBy: OS7PR01CA0025.jpnprd01.prod.outlook.com
 (2603:1096:604:24f::15) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 667b3ae5-51f7-470b-ecce-08df5982658e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261102130727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	6wMFE/IlKOI9CNuIKPsjc6fWjI3+3p2rNSqgw8i+RxeWYc9euIaKPTbYq31Kdxlk6hlkaJDvUcBmV8Rn3ETR92Tqk5on+BV0LmFstH2xqbtHG+sQ5h+r9UU/y2W8IemXpITrCILUCS0R48nCzisBAnZXUBcF0AY7teRCFoCCA0lv4LZuPIjGWjLPOXH9ieqofAkcShWY9deeuqfUApErscTNO5+M+N0qdZKLcDYIxcds8ytpkz+Ir7LJ7ki/WPCidg8bZtMtFV3RPOQ0H+WHjMwlKkQO50wuxms3cAbtPTcbIboO9LkhIkuEJ37DsRENDXQiFN4ivDjZ80Y/93tTnfOqp0dfaIy4KDNG1W7oG5XS3NvsbWOy4YFrs9ogz1LnJLgx/wXSV/uXyIEud2TMT9h7uaqpKT0qHN8EpHLaTxeP3CST01SAfnxJcYbyzj4AvaQuDQNwUrY22wAsQaeSvNvAEyy9cvmfwhE6uDj7Jd63Zi0KU94wNBkuefJUo0kYwRFJ2CjDe36wVQ7XBgbI1fjKXuLxLtKBLu1gKOwwIrUZ/SYetgAJtjiGaVE5bLzeNU2JBIwsWZqJHthRnG/V7qUwsloBao5ZCjb7X+o4nSMlflv6K2aXby3/YX2Qs6H9PJG81mYwFXzHdzZ18IODNWwsErPQh46GP7gewcbDCCsEK5vMrUSEo5dYu8rOI/uWG6bMfErkd0p0DGgmeaqMMc+lUGzjwXKyFfWR1Nb/ulk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261102130727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wfz6o8B/88bQb9zqU9TM7GSDJbVPWip3ty+7n+eLS7mQhM60thbzevS0WaLO?=
 =?us-ascii?Q?h6kViWY+Szqiw12876WmfwjhpMYEK77dfghjrLN1mXQAqCHafQdTRsWPouTB?=
 =?us-ascii?Q?9YzLDC4q7AUtc6mMMD2/XffrU77LrRWL4y9MurXycZaB/cqUO9euljui/ARO?=
 =?us-ascii?Q?oRT4CvB+n6AZzlrvzG7c6wjQ6qA/bYSOzeSYIFPBVbzbpXck16Vs5CZcd3yZ?=
 =?us-ascii?Q?VIYWjkJhpO/PTPVaNWVDlATu+FK1PtSFXpcWs2lEBkIXOwtQagekWC7H34OJ?=
 =?us-ascii?Q?7aPqT6uYwVrCDUIPVMz2TmcjzyF/ykUx59IA7C/acVt9cgmOSaGtTzMP+Z+/?=
 =?us-ascii?Q?ukxZax3H695vW75rm5UTsUHKsnXpnxRmTo55ULaByGD8XZs0czgtqWKi4je7?=
 =?us-ascii?Q?gTQhYLfVHOg3iCDfMP47XUSlpUtY7ac7vFzzltYbGpld5+9Di+JLbIfONgjK?=
 =?us-ascii?Q?xYh0nQcclkrE4D8kWYBAxMBZAuJYm9Dl+TJZmzkCYC/+eo9wbU9r8wZTxJhs?=
 =?us-ascii?Q?3lNRLkYFmq9+Ux7z8sQ1IdGdfe9/ARYRy8ES506XrCDzTbpHYHgs78oWBW+o?=
 =?us-ascii?Q?uSaIi157ejLjl3Z6kfOuYQf/fj3Zuy1YXTuVvliwKQsiHZ9+1fWeaPXEhtve?=
 =?us-ascii?Q?GkLTiEVaMuskMiF6DKlEa39yKLeQdplsUzJZtLCanKy5dPYee/NMVi+BvKNX?=
 =?us-ascii?Q?c0uUXq/9UkQ+a9wrVYWRTP0wcph1NRiMwqfrlS0QRkhVIO97WWIJwxyDqgw1?=
 =?us-ascii?Q?kjP8zEmM54DybVEmqcI5um7qoL0BGOemnYNk3LKrqT8tfCVTvjDn8jg0i6yn?=
 =?us-ascii?Q?A2kOJsen3pdE3eABQSKh9m/51G7QdsVQngcqiHSykvjDT26+SYzjm2pTobhk?=
 =?us-ascii?Q?YlWbwpKRWZgUQDbwZiDr8dVlI88bY2Z/wu49Z7MO26nkYKVF0cWezKw0ZXM/?=
 =?us-ascii?Q?SkNpgUdQP03Ts0pmpuc620WyWWcOm7vWHPEFlBlpLaY1Pb8p45dHpRK53OqT?=
 =?us-ascii?Q?CLrnPe9VdgtzJ5Yp+xUsWQ3My54XvwWLN4adB1ZPHvnPFpsKq+NBUKTkI0Et?=
 =?us-ascii?Q?ThFn0q6AFD7A358nhLhVqd2/ZuXBvOWse7ojEZJjrNfgxfcEeXl0VvBcQnXx?=
 =?us-ascii?Q?IZuPzvFtogSriyfIYWV+i+7/pz5z75GjEvc06bHGUWG5ucedp8Nt2EnRAuUX?=
 =?us-ascii?Q?p+jklvxI1Hrxr4clmEHuWeajOqefzhZVQiaf3srK5bBnAoz29UplPRsK8Iu0?=
 =?us-ascii?Q?OmiFJmk+QpYYDOoQSWUE5G5ZBMZglQ3CbacolfR6idNloklXFajWounXXs3d?=
 =?us-ascii?Q?Oc6wyobnn4FpXz9Sil121coznwFF+6Yz81UfgzSLfn5j9NDpfVjudzSffyP0?=
 =?us-ascii?Q?CYX2cCnriZXEJgTFEe4DCahDmcDuETP0Cnkk8E6kYGFTFEmWWc/kSMkdvI+J?=
 =?us-ascii?Q?hi6+pw6kmJnfU4Hh5PMOhVAOlHR8q0177AGQoK3Eeeb4yc6mRJX/9HBSJvSl?=
 =?us-ascii?Q?dGkhSOuhpjflw8CnHyQAxystl8ZiHknQ1mEvAgqCKaKttE/NUmYE8HMy4STy?=
 =?us-ascii?Q?bhVTkhxij+7gwJnFiN1Vb8kEX0mNUvAkkG+gKWl8PzFumspNQrB5/ssaX+Ii?=
 =?us-ascii?Q?w+dOE1vFNNfKcugtETkhY91BRptWzl0hFWUwZCvBJk17TJvK3fqWj9G5gk9T?=
 =?us-ascii?Q?6JcNW4AcKPwrvX4Jf9csfZzu20UAziRZQXZ10gXN91eptNlJTGr/Lg5OTyZ4?=
 =?us-ascii?Q?YVy274z7QPjN+yjis5ZITqEMDhFHz4IAYiFUB2HpZyy395HwuSOh?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 667b3ae5-51f7-470b-ecce-08df5982658e
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:34:29.5309
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OoEWCGwWbif5+tH00tFlkq9KGHNQM5SzWAFJeWH2XDVgkSoVgSJHeyfixaogjgCQ6TH4t4ioh15IkpzigUuH/T0SWDgvlwyVlIwDwlUfnBOZLmm/TbrzvbKxnqLOE1r2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9290

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_of_parse_card_name() to soc-card.c

It renames function name
	- snd_soc_of_parse_card_name()
	+ snd_soc_card_of_parse_name()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +--
 sound/soc/soc-card.c     | 30 ++++++++++++++++++++++++++++++
 sound/soc/soc-core.c     | 31 -------------------------------
 4 files changed, 32 insertions(+), 33 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index 177f7f58659b0..029bca841ead5 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -49,6 +49,7 @@ void snd_soc_card_remove_dai_link(struct snd_soc_card *card,
 				  struct snd_soc_dai_link *dai_link);
 
 int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *propname);
+int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname);
 
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
diff --git a/include/sound/soc.h b/include/sound/soc.h
index 7bcf4ba86d520..a9c2748e90c92 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1274,8 +1274,6 @@ static inline unsigned int snd_soc_enum_item_to_val(const struct soc_enum *e,
 int snd_soc_util_init(void);
 void snd_soc_util_exit(void);
 
-int snd_soc_of_parse_card_name(struct snd_soc_card *card,
-			       const char *propname);
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop);
 int snd_soc_of_get_slot_mask(struct device_node *np,
 			     const char *prop_name,
@@ -1416,6 +1414,7 @@ static inline void _snd_soc_dapm_mutex_assert_held_d(struct snd_soc_dapm_context
 #define snd_soc_add_card_controls			snd_soc_card_add_controls
 #define devm_snd_soc_register_deferrable_card		devm_snd_soc_register_card
 #define snd_soc_of_parse_audio_simple_widgets		snd_soc_card_of_parse_simple_widgets
+#define snd_soc_of_parse_card_name			snd_soc_card_of_parse_name
 
 int snd_soc_register_card(struct snd_soc_card *card);
 void snd_soc_unregister_card(struct snd_soc_card *card);
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index d87285655dad5..554361c14d4b9 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -1410,3 +1410,33 @@ int snd_soc_card_of_parse_simple_widgets(struct snd_soc_card *card, const char *
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_simple_widgets);
+
+/* Retrieve a card's name from device tree */
+int snd_soc_card_of_parse_name(struct snd_soc_card *card, const char *propname)
+{
+	struct device_node *np;
+	int ret;
+
+	if (!card->dev) {
+		pr_err("card->dev is not set before calling %s\n", __func__);
+		return -EINVAL;
+	}
+
+	np = card->dev->of_node;
+
+	ret = of_property_read_string_index(np, propname, 0, &card->name);
+	/*
+	 * EINVAL means the property does not exist. This is fine providing
+	 * card->name was previously set, which is checked later in
+	 * snd_soc_register_card().
+	 */
+	if (ret < 0 && ret != -EINVAL) {
+		dev_err(card->dev,
+			"ASoC: Property '%s' could not be read: %d\n",
+			propname, ret);
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_of_parse_name);
diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 20899cf5357f4..3c74756e46d6f 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -1301,37 +1301,6 @@ char *snd_soc_fmt_multiple_name(struct device *dev, struct snd_soc_dai_driver *d
 	return devm_kstrdup(dev, dai_drv->name, GFP_KERNEL);
 }
 
-/* Retrieve a card's name from device tree */
-int snd_soc_of_parse_card_name(struct snd_soc_card *card,
-			       const char *propname)
-{
-	struct device_node *np;
-	int ret;
-
-	if (!card->dev) {
-		pr_err("card->dev is not set before calling %s\n", __func__);
-		return -EINVAL;
-	}
-
-	np = card->dev->of_node;
-
-	ret = of_property_read_string_index(np, propname, 0, &card->name);
-	/*
-	 * EINVAL means the property does not exist. This is fine providing
-	 * card->name was previously set, which is checked later in
-	 * snd_soc_register_card.
-	 */
-	if (ret < 0 && ret != -EINVAL) {
-		dev_err(card->dev,
-			"ASoC: Property '%s' could not be read: %d\n",
-			propname, ret);
-		return ret;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(snd_soc_of_parse_card_name);
-
 int snd_soc_of_parse_pin_switches(struct snd_soc_card *card, const char *prop)
 {
 	const unsigned int nb_controls_max = 16;
-- 
2.53.0

