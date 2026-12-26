Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798267024;
	b=knf6QJ0LPZRBtrVc8tNEg4PwSvQ/MWPNXVRI7qv0JeJiMAMsn0+j8m6/wHSlI6HFd1ZI
	 rrk4B9reH1k2GLRA72NlR/U5+CTxpHByFv7YhqOgKYO26yq9WrQ+b1PQCPSjbLHTXNvJa
	 yPPc4pYiNY1JM2A9ZOPkSjRVWtlGpE0TBj8Dri+NnPAAFrCzKlOExCw19kFvRi0u52yxo
	 Qk2szS+TZhnXZRE3stdhsgF82OoWO+UsgrBGHkbOW4rSgJwyerAckTZoMdNIV6h7EGs9M
	 CZeW9Q9YASyj27w7SD4DZ2QgTVZnD5P45TLXf1GwzDOkTQH/V8Uzok7g1Z07CUtxJ0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267024;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IFOcTQ9GdILQxU4Q4Biq7K7qwb4ZFgA7R1ASf3pz4rM=;
	b=gttM55kasdzN/m7flHuesE+tq4nntJBaa2N25yZzNekSQO2RRgccKDf6AiqZ2E7bvRXE
	 HH+grz/RjR0TLd3uYsi7MnJ6sYQ/qwuwoVZ0UhIeg/VYNJKfj6unQV+mwbuhCNvSHVWky
	 UnJTIF5b6HHSR8WjtE6IhG7ZSXwn1Mm/xYvEVWIGr7z0LHfo5NteXAnqytxChZ2W8JQMI
	 q3sQPxT4NcFjLG3J1nvQV9Ap1RqofDn54P5kvce4ajoq8OUxyzMcMbqZ+Gr87qDjBmSQW
	 fYBqcVbdeulUjqB+Evua3wzgCmxcYR2DxAtGDQOO4219iVsMhzF/K4Qs63DwSS2Pm5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=hH2yRsVl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.1
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010001.outbound.protection.outlook.com [52.103.43.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5554606A31A;
	Sat, 26 Dec 2026 06:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5554606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=hH2yRsVl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=invbdSzW2lvRw5olujzaf6gcOwWG2P3CRmhyqyC1Bc9EjJHGbW/zTcc/uahXIShw0SkMuO6fSK4s87hFCSS5dcsqoy3JOdo8clgxzzSdsEw6CCFuy7s7TcD/Qjaw9lAzsmVgNwipnMAu6onL1CGYVHKy5X24OhJO5U7pQeyDwuA3IF27Q8RPujdpfoIii1KO3ERaUjWV+xb4PvGSX68elY9vWSmC+PNVGIc0c57J5/tGdbQ6P9LAwB9/+TWoF3lgz3D8tYfbm1aFIjyzMrdaCYXsfGpREPWtH4vZ0SVF3OFWpnZKCXZU9mOvbdb4OFIQudAQHGsgMNxKIpaUja5drw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IFOcTQ9GdILQxU4Q4Biq7K7qwb4ZFgA7R1ASf3pz4rM=;
 b=drTBIwsqCj8Ue/LmWX8LdYdC/dwbu86Gpw1FgTKnQ9920xE5iUzR3vjeKGgMDuFPrpGkHmEXiPPq80kggV6fDpVE1IjEb+6xeHXdqWsyFSaO9bqzsLweF0YMo0A+ro7qocQJngCt4dVlasxh0dQ0O4D/JxEs5Pq9gkT3uvkghXcvbOMJnDE5AyupwcHzY9xoVWa+NFwtFKbDBaFL6tNB1jzSdQ+gQauTWD5IwIZh0S/ow6M8PvNSP5reyWDBBtotfcCdL7oSLYrH3OP4RcaN7F276mG/liC5J2/QqSVRcAucUbzS4I8g492Ahr+SZPLmqrtJylFXm3VZiYXbRW+ZhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IFOcTQ9GdILQxU4Q4Biq7K7qwb4ZFgA7R1ASf3pz4rM=;
 b=hH2yRsVl71rv0kfRvcwAfa/rWxYmYgCcLYV9pvSVpQzHOFi5n+PtM/UgicwZDgtWPVCal6q1T93Ea/O6AsPzbXJDcknnfP2Oy8GtSADSbxZOoPpGR7a/9tWlFCdCwPbXfMbca9uPg9oGxk6rk1mbZ7uML+ony3swEmZ2UYUUcdAOzmFt3qBEjwVNUWd1sK6xWRVHu2eLK+hmNWmgAWesviGOlPqEjGfaalWKfXZgOJ+vRvB36ICEWlGL2uf0vdh47zFLcxr7WKZWyM1NtwH6/+t5q68KbjpCGJqQ3sEAofFuTqE3C2QijN/asOi3GjSGPEw4YU0u/bnPBrlqcGuCKA==
Received: from TY6P301MB1768.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:35b::10)
 by TYYP301MB1526.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:30c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 06:36:59 +0000
