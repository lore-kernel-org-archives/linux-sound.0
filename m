Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103656;
	b=gV3g2HiKiVns8DpG+LUqZ3dkZn1KTc4dlqtNNGrXcVexsB5bihjaKHXk69H12z/0ArkV
	 z14Xj5VoWBe1iqBQdjpA1y74Kt1RyJXS+XYRZ6vxWzxjBFgIfMKxpINe+QMXMUOriSTkR
	 Zbxo6D1ksLB90lzF6u3WMAc6tin8JyTRyDLU6uHCzvwdkf830qSnR90cPaYG6cTijxOec
	 8oFDq/FGw+QaFvqupB/KC9LLbH1ls5xHh4hIgz5FBsQrXibBhfmhE1xLTSJbBHJGjD3pm
	 cpULGWxlGpO2lXl5bcHp5a7fKxy4D+sgQXNLEDkGy2rBG0VgKhV1dEYLYy5c+dB7twQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103656;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=gMchKwuCnhViCfzcJb5QjDEBnRvl2nG2A8BxCcUxkhI=;
	b=L/29lIDO4xFG92pA17QBJ62HWUtm8hA0PIMJXafHTYa8zShcVXLk2/7NFhHO76bmnjWd
	 uQ1JmfK25s6VcDRm1GS8SkO2oHYewgBWBDjTh+ze1MoAHnUqjIfSDinEbMMf7A8WKoupm
	 yGnbPxI/4R8BuNZqOspQ/VBlc1WG9mTmjif5ZVI2LszaRDMu/7EXEohLXpucT9rwQhQIT
	 IOaAyaIJADYo42EGwGXCzKHXTwtFgkPPSu9NRYdFbLPDjo2OGg6crflHSi+DzlZnj0I+f
	 gHEb8wZnMRBHbpOFhJZhCT2mw+LDTLiV0Tzd/U+JYPlaueot94dRSqEY9DdzCrJ5S6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=exs6E95O;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="i/wfYDsr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FBE606A31A;
	Thu, 24 Dec 2026 09:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=exs6E95O;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=i/wfYDsr
X-UUID: 5cf51d1eff7a11f1b9cf3d4034dccee2-20261224
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=gMchKwuCnhViCfzcJb5QjDEBnRvl2nG2A8BxCcUxkhI=;
	b=exs6E95OEAEZdG4IVwGideRoaKSmElQHK/xERDi7WUbR9MjCgpy4GCLC8YdBCMj5GLRdB0tyznQ9q4jOXsgkW8yGjRcPw9AdbKIeJcn4mB2bV1b5/wnBaxN/7B0Ha/op8I7UsFeYcZgVZtPbGHTQehISENKs1l7vPFUsjzCwJ2s=;
X-CID-CACHE: Type:Local,Time:202612241714+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:52f1d0cd-bd42-42b8-a4e6-c684f1c5a0e4,IP:0,U
	RL:0,TC:0,Content:6,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:6
