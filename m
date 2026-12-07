Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652984;
	b=TwlJUDHanMFKP4lo/AC3K/+7twIT90mNrEoJAjFp5SCAYGuFfS2dhbMQbd0iFgHXMavo
	 9vGHEKYSIFVAaEXXfK0qZUcskxMN9roOgjLZPmVlYixG0W4YIga4FiVFVRNO3I/+z3pYR
	 1g38gsMwZ8LHieacdiRS6UzfRR4+YcrHesCWVI3xsfJaaepVQ8wb7nUXAE8iNfi3ziKTX
	 yMa0gR5KmYnfmKOCb/47MjYyNY59za6UWgoAyKQgvta1hjXN4ox68E+f4DFs1nToVGdkg
	 o0q/3pjKGVAVfN9Hd/F8CBxc+bQ1feo/BpO42xJUD11J1BRM45I0jDd5+dmQ/qqjQuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=yswoGMBpKOQ2iVPWprJQX0CucaGoI4e/YHYLqc/WprI=;
	b=5bWNDptALO/VdC/yALbVSaVgeNUlQrY6Khbyq7ELd+D2g3hOOilbv4sxzEmF2Zc5Nk4L
	 5f+rkoNvIpIxQ2mEIfpNWfJKvNnjyWvA6GLXo+alSznsxXVkTD2pJm1naFBl49dhgZXSh
	 1P64TuyFVGtXNmN7IxSmREf5zH8aWqTUbqpH/eniMID7Z8XR8FxvOVi9glHRG90Icda0m
	 tLE46/Z7XpvDE8oAlVxz/VFfFjPBefAcvha4+1z1+WrEBEI0dpJSpXtynljWk/B5rr0ui
	 SfUatwzb6TJpgzfw8LCEsmGlPI8Bjr+6H7BKrArqXb6JtbmOFLp0em4QGVxuwSMqqsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=hjnUAUl5;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=tCvBsFE+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22273606A31F;
	Mon,  7 Dec 2026 14:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22273606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=hjnUAUl5;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=tCvBsFE+
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7DUDEq285951;
	Mon, 7 Dec 2026 08:14:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=yswoGMBpKOQ2iVPWpr
	JQX0CucaGoI4e/YHYLqc/WprI=; b=hjnUAUl5JKol6iR8F1rO1goJLlU1wbJkkd
	7evnopDod5bKRQaT8E5Zrmq665uGPMQFV0rrnM4DDJF3XUoxPA7WH2/1tBoDpnah
	4/ZfMQ2SLY6iTJ9PDMCRVjUnPGWP6jHGSABUIge1H/Bv2fVw7nG1FylDTQG1NiRv
	E0dyHeFA2u5rxi5f5LlMbZBg2y+bgJnzSCmvN2nlZ970dt+HtUnlCzQxX2xk/9RN
	Y6JzBqgH351aNdSjB9EKmnY2UtTd3G8bF7G+aJs88ZBX+1krPaE24p0eqJyRQ40w
	8mczVgzxxMFgNJv5r1Mnm8CxtCOUcREvga/kGUJPn9X/G6LTTA4g==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020095.outbound.protection.outlook.com [52.101.85.95])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jcgwb29q2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:14:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a5oxy1Iarsq5XNxWxreJ4o7V7uzjWG00laMkgCjoDimks/rm7EoVrZAFcxY4t02M6Fb0cEusjFqFfhUQMNhO1hv4yx4aTRy87OfqFxFxuzxT4FafUPzqwnzJ6gcxhKEkkrRb3sHpWMftKyCiTnN0OuByEpw8wWvW7ZwjajLTglIeHpNvqrv5OzCDAWAck+k6Pq6i0nngPymXt37MCWfo0SAux8U3OUUmgfK7c4sCNssU/eZTyLgC6HMR7kKuG1cVW2OW/Wa0fR0EVsMGvUP+CTUcOk74phChAqNQESm4iESjJytx9X/aJYBlGW5CZYk2zhSTBo98WJ0KAzd0frFOEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yswoGMBpKOQ2iVPWprJQX0CucaGoI4e/YHYLqc/WprI=;
 b=X0RrI7FLlKT7qGX0E5eCmTq/ZO1D6zwlzEC4A2KKQJXShEJzuIsoLFI47aeQJ4AayyNY2by9eStxIMB3RBFDkTD+9hMHd1tiY4JLEaH3BZo31EomHvpEXdZhgVI7UDCx0awtd1WEaTTv1Mk31HW4yPmfKkW+mXdNOmLztogusawyMDd31bOkp71OEkUbudrl9ZYfsgKRewv28KN/H6GFcxVYhDYkSdUkW6pKnAXRY0rSEEp2tmws0HBoJpbG8Aie+rPfL0cmCc7oogkL1e+tC6Q0An/m/aO6Z8ILu1j/973opCsFINsEHcSupSK/Ausk87A68gQN/5pg9sIryTfm0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=arndb.de
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yswoGMBpKOQ2iVPWprJQX0CucaGoI4e/YHYLqc/WprI=;
 b=tCvBsFE+ggesxrUySFT87sl/2/p6bjDgK6rDrSagNI+WTRuJhF+zG56bM7gAZltq/taQK97+A+Pr7Lov0Y1A4jJnVOjThZzKOo77emsbwOX14FpAxvZiWFfA2xbYK2CwlihujhTMd/wuOqWMtNaByiahkk0QJjIWt1hlqhKAT4Y=