Received: from TY6P301MB1768.JPNP301.PROD.OUTLOOK.COM
 ([fe80::e352:413e:9676:b46e]) by TY6P301MB1768.JPNP301.PROD.OUTLOOK.COM
 ([fe80::e352:413e:9676:b46e%6]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 06:36:59 +0000
From: Lam chunyau <chunyaulam@hotmail.com>
To: "srini@kernel.org" <srini@kernel.org>, "lgirdwood@gmail.com"
	<lgirdwood@gmail.com>, "broonie@kernel.org" <broonie@kernel.org>
CC: "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Lam chunyau
	<chunyaulam@hotmail.com>
Subject: [PATCH] ASoC: codecs: wcd934x: refcount MBHC mclk requests
Thread-Topic: [PATCH] ASoC: codecs: wcd934x: refcount MBHC mclk requests
Thread-Index: AQHdlQOCr8ZHfnSW9EOv0tCCnbjvzQ==
Date: Sat, 26 Dec 2026 06:36:59 +0000
Message-ID: <20261226063651.98642-1-chunyaulam@hotmail.com>
Accept-Language: zh-HK, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY6P301MB1768:EE_|TYYP301MB1526:EE_
x-ms-office365-filtering-correlation-id: 3a188374-fb21-4b73-bb8e-08df631aa4c0
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|41001999006|38102599003|8060799015|25010399006|19110799012|8062599012|31061999003|12121999013|8022599003|25031999004|15080799012|261223233016899003|3071699003|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?LIoqbftCSu8v/NqvWKTW3Y3jZvgQPYBtbesqiBbuO6FLjkR0+puaXvo2CS?=
 =?iso-8859-1?Q?WIWSjHdSx5comfRVsLle5oxYiY8H9T4gFfDqeEW4iEsFY4Gn/CLDiXU1bg?=
 =?iso-8859-1?Q?hSv0PPn31LFy0PS1t5OIQB+oRYux0BHK/Tx09MdBVkKLsRaAyV0MUpC/7x?=
 =?iso-8859-1?Q?xVrZ6i7VcP1+T6FH9x7cwa5l1VLga21u0MuLep/+bUoFJV57PP8tdVv81a?=
 =?iso-8859-1?Q?O/4eVvzxGLvAx6lTqLD+Hq1VoclPYwOqBFBigbHf9OJ/UzLProwMD5OIMP?=
 =?iso-8859-1?Q?wonOo/l+xUMt1niMxzj+hLzV5Jz/CCvXPA5GvsMd4oz7TGgvK7i00DICNo?=
 =?iso-8859-1?Q?q0hbqmBdNdt1TjnxxTNVOcMP9KMifSz8JC2AhTtG8sUVxlWmeTATLynUmA?=
 =?iso-8859-1?Q?BAuimgHe821m7QAe5D9YbRrZ9sT8l76C2VaB5dG9cImaggjz4RBbCZlQEv?=
 =?iso-8859-1?Q?OPkNi9NAy1YOhbbipV6IX1K869v5EViQICs9TJvAvPjurBrO053MMht3gS?=
 =?iso-8859-1?Q?FhuI2VGRwCvTiRFitsBzbdzs5bnQnwmZ8kG+0L5+BaAdNUOFia4XBpJ5vu?=
 =?iso-8859-1?Q?gTrhQxaAfU0IYkxuySopBtygbc9hQvYosJbkMQojsQVLleC00hBBKiG/P7?=
 =?iso-8859-1?Q?PWXD4dgpJ877uL6z0S3U8vWJT3mqGnPRW1XvMBmLxzMZkmIbRwlQlmZTCs?=
 =?iso-8859-1?Q?Y9X13wrb2fCtFCWDGNDlWJ5QQT6sIN+jYQBfGoANA9+nOKLlgyS4QpVE0/?=
 =?iso-8859-1?Q?iZxZoFbpz8bnVTcM8QTT5oS8f2L/TKyWtu3vqmh8HRd43cCV2P5A74gEJM?=
 =?iso-8859-1?Q?70K8mi4ydLPVg1V0+ybqhVj5F15ofWm8HnkoG+oFqpF3Vxih/f/YI8gz0/?=
 =?iso-8859-1?Q?Hxhhus95b8nYPI8h069vWUcurLFwDKAyiZYmW+gi/cnqP+Mmc5fh9k2Amj?=
 =?iso-8859-1?Q?uKJjiouMj2GJiYV4FDZIGO/+UOrGNavq6Yc1l0ah8kCrRrtxnoLPty/rzk?=
 =?iso-8859-1?Q?UqBEpPT9uPTxKjutQ6/WNjrwlHOVRf/RPOKPBGfFhimtiG+kMl45c/bFpV?=
 =?iso-8859-1?Q?aCfHV3M4Q1FSFx1w2wKJIb9iWUKrNsM76CXoh/Yi+TMCVPOWddyPZ9qY0a?=
 =?iso-8859-1?Q?YmJk15PQ=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?r25asj895l6EqXpOO+eo5xfZ885a0vQCtNkh3WrlhJabbJCDmzeyQn8TYT?=
 =?iso-8859-1?Q?DTKp19rPwq3fnUvlVYCnNREE7YCHjR0l35yCKC50ZD4enPEHOzit2cBhkN?=
 =?iso-8859-1?Q?5N9vqeyfwkXaFn97I7/3CoeC6m0EVSWw1zgTImxrNK0AzBor28UJ9miotP?=
 =?iso-8859-1?Q?JG9+cpQh4KtBrIAkRFpABHF8cBKAgvAGiLgclYPs7pphE/DS9Mtk/W7ldR?=
 =?iso-8859-1?Q?DBwz7chNrMaqHdk1LIMPmFlJ4+gOrr2qCiuY/DExi4Wt8Oi9oBuFEt1Sl4?=
 =?iso-8859-1?Q?eW/a7gmdQvAf8P7oGbb6NN0PqF5XdB/3sFDWiJFAz3dJbh0/JvNBCWJkYR?=
 =?iso-8859-1?Q?NYQFfi5X9UDxar0lcxH2SQVzQusXpFEMFkgPepFtbnmFMeHA7tes9G9ma3?=
 =?iso-8859-1?Q?Fyt3cG3Q3jbX9KDndRWs1PSFqgWpghTjVLxc7p9t+8eOStWc2c5enfwPUO?=
 =?iso-8859-1?Q?dBuxAl4AuR0jX+dbWTxNLfnAEH7nVA2bbpAZ8LhRtZ8ACT4YXNzhmZMCB7?=
 =?iso-8859-1?Q?8YTClLjvg7cOFt2ziyb7gIjDGR0mseY6Y4SLdvD+ysxaaV/wTCU00mDSFp?=
 =?iso-8859-1?Q?7ZsaH8dsxlWPkiFomNsnhH1P36/yfV+sFpwe6r5vMNOdv7Ty84BxQWLCMF?=
 =?iso-8859-1?Q?PmYPG7dt+W4HWkdCayyzSIApAOWr3i6poSaA2CORuM/7Bbg+Km7inWCknP?=
 =?iso-8859-1?Q?BP/u+n4pPztqlTu38HuId6nAih1Lom7t2yzL+xDFTHxBCXTxKx/TCD8MOg?=
 =?iso-8859-1?Q?GEs7FCtV3WYBLqyJ8sEG7FLl+XtW39ftKc8+N3NZD1qX5/VaoexHg71Yg2?=
 =?iso-8859-1?Q?0jTXpNjWGaUBBhICzJLn1aR9nkSyHXw7AWkvNH5VAcvRGLvfIXVCXAIJ+3?=
 =?iso-8859-1?Q?coDu2iEY3d26yrS9kTYCBA8hsCqs7TjfIAqO6pkg+4kNeQfpmhSdWh9oTy?=
 =?iso-8859-1?Q?m0Oyrqp1PfrLsJgoKJW1vClnpRTMEIryfctGfUDNvnPTYe/swuKTLVfi22?=
 =?iso-8859-1?Q?hDg9GWVtUB4j/ROS6C8auCN8Vq+CfepJ9tlR3rpAk8pmsqfmeKYHH8OWlR?=
 =?iso-8859-1?Q?+fHvzQfbsOpEkhQFHPUfklaMbubiFYC8ND8p2uxwyMbQWwtFf/V08UAedu?=
 =?iso-8859-1?Q?daeSpbyX44lxLBVtZnIRL6rdl7XjGhUItt7OyEeCjooJwjfLGSb8ZUOHPZ?=
 =?iso-8859-1?Q?iPIT/QrVZFS+1byZxvQ5tUjAf2XxAZe0uQfPNfRGJrRCHBqi8p2Ff1nIKA?=
 =?iso-8859-1?Q?07VQpMfhn711LCkVJMUiAvjwLMih9TDfiFcaasHS+ApUp4fIezzEbsmaFR?=
 =?iso-8859-1?Q?1Nly52j1+Au0Z/DguzXvgZAin0tdWs5ZC4bYGA8QJM7XCq+fXg4hGrypBX?=
 =?iso-8859-1?Q?CroW/RLArWmWHvCiDwI6Wk0d3a4Wvo9kmYlHwbh4a0/C6DFkpDI37K7wdH?=
 =?iso-8859-1?Q?aaQEzDfeXS5uugHu?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-a91ca.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY6P301MB1768.JPNP301.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a188374-fb21-4b73-bb8e-08df631aa4c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Dec 2026 06:36:59.4087
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP301MB1526

wcd-mbhc-v2 can issue unbalanced MICB_DISABLE calls through=0A=
->mbhc_micbias_control() during headset hotplug and plug-type detection=0A=
(via wcd_micbias_disable() and the exit path in wcd_correct_swch_plug(),=0A=
paired with MICB_ENABLE in wcd_mbhc_adc_detect_plug_type()), while=0A=
wcd934x_mbhc_request_micbias() unconditionally forwards every=0A=
MICB_ENABLE and MICB_DISABLE call to __wcd934x_cdc_mclk_enable().=0A=
=0A=
On Samsung Galaxy S10 (SM-G9730 / beyond1qlte, WCD9341), repeated 3.5mm=0A=
headset hotplugs trigger unbalanced clk_disable_unprepare() warnings on=0A=
ln_bb_clk2 and subsequent MBHC over-current (OCP) buzzing loops.=0A=
=0A=
Track MBHC's mclk requests with a dedicated mbhc_mclk_lock mutex and=0A=
mbhc_mclk_users counter so __wcd934x_cdc_mclk_enable() is only called=0A=
on the 0 -> 1 and 1 -> 0 transitions. A separate mutex is used because=0A=
__wcd934x_cdc_mclk_enable() acquires wcd->sysclk_mutex internally.=0A=
=0A=
Also check the return value of __wcd934x_cdc_mclk_enable(wcd, true)=0A=
before incrementing mbhc_mclk_users.=0A=
=0A=
Tested on SM-G9730 (WCD9341) with repeated 3.5mm hotplugs: no=0A=
ln_bb_clk2 warnings, no MBHC OCP errors, and clean impedance detection=0A=
(HPH_L =3D 36 Ohm / HPH_R =3D 34 Ohm).=0A=
=0A=
Signed-off-by: Derek Lam <chunyaulam@hotmail.com>=0A=
---=0A=
 sound/soc/codecs/wcd934x.c | 25 +++++++++++++++++++++----=0A=
 1 file changed, 21 insertions(+), 4 deletions(-)=0A=
=0A=
diff --git a/sound/soc/codecs/wcd934x.c b/sound/soc/codecs/wcd934x.c=0A=
--- a/sound/soc/codecs/wcd934x.c=0A=
+++ b/sound/soc/codecs/wcd934x.c=0A=
@@ -552,6 +552,8 @@=0A=
 	struct wcd_mbhc_intr intr_ids;=0A=
 	bool mbhc_started;=0A=
 	struct mutex micb_lock;=0A=
+	struct mutex mbhc_mclk_lock; /* protects mbhc_mclk_users */=0A=
+	int mbhc_mclk_users;=0A=
 	u32 micb_ref[WCD934X_MAX_MICBIAS];=0A=
 	u32 pullup_ref[WCD934X_MAX_MICBIAS];=0A=
 };=0A=
