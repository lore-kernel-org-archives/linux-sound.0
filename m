Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652414;
	b=XrQqfW+cRaD0CTQ/qR02NJv2E83Q//tvmOuxNErs0g6zRld7V2OlrFSAnWtTAbhd/5LA
	 J2lr/H+9h6ffxRakj+fr/lK9jnWZuINBXtQ4oPoPS5cruS0mNF8XbisQ+L4Car0BeY7W6
	 cvRcXh9Bfv3rauikQeKYw5JUgEZ3EnDPvjy4MSOZ1Tf8+JnRhGcOw4inKoW7vv9t0BWtI
	 OT34mPx6xdK9huZO8u/MICnV92b4VWGpAWYZB5Ht32P0ZXewfNlOGOK5/BvZJaXYLlL9f
	 L54s+gS/pRGZswtRsKw/msvaIAw8PJO/uh2AKoP1192OpSZ92eOWotoFm2M5Aj82tPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652414;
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
	bh=iNvA98qwHvde7BkaXsnVxJY1T0gGv1EZlj21IygD7Bw=;
	b=a0GbMLMCudkrV0iAl2GjoK3cbi05NyiV1wnyymhtOkgxeN3gi1xR6I3+dxCz1I+G2Be5
	 wzA3N0G7f5pd8cu9ygbf7wpKlCg44M/pcOWFbtwzSzFKpUGSVXa8NBjZiNo1DkYr3DCs9
	 mDQL+8HCN21o4A3PUVn+diLb+ZM+ogLons06PlvJmp5muwfhy6MiqZf5ioMindWk+6mid
	 oyMFLRuqjq0mBByRLBMiWz199DIm1j5zSxN5vFMcdUm/EyH/yN4j/cfmjnpxmdNIQTGtY
	 +36kM5bgeWlrGFftMQC4CxnJXOgLBpJfqoMKDylOOoYZ9h9XAkg0KNZ3aV86JjgwHMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RhYJmrEZ;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=gV1ssrGt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BF6606A31F;
	Mon,  7 Dec 2026 14:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RhYJmrEZ;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=gV1ssrGt
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7DUDCF285951;
	Mon, 7 Dec 2026 08:05:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=iNvA98qwHvde7BkaXs
	nVxJY1T0gGv1EZlj21IygD7Bw=; b=RhYJmrEZnkRGlarzwpfp1Tpe3ctySErl64
	feOuMmebdIm35BbyRzFrECEWFzBVpt1p9G7CrnDdoN8Ab69frbUyWqqGgNRgAxvC
	+StUgEh7ouq9TJ1X7nbc8bebYPtxnC7PMqte4TT/ICzFiEzWMQ0mZOfk0DfcGvvU
	A+ccVXyt04uVxnBSqOeY0foXGB3t0zy98tNnvb9325mSmXU+l8BY7Ly0dinPZY0B
	IWUwON1ucKKaWPH+fve571mbWhplDFWqGQUfYOxxC779tUR5+Wpf2NEoStxE2XWR
	sF9NWmzsE5TPdUIHB3bziaJFJsfPSJgAijOfGPFeupg+fKLMoVOg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021124.outbound.protection.outlook.com [40.93.194.124])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jcgwb28s2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:05:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mBC2gPyLFODFwHn0a3C25tFMv97wZKT/EKid3QSKgjdJlKp6y33JRoPT14vgcePbXLwQoKPg6dNxLs4CsL2lxEA4IToZXnU0ORB5saWS7OYc7JOakMQjsTybwkNKIU5Y5/Pm1OBCIUFslmYQ+SUvFPEklyJ1grkCXzl6jGslOoKTMrRsAEPSwNuYHgLMyVsE1RJR73YRnoUcjFbmsK4yof7ytxg/mo6F+We17racJmnFMCcpDXZfIu7/HQ0Z22IerTMEumFnvzTQSaGQW/9S2AqNZVhX8oKDrz8DhwGi9IwU2MnJlFWBztZAKl723BJ1LdPOlNyE8HwkwzUGJGB7wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iNvA98qwHvde7BkaXsnVxJY1T0gGv1EZlj21IygD7Bw=;
 b=o2kz4pSs2ExGPEAkSPnXd0AEahvO1gV3i+nOi69qLk6xytonaD2VohLFC1y8D89KUhSUPkO4z7Y+EL7BFsfSI8zX9KB52Hzt0mNUj4oz+u+XxYBQP7MIxQH8zU2NqwQoagoklNiTTbfVRUWPKLeSOzGyHZkUfAAy92//EOy4F0Gon/WPUcXwSX1i1kgHnkwM6P/tuhru1DOdNip+JN39Grv8fDRRRjsPKBW4FcgoLbJ4iKlhquIwk4Eer+4+LyrmfCbflLsnQER1rPC/Uup212bbaoWOrtaCyrYj1UC1JLdNck1a8CROTM+NjGqHZ1I2qMD6cE5yI+RS3Bhv+BRzKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=arndb.de
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iNvA98qwHvde7BkaXsnVxJY1T0gGv1EZlj21IygD7Bw=;
 b=gV1ssrGtIehuvy8MWMCCcm9epdoZIfnCFqvJ5pADDpWSxnhWTYspw8qb65zEJJ8h7Wj5xidQwWD9I9G7WzWZx0RVBJ5gXVBjHP1bYnBOa+5bOH8HZT+tQ21oP1xXGNHBmf8hbcR9iwN/Ld2VxbrFdkWSqglR9VHskx8z3Ya3vB8=
