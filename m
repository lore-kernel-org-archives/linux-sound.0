Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212028;
	b=lKMpjbphXzuUE7efvw0QCd8UIUF0tT8on271P5XlL2ScelbSFOHncSmt5s8c8eePTcb2
	 p1Y07i3rM+p5OgYTjWtk+QQyqqJde9g29EL16bl5uZdUQoegPa8e6C4k0PGOnL934JAW0
	 aY4aoQXMMXl4m+10+bsKdR33ulzwNNkhpZJomFqPM8Fr9EB01sIc+pLNd0i92nf+kXLwq
	 89ohHndW86kjp24S/lwpv6EJ/TJQREhiqhfdewrSKNqMGozxuvEa1/wCQXZBykCj4PJMW
	 8DSIhnfmK5s//WqeXbnekwcM/WZmlndkg+w9BXJuAyPOjp4UIv6XSnwQPIpHg5f4oOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212028;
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
	bh=0kzwGTxbLQ99CSwtumwIm/iLvwTX11KFMoOeNtfCn/k=;
	b=3Th84f/WmJguEf6z16grg/B2eKLpaJA8umpiC3KhZMxzC8Oj1ZvNLcGsNZMvor6gDPmE
	 yhZXtEokg4TExKre9/kGK4L3mvjJj+B5pP1xD2bzL6qn7vrUJ1peXFRzDHe1jKumqOil9
	 2GLt/0qMAsPxQiTu2w12MlpJccZskih7y//Br6Xbq1vyoY+w7LPzElT0euD0KQaUCTBsK
	 YtMKq7u8Q10iQhrakyN0hgHTYxBsrNPE0Ifimx7XBASINIbz3ppycSlUW8gzUcXF420q2
	 lP/wUxiahV/NLHwMolZV96FXPGUOBIfMHSnuayJY+z+Bu+MElWjWTuA6W/FZbzrLILw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cFTadktI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010007.outbound.protection.outlook.com [52.101.228.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6685D606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 01:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6685D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cFTadktI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MXIeHuOuqtqgJ3ngzbiqbrjXS/bA8STud7HAjsS6cYiSGoBCkLR/WGo+dlD2jHkOL8tHrRsUrZvzYcUfYSgrjtIdvbDet4APA9rlqcDxbgr7ktKRBFE9otX2djwdn3Ql4yTfICDndbw5vdBzn24VCPzEUOW06k8Vs4plUs8CqXMYJjkI1y93JZlydm5JCo63YIZ84Etr7b7BA4ZeoBUqkWxiud1RY+fbEHe3roTW4tHU5RKILvM8fqNggU4/fz6F7U1QC35/KMYsO+pVEGgUCRD+oe9uWYepvsgERbFfWrmo7Gj7P7pfe3pqEmuouu+JufFEdCfA5V5iencV1Ks5bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0kzwGTxbLQ99CSwtumwIm/iLvwTX11KFMoOeNtfCn/k=;
 b=aUslIVLOKIp6ebRiL9/MowRbJKgmb2DfI3NYW4A0oTayi784hPl/R4akP6J5vVDy7ZDLM5zrje2MxHVhZgtOvf/OpLZodTTwhsLdkt4V30FHrm0Wsx7mR+dyOXB3XDWMan2Ty+VSi94b/KxiIMkvWTyrdFi6JCrhkpDVz7EzxL3xXQbRoI4q1RdWRsQyX/uHVB/6YQ3nN/38N4iI6E5Yj2xQWBRNd30YOwUiKC5ByS3dJnWxpmRiQYGX9xTEWKCsBK9JwcnT1gZrFKRDdCiDkIUYX+0wbdgKgZNCJIjRoUmi95iwR6Grjao6ze5RN2WTY++I9H+Rmmj7xHty+B0R1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0kzwGTxbLQ99CSwtumwIm/iLvwTX11KFMoOeNtfCn/k=;
 b=cFTadktIlMkte3Cy4JG9gF4s+/QqHdy1Tm29xUnBW1916wvDOQKgbswpocoqQDnjFnvCEV3aGImthBOY0ugJJvOZwCBEqB7D1nUhGS6HFgAy4QUBNq1TRJRjIW+PYoZFJtDY+eK1NjuvbJoVQoXz1IHR3phUc8EwePWRfBbe2ic=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by OS9PR01MB402449.jpnprd01.prod.outlook.com
 (2603:1096:604:547::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 01:33:45 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:33:45 +0000
Message-ID: <87mrq8bq8c.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: [PATCH v2 09/23] ASoC: soc-card: move snd_soc_card_{set/get}_drvdata() to soc-card.c
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
In-Reply-To: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
References: <87zeu8bqc0.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 14 Dec 2026 01:33:44 +0000
X-ClientProxiedBy: MW4PR03CA0015.namprd03.prod.outlook.com
 (2603:10b6:303:8f::20) To OSOPR01MB749128.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|OS9PR01MB402449:EE_
X-MS-Office365-Filtering-Correlation-Id: a4b4473b-5a92-47ac-efb3-08df59824b22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	8PJ9IPcbGaF5Z7v53ahAVfxlDiFHfa8InGXJXf/a37G3uie2yGRY6SOOZN5Dwaq8/IjFBAIuzb9FHc//ZiJtbQVlSP32+/xsvPqwP+V0bribjDtV4S5IoK75uRqhGN52riDH3gOMrX3LC2r8bIfsYNRlVMtdE+79k2R/vV/HoOJgBZndAz//GZWfTqfQUxZKohtmSnh4+SO666JSDOCAggDJ9ddV5ddlWz3FEoOVNWL55DYuCAXWo+w+jBTTV4cjhSvNmq759h4eRno5OlGUWffmuz7Ap6/8Z85jpGus0a1dsBB8yh842KnCtFgI4pOzdMoFyV4raYfo9Eg1pQ5xWdpvwPcJcxNu56gKv7+JSdfhVWo4Jv8yPgtUlaPAm9FBgOoBDUVFGspRm1WpbJVkUKlVoJCYL+phDQHR2WxWU+jRCvfb+CCdlUTX2H0UsCH1Z3qmX/UkwHK6YuQsDsb4k6NIzRr8sLOlFnGMlZ9YZUQWyQX4o3u3TLQRr/tXh56Gm3AmKGpro/sanWq4krE2cybXvvwxD0MeoC094oHj5+PZ7yKRdvUO/TiPk/oLL1XU1bSgq8UIlhJar/XVedxd5SibEQPx7yqD4uuWSPizq4dbbS+ee5b8GW7teQA72wDKRSKWI0J3js6sTRYU1nOTM1ysjcmABdsaST2XInaLg05S7tXmTXOwXJDNq2NDF8guyNyEPabi2zzrHlUM/X0nUP7qLuKjz7QllC7gsiILAEc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2diGaldVY1kzUhAyH/8647gIWWRBME988P7fe9XE2CK3xKy2DAQMBEQNMXUG?=
 =?us-ascii?Q?oJZAlzB9Vhs6lvHFLNSdl+WZE82vc9EGMpULencchAumu8Zh87p7FS/G3+pa?=
 =?us-ascii?Q?PgRt7LmXWXVbeq39N2wMUdVIpR5TWGm56uMPw+9g+up/8i4H5Uzhy2lFRcxB?=
 =?us-ascii?Q?2r2TxAtvTSuw8hd95LW3KihdXkhXWDqhjmJej3JnV7ZxySHw7hZ1QV29G04X?=
 =?us-ascii?Q?37Ab+Kz40DggRJe3JFEE5fznrK/B01z0ywHaUuRL0DkxTO2+D4FtLz7bpDF2?=
 =?us-ascii?Q?W1ZajOv3vEed2xeeNkzvPwXPK51BrH1JNlnLfRPvUYwiRRV2b3wIVYg8jOCR?=
 =?us-ascii?Q?8svKABGuA4NlDLzruPTEmJGsEIDlQdhBRtp8EPG1Q7dXHpbWSbljvUIFORpR?=
 =?us-ascii?Q?oTCSqMtIxyuE6KjwjFAu+eeKxk4GYnCy/V5G15ylkejzVtEW5KS6aOz7s97J?=
 =?us-ascii?Q?RpE65bkqFc2SYKHB2kusuI0+xGoaZTY2Rel6mHcyAfNUZsN+vAmLRn2CKVuA?=
 =?us-ascii?Q?gZNMOD7Grhp5U9Dr0kG3HrJcEhg450E7up1Ka+RoO/BS5wWloa0QLSPs7M9T?=
 =?us-ascii?Q?mN+b93bNy6cZgNsotQ7OppvCfi1nnCrYzB6K/4pjW7xqnyWqvsSVgF8dnbft?=
 =?us-ascii?Q?tp01klPaJjTNQt3kFgUfMJY3fPdLpaKSUN1AEa4yQx3kraBWDSZH3TvDya+X?=
 =?us-ascii?Q?gNFkW1RA8kYEBFidudp0jmi0CJGdnhT+eoimcn1GGEVQu6ueTY8i1WxMBUNM?=
 =?us-ascii?Q?ERGNK8IiuYTwKnG1bLR3kiTXmR8Y8MSd54jov4bAVUMqIDQx2hia7rozajNt?=
 =?us-ascii?Q?8LZAMAYd8JYxZN9N5rvbx9Dq/HFgHvqN3ryQ/t/UPio5IKSWErO9mZYXCvcR?=
 =?us-ascii?Q?zcyOY+TqTPv0A91zqerHOcF9bidteeaMnLAc15FAFu4o9y/zi8ZqVtKDH0N8?=
 =?us-ascii?Q?sFXbeiofhpxfP5db5brYrMNv8PvzaCi4MtaC/Jp1fG/XaHxhsiOnQUq+VTVB?=
 =?us-ascii?Q?7Cq48G8M+PalSPZ1vzCKhN27pQqET0FLdz93HLTpTYjQuvxLwOxUnNDd50JH?=
 =?us-ascii?Q?GISuB6T9iZ4AH9uYaznbbtWgJtFK9ilwGbwbV/AovLoBjuMKp1IOqjs75d3k?=
 =?us-ascii?Q?dSYLkjcNuj0SRLXYhnTsAFOEKCbB6i+4XyrzF98FbHndGOkehq2FXuVmL0EQ?=
 =?us-ascii?Q?maylw6kyC3GhVPfvP5Wnmb8k4h+rx/TsYXzDUk1becmdfGahFoQb8twXsxMb?=
 =?us-ascii?Q?ka582+4VnL32panHNVmPF11oCdzB0svdGu7+SC8/hRDvp3oHMk1WFi36oqQv?=
 =?us-ascii?Q?QQmmhynv0D5Cy4E5hdYX3HK/ncdPbj71WRyXCPBayh0BB3eZto3MDUtOzUDZ?=
 =?us-ascii?Q?F4fltVP66H6k9FSX4J/t7YhsejsHeO9KeIFe49c0+F/7L20j52OPF/6wy07P?=
 =?us-ascii?Q?BrBNA2nOLP5v+2zrdCmx5cwJwXeOjf4ZahVISErvcoC4jKZXCvVhyuMd5qoV?=
 =?us-ascii?Q?Trx5tuyYP131BmxuhV0MJHclxYjQM+UWgFcrCSSzxROS1Yo4CV/7aKtExqJF?=
 =?us-ascii?Q?zj2OLHJ+ILDFOZxLD0RVXPaaThPTwr20AhrTVCIBSw8hv7FcLhrU+7G+7enu?=
 =?us-ascii?Q?NKYX3NNLG0McOKwSHgvEDsQf1hDpLVQUVJ/WK+wNmqW2bHBVPZZlJGZmr3qt?=
 =?us-ascii?Q?1byOtj00fB91p8QrLNk9d/if6tD7+/SfpgRO2Pr/QAf/PUhgourHODLesIId?=
 =?us-ascii?Q?1boxP9wX8PAsRAWCV/FFAxQI7e8ddCo3wiFEiP6v5hpMStbadVC2?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4b4473b-5a92-47ac-efb3-08df59824b22
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:33:45.2762
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OMgI1QIV1FWPFyD1t88/7eML3kQ9y3g0yPiO4iPLVcv37th6UR/dFENLBn2+PMNvyyvuwUuVvxmmjLH8S8cf3bEU6XL94qXtshedoVWpFoRsDGZPO3x5sGyOwnhCR8cx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB402449

struct snd_soc_card will be capsuled soon, its member will not be
able to access from non soc-card.c.

Move snd_soc_card_{set/get}_drvdata() to soc-card.c

Because it is not drvdata, the naming is confusable.
Let's rename it to priv instead.

It renames function name
	- snd_soc_card_{set/get}_drvdata()
	+ snd_soc_card_{set/to}_priv()

Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 include/sound/soc-card.h                      | 18 ++++------
 include/sound/soc.h                           |  2 +-
 sound/soc/amd/acp/acp-legacy-mach.c           |  7 ++--
 sound/soc/amd/acp/acp-mach-common.c           | 35 ++++++++++---------
 sound/soc/amd/acp/acp-mach.h                  |  2 +-
 sound/soc/amd/acp/acp-sof-mach.c              |  4 +--
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c |  2 +-
 sound/soc/atmel/sam9x5_wm8731.c               |  2 +-
 sound/soc/samsung/bells.c                     | 12 +++----
 sound/soc/soc-card.c                          | 11 ++++++
 10 files changed, 51 insertions(+), 44 deletions(-)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index a4452009d414a..0a681c115edce 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -85,18 +85,6 @@ static inline int snd_soc_card_get_pci_ssid(struct snd_soc_card *card,
 }
 #endif /* CONFIG_PCI */
 
-/* device driver data */
-static inline void snd_soc_card_set_drvdata(struct snd_soc_card *card,
-					    void *data)
-{
-	card->drvdata = data;
-}
-
-static inline void *snd_soc_card_get_drvdata(struct snd_soc_card *card)
-{
-	return card->drvdata;
-}
-
 static inline
 struct snd_soc_dai *snd_soc_card_get_codec_dai(struct snd_soc_card *card,
 					       const char *dai_name)
@@ -118,5 +106,11 @@ void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
+void *snd_soc_card_to_priv(struct snd_soc_card *card);
+void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
+
+/* REMOVE ME */
+#define snd_soc_card_set_drvdata	snd_soc_card_set_priv
+#define snd_soc_card_get_drvdata	snd_soc_card_to_priv
 
 #endif /* __SOC_CARD_H */
diff --git a/include/sound/soc.h b/include/sound/soc.h
index a6439871c229e..bdd9085b213a3 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1063,7 +1063,7 @@ struct snd_soc_card {
 	unsigned int component_chaining:1;
 	struct device *devres_dev;
 
-	void *drvdata;
+	void *priv;
 };
 #define for_each_card_prelinks(card, i, link)				\
 	for ((i) = 0;							\
diff --git a/sound/soc/amd/acp/acp-legacy-mach.c b/sound/soc/amd/acp/acp-legacy-mach.c
index 731608c4c0bc2..064e24760ce00 100644
--- a/sound/soc/amd/acp/acp-legacy-mach.c
+++ b/sound/soc/amd/acp/acp-legacy-mach.c
@@ -139,14 +139,15 @@ static int acp_asoc_probe(struct platform_device *pdev)
 		goto out;
 	}
 
-	card->drvdata = (struct acp_card_drvdata *)pdev->id_entry->driver_data;
-	acp_card_drvdata = card->drvdata;
+	acp_card_drvdata = (struct acp_card_drvdata *)pdev->id_entry->driver_data;
 	acp_card_drvdata->acpi_mach = (struct snd_soc_acpi_mach *)pdev->dev.platform_data;
+
+	snd_soc_card_set_priv(card, acp_card_drvdata);
 	card->dev = dev;
 	card->owner = THIS_MODULE;
 	card->name = pdev->id_entry->name;
 
-	acp_asoc_init_ops(card->drvdata);
+	acp_asoc_init_ops(acp_card_drvdata);
 
 	/* If widgets and controls are not set in specific callback,
 	 * they will be added per-codec in acp-mach-common.c
diff --git a/sound/soc/amd/acp/acp-mach-common.c b/sound/soc/amd/acp/acp-mach-common.c
index 529f792e27c3c..3c89436c0c0b7 100644
--- a/sound/soc/amd/acp/acp-mach-common.c
+++ b/sound/soc/amd/acp/acp-mach-common.c
@@ -124,7 +124,7 @@ static int acp_card_rt5682_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_component *component = codec_dai->component;
 	int ret;
@@ -187,7 +187,7 @@ static int acp_card_hs_startup(struct snd_pcm_substream *substream)
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	int ret;
 	unsigned int fmt;
@@ -221,7 +221,7 @@ static void acp_card_shutdown(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 
 	if (!drvdata->soc_mclk)
 		clk_disable_unprepare(drvdata->wclk);
@@ -232,7 +232,7 @@ static int acp_card_rt5682_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int ret;
@@ -371,7 +371,7 @@ static int acp_card_rt5682s_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_component *component = codec_dai->component;
 	int ret;
@@ -436,7 +436,7 @@ static int acp_card_rt5682s_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = substream->private_data;
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int ret;
@@ -601,7 +601,7 @@ static int acp_card_rt1019_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret;
 
 	if (drvdata->amp_codec_id != RT1019)
@@ -630,7 +630,7 @@ static int acp_card_rt1019_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = substream->private_data;
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai;
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int i, ret = 0;
@@ -767,7 +767,7 @@ static int acp_card_maxim_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret;
 
 	if (drvdata->amp_codec_id != MAX98360A)
@@ -796,7 +796,7 @@ static int acp_card_maxim_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = substream->private_data;
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	unsigned int fmt, srate, ch, format;
 	int ret;
@@ -904,7 +904,7 @@ static int acp_card_max98388_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret;
 
 	if (drvdata->amp_codec_id != MAX98388)
@@ -984,7 +984,7 @@ static int acp_card_nau8825_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_component *component = codec_dai->component;
 	int ret;
@@ -1039,7 +1039,7 @@ static int acp_nau8825_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	int ret;
@@ -1263,7 +1263,7 @@ static int acp_nau8821_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_card *card = rtd->card;
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	int ret;
 	unsigned int fmt;
@@ -1359,7 +1359,7 @@ static int acp_rtk_set_bias_level(struct snd_soc_card *card,
 				  enum snd_soc_bias_level level)
 {
 	struct snd_soc_component *component = snd_soc_dapm_to_component(dapm);
-	struct acp_card_drvdata *drvdata = card->drvdata;
+	struct acp_card_drvdata *drvdata = snd_soc_card_to_priv(card);
 	int ret = 0;
 
 	if (!component)
@@ -1402,8 +1402,9 @@ int acp_sofdsp_dai_links_create(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *links;
 	struct device *dev = card->dev;
-	struct acp_card_drvdata *drv_data = card->drvdata;
+	struct acp_card_drvdata *drv_data = snd_soc_card_to_priv(card);
 	const struct dmi_system_id *dmi_id = dmi_first_match(acp_quirk_table);
+
 	int i = 0, num_links = 0;
 
 	if (drv_data->hs_cpu_id)
@@ -1612,7 +1613,7 @@ int acp_legacy_dai_links_create(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *links;
 	struct device *dev = card->dev;
-	struct acp_card_drvdata *drv_data = card->drvdata;
+	struct acp_card_drvdata *drv_data = snd_soc_card_to_priv(card);
 	int i = 0, num_links = 0;
 	int rc;
 
diff --git a/sound/soc/amd/acp/acp-mach.h b/sound/soc/amd/acp/acp-mach.h
index 7177d3fd96192..db7cc20b262f4 100644
--- a/sound/soc/amd/acp/acp-mach.h
+++ b/sound/soc/amd/acp/acp-mach.h
@@ -24,7 +24,7 @@
 
 #define ACP_OPS(priv, cb)	((priv)->ops.cb)
 
-#define acp_get_drvdata(card) ((struct acp_card_drvdata *)(card)->drvdata)
+#define acp_get_drvdata(card)	((struct acp_card_drvdata *)snd_soc_card_to_priv(card))
 
 /* List of DMI quirks - check acp-mach-common.c for usage. */
 #define QUIRK_TDM_MODE_ENABLE 1
diff --git a/sound/soc/amd/acp/acp-sof-mach.c b/sound/soc/amd/acp/acp-sof-mach.c
index 1e80294ce3231..bebf9aa97a998 100644
--- a/sound/soc/amd/acp/acp-sof-mach.c
+++ b/sound/soc/amd/acp/acp-sof-mach.c
@@ -105,10 +105,10 @@ static int acp_sof_probe(struct platform_device *pdev)
 	card->dev = dev;
 	card->owner = THIS_MODULE;
 	card->name = pdev->id_entry->name;
-	card->drvdata = (struct acp_card_drvdata *)pdev->id_entry->driver_data;
+	snd_soc_card_set_priv(card, (void *)pdev->id_entry->driver_data);
 	/* Widgets and controls added per-codec in acp-mach-common.c */
 
-	acp_card_drvdata = card->drvdata;
+	acp_card_drvdata = snd_soc_card_to_priv(card);
 	dmi_id = dmi_first_match(acp_quirk_table);
 	if (dmi_id && dmi_id->driver_data == (void *)QUIRK_TDM_MODE_ENABLE)
 		acp_card_drvdata->tdm_mode = dmi_id->driver_data;
diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index d0ba8418252b9..63803ae033473 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -434,7 +434,7 @@ static int acp3x_es83xx_probe(struct snd_soc_card *card)
 		struct acpi_device *adev;
 		struct device *codec_dev;
 
-		acp_drvdata = (struct acp_card_drvdata *)card->drvdata;
+		acp_drvdata = snd_soc_card_to_priv(card);
 
 		dev_info(dev, "matched DMI table with this system, trying to register sound card\n");
 
diff --git a/sound/soc/atmel/sam9x5_wm8731.c b/sound/soc/atmel/sam9x5_wm8731.c
index 9d168f408faba..1ba7ea712b486 100644
--- a/sound/soc/atmel/sam9x5_wm8731.c
+++ b/sound/soc/atmel/sam9x5_wm8731.c
@@ -178,7 +178,7 @@ static int sam9x5_wm8731_driver_probe(struct platform_device *pdev)
 static void sam9x5_wm8731_driver_remove(struct platform_device *pdev)
 {
 	struct snd_soc_card *card = platform_get_drvdata(pdev);
-	struct sam9x5_drvdata *priv = card->drvdata;
+	struct sam9x5_drvdata *priv = snd_soc_card_to_priv(card);
 
 	atmel_ssc_put_audio(priv->ssc_id);
 }
diff --git a/sound/soc/samsung/bells.c b/sound/soc/samsung/bells.c
index fc4963d3b99bf..c0c5b8edc795a 100644
--- a/sound/soc/samsung/bells.c
+++ b/sound/soc/samsung/bells.c
@@ -55,7 +55,7 @@ static int bells_set_bias_level(struct snd_soc_card *card,
 	struct snd_soc_pcm_runtime *rtd;
 	struct snd_soc_dai *codec_dai;
 	struct snd_soc_component *component;
-	struct bells_drvdata *bells = card->drvdata;
+	struct bells_drvdata *bells = snd_soc_card_to_priv(card);
 	int ret;
 
 	rtd = snd_soc_get_pcm_runtime(card, &card->dai_link[DAI_DSP_CODEC]);
@@ -101,7 +101,7 @@ static int bells_set_bias_level_post(struct snd_soc_card *card,
 	struct snd_soc_pcm_runtime *rtd;
 	struct snd_soc_dai *codec_dai;
 	struct snd_soc_component *component;
-	struct bells_drvdata *bells = card->drvdata;
+	struct bells_drvdata *bells = snd_soc_card_to_priv(card);
 	int ret;
 
 	rtd = snd_soc_get_pcm_runtime(card, &card->dai_link[DAI_DSP_CODEC]);
@@ -138,7 +138,7 @@ static int bells_set_bias_level_post(struct snd_soc_card *card,
 
 static int bells_late_probe(struct snd_soc_card *card)
 {
-	struct bells_drvdata *bells = card->drvdata;
+	struct bells_drvdata *bells = snd_soc_card_to_priv(card);
 	struct snd_soc_pcm_runtime *rtd;
 	struct snd_soc_component *wm0010;
 	struct snd_soc_component *component;
@@ -422,7 +422,7 @@ static struct snd_soc_card bells_cards[] = {
 		.set_bias_level = bells_set_bias_level,
 		.set_bias_level_post = bells_set_bias_level_post,
 
-		.drvdata = &wm2200_drvdata,
+		.priv = &wm2200_drvdata,
 	},
 	{
 		.name = "Bells WM5102",
@@ -442,7 +442,7 @@ static struct snd_soc_card bells_cards[] = {
 		.set_bias_level = bells_set_bias_level,
 		.set_bias_level_post = bells_set_bias_level_post,
 
-		.drvdata = &wm5102_drvdata,
+		.priv = &wm5102_drvdata,
 	},
 	{
 		.name = "Bells WM5110",
@@ -462,7 +462,7 @@ static struct snd_soc_card bells_cards[] = {
 		.set_bias_level = bells_set_bias_level,
 		.set_bias_level_post = bells_set_bias_level_post,
 
-		.drvdata = &wm5110_drvdata,
+		.priv = &wm5110_drvdata,
 	},
 };
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 7b61ff2b14fd1..1c2665801b752 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -33,6 +33,17 @@ struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_to_dapm);
 
+void snd_soc_card_set_priv(struct snd_soc_card *card, void *data)
+{
+	card->priv = data;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_set_priv);
+
+void *snd_soc_card_to_priv(struct snd_soc_card *card)
+{
+	return card->priv;
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_to_priv);
 
 #ifdef CONFIG_DEBUG_FS
 static void snd_soc_card_debugfs_init(struct snd_soc_card *card)
-- 
2.53.0