@@ -2457,13 +2459,27 @@=0A=
 	struct wcd934x_codec *wcd =3D dev_get_drvdata(component->dev);=0A=
 	int ret;=0A=
 =0A=
-	if (req =3D=3D MICB_ENABLE)=0A=
-		__wcd934x_cdc_mclk_enable(wcd, true);=0A=
+	if (req =3D=3D MICB_ENABLE) {=0A=
+		mutex_lock(&wcd->mbhc_mclk_lock);=0A=
+		if (wcd->mbhc_mclk_users =3D=3D 0) {=0A=
+			ret =3D __wcd934x_cdc_mclk_enable(wcd, true);=0A=
+			if (ret) {=0A=
+				mutex_unlock(&wcd->mbhc_mclk_lock);=0A=
+				return ret;=0A=
+			}=0A=
+		}=0A=
+		wcd->mbhc_mclk_users++;=0A=
+		mutex_unlock(&wcd->mbhc_mclk_lock);=0A=
+	}=0A=
 =0A=
 	ret =3D wcd934x_micbias_control(component, micb_num, req, false);=0A=
 =0A=
-	if (req =3D=3D MICB_DISABLE)=0A=
-		__wcd934x_cdc_mclk_enable(wcd, false);=0A=
+	if (req =3D=3D MICB_DISABLE) {=0A=
+		mutex_lock(&wcd->mbhc_mclk_lock);=0A=
+		if (wcd->mbhc_mclk_users > 0 && --wcd->mbhc_mclk_users =3D=3D 0)=0A=
+			__wcd934x_cdc_mclk_enable(wcd, false);=0A=
+		mutex_unlock(&wcd->mbhc_mclk_lock);=0A=
+	}=0A=
 =0A=
 	return ret;=0A=
 }=0A=
@@ -5884,6 +5900,7 @@=0A=
 	wcd->sdev =3D to_slim_device(data->dev);=0A=
 	mutex_init(&wcd->sysclk_mutex);=0A=
 	mutex_init(&wcd->micb_lock);=0A=
+	mutex_init(&wcd->mbhc_mclk_lock);=0A=
 	wcd->common.dev =3D dev->parent;=0A=
 	wcd->common.max_bias =3D 4;=0A=
 =0A=
-- =0A=
2.47.0=0A=