Received: from DS7P220CA0060.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:224::25) by
 DS0PR19MB6549.namprd19.prod.outlook.com (2603:10b6:8:c5::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 13:53:27 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:8:224:cafe::83) by DS7P220CA0060.outlook.office365.com
 (2603:10b6:8:224::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS4PEPF000001C5.mail.protection.outlook.com (10.167.23.171) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.2
 via Frontend Transport; Mon, 7 Dec 2026 13:53:26 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 654A4406540;
	Mon,  7 Dec 2026 13:53:25 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 422D282255C;
	Mon,  7 Dec 2026 13:53:25 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:53:24 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Oder Chiou <oder_chiou@realtek.com>,
        Shengjiu Wang <shengjiu.wang@nxp.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Support Opensource <support.opensource@diasemi.com>,
        Linus Walleij <linusw@kernel.org>,
        Cezary Rojewski <cezary.rojewski@intel.com>,
        Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
        u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>,
        Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
        amade@asmblr.net, Hemanth Selam <hemanth.selam@gmail.com>,
        Chancel Liu <chancel.liu@nxp.com>,
        Kees Cook <kees+treewide@kernel.org>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Myeonghun Pak <mhun512@gmail.com>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Wentao Liang <vulab@iscas.ac.cn>,
        Tristan Madani <tristan@talencesecurity.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Message-ID: <axa6VGIc3g2cXFx/@opensource.cirrus.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-2-phucduc.bui@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207113926.491450-2-phucduc.bui@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|DS0PR19MB6549:EE_
X-MS-Office365-Filtering-Correlation-Id: ac3a8d63-a065-41f3-17ca-08df546977d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|61400799027|23010399003|11063799006|4143699003|16102099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	lGRb6ZrlSoR7tcKGUBWS3ctAB7YgEwg5AdBiKjy1RlkEQXZj6G9pnCBp4GL4hIA+vx3xBVcHxh2TzhOkAlFVHC3mgOVKMiKW1J2LSNCK7nRAFPQ3PiWo7V/34aXcmEPSm25AtpC5aKkYd7Apf1mbu5kk2Y8U/JFHO/cRtr0/9oCd5Ju6vaTAbXJfVehwHd/rW/GyB5J1yzhPeVd2htxND3GcSRVtXzdEEOZZG6cZhPPZ9OPWwb6N1ytq0aEnxzOhLMSDj8vVwffP54ub7TWVTakwL53JdLQib9jb9PZuZO+TjOwsFU411yfPs9vfMkegaaaASvMTXuvl7mzFK0OzPOT2gJ00r5Q9+FDaOlV119+1OHxLLsb7DyUd5FO1E7loTy5chD9JlqSI3sJ9wga5wTMpiDO4EBoX5/rIdY9UynbIUV6tywNDyS53BalZeOy+uCT1wxeoC+Yr3NQhtESknviXcts7yYUfvShkDewcGhSoIQNPHUhze8p+1GlYUPOJNjKOnEgsI0F1r9Ry/dal8pkbzqGmGuvL9/4/hCTia5l5LP5PVYppJ83qD4r9WFJpNePkeQslrH2j8YCpmKkS7NfNJfhTPq7N+KaYcGyCyCgJi0E4GfdAfT005EdHO2tkS6XamF+/nev3Cyn4ybn9zt2J50GAGEbLc/07skzm9BS1Hy2ex7Sy62FYjFdn6MSVGytxyL61RntuXLzCRAm95A==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(61400799027)(23010399003)(11063799006)(4143699003)(16102099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OzebWdb9CqyU/tuwtrudPVOFoJoDiaibJVvBwH+WvtaWcukm8TgWcQHoqYru8qMT0xBjLnKBJa9xvaI6APKtwGP+B1BtMaAZKUypTPD/09L3+n1iLm2QtEiXeooOFnsdeN+MhCFL72jQHayZRBK7IT1Tru+X+lFDE6qI4KmMisD+sjyf6b1HJMlRhWHUuX9kWaIUwdnXc0eqs9FOliF/aLU6JLgzTm2ktQPdmTnYD9gZwbOXxzdXkVt5T5fblCM4acbFIPll3LC0kwCuUaOUBeU7q9RIP+cPXSBbiVaIM5QSokNFtjvpAoyckBDj4ocE8EUSgMvLLkuX42aHZJ2qJjeutdjuL5qHqzI8LO0gIR7W7c6xoeL9J9sz/qFFKayb++j+Fz7sH43JobUB7GWxlVs9VQIM6G15TtYibyaaTZfIWJAqLyMNamJ+TFH/Z2E/
X-Exchange-RoutingPolicyChecked:
	Tl3y1fPQ/q2OercIRvIktyd2RZkl8Hi4UeCdGCYQFetdwS9HJP6JV2x3j/2zoTtO/vs+nBvDJdgarptbcVJvUeoc/z7PTnF2lGx/BjYqVjVFQK6bxns8dSBvXZ89mwMnM9b3xTCh0kk3CAr/3Hb8+zCwZT49pC5NZihtQvDGz4k0GTZGWoEePh3sMsNPFxJ4a127kHXNkt17ds4ar7j8rnPFAhMjjI6kUkDBwA7TL4nz/pdY+8xtRwHvhsetRi6dEh9LaDOF617QJDfpG481j+95CeGvnnVkhU7dWlOwefX8e7Ge9BDeiaB1j3O6LZcjeShhc5hkjZlvccBTsKEuew==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:26.5998
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac3a8d63-a065-41f3-17ca-08df546977d7
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR19MB6549
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NiBTYWx0ZWRfX6aVI0+tXGT6J
 S6TlBYZUSEJRuZuJLWIkftv34op7UItvDto5kpkaAjl5rr2QCA8aAIvngRsWjazJZu6dsx5k+82
 Dyqcp6aeUH584xwJDm8qxNilR6k2FkI=
X-Proofpoint-GUID: flHR9aRR2N-LxO46wtuGYuGRUL8F-hVj
X-Proofpoint-ORIG-GUID: flHR9aRR2N-LxO46wtuGYuGRUL8F-hVj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NiBTYWx0ZWRfX/Q/dPSXSiyM+
 scP+fnFDwQn4/rmVoFM5o6SgyljGvpkSsisP9K0GRJQyfcejERhu1D44G59bjh27uFn/WA7yxd8
 Fz+S0IPdRhrN8TzqDSutQwVORq1t0ne7sm1r5x7Vw3knNH6Mmky/Vjig1gxA5ya2gZbbeRu1Kk7
 KsULx/2eY3XDrIAbSml3HZZaFZ7eW1OBo5t5jskUF6gpboGbbdHUitjqsS28Z5vFAuwdNxqE6q1
 X6LeQQSr7hg11/cepTHQh/Fs6tOb5iTtrdXje0n1dxQ34dWqddZTYmfyMS26MSHeb6pCQAfItT7
 KWV/J9Q/33pdOHfBpE2TFlVQGTndfk+8I5+Klg1j9GR7Nbi0quem8NLHcu+2KKen8PI+E0B1hSr
 K2CDertO6qyDy2GoDJJWJUfQM+qSwD2/XIrt1Vfbe9DcCKwYuBEWt4S9N+qoeIrNjk4QiGi2j0Z
 gPIA1KL4D4YxbU6Eg9Q==
X-Authority-Analysis: v=2.4 cv=UbTE26SN c=1 sm=1 tr=0 ts=6b16bf4e cx=c_pps
 a=ws69a72eWNNXWagsEosLDA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=njX8qtMLI-DdcYzrIb4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Dec 07, 2026 at 06:39:22PM +0700, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Replace pm_runtime_enable() with devm_pm_runtime_enable()
> and remove the redundant remove callback.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