Received: from CH0PR03CA0264.namprd03.prod.outlook.com (2603:10b6:610:e5::29)
 by IA3PR19MB578527.namprd19.prod.outlook.com (2603:10b6:208:70d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:55:57 +0000
Received: from DSM2EPF0000000F.namprd02.prod.outlook.com
 (2603:10b6:610:e5:cafe::29) by CH0PR03CA0264.outlook.office365.com
 (2603:10b6:610:e5::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:55:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DSM2EPF0000000F.mail.protection.outlook.com (10.167.23.9) with Microsoft SMTP
 Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via
 Frontend Transport; Mon, 7 Dec 2026 13:55:56 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 7BE27406540;
	Mon,  7 Dec 2026 13:55:55 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 5899F82255C;
	Mon,  7 Dec 2026 13:55:55 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:55:54 +0000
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
Subject: Re: [PATCH 2/5] ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
Message-ID: <axa66pNFekOtxKrR@opensource.cirrus.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-3-phucduc.bui@gmail.com>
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
In-Reply-To: <20261207113926.491450-3-phucduc.bui@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000F:EE_|IA3PR19MB578527:EE_
X-MS-Office365-Filtering-Correlation-Id: a7d0d85c-4ba2-4bbf-febd-08df5469d166
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|82310400026|376014|7416014|23010399003|18002099003|16102099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	MRHCff6DJiMm1HPhxso0AuLK5kS7y4x+7Qma5mpXfEMZq0MA8qXwAr3+qn7x0m5smeor1pBa+W4l31xbHvVcqjbb2wMknP9BEmYQ8m0LTP4SD9SUBEevcoHGM2alIl5+eqgtQ1I2grDJlA47EZrmFNH6hA1xHKE96iGPO/9+etBOVIV4HwWqmTMrniEbYGH/YKt4huSr+8+aWmR0OnV5XcCPcJGnaDhDsWp+LvE07QYlk8ZxP4OTrXrFpxG7j6WtiYNK8IiyYYKkLuC6XUBEdb63hXzWNCyy5zKrAEnLlTy8jz77QCft9PI5HR/4yXkXwbfNVHnNauhYY+eAvAUVNXBc30POP4klvFTVtIJqjXhzGOaaxzFM1/sGk7CPLzg/0nbvhw1YACFE6H0ZFLipoM+37WjiC9ImrNhhkuTmeyulk/p3f1IRlOJZSMPi7oFvm3sU+9ufXg3z6/hQB3QVI186beKPkIoONWAYkBod8lc1kfg+ntE/DbOaGDW6pKYz35DZFl0yOxeFif5SbYa27ppAT6o1NFRZlM91Vu2DOWpOIKoMghP/VLZMul9LpX0NzLd26gzyfwDWIgF6ftUmPbuXkKeHfUZ7v+97hkc0TxkKMg4cbCKz1mEAXpJBhblP7Ms+rCC0gM5BGBvPEyrMJ0KTEJ8EMDc6ntT3zGxAKMB6HZrClOty1UR/nUCEXu8R1kHWm7g4YrdNSRIM7FmBxA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(82310400026)(376014)(7416014)(23010399003)(18002099003)(16102099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/Ry0jCQOJdzfUMGD3oToodBdwEePhB8upvwR/Ir6YHXj5GMHlWhGfblJFvTnzyN6Wke3AsJ1Xb8MnE2E7bCM6CDnj0uXoJZd9d6b+s7uJbsYdgrBmjcC528aIu8IqJC7V853x1HvOb1mnm6GYr5iSKHA353kfctT5VIxftvGtI2r/1O4wDjhdRizmOczbF/VDxN/ejXzA++MTLABvFKTCpdlfH/aMiMRhUlflAF9hR6g6i5gwFJHmjb2+1Yjz7PYlvgI2WYGoBxauQ9t13rNz+F0/GiJsnzIrc7uoveyMF4nGz2MDZdJp9F9yNNEhM5pKb3MQrgDm1RF7/vH/Iyd2OJl7dTMQefTG1M+NyPXH+n+uWxz4Q13cgdpL4gF05e+BW6YKh/ML7C3pCOu4QemDv9pJnF6B98m03lmgi/kkTcD281J8ujQVGzYYHtASgxu
X-Exchange-RoutingPolicyChecked:
	dmMAnwBagIyx2z+dyKDd6EfpHKwWvdvfKmxiqJURCMDV8GfjXZidZS6cr6wxDhc3Ywt9j0JCx3HFrJfGRo7iI871ZVOIvogsDkD441N/oZ0ooH+Se/Giv90Et1bEDY+BGovsnJFPq4KoYrRgXhkEiTM5tpvKZLQ48RZEXrwUGjUWbwxomfoSNaDw0Y+HDxDh6F88Y+4u9tB5uzJpFoP4IbqqwRxfHz27ppq6tkGNIMXCOgKyRhjw569cCqrHWf24b8eDbhfFsg0jo0n6p0z9exGyRrv5olyjbWA8GUq104iDKjNYqwg49NwivOGlTAolvvsFvKqX/YSdOlXCTYfwow==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:55:56.8958
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7d0d85c-4ba2-4bbf-febd-08df5469d166
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DSM2EPF0000000F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR19MB578527
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX9ZAiraFUgcY1
 EfGLgQJ6zm43isLDdojoQqdZhRwpxu1KXHOGHQqxLEEHQd39EiAuCnyTCVx8yuRXnBvaaDAqrBd
 6e3gKEqWmI6sv4AjcpioOlRuP8QE6Hw=
X-Proofpoint-GUID: 7fbtrqzSK83fxwFGJzHjUQ-eNb1N4skL
X-Proofpoint-ORIG-GUID: 7fbtrqzSK83fxwFGJzHjUQ-eNb1N4skL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfXwXAKS0EBlU3T
 RubDVxVbYt0qGHAAxAnkyfhNBqILJEUCZjB9g/ifuwUgilZgDkEqeGoZReMTcThZYz+MjbgrN9e
 D1b7iqU3inTh+EeeVHRbiysZG36Kr6hJ3im863uu6yzvSy46/UxWIW5GSKXkdM5OPtg3jd7P3yd
 0hzsoRSclsaPgynZsBPWcHOiA8IcjYGb4/sRx3CwY3vaWjhiu3z2It4aoolIKx26IPoMjWN1S9h
 qvMmanEFNVVbxhwKTDW5atCfGwiHhIFTlf6eAsoERQjR35Zcj8sR1W9v4mp0cCTrFvllIzTRUb7
 mEo3iRhOlojSgS0ZkL8ukpvs23na7pfamY0ul7sw5hsIElBqHAOWJBG9WtSgx1C404LbMuBHxtz
 m56ijf4oNagT9vGFA7ILHfkdzkwys0pCg353IbJMiXLZntoHdgPGLgEb7iPGY+1Bl6lvdn0hwXo
 n2RXyxrE5W463Qc0j+g==
X-Authority-Analysis: v=2.4 cv=UbTE26SN c=1 sm=1 tr=0 ts=6b16bd13 cx=c_pps
 a=MkKZ5qa7cfSD1TaEQpvYjA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=wY3nKiSofNGWUsA45VQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Dec 07, 2026 at 06:39:23PM +0700, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Replace pm_runtime_enable() with devm_pm_runtime_enable()
> and remove the redundant remove callback.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
>  sound/soc/codecs/wm8962.c | 14 ++++----------
>  1 file changed, 4 insertions(+), 10 deletions(-)
> 
> diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
> index 1832685aca40..684ddb8b6e2e 100644
> --- a/sound/soc/codecs/wm8962.c
> +++ b/sound/soc/codecs/wm8962.c
> @@ -3892,13 +3892,15 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
>  		}
>  	}
>  
> -	pm_runtime_enable(&i2c->dev);
> +	ret = devm_pm_runtime_enable(&i2c->dev);
> +	if (ret)
> +		goto err_enable;
>  	pm_request_idle(&i2c->dev);
>  
>  	ret = devm_snd_soc_register_component(&i2c->dev,
>  				     &soc_component_dev_wm8962, &wm8962_dai, 1);
>  	if (ret < 0)
> -		goto err_pm_runtime;
> +		goto err_enable;

This isn't quite as simple as this, you would need to refactor
how the supplies are handled as well. I am pretty sure you can
end up getting a unbalanced disable if the pm_runtime and error
paths clash.

Thanks,
Charles