X-CID-META: VersionHash:d36851b,CLOUDID:d04b2518-a0c2-4f6e-9ffc-fe9fb28fac41,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|160|836|865|888|898,TC:-5,Co
	ntent:4|15|50|99,EDM:-3,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5cf51d1eff7a11f1b9cf3d4034dccee2-20261224
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 754291662; Thu, 24 Dec 2026 17:14:03 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 24 Dec 2026 17:14:02 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 24 Dec 2026 17:14:02 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pggi13hOPphHkAhDWhq2cpPJF/75+5v/7netqh5jGjbrNU6npUXrvDZ1mPZlzq5yojkxheRkjd+ty5Y3jd7vXAreAf0zAwfVY6MvZJU8pTN5GNIBQeMMsCzQHaezo5TiDZlwUkSqANHfZ8YnOk1T/0s8KtIsnjlX5bOy8KBtXws4ByjzULaFiNkmnN0YNC4kyzBUWVwaCNTptue5clalyghiTUZI0kcy31EcpotTv+SdjJDr053TJAIPz9b1haCcAQsNS5sfPEQreWRpBDfQcaHzNBgtxrY6zYaB3bgxDKvyGwyq6Y87a59dSYd3YygB7Ylk6psbksMsQb9H43McaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gMchKwuCnhViCfzcJb5QjDEBnRvl2nG2A8BxCcUxkhI=;
 b=LeFTBVDRIOz6gQdjapDsxkpTOzzyK0JXKlYmuPwFpZ80bxpUMv5zqpUzHuteFvtnm1CDxmGRL4imwPyEJG8PueDII1CcPr8VEZtp9MGUjsJxFPh8bTJR9Z8iA1GEZiKILF21w8ViNRIxvfkHvlZCbBXPWOo4XtpqIOgdDh+6nDGhatjijMvK7OX5fE/08lTdYE0PQGDsQKvFgom31/L/OqhDiW7WH7zjqls/RHKypgPRn7FJ4ABJp9K4Hf5zg7sN3SHPlk+z5YluRRT7Kf5Oo4aHrkown4JxiGXVFI5K6DEw87/XQYfMELealeg7ZlQqEIfN6i0lbWwhuQKE6DBtvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gMchKwuCnhViCfzcJb5QjDEBnRvl2nG2A8BxCcUxkhI=;
 b=i/wfYDsrZ5h2vdGmVagXk9SGYYjvAo1YMeb3TZsfSAV8LtMfD/XT0+odSemQJsi3ROuKGMI+ECGGDdszTILo2ILkrtephdSBUSeEcaE/cjxU9a20ytOrX2hnc8zzcQfxl6f0EpWz7HYVaOA3gczmRlDrKVNHZ0TWi44FzFk4DT8=
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com (2603:1096:405:85::13)
 by SEZPR03MB8813.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 09:13:59 +0000
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062]) by TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 09:13:59 +0000
From: =?utf-8?B?VHJldm9yIFd1ICjlkLPmlofoia8p?= <Trevor.Wu@mediatek.com>
To: David Cemin <dcemin@nvidia.com>, Mark Brown <broonie@kernel.org>, "Liam
 Girdwood" <lgirdwood@gmail.com>
CC: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "Matthias
 Brugger" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>,
	=?utf-8?B?V2VpeWkgSHNpZWggKOisnee2reavhSk=?= <Weiyi.Hsieh@mediatek.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v2] ASoC: mediatek: mt8901: limit the front end formats
 and rates to the back end codecs
Thread-Topic: [PATCH v2] ASoC: mediatek: mt8901: limit the front end formats
 and rates to the back end codecs
