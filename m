Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913225;
	b=RKNMa0i/5UL7CxSXWZeDDZ6+Ub9pa+krRIGffLg9gTZ6tHmclNo/g3yccuKGIDsmtApU
	 Lwe4DIF1HFE4SZIy8jlFyHY2o5bGfYrd9I7OLvl6+V9mQMf5lacM5oJyjiq+IBogNl4/C
	 sjBmrZbkPIj6mHSOg2Mu0oEE8ZV3Jp69LsIapEdv1UMS+s0Mz1Cp4H8QrX23KLcLYlpfo
	 ut/8wEF9hVuoSVO8OjOMrpPobX/+6Ok7DK3eyj8aTPgtU/0Zy0EQmmvHaitJsgF7pedA5
	 65qum1yk3XSQUI48i1bqXcFHjzpw1vT/zoRRHrCB22JCK3k3D0ylF27RW7i8ar61J0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913225;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=T57u0QFKElkHq4G+vpvNmCnnmT566Sh755Epkdaw9JQ=;
	b=tM3ZP6o58A7MIROz7NZAlYaVqO5zBljleehI4QJeWNObCl+AvlO0yE45PyY5TeoMvvE3
	 ZMVH5QOb2jE7CeI8kx46XoEA/4pBx6yV5IgEuYp4tS4ECLGdQeAYN11Sdk+UJHTaLeZwD
	 qIqUUxp2a20Gpt5cilBetYMgryKIB9sncIeAm947np9JkSaZqFTcwj7pgex00bz5iJDep
	 iQn25iWgEU/SUFcpS83BrjMWpqyrN1eh4dWkM0qytP0T6I8Q9gtzlFy6yoftcOHfG0qOj
	 Q40dI1gDQMWbjjzuuPX7NNx1LDFZDaT5Yg/7wrZK4JPh8BASAJYdZVlPRM1E2ZKMv/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b="IEHD/Z2T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.9
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011009.outbound.protection.outlook.com [52.103.1.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFDF606A325
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFDF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=IEHD/Z2T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNBeEoMZaCDm7CcfTs9NRXU2vv5/JjxPp1QKDXUUjQzzPhREce8BCnSgYIC6EXHNmhIcMEUSJ1l5DYAYL6fv8ApMN8Ex4i/UvzB/qykT1wmjjV0/AUhgS8E8ast66YXVCHpospXIQXYJZPVfPyMqe3ul6mZ5O7Jc+A7JoWJuCK7yN5VxczBNfrl9Vs9mDaaQtxN7gbIwMU1KBNPXfbnaSP3g2LYa+CqlmDfCotHbB2NfOJYB5lHlTCbSqbpz6K1WT11isrsUdb2cGxH6TUfCLZ0d5zN52kiJfudncINPy+4/RUeE/+Z5PmJgRLD+H+oULIpMmhmtVQQbWqvC7ZrIsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T57u0QFKElkHq4G+vpvNmCnnmT566Sh755Epkdaw9JQ=;
 b=TMeOPrLXgyYYkhTmw7uMD1YNnyd3f+Di1BGNLptfMewEK5vTs/d7tkkUJSM2cFJm8XpKuYE2T2zEjKfXn8u/OfamToAmpTJnfvsqe4KLy1Fv5mUh5dFj974J05ogc8bxOOlY6MSfycnrKzm0cRSoQW0VuvRGSvgv651B9xO9MaPj9GUVL/mMuOwav/q2a+DaIk77kQ9URjo7w2SdgUfOxjwK1AqAVRReWXwGHrzlagFYZFIeGDpzEUGdqEwlar5LYKvc+9EIXkhIX/MJJCp+f3yCvHnklQtWToDGAnnOKVqYF0oq2bLVPcbkDAAt5xWrMdNymLywFv3/lnCXzjF6eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T57u0QFKElkHq4G+vpvNmCnnmT566Sh755Epkdaw9JQ=;
 b=IEHD/Z2TwIPSWd1UV97TDT4DzX6azJ/wbKDBueR1kMQiuwRD3aJJj01HBAbYmxa4qJEUmgjVf34fbPaLqRb8gVZCAOr3pSrHWNaz+92XLqjIVpwa0/mSkJb7Nk9VrxGMg8ZvNxPvfneRG3aHR3HexsBs24A9okiokc+JFJUI6JAdASMTxgXC3PVOWW8P3pAnuoZieSbHsC5c2C3+4OIa3lUq+UOsokxlJhG1YosvIwcDzF3Qm/OHX2GFUFSPEzCTEOcjuvFOB+cC7lfvEr/AmAVYpnMJzE2IgtDBhKC2PyRAirTWnMGNXMCEUVZZNB/P70deh7otQKSQryqy8BadQw==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by MN2PR19MB3887.namprd19.prod.outlook.com (2603:10b6:208:1ee::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:33:44 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:33:44 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Marco Giunta <marco_giunta@outlook.it>
Subject: [PATCH RESEND 5/6] ASoC: aw88399: fix the expected value printed in aw_dev_check_sysst() error
Date: Thu, 10 Dec 2026 15:33:20 +0100
Message-ID:
 <SN6PR19MB23033C07DB077FDFEEA04E09FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::9) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210143321.36412-5-marco_giunta@outlook.it>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|MN2PR19MB3887:EE_
X-MS-Office365-Filtering-Correlation-Id: aed8bff9-aecc-475d-881a-08df56ca97af
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|12121999013|15080799012|23021999003|41001999006|8060799015|19110799012|25010399006|51005399006|260925184616899003|24021099003|55001999006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?MGtqsCSjY3Z0oHUeJkY2aR1/q2tu2EkP6nfQAkI8xRJCrqUaJmxC8h1Ufo53?=
 =?us-ascii?Q?gAe3FFGd2gT9vgkM1ariQJ0dnF2D9B0RQ8FGksA5p2Q+9dyKHpEXxsfIruqP?=
 =?us-ascii?Q?ADrJWdO77iAaGQ+eqYe6yw0smfPbeDQ52XyMrVF35WGLScso1FPc51OFgP4Q?=
 =?us-ascii?Q?6oHw0MrOzEhLMseqGnQG5Hvwc4pevQ3ywPGTeuEyrFZWdSgqeSilCxBSgj2M?=
 =?us-ascii?Q?DBpnYNpzFAKQmEjOfKuu0p8u1HBSIWjkehjH1rwMlzEN/2c1T6Z1ZwzGbPXa?=
 =?us-ascii?Q?1TAP6Gjlibw/iWLuHHC903Sw2qjxaa8ZCi0kZyfjo/XDeW6x07YWROOUxNS1?=
 =?us-ascii?Q?QPLhzBCLIRstIZwRs8myLIDsqxj059jQtkOhLNWvtscopmnH2Iq8UpnCjVgC?=
 =?us-ascii?Q?US8yfjNy+fxpEAB31WNCNfTaRcwuWJVsB6rvB0BpNZj1xm6wMUvZU56ExPRx?=
 =?us-ascii?Q?LbQ4iv/gQaKVzBNHSfPRIGtG29pXc9GCrdoQQ1lt6gNvoTTBiqRvcY6IGMBh?=
 =?us-ascii?Q?9n3POP5pBT9xxoD4S3WNK4uTtZz+fzQDrDavJkCr+JQ+vofthVYb4PuPLdoR?=
 =?us-ascii?Q?ifjIjqx5GR6DYw9/JyNtrNeh3r9gV4LAXMXlPa2qaTVsPVgKCBX/AWNlCewC?=
 =?us-ascii?Q?0DJdc0E3IzgfMUe4SE8NZCgVXy4n+YLsxZfN5I1DFd/ecfMMfmoT2QfPDOx0?=
 =?us-ascii?Q?BanSIySyjXRC0KS93y/M53VzjeJjaKngcvh49zAZzZRiMtfPLz1B3aKApaFI?=
 =?us-ascii?Q?gjAkJNm2/5HFyu+9iJ+XI2bJJDT/6PB4OoRUj9R/CEwXgCkgU38bolkG3IbI?=
 =?us-ascii?Q?smBy8FKALdv5NFrcrJYBbmP3gz/My9vsyt35dq95JBgXYuJ3hMRnSZye4S8u?=
 =?us-ascii?Q?A0D2rATmB1JyIV1o0zFWIgBgirtqW4P2yejXQCqXpgOSKa1tEwe4M5Mqp4KS?=
 =?us-ascii?Q?LxI/7AyoL10nHk1PKVndUolDrMCOzvEk5M+RehVEjhvThCumb2mHFhRSgLez?=
 =?us-ascii?Q?zH84/qDqzxdJxTFOTYwYPaJKn7YhwycQxWiqVyDOJdAc/jJK3peR+87W6rmo?=
 =?us-ascii?Q?cvQF+Y+o?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7hOIUxAhvCyIkuYwxm6GIMqYI/8YQklxg/Xe2jJN1FkyKT2rDT2SSjscpEOf?=
 =?us-ascii?Q?i+ecrf03uVEwSOR/ycOfgQVED4AEVDFGfgut2JkZ99UTvuRHBZorf8pPoqt0?=
 =?us-ascii?Q?WvZG4BTnUmbQeuRozMGYt+hRn+Tr7ghkRhkeFnOZab15E8LngjBjgwvxDTrD?=
 =?us-ascii?Q?dlgWHMkGfMvXeyP50VlU4spGQ13GbERdmo8wQBkC3ht8J1Y+PMMAOD3OoNgN?=
 =?us-ascii?Q?8CKZmrZK9aypbxlOdE3kuABeBUl7DdGDhKdL3LeEsCqGFRLkaUChS/8+wlMC?=
 =?us-ascii?Q?Aa3UxdNCVFPHMRWvQZMwfhtTx5dPvXAw9dvXriadlZ1wsmDEvqGajKf1Vpoh?=
 =?us-ascii?Q?zGQdiUK/G6MFmTcDmXUDkmyAxwBqGMBbMRV4e2z6k6zJYvWau+U3gXRRXgTT?=
 =?us-ascii?Q?GCB9XnzyKmQ5xjPl17HMzA11stwp0SU8koe3o4BGKvcZNDMDIUM3JlEUWWvA?=
 =?us-ascii?Q?VD2rSQM54BI68C+y1gxTLDk07a+iFo4VoHPmRVkFHaZthjjRD8slvBN9MZcj?=
 =?us-ascii?Q?PkObFsjUwLlUjC1Hm2iIg83O2DEda5KdO2Cfcx09KCnDswyYhYQxu5L+XrX9?=
 =?us-ascii?Q?Oe53IWoAFbILV8RpCJtwnellF3CRK563FZhdl13Tb51OWaNNVs/Jmy6Sq1gE?=
 =?us-ascii?Q?tmccDL2Y0kBOFebdser+UGSEZm3Hsskt1wT4+TfvLyUu7p47+7manLe/0FmU?=
 =?us-ascii?Q?ARnNtKYrL9LFjVzyQSworlRe5c7/EwFxfJ8vA9ITYOVI8WoMlRh+qFNKh2me?=
 =?us-ascii?Q?5KBLxcnmQsMADpFWv/LT55iWatf47NbwCR8mtA6+GzCttF+AeBTINiBoKjya?=
 =?us-ascii?Q?lQ7dz+kRSmCI1kI0p2UW+BwJtZv1zz8iQHN/sgeAEdjYgYOe1HPV5Yarw0dh?=
 =?us-ascii?Q?jmUfGwwCid19scVCc9HhV39NPu6OHjmV7rI5zYi6YafBLtsNsMNsN8M6fVmQ?=
 =?us-ascii?Q?sTdufEukjQea6wLAFAR6UhhVsm6j0DnhtBakOm5IMZNFroVYzuneMNGapoSs?=
 =?us-ascii?Q?OrMZr4jqC+Zt+WdfyqWODwGHy6GtsjAgSmeeuW0IU0eH4Cfw9cE7EWP7RMFd?=
 =?us-ascii?Q?KuEUOr9hI3d/uJtwT7HjhpjAevUg27LzxlrE0aW1NW75XqagXnJFpFGkWNPM?=
 =?us-ascii?Q?JyiY2r7CIkK39q5NS21DqLuAz67cNgs9Ep7ug6sgfP5yJd7k0FGT0wW5DKPH?=
 =?us-ascii?Q?xscBff0c2YxTpXmGXQW7kEXW60eNDU4WLLDH+ztxrkKaoqixsaE/cEcgLNU8?=
 =?us-ascii?Q?Cz5MfonVKvNMa3Vo5i7Db6aPCrtLDCJNFs9QUyb1NYMgWJ49V+bOFWMiv07i?=
 =?us-ascii?Q?R5YkI7gQGPbHMBwMvpNYQ1kARCcnTDPBslCUjRyWYVnWPTxSgAUYs57Ci+3O?=
 =?us-ascii?Q?RgBM2mfjbPyCWWsW8qvdoarUZ7Yr?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: aed8bff9-aecc-475d-881a-08df56ca97af
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:33:44.0166
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3887

aw_dev_check_sysst() selects the expected system status in check_val
depending on whether the noise gate is enabled
(AW88399_BIT_SYSST_SWS_CHECK vs AW88399_BIT_SYSST_NOSWS_CHECK),
and furthermore removes the boost-finished bit from check_val if an
external power supply is used. The value read from the SYSST register
is then compared against check_val, and the function returns an error if
they don't match.

The error message, however, always prints AW88399_BIT_SYSST_NOSWS_CHECK
as the expected value instead of check_val, so the log is wrong whenever
the two differ.

Fix this discrepancy by printing check_val.

Fixes: 8ade6cc7e261 ("ASoC: codecs: Add aw88399 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
---
 sound/soc/codecs/aw88399-lib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88399-lib.c b/sound/soc/codecs/aw88399-lib.c
index 20e809035107..6a8dbd27676a 100644
--- a/sound/soc/codecs/aw88399-lib.c
+++ b/sound/soc/codecs/aw88399-lib.c
@@ -202,7 +202,7 @@ static int aw_dev_check_sysst(struct aw_device *aw_dev)
 
 		if ((reg_val & (~AW88399_BIT_SYSST_CHECK_MASK) & check_val) != check_val) {
 			dev_err(aw_dev->dev, "check sysst fail, cnt=%d, reg_val=0x%04x, check:0x%x",
-				i, reg_val, AW88399_BIT_SYSST_NOSWS_CHECK);
+				i, reg_val, check_val);
 			usleep_range(AW88399_2000_US, AW88399_2000_US + 10);
 		} else {
 			return 0;
-- 
2.56.1

