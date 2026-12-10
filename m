Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913222;
	b=EtX8m3tuptFvI3xgneV4WpNQUFAwV7n4yWFwOgNEtP2Jt68dKcqdLyQwPm/zwAA4eLH/
	 VbI3dWLN1TOCjgs5hWHxv72bhGwu4Fb8fZcDpWuuAHaRHkW/V9qsFTs2S8bosan+ap/Nd
	 uY7Hvtj6Q4Vdz7/WWM1W5h7E5eV+4vYLFF4XCB799nEJcuYpJuSooNfpDKdwB9IiuHhS5
	 t5a54Etxss65urkZqjguFk9gksCYLl3XVl7/67cHkCVT3pKIRt5VOXh8LmHuPe08NxpUn
	 1UBkbVefKp5z43R0qXaAKMtRjiLuNma5VZ7Urgl2m7NmQ5H5/pEb9wil7ofYTWQMd2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913222;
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
	bh=UZns8ekaB/z9o8qcNqZkidJ0bC0J7LfJg+sG+qctCD4=;
	b=ohT6IK488jesA/HlqDZwqVYzC5+B4MIaScbH4GMXWyoN4U3fI52JpnGu6vdjQgZB4+Yz
	 KTShrNUUz7gnPII8lZJIOcD8dHaLGCBxL22VJIsJ9R1tdgvHbu4QlAoCHKIq6Qy00QEd4
	 EDMT4McPtgxKw265UAfrPoQyam39wJgKF2TivwFwgax+fM+IxsvNj2mqF1UGAuc6pa44m
	 7RG5S2O0RdVd8MSfWY+8F95mNf2hltsCvi/+3hu1WdzakkSfMyGKJ4fEb1NFXDFOfkM1p
	 JE+xK6vhdoqQenqqCzDufu1nd0CBKL+EiCxiHUvBJnUvQLGmu1WDye6fjBjlulRBngg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=tUGzdJr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.4
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011004.outbound.protection.outlook.com [52.103.1.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EC5606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=tUGzdJr7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KUZWpaNq5qLrknWMtEP88BpSbaRVVHeNuU4sqJC96phcGHdtutcVPrqpOp6aIF7lnOfIqF5yRqJ3FsLUYcQXiMrVz+okqBn2x9P7bZeh5JFShF1gCswOTN7/wRgryS1cSvccWi9/cjCTFc3LuXgjBsXpfjOHPOEe0V9zvZS73Pv/i7aqYC8M931G3jyqADUqNn7xS+PCmm0kXmtK6SCtzOgfqGkPEafjIh2T0jiBGej/MNkZsT4pneLbze2cU8nAYAoFwKKUdnie5tarK5YXLTEp1nITorAQ/IM0aVTrLXUX7yjshzV1UdjoNqJ9UI8jPud/PU6fD+fcB30kM58iIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UZns8ekaB/z9o8qcNqZkidJ0bC0J7LfJg+sG+qctCD4=;
 b=WQaPTlLswRPsl+xhkf6EFDfUJ4c/ETastipp2tBKKh+11iBecugxgCg+uA5o1+tAm4Zkk2jwXlw+YKKV0RjL9u27+1z7HvxDY7MAiJfkUDV4lHIOfzBs3RuzK1DUV/3PPEYNXlAJoE7udK8pdVqwHNYybmqbjqqr4AqgqxBQP8KSDMYYaS9b2xDeMmH+WyQTJwyy5GnJHX7HrVzMQY3kSM8XW670BuyDncyEpeVe9MDEjPQNYZ7zIIu/1j2d9eR1UOVKClTidjG7sMAzR7LPFsCm/qxVGB67654FxyUZKl0QxPNpPrkxQlefyOcZpV9ApeTs3HuqC0moNPtNdVJYjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UZns8ekaB/z9o8qcNqZkidJ0bC0J7LfJg+sG+qctCD4=;
 b=tUGzdJr72FzUBkengKrHhR20wo7pU56UmXJb8B30gpG9c+hE2zkDNbTqL3TKDxrkssf2pINm6BcSYdXNr6xw9B7j1BzSJI1O/pxKErxdy8BePtxS0EgFsk70yUuVN9/wPyNh52EGSgSg4rExQvjQpMepj0PvyiprQhMtcJXa9B1D77ZWWtJ1tlIJ0P8u7nO1/dsV79wRd8EuvicBVXA8xDxUf9MJdEEwnw7IGl6l58iH8QRyU1gkCP9pozeQ2r/EhEOT5EC8F/qIOGwCheMJvtt/BHGj9JU84/q7OQpysWPtoBOnYnFIdNE9EcIrThCkZ8hwmQjCvOUg8Ug8lVSeoQ==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by MN2PR19MB3887.namprd19.prod.outlook.com (2603:10b6:208:1ee::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:33:39 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:33:39 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Marco Giunta <marco_giunta@outlook.it>
Subject: [PATCH RESEND 3/6] ASoC: aw88166: fix error checks in aw_dev_fw_crc_check()
Date: Thu, 10 Dec 2026 15:33:18 +0100
Message-ID:
 <SN6PR19MB23030601B3705BB654636CFBFC542@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <SN6PR19MB2303B5BC9B588D646E568507FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0015.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::9) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261210143321.36412-3-marco_giunta@outlook.it>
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
X-MS-Office365-Filtering-Correlation-Id: c61320db-4aad-470a-96a3-08df56ca94f6
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|12121999013|15080799012|23021999003|41001999006|8060799015|19110799012|25010399006|51005399006|260925184616899003|24021099003|55001999006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?a9rjQ7kxHsxcJQi2yNlkc6wOFCiMRvfNB/ZQqwsQ3IFCk6X/n8elvDao5XWC?=
 =?us-ascii?Q?TlkF9tqZu5tsM2LTeP6Hl5nIyFpfy2AORBZ/bs26EL+X/2v32YvpyoajcuPU?=
 =?us-ascii?Q?mzKUx+UCzxdRlJAai5aQ7LvWJfY6DzEKiCC1OuHan6qbElRKKO63oacB6OpB?=
 =?us-ascii?Q?cM7cUEu/NGWUE68D0Bh9LFhckzcUuzar1oW/rGnS2EAuTyFzalVfJfV/vPNL?=
 =?us-ascii?Q?5LIB+y5TlLF3JvJfsSvXd3/s5hwo/fuJf0b1C41GbsByfw2iC9YlSmYtn73f?=
 =?us-ascii?Q?maCVBp3fIMWu18m3A8xRWsxqm5TV87eCh67LTdS8+pkoII7T/N1piEzgGL7f?=
 =?us-ascii?Q?TbPoy/VLJjT+z6I5s+UoWHZon5gLEzvYjNfigw4B2K6jIaujJqGr5eU50D7M?=
 =?us-ascii?Q?+xbZ08tMJj1XifwkYHo0cJDyVMxTZFEoKd1rsMAAeRR18YBHuhthWsiVNaU6?=
 =?us-ascii?Q?meWIbw60lXMZ7T2TY0xVQYOcRfqtdxqEIJ1vXvydSeeCOp/BBlKjT/Wh1Pih?=
 =?us-ascii?Q?BH2Y5kunulhl1SdGQh/qOLh/rwzJzaVKimpYsQTOfFg6HZv/DGJRVrrOg86G?=
 =?us-ascii?Q?RPF6BqayDNwj0bcad4dODegyW8FZXVVDAdAIMS31egEGFO1FaDNNCwz5hDij?=
 =?us-ascii?Q?Fs2waeTnn7yP0dn8/uJBTYqIJODb2eomj0qypscgu/QLePccdiNtD7g30xKz?=
 =?us-ascii?Q?337CWPChz1417KHRfDJO6bYGAm3NVmUs1B0sBJL+so9gqj+bohD1H88DqMCq?=
 =?us-ascii?Q?ltdCRs2uDVXVCaGY4813UxHGh2cFwXmkg+Xc16iDJKWU4QzqBR0Z+9B4QPFY?=
 =?us-ascii?Q?xNJShCoD2HEHVVOJuOVQ0hOXdbmkq2q7kdH1DcPu8l0bcHwK7WXrQIYH7MfL?=
 =?us-ascii?Q?OAeS/U5PsT1mJwjJv9n2DyOqlgbSAPVURQr3WzZaq9g7xSwBBWVnrYNuo9mC?=
 =?us-ascii?Q?72BQ6eKbDVz5igkPeJ6L8uoZx2w7XlJGC6YZe9L5B/4FXF7W5dGMOImXIdXY?=
 =?us-ascii?Q?isEgbnhH5hNuCq+Sx7RrMxIDj+eVNikXTS5jKRP95JjO40dsOHa8KZ8Vfht5?=
 =?us-ascii?Q?WD1RuTyz?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aYSIuYBEmqBrvA/9ZgjoOUF4FgBiI8dGtmmG8AJWSKAjEUUAqB8CakTBPz0F?=
 =?us-ascii?Q?E2bRkOs6kyyrBq/zgHbOgOOVmK1IWXIJYn8xQsQLXGnamrMfIH5SLx3SE3kf?=
 =?us-ascii?Q?mvzkcnUKcFIeN0nE5vd4H+4IujiQfsCV8attMvF9+qKuq7ftVnLAy2QrrC0L?=
 =?us-ascii?Q?OYNqQMIMxYTtdDPHojOR4TKXsNCmNAbyctLoHtxRuHeDl+lXp2VgUpWf57W+?=
 =?us-ascii?Q?yUPZ8yhoG2houGif1XfOu7ke5SMmEESxhzvRVjWQY5OBnF+xwPH9uTLUey7Z?=
 =?us-ascii?Q?rc1TFitigVJy8aBo5T7IJqkv+zi6iHZFjf4g5XY2TISk7cfsoh7D1qoobpMb?=
 =?us-ascii?Q?krIuHbYP6aB0/39WEWj47eFsgvQdv7j+spgrmGpoIbW5LDf7pemNyqPDaVh/?=
 =?us-ascii?Q?MmIvD5o2jcczonCNRVX7z4J3FhttizfxcWrBiCXw+aINM4fmLB0jTQYZImHq?=
 =?us-ascii?Q?ZK2t3N6rGqDu8cjregLelVtFPBmHvmprFeA15OYit1vtQU3Qe132PcwQJoaP?=
 =?us-ascii?Q?QuOJFUSSzH6WpUC8QGmpgqT7gws0bdhtO1QxaCW/k3MVYD8fd3Bstp4sQx2H?=
 =?us-ascii?Q?YQ6I/4GBVCEcO/GYSCoVyCIgmdqhFAM4zW0biB1jbslJgW+llIprsZvLc3YB?=
 =?us-ascii?Q?GA1Bd3FzK42L75U3QbBC/1SZoubgNPmMCEjE+td+y0N81+3kSSMUb2nEA1wN?=
 =?us-ascii?Q?Z2c05EfHmyjMSvMaJDRsfeGrspoVL4iBGLHAjGzeXnqxTdMnhoPqaJUgTcgA?=
 =?us-ascii?Q?/59uS5bgNzeiOx1NmyA8pA9+KnK1icBsG4sme4Q3ko794dPcbmDZaqB/qIkQ?=
 =?us-ascii?Q?N6NEAGuZP/21iYkTgpNAdL1gNYDAMghdPwrNSJwWS7fyC+RF5gwr/OR06O1F?=
 =?us-ascii?Q?ltf5wLoC3CPqpF4NkqP8aEEIus78cEM8ZTu72Q3T2C80n/Ees2aQ26CVPsm7?=
 =?us-ascii?Q?xiyvVrnR4VH2CuVdcqtc/9ISbTe7o/Igy0n0cI7y0Y1J1SGWSptUvK48a8pY?=
 =?us-ascii?Q?4YTjUHYxRJJvqLe2H/Bz6VkPrv3F6NnufFX0D6l8+cdXOCsiYTS66muyfL7o?=
 =?us-ascii?Q?OR2moSDm58Lk0ytbDojR+LrCThQdCDW+NSrWT6ScB6ldIfKoPoNCduVQGfMZ?=
 =?us-ascii?Q?0I9b8u0Ik1V3RD2A9Lws8y7w1R3uYNIUHP549v/l5arXZChaqSXFCO2ecrTZ?=
 =?us-ascii?Q?1yRQniyjEXdUQQnfue1Z6spB83/PWBHpbiRzA25NCdCI9VvZ8b6kStl0mAbV?=
 =?us-ascii?Q?zpb2gxgBHBLnCJBYAP+FDoYptn8GND6wPdtyyQApHEHYjZ3olqJHcfrAJsKi?=
 =?us-ascii?Q?FH5v1C1qd5EkXe5qkCjjuOfBDZj978N6MvQ9Hs60F24XBx2clodr4WiRwatP?=
 =?us-ascii?Q?fe7ZI3O/3bV+Stabzh+a7GvbxvZ+?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c61320db-4aad-470a-96a3-08df56ca94f6
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:33:39.7092
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3887

aw_dev_fw_crc_check() does not store the return value of the regmap_read()
of the CRC result, so the error check after it tests the earlier
regmap_update_bits() call instead. A failed read therefore goes unnoticed,
and the CRC result is taken from an uninitialized variable.

Store the return value of the read, and check the regmap_update_bits()
call immediately, before sleeping and reading the result, as the aw883xx
vendor driver does.

Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
---
 sound/soc/codecs/aw88166.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index b3d11e1b5d67..5e891bf99bff 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -461,11 +461,13 @@ static int aw_dev_fw_crc_check(struct aw_device *aw_dev)
 	/* enable fw crc check */
 	ret = regmap_update_bits(aw_dev->regmap, AW88166_CRCCTRL_REG,
 		~AW88166_CRC_CODE_EN_MASK, AW88166_CRC_CODE_EN_ENABLE_VALUE);
+	if (ret)
+		return ret;
 
 	usleep_range(AW88166_2000_US, AW88166_2000_US + 10);
 
 	/* read crc check result */
-	regmap_read(aw_dev->regmap, AW88166_HAGCST_REG, &reg_val);
+	ret = regmap_read(aw_dev->regmap, AW88166_HAGCST_REG, &reg_val);
 	if (ret)
 		return ret;
 
-- 
2.56.1