Thread-Index: AQHdk4cbUq74vXF6okiSL+WcuUJ3DA==
Date: Thu, 24 Dec 2026 09:13:59 +0000
Message-ID: 2e1d244be82e11fa0f4faac57a355ea3c0cddfb8.camel@mediatek.com
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB8591:EE_|SEZPR03MB8813:EE_
x-ms-publictraffictype: Email
client-request-id: af2425e7-b4d0-4c62-90b4-6c112dd7366a
request-id: d7e78f83-f0dc-4961-f304-08df619e3e82
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|261223233116899003|18002099003|10067099003|261021121427099003|261028144727099003|261022075727099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261022113327099003|261026121527099003|6133799003|56012099006|11063799006|5023799004;
x-microsoft-antispam-message-info: t4XIDipZxTC92A1e9ce/m03fH3wddlYYm+TaiYLCSEA0ZA56qpMCDc6FtKPZeiCoECcn5/Jc3LTqwpEL/YTJFXbnGw6uSQVFhmUUaVCIB+2ZKmJ1Qr2r7cqcznmQZvThQvV+kffdZtJO/e5vymzpsg/rK7p/O4QygtA/fE/59usVsr9HYN5yWDbe7WXacIfcexRKAglXxKcgxcMLFTd5s9K1Z1/BlvwIDhDRfhBoHZAgPRkpd5p/HjCmvrE0w5tRtDcYvnUUsphtafgE4UTwK7M4XvAu6HMezJC49fOrt/P5wcFwzxdc8KNFYfhOLigDVLjFmn8amZOq1K04teT2ZcLr/EG+4Y7BfIDVbzIb+RuXbXAhVzfWg7HUTEo8UquAN84r+QdkFxVWzRCioF5uPFFigPmIdcD7CP+C5P1VT3h57oQ+5JZbtd89BWHvaBX4Q8lzwarSjDozSqE8HZLpfgk4KkuTFAhP9NksvZyBedizUKD2dc4wjH9TW5W0SF4CnxB3BeGPUtlN8NufylhBiESVGdGlpgfWQo7FZy3JMYDw/CLqc6RmLdlmJaEXUeMY5+yPbylBV2SxdNIHFBFAltNynN8FlZbIIbmEg/PUa1yYsk/HajV5KhVvbkUCE68M
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(261223233116899003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261022075727099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261022113327099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NklEZUJKQ2ZQUjdkWDBmbXhvdVFCYU80OWJ5ZmhVRzcxMlVZNUwxTllWclR0?=
 =?utf-8?B?K0IrWDdWRTZvYzYvZ0hHOGJubGFJMVJSOFpOLzE4M0d3ajdsZjQzYmp1VGtD?=
 =?utf-8?B?RTVPYm4zMmhYQ0hmTjJ0Rk1mL2pLUEVoWlhGSjhSVVllVDlnVG1iekFLWWtm?=
 =?utf-8?B?SjJOOWRhNExlbEh3NEJlSjdpeXZFZC9SSUZHVitKV1dVbkdlM2VVcWdkTVVz?=
 =?utf-8?B?RlNXdFBoMTdJR2twWDhRNWRidlJIYWo1MWFkRmVqaSt3TDNmWVdZTmRxRS91?=
 =?utf-8?B?dDlqVmw0N2duaXkvQmJ5K2xJRk0wb3FsU2xnMW5DYnBFRFZVS1B2Z0xjVVJ1?=
 =?utf-8?B?alBhajlFc2Z2YjJQZzVadThwQUpMT1N4NzNkdVlldTlNYVRSTldYWVpHVk05?=
 =?utf-8?B?MmVNNVR0YTRqZFF4T2FaS3JPa1VDY2FmN0pHY1ZvYSsrejNXTmtPdjdVYTJU?=
 =?utf-8?B?TGliTitVYjhxUHh2bkR3RWxaMytHWHZ2aTU0aStzOFNjL3FacEVvSGxqNnVI?=
 =?utf-8?B?Wng1YWQzWnBUeXRnS1dPQjdXUjBrRFNWaHNIRE5hdFVBWkczTXd1eEQ0ZjNm?=
 =?utf-8?B?NWJvNEhnQURhY21NbWJmRGZycW0rVk9tSVcwZFNDR21tanl3ZnRXSy9yK2RB?=
 =?utf-8?B?bERubjFndTFqcGg2L1NFMzBCVDNnbXQzdVBiSnNxV1d0cVg4dGQ2VWxDbFpm?=
 =?utf-8?B?Q2pmMCtRN0llNnh3RlBCUmI5NTJhb0M3Tjd2QUtHWEg1TWpqa1orUVU4SFpS?=
 =?utf-8?B?WjZhMWMwL0RHckI5U3BFb08zTXFubjNHbVgybEZXcy9adXRtY1pteGJPOTht?=
 =?utf-8?B?eWx0YndHV1BtMlJDczZ2QlRUR1U2WUZIYjhUU0dIWlpnYW9RUTJPdFFocGI3?=
 =?utf-8?B?KzhsbUhIbHZJcVRadG9VL2JLcWhySU81WDl3VnlDaDhwWSttcVRlS2JWSGRJ?=
 =?utf-8?B?SXBVeE53bmdjSitnRnpmeFNVUUF5OXdKSlpBUWhzR2UwbDNLU1ZOVXIrV2t6?=
 =?utf-8?B?Qm51TnAyZGZ3Y0txSFR1NkZvSHhIN3NFa01xL05sNW9KVng2ZWFwd0NibDdZ?=
 =?utf-8?B?Q1JnM2o5enNMb0xRbFUzYzdrR2RLbGVYQkN3ZzAzVHVlQmVJY0hkNzk0a2Nw?=
 =?utf-8?B?bk5vczdYUmFRR05oaU1nTXVOaGFvbG9ISUF0bWtma0NlaExCY1VDeC80cXY3?=
 =?utf-8?B?bWdYdVc4WHk1VU43U1ZsNG54b1EvRjk0a29LRVNhM3NjU1Q5dWYvY01WYk5G?=
 =?utf-8?B?OXJoenQ2SnYrTks2Z0kzdjBRM3Znb3BTcGVFa3M3bnc2eC9WaU8xWFB5eVpv?=
 =?utf-8?B?cERQS0ZTOXJZMXkvNzZsVkRJS1JncWlwT2RNZkhuc3J3d3lMRVI2dzhDNE5B?=
 =?utf-8?B?V0poZnZRNXNpYlQ0eUpYWWNvS1ptMDl6TzUwbjcxTjJpZzlmSEJFQ1FMSGVq?=
 =?utf-8?B?TFBoL0RXRGNWY25kSlZCWG1rUkVVdkh3b3VRejRaUVJ4ZVZUWUZBczFQdFVC?=
 =?utf-8?B?WkxDYms4N04rc2lLbnY2OWFSOE92dVlSMUpGSU9PWHdqOTJqckYyZU1QRVNW?=
 =?utf-8?B?SVJ2a0hkVVI2WnlVcU56Mk40TzlsUnAvRk43VU9wQmxBdDBxdVJNc3l2NWcx?=
 =?utf-8?B?OWt5L0hqUXlEckR2b2JxbldJWE5aRlQzR0hlSzA3T3J6amp1RjdMUU5UbE0r?=
 =?utf-8?B?ZXVLa0NVU01OQldYVjBZMElra3VkOHdNYzVIVHBlN3hwVWRUZmhKWFJiOWxS?=
 =?utf-8?B?T1FzdGNLcy9id0tDZGt0T1FIaFNBandWdERJRFhXYm4rbGNPT0ZPUGpxNVRm?=
 =?utf-8?B?U2ZjWDZOcUJvbWdSbGtwN09FTHNoS3c1QzRyaTRmSTFZSkx1YTBLcjhQMlc3?=
 =?utf-8?B?Q3M2RlNENFZ2N0RsUTFKalJMNURCSlNQZFlzY0dIZjMwa0xCb054WklWZVlz?=
 =?utf-8?B?UGNQV3FYSzNXdkRDbnF4MmpxS3dKRDRpMTBpNjc3NHB6bnJ6Wk5Wb2hYdFhp?=
 =?utf-8?B?bDQySGllaTZ0SkY5bjBiMGxwSThKYmlJQkRhWVZFQXJkRlFuRWJUeTlJZWx5?=
 =?utf-8?B?aG5ZS3dxeWQ3ekJoMUlOdXpzbDM5OWFtUThyT2JJNERSeVQyUUZ4dnlEYjkv?=
 =?utf-8?B?UVc3VWJrNVIrU05XZUxjTDdtZXQyU2hkU1pLNVBmL3NSOXowZVZHckljekNU?=
 =?utf-8?B?WHhsMXd3UHJvamRRSWRWeXdYeFdIYm5mWHBtTkVaZWIzT1ExcWNBaVNJaER5?=
 =?utf-8?B?b09QTVNISGVtS1NhQVFKTjlnOGREazRxdENHcEZaVkMwbXhvbUF3MjVma3FI?=
 =?utf-8?B?SWpJMFpKUHoyTUdLNk1YaFdFbFVJWEtvWUZ5YVgyM1NDMWVaUk1hQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EJ0vcb0VKi5OjI9O3g9IMnwlfc24FtSFmrtw3OopNqp56PVU1IjCe9+2fpu8zAHBVUSBGj3SH7cRlYLrF+9ID5Hbza9Np1+BfIAVhhbpCr0qVZ8uw1dFnuqqkhqLjsDSBQw4DNnpdhRJI0j+hL/KcP/zDVnTaAZDXHihrZIVWHGfD50Lkd1GitqbrHrOokfH/3oBXofqmLHsX4koww9pT218U7oooLPmiJB+gQYwojeU7ApctXG6Z7ADcDi9NZgWWOC/KaAr5IVZN+lWHwFzzuu208DiWljs5BJ6Gb9gy8lHYp3aiv2blQlXEtSxzALlpWdyKrmTWnWfjHI6aGlxnQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB8591.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7e78f83-f0dc-4961-f304-08df619e3e82
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 09:13:59.0941
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kb1/X+Hn6/qjIvSoDwrn0kocG1ppuV5H8QFkv6Vol2cWJUO+SkGL4qBYkynH34JdVUVElWq8HJN49BVRW+I5lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8813
X-MTK: N

T24gVHVlLCAyMDI2LTEyLTIyIGF0IDE4OjQ2IC0wODAwLCBEYXZpZCBDZW1pbiB3cm90ZToKPiAK
PiBFeHRlcm5hbCBlbWFpbCA6IFBsZWFzZSBkbyBub3QgY2xpY2sgbGlua3Mgb3Igb3BlbiBhdHRh
Y2htZW50cyB1bnRpbCB5b3UKPiBoYXZlIHZlcmlmaWVkIHRoZSBzZW5kZXIgb3IgdGhlIGNvbnRl
bnQuCj4gCj4gCj4gVGhlIEFGRSBmcm9udCBlbmRzIG9mZmVyIFMxNl9MRSwgUzI0X0xFIGFuZCBT
MzJfTEUsIGF0IHJhdGVzIGZyb20gOCBrSHoKPiB0byAzODQga0h6LiBUaGUgY29kZWMgb24gdGhl
IFNvdW5kV2lyZSBiYWNrIGVuZCBtYXkgYWNjZXB0IGxlc3M6IHRoZQo+IFNvdW5kV2lyZSBEQUlz
IG9mIHRoZSBDUzQyTDQzIGFuZCB0aGUgcGxheWJhY2sgREFJIG9mIHRoZSBDUzM1TDU2IG9ubHkK
PiBkZWNsYXJlIFMxNl9MRSBhbmQgUzI0X0xFLCBhbmQgdGhlIENTMzVMNTYgb25seSBkZWNsYXJl
cyA0OCBrSHouCj4gTm90aGluZyBsaW1pdHMgdGhlIGZyb250IGVuZCB0byB0aGF0Lgo+IAo+IFVz
ZXIgc3BhY2UgY2FuIHRoZXJlZm9yZSBvcGVuIFMzMl9MRSBvbiBzdWNoIGEgYm9hcmQsIGFuZCBQ
aXBlV2lyZQo+IHBpY2tzIGl0IGJ5IGRlZmF1bHQuIFRoZSBzdHJlYW0gdGhlbiBzdGFydHMgd2l0
aG91dCBhbiBlcnJvciwgYnV0IHRoZQo+IGxlZnQgY2hhbm5lbCBpcyBkaXN0b3J0ZWQgYW5kIHRo
ZSByaWdodCBjaGFubmVsIGlzIHZlcnkgcXVpZXQsIG9uIHRoZQo+IHNwZWFrZXJzIGFuZCBvbiB0
aGUgamFjay4gSW4gdGhlIHNhbWUgd2F5IHRoZSBzcGVha2VyIFBDTSBhY2NlcHRzCj4gOTYga0h6
IGFuZCAxOTIga0h6IHdpdGhvdXQgYW4gZXJyb3IuCj4gCj4gU2V0IGRwY21fbWVyZ2VkX2Zvcm1h
dCBhbmQgZHBjbV9tZXJnZWRfcmF0ZSBvbiB0aGUgZnJvbnQgZW5kIGxpbmtzLCBzbwo+IHRoYXQg
dGhlIFBDTSBvbmx5IG9mZmVycyB0aGUgZm9ybWF0cyBhbmQgcmF0ZXMgb2YgdGhlIGNvZGVjcyBv
biB0aGUKPiBjb25uZWN0ZWQgYmFjayBlbmQuIFMzMl9MRSBpcyB0aGVuIHJlZnVzZWQgb24gdGhv
c2UgYm9hcmRzLiBJdCBzaG91bGQKPiBzdGF5IGF2YWlsYWJsZSB3aGVyZSB0aGUgY29kZWNzIGRl
Y2xhcmUgaXQsIGZvciBleGFtcGxlIHdpdGggdGhlIFJUMTMyMAo+IGFtcGxpZmllcnMsIGJ1dCB0
aGF0IGNvbWJpbmF0aW9uIHdhcyBub3QgdGVzdGVkLgo+IAo+IFRoZSByYXRlIG1lcmdlIGhhcyBu
byBlZmZlY3Qgb24gYSBiYWNrIGVuZCB3aG9zZSBjb2RlYyBkZWNsYXJlcwo+IFNORFJWX1BDTV9S
QVRFX0tOT1QgYW5kIGxpbWl0cyB0aGUgcmF0ZXMgd2l0aCBhIGNvbnN0cmFpbnQgbGlzdCwgYXMg
dGhlCj4gQ1M0Mkw0MyBkb2VzLiBUaGUgUENNIGtlZXBzIHRoZSByYXRlcyBvZiB0aGUgZnJvbnQg
ZW5kIHRoZXJlLgo+IAo+IFRlc3RlZCBvbiBhIGJvYXJkIHdpdGggb25lIENTNDJMNDMgYW5kIGZv
dXIgQ1MzNUw1Niwgb24gYSBkb3duc3RyZWFtCj4ga2VybmVsIHdpdGggdGhlIHNhbWUgZnJvbnQg
ZW5kIGZvcm1hdHMgYW5kIHJhdGVzIGFuZCB0aGUgc2FtZSBtYWNoaW5lCj4gZHJpdmVyIGxvZ2lj
LiBCZWZvcmUgdGhlIGNoYW5nZSBTMzJfTEUgaXMgb2ZmZXJlZCBhbmQgcGxheXMgYXMKPiBkZXNj
cmliZWQgYWJvdmUsIGFuZCB0aGUgc3BlYWtlciBQQ00gb2ZmZXJzIDgga0h6IHRvIDM4NCBrSHou
IEFmdGVyIGl0Cj4gdGhlIFBDTXMgb2ZmZXIgUzE2X0xFIGFuZCBTMjRfTEUgb25seSBhbmQgUzMy
X0xFIGlzIHJlZnVzZWQsIG9uIGJvdGgKPiB0aGUgc3BlYWtlciBhbmQgdGhlIGphY2sgUENNLCBh
bmQgdGhlIHNwZWFrZXIgUENNIG9mZmVycyA0OCBrSHogb25seS4KPiAKPiBGaXhlczogMTExM2I0
NGQ0NTJmICgiQVNvQzogbWVkaWF0ZWs6IG10ODkwMTogYWRkIFNvdW5kV2lyZSBsZWdhY3kKPiBt
YWNoaW5lIGRyaXZlciIpCj4gU2lnbmVkLW9mZi1ieTogRGF2aWQgQ2VtaW4gPGRjZW1pbkBudmlk
aWEuY29tPgoKUmV2aWV3ZWQtYnk6IFRyZXZvciBXdSA8dHJldm9yLnd1QG1lZGlhdGVrLmNvbT4K
Cj4gLS0tCj4gQ2hhbmdlcyBpbiB2MjoKPiAtIGFsc28gc2V0IGRwY21fbWVyZ2VkX3JhdGUsIHNv
IHRoYXQgdGhlIHJhdGVzIGFyZSBsaW1pdGVkIGluIHRoZSBzYW1lCj4gwqAgd2F5IGFzIHRoZSBm
b3JtYXRzIChUcmV2b3IgV3UpCj4gLSBjb21taXQgbWVzc2FnZSBhbmQgc3ViamVjdCB1cGRhdGVk
LCB0ZXN0IHJlc3VsdHMgZm9yIHRoZSByYXRlcyBhZGRlZAo+IC0gdjE6IGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL3IvMjAyNjEyMjEyMzQ1NDIuNzU5NzYyLTEtZGNlbWluQG52aWRpYS5jb20KPiAK
PiDCoHNvdW5kL3NvYy9tZWRpYXRlay9tdDg5MDEvbXQ4OTAxLXNkdy1sZWdhY3ktbWFjaC5jIHwg
MyArKysKPiDCoDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0
IGEvc291bmQvc29jL21lZGlhdGVrL210ODkwMS9tdDg5MDEtc2R3LWxlZ2FjeS1tYWNoLmMKPiBi
L3NvdW5kL3NvYy9tZWRpYXRlay9tdDg5MDEvbXQ4OTAxLXNkdy1sZWdhY3ktbWFjaC5jCj4gaW5k
ZXggNWI1N2M2YmFlODc4Li42MTJlNjM1NTQzNjcgMTAwNjQ0Cj4gLS0tIGEvc291bmQvc29jL21l
ZGlhdGVrL210ODkwMS9tdDg5MDEtc2R3LWxlZ2FjeS1tYWNoLmMKPiArKysgYi9zb3VuZC9zb2Mv
bWVkaWF0ZWsvbXQ4OTAxL210ODkwMS1zZHctbGVnYWN5LW1hY2guYwo+IEBAIC0xOTcsNiArMTk3
LDkgQEAgc3RhdGljIGludCBjcmVhdGVfRkVfZGFpbGlua3Moc3RydWN0IHNuZF9zb2NfY2FyZAo+
ICpjYXJkLAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBsaW5rLT5udW1fcGxhdGZv
cm1zID0gMTsKPiAKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgbGluay0+ZHluYW1p
Y8KgwqAgPSAxOyAvKiBEUENNIGZyb250IGVuZCAqLwo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIC8qIG9ubHkgb2ZmZXIgdGhlIGZvcm1hdHMgYW5kIHJhdGVzIHRoYXQgdGhlIGNvZGVj
cyBvbgo+IHRoZSBiYWNrIGVuZCBhY2NlcHQgKi8KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCBsaW5rLT5kcGNtX21lcmdlZF9mb3JtYXQgPSAxOwo+ICvCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIGxpbmstPmRwY21fbWVyZ2VkX3JhdGUgPSAxOwo+IMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCBsaW5rLT5ub25hdG9taWMgPSAxOyAvKiBzYW1lIGFzIEJFICovCj4gwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGxpbmstPnRyaWdnZXJbMF0gPSBTTkRfU09DX0RQ
Q01fVFJJR0dFUl9QT1NUOwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBsaW5rLT50
cmlnZ2VyWzFdID0gU05EX1NPQ19EUENNX1RSSUdHRVJfUE9TVDsKPiAKPiBiYXNlLWNvbW1pdDog
NGQwMzVjOGJjMWY4OTM1ODlhODAxYTIwNmMzODIxYjM4OTNlNzBmOQo+IC0tCj4gMi41Ni4xCj4g
Cgo=
