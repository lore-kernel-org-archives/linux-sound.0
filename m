Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798538067;
	b=m784e6qjCxvjMOn/YjrsKSOsA7BlaniVbruRnkFBsB2eYWj+cjRW5ujxK8n+GJY7EEww
	 Z311JwKnBys5DoOGa3VH+TT5S6umAr8tkusqQ9I74oQNJsKKS82NyAXU2p1atHJnOF+wp
	 xsR0CTSdI5ZfTIYJCvNmen0QbIg+MZGtRBBNAqXAGXiIbeYtsNMG948/AqRyWEC0wN41p
	 ENLP5M5uOPrz3hS4nhYR17gq/eHallpgqIf9ePPn/ZcIAYgYPxgO4J1SNaKpkVW4HzYGu
	 Kb4sFyiNYylwbcJ1/YyoKRms/c5UyKBQ6v2RCCBTDUo/zzlPqHQ3ttxsYMo2Y91o8rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538067;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=cZN+LDxhtEq9LgDKrXbpL5N0E00RMbH3iy1ha/dRTN4=;
	b=RKIH4iqCT1YeMnWyrBFYHjg0zLwYN2+pALEzUlf5VJYvh0SlOYxSgoZ5BXALiRsROu5X
	 rBpwJSbs8BwrIMnZYzVCktFNg8ikD5bNnDQGClb/Ei4x35IacleB3HYDbzJC4o5KswkAK
	 B6F5EjxS65znivjtVWvx5YwGitngt3VcZ+bOsesmQyFUtZ8iOd6uJDp8yx+MqT4TUPs6J
	 ZNNOb2Sm0CWDfX1BLytZtb78A7TJzhFUS0PkaTHZFocVNi9HLBHmfS4ix56RstjUqPcAv
	 jqahGB8Q8/T6UklXb+dVPfKUP9aKZpQFoHPnQil3KIP3lDlMuIFIIjX4tHSRLIumSeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=U2y4X+cb;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="t0/kQtK2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6CB606A31F;
	Tue, 29 Dec 2026 09:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=U2y4X+cb;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=t0/kQtK2
X-UUID: cd16b480036d11f2b9cf3d4034dccee2-20261229
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=cZN+LDxhtEq9LgDKrXbpL5N0E00RMbH3iy1ha/dRTN4=;
	b=U2y4X+cbYdxQofRcCALN4MJEwS653bQ3qkR4VrekRb9ztW6T1ddk2gGe7/cpmU/KU/25Hf37aDYlSDKv9Lgii/7pQzFrHOkQ6h03fqayDr6mbAL7Rfu+FIsQg5Epoo9AdnEWpotRQSq2He7jaq3b3z/MaE7M8N/HDroVKvw40lM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:fc8023db-efbc-4857-8681-cb69ba6beef8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6d9bdcae-948d-4265-9e20-dd2e93f645b7,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|160|817|836|865|888|898,TC:-
	5,Content:-10|-8|-5|14|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:-1,Bu
	lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
	0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cd16b480036d11f2b9cf3d4034dccee2-20261229
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2125098135; Tue, 29 Dec 2026 17:54:12 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 17:54:12 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 29 Dec 2026 17:54:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttiyLncc+77ybr+ZM1UMpTTV++RwEiwHcp5zyWwiSYz+6F8/p5zixOtm3HfVN/592yvY7dfq5cnIFPRri/TCMgbcMxJmbWYxsPUJGaaFi5BtM1Hh/NDzNEhERVFZT6Lk7WkXiPEhuW9L+/skRAfhCnC5rpMTigZTvq5oLjwXqzbf1xpT6/RcfpOAkx29OOqA5GJAl9Zdj4KMPj9LIi/aAyuQS3rllLvXu6m74Y0hREgxmcDY4ce/4ol8ZbZthDdt8CHaa6F1OE+gHeeVmx3YqTHXbuWGNGeeBkjFCfjqq6KMHs7M+IhV2ZCkPrWlb3iUCIXhazsnIsusecsOGT2G7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cZN+LDxhtEq9LgDKrXbpL5N0E00RMbH3iy1ha/dRTN4=;
 b=HfS9NrhpdRL8sB04tZAgf6WT4MBU7UBg4yI0f7Gc+3qRRCt6o7wP0XK4wSwE3aTfLMh3rtp98S7dFbs04jMJftIjtGr+LA/fxeNWN1gqLbSF+5xUv8or9nYB/cDG7iddwkvAu0SxrH429k4Il4fFwWF1K3fYpiNDcdtnTW1EE7Er7TtsWnwvG73BjC3EulP4axpAHLKzFWaSEUX7DRRbZO/LyRJzlJoPuHCdefBZO1ozUIFO0oxExZ5ep87NgDCudllhI3defbORbDRQg4KsEYR00JLS6CkS256KuFbY+RJzYR+k2JJM5n1Upw6sbcMqbVbgDIAZKAPbYp1OVtNczg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cZN+LDxhtEq9LgDKrXbpL5N0E00RMbH3iy1ha/dRTN4=;
 b=t0/kQtK2XZ4xHZTPG0wQnitJg6Qgcs2mGG5yoQvl65RJ+1oHDl+gIWEUoP4951e7A+1XuDH3545AYOPA+ekun1IhKd+WaK5e3G7OfnZf13qcl2Zr6oAdWx8P9D4yx7Kt0KSgUglPo9ME/STSx9CqEfK2LE1PoeXJz5XP4Cf73+0=
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com (2603:1096:405:85::13)
 by OSNPR03MB9539.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 09:54:09 +0000
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062]) by TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:54:09 +0000
From: =?utf-8?B?VHJldm9yIFd1ICjlkLPmlofoia8p?= <Trevor.Wu@mediatek.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Vinod Koul
	<vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>, "Matthias
 Brugger" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>,
	=?utf-8?B?V2VpeWkgSHNpZWggKOisnee2reavhSk=?= <Weiyi.Hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: Re: [PATCH 00/12] soundwire: mediatek: add MediaTek SoundWire master
 driver
Thread-Topic: [PATCH 00/12] soundwire: mediatek: add MediaTek SoundWire master
 driver
Thread-Index: AQHdl3qMjxJBllk2FU2DiYPKBc7Www==
Date: Tue, 29 Dec 2026 09:54:08 +0000
Message-ID: 1413cbfec82c02f03a4149bec3bed7dacdd0e451.camel@mediatek.com
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB8591:EE_|OSNPR03MB9539:EE_
x-ms-publictraffictype: Email
client-request-id: 81f6500d-a879-4dc9-afcd-9e430ee00ed4
request-id: 8c0ad1f9-ba4b-473c-d1c4-08df6591aef0
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|376014|7416014|366016|1800799024|18002099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: RKoxQW6kENReRyPngfenF5GNPMwRVsirwMtT0JULD9DIbGJxscjjE0e8yUQq3FppcQYhPNrk8CHKcBoVYLGFWhUpLTlXThf/ujEE7/nkBOlsjXXv+TduHO7pm+x0HOeY8RrXuofItQOQkFJY3MKfThhl9yO9avaM//I0z1eE8XPfiD0AmPs4EaGKlWCnu/P9h8GtRa5VTae6wS+RzWxA6VFjUFdQmuXSCS/tSZmWINApC/Ume7XtJll8o40qrMmQPGEmoO1yXdqucJpcupvvJni93EcYJb17bWr6Kpfx9JCSZ5bGiTuy8nZ6BXIrrv1o69nyCFGFievGU0fvja0KE8/zZy7E5s1cmAO7EBKjPPeJV9tvSJf/c72ZnpohLleFta9Rye23s9ytk2l/Nq3B/j2W9BHfcquCc5WLQLBXwfMTA0CpKj4OTZXLWrBdyouD16wDk400p+DphocqD+TpstgsoP5fy91P9cBr7/3o9k9XxO8pSPvboyNOihZ2nZzLyOywLMDFP/rgEmeuHxhG0txJfjvHoGfhx9V9wYII2fgj1pdQqxWr6Q7NEHyyg61Bvqs7DVLgoNxoZ1RInGqraJpEfGkX7P48wTooGNOCwHTjlAg7PTDeDGV8SjM7g1ZPVRaUVs35t60xN6Rsd/EjOqSIOnuZgBzqz27LDVgDJyI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(1800799024)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U2hYWW9pUnNNOWJTbjdhczNJTGRkbXBoYjBZYytxcmJkR1o1cmUvT0MrVHJV?=
 =?utf-8?B?UkIyWnp1NUpyRUxFYUFqRVhTZ1h3dWg3aDJ3YWUvSHRQNTZPTGFxNW1Ja25O?=
 =?utf-8?B?Sk9sVnRodGFCNmJyekJUVWMzM21Bais4b3JFMStRL0ZGVloreEpYVnV1ZWxq?=
 =?utf-8?B?NjZGcElybFdRKzUrM1FWQUVVQWZQY0NERXJFNCs4bVg3NzREbFRFZytNRE56?=
 =?utf-8?B?UFlxSTlCTUVQalJhb3JDL2xYa3dLVC83TERqQVM0ZTA2V3BxUlk5ZDI0cXFp?=
 =?utf-8?B?bC9jSUtSRUpmbWxmQ25TazBDM2lTeVVKSnpQWFhFYnZLdkNZdFBnME5HQnlp?=
 =?utf-8?B?VWVlVGl0QW9OYW01RVA1VWg0V1hxOVBSM3daYXBVOGhCdkh0NXRuOUgwVHMw?=
 =?utf-8?B?ckhWNlFZOFJhS09DdHVDczFmUEVFTTZBSlNURHVrR1FGbzMyOU5KeEJXVk9Y?=
 =?utf-8?B?MGtLNVFEaVJCanFxUDFTM1pKaVRyUmhod2lGbWxBWE5yV3pGKzFMaERERTVI?=
 =?utf-8?B?cjAwSnpZYzhEYWtBYzJ3SmpILzJYdnZic3hteGNoUTVHbzVQT0JsbFZITzJ0?=
 =?utf-8?B?OU1oSU1MMzZvc3RwOGxxdFpIUzkzMDMvcVRSQTRMdXBRdkdESEE2SXlrcEds?=
 =?utf-8?B?MnJ3UENBcDI4bS8ycjB3QkE5UlRUUW01STZBSENjU3FFcCsyU2RaRmVJbmVV?=
 =?utf-8?B?U1owU3duRDYxRTB4TjdOZUdFNU15Z0NEeElneEZmRWE2amkzUmw1WmN5ai9F?=
 =?utf-8?B?VVRjSUllSjdWQm0wWVJhSWthV3BHUUxWNnh5S1Z1R3BVQy9TVHNURlVZNkt6?=
 =?utf-8?B?Z3RaWmRZZHVBRDdSZEg4SmdXdXZuZ2NKQUFQNzJKZU1mbG1mOTgvQWdMd3or?=
 =?utf-8?B?VlhCT29BKzVPaE1CQlE2bDNjL3RZSG0vRVRPV21wZW83MlZ1RFBubXIxcHUr?=
 =?utf-8?B?cFVzZ1VuL25sYkI1dmczeFRRa3owM0dmSTE4ZTZ5ZW9QcFMyeHZWTVJBT1NS?=
 =?utf-8?B?WURGbDQySmJyZVhiMmtjMGM3Z1gxUUdLV1J0Tm03eCszaXAvVlNRVlpFcXV2?=
 =?utf-8?B?VlovbE9xbkNpTDhOcTh2L1BBcEtKb0FGUTM0RXozeE1VcGNWdVN1Nlh4OXQv?=
 =?utf-8?B?V2pNMXNSNlU5Uks3QTBoTy9XaHhRNVFJUGtCZ3JUZUdnc1hSYXNuMjNrVVNk?=
 =?utf-8?B?bVo3eWw0Z1MwRmZwS1YxSkRlQXBvT1JZRUxQSzM2MkVsUG9oVk5iQUpTbWl1?=
 =?utf-8?B?NFY4d1FSalpBbzJOdzJPTUxNUHpRdFp1K2lvUytQbmZWYWVwcmpkcTJUbjdG?=
 =?utf-8?B?M1ovZGwzc0R5UmtTaWFOYVJES0lXcHVpajljY3g1ZWFrc08wV2NOa01aTFc4?=
 =?utf-8?B?b3p3RGtxbEludGVlVjN6ejVxVlo0VjVUMjdkYmJsc0FIZlUwbHUrVURVN1d5?=
 =?utf-8?B?SG0xVnNEYUxic2xQMEx3ejFLeXVPM3IrMDBDZmVZQzB2SnRiQlU0aTJWVldS?=
 =?utf-8?B?K1Z1SlVxWjJRNXo0aGRmdkxQTG55RE1rMVBCTjYzOXpKbGxWamYxbFpyZ0tW?=
 =?utf-8?B?dmdmaDVadnJHSjNBWGZFNzhaMFEzMEtScU0vYk84bmNxUHZodE1mVzh3QjBD?=
 =?utf-8?B?SFJJUExJcmZ2Q1krcTQ0c3BsL0pxYmtJQXFGMjUvdUZVRThKT3cyMHhpT0JL?=
 =?utf-8?B?d3VsWU5aUkppSitZSytKWC95bjYzQXhRd0RIVjVONThoUmNYdzBITk1SUTBB?=
 =?utf-8?B?TnVlYjZHQXZwVndHNGRnaEJKUjIzcnVuam1tQVZ4a3BIWkd5OEVxT3NQRVA5?=
 =?utf-8?B?Z2lXSVZVdUR0K1NJOEZKcGpGcGdnbjlFTVZxdGNlL3ZWTFZvMFVySDBtbWhN?=
 =?utf-8?B?My9LNXdCWE5TQTNBMDJnaFBjQlFxcWJ5MnR4L0ljV2NEM0hCdWwzM1k1Sll3?=
 =?utf-8?B?aWhJS01ZN1JlTG5CUldJcjB6Q01zUWtSK3NkeW5kLzlIbGN2SzQrR3N6OE9V?=
 =?utf-8?B?YVRDOTBPRWxyQ1g3Zi9UYUllZkh5dk92S3l5M09iYmtlSnFXTW94U2p6SzRL?=
 =?utf-8?B?N2tRenc0Zkt0bHBpWWE5QXplT3dMSHBta1lNbjQwdndzZEhkNGwvNDFqVm5I?=
 =?utf-8?B?Y3duV2VBbDd6SE45V2hwUWtvMHVEUmJtS2tvaVB1M2VadjVTTEdEeklOSFhz?=
 =?utf-8?B?U1ZKeGFLd1J4M2Nxc1IwOEFLaE9HL1BDNENwS1lFMVF3OTVjK2dQVkY2SENt?=
 =?utf-8?B?Uk9BT1lCOU95cEoxY2tzS2Ewakh6SmJDdjBNMXBUd21HblZ1WWkxTHpNZ2pY?=
 =?utf-8?B?MmdmUU0vYlhzY0FOaEFNUEVab2t0bk5rckZwc1VtY2FqOHNPeXlsZz09?=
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
X-Exchange-RoutingPolicyChecked: FooOBapwQgGQtI48nj+j6OHd7QUH3TJuJTCkYU0zr9Iq9rzY+UXWv3Wi3J7sWY4zSsdF+NONihvGjZFPs3MJoS1EbEs+qNK7qTwiQYbJluWa15ghedd5Ww3ZO7LIIHcGWpU8l4wUfK5SOQ5imEMNo8uCK/FP5McC/rd4ZjBTSXJ8ob9XLG+/T8v3PQGHK2NNMNhfSC8Z8FO9r7sfU15axQZcp28cuBxpsHVbLeSTrZyaePmBRjg/BZ4y4g4bhAtSUkDTBnIZjnpJLsJIAhfJi1hkqT8As3Wn3O/utstw09sccSBD9fXLbT7cr3mIaHou+gYho0+StZtKeyCVG/cCjQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB8591.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c0ad1f9-ba4b-473c-d1c4-08df6591aef0
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 09:54:08.8857
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ar5LkI9kpBIyqmow1oN5Is6SW60Xc8siVXN0HR84y8y6MsIKUD+EoUHyhfxH213T0xL8apllF+trl0iQFZCckA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9539
X-MTK: N

PiA+ID4gRG9uJ3QgeW91IGhhdmUgYW4gQUNQSTAwMTggSElEIHRoYXQgd2FzIGRlZmluZWQgdG8g
ZGVzY3JpYmUgbWFjaGluZQo+ID4gPiBjb25uZWN0aW9ucz8gVGhhdCdzIHN1cHBvc2VkbHkgaG93
IFdpbmRvd3MgZHJpdmVycyBidWlsZCB0aGUgbW9yYWwKPiA+ID4gZXF1aXZhbGVudCBvZiB0aGUg
bWFjaGluZSBzdXBwb3J0IC0gd2hpY2ggZW5kcG9pbnQgaXMgY29ubmVjdGVkCj4gPiA+IHdoZXJl
Lgo+ID4gPiBNYXliZSB0aGlzIGlzbid0IHVzZWQgaW4gV2luZG93cy1vbi1BUk0gcGxhdGZvcm1z
Pwo+ID4gPiAKPiA+IAo+ID4gV2luZG93cyBvbiBBUk0gYWxzbyB1c2VzIHRoZSBBQ1BJMDAxOCBI
SUQuIFdlIG5ldmVyIHRha2UgaXQgaW50bwo+ID4gY29uc2lkZXJhdGlvbiBiZWNhdXNlIGl0IGlz
IG5vdCBhIHByaXZhdGUgSElELCBhbmQgbm8gcHJlY2VkZW50IGhhcwo+ID4gdXNlZAo+ID4gdGhp
cyBISUQuIERvIHlvdSBzdWdnZXN0IHRoYXQgd2UgdXNlIHRoaXMgSUQgdG8gcmVnaXN0ZXIgdGhl
IG1hY2hpbmUKPiA+IGRyaXZlcj8KPiAKPiBXZWxsIGlmIHlvdXIgbWFjaGluZSBkcml2ZXIgbW9k
ZWxzIGNoaXAtc3BlY2lmaWMgY29ubmVjdGlvbnMgYmV0d2VlbiBBRkUKPiBhbmQgU291bmRXaXJl
IG1hbmFnZXIgdGhhdCB3b3VsZG4ndCB3b3JrIGluZGVlZC4gVGhlIEFDUEkwMDE4IHdhcwo+IGlu
dGVuZGVkIHRvIG1vZGVsIGV4dGVybmFsIGNvbm5lY3Rpb25zIGZvciBkaWZmZXJlbnQgZW5kcG9p
bnRzLCBub3QKPiBpbnRlcm5hbCByb3V0aW5nLiBTbyBJIGd1ZXNzIHlvdXIgZXhpc3RpbmcgY2hv
aWNlIG9mIHJlZ2lzdGVyaW5nIGEgbmV3Cj4gZGV2aWNlIGlzIHRoZSBvbmx5IHNvbHV0aW9uLiBZ
b3Ugc2hvdWxkIGp1c3QgZG9jdW1lbnQgdGhpcyBkZXNpZ24gY2hvaWNlCj4gZm9yIHRoZSByZWNv
cmQuCj4gCgpPSy4gSSB3aWxsIHJlY29yZCB0aGUgZGVzaWduIGNob2ljZSBpbiB0aGUgYXBwcm9w
cmlhdGUgcGF0Y2ggaW4gVjIuICAKCj4gPiBUaGUgT3h4eC9JeHh4IHdpZGdldHMgYW5kIHRoZSAn
T3h4eCBJeXl5IFN3aXRjaCcgYXJlIGRlZmluZWQgaW4gdGhlIEFGRQo+ID4gZHJpdmVyIHVuZGVy
IHNvdW5kL3NvYy9tZWRpYXRlaywgd2hpbGUgdGhlIFBESXggd2lkZ2V0cyBhcmUgZGVmaW5lZCBi
eQo+ID4gdGhlCj4gPiBTb3VuZFdpcmUgbWFuYWdlci4gT25seSB0aGUgbWFjaGluZSBkcml2ZXIg
Y2FuIHNlZSBib3RoLCBzbyB0aGUgcm91dGVzCj4gPiBsaW5raW5nIHRoZW0gKGZvciBleGFtcGxl
IE8xNTAgLT4gUERJMiwgUERJNyAtPiBJMTY4KSBhcmUgYWRkZWQgdGhlcmUKPiA+IGFzCj4gPiBj
YXJkIHJvdXRlcy4gVGhlIEkvTyBwb3J0IHdpZGdldHMsIHRoZSBtaXhlcnMgYW5kIHRoZSBGRS10
by1wb3J0IHJvdXRlcwo+ID4gc3RheSBvbiB0aGUgQVNvQyBzaWRlLCBhcyBpbiB0aGUgZXhpc3Rp
bmcgTWVkaWFUZWsgZHJpdmVycy4KPiA+IAo+ID4gRG8geW91IGhhdmUgYW55IGJldHRlciBzdWdn
ZXN0aW9ucz8KPiAKPiBJIGRvbid0LiBUcmFkaXRpb25hbGx5IHRoZSBtYWNoaW5lIGRyaXZlciBp
cyBhIHdheSB0byBjb25uZWN0IFNvQyBhbmQKPiBjb2RlYywgbm90IHR3byBwYXJ0cyBvZiB0aGUg
U29DIGhhbmRsZWQgYnkgZGlmZmVyZW50IGRyaXZlcnMsIGJ1dCB0aGF0J3MKPiBub3QgImlsbGVn
YWwiIGVpdGhlci4KPiAKSWYgSSByZW1lbWJlciBjb3JyZWN0bHksIGEgc2ltaWxhciBjb25jZXB0
IGlzIGltcGxlbWVudGVkIGluIG10ODE4OC0KbXQ2MzU5LmMuIEl0IGFkZHMgY2FyZCByb3V0ZXMg
YmV0d2VlbiB0aGUgQUZFIEkvTyBwb3J0IHdpZGdldHMgYW5kIHRoZQp3aWRnZXRzIG9mIERTUCBj
b21wb25lbnQsIHRvIG1hdGNoIHRoZSBTT0YgdG9wb2xvZ3kuIFNpbmNlIHRoZXkgYXJlCnNlcGFy
YXRlIGNvbXBvbmVudHMsIHRoZSBtYWNoaW5lIGRyaXZlciBsaW5rcyB0aGVtLgoKPiA+ID4gQW5k
IGFjdHVhbGx5IGhvdyB3b3VsZCB5b3UgaWRlbnRpZnkgYW5kIGhhbmRsZSBkaWZmZXJlbnQgY2hp
cHMgc2luY2UKPiA+ID4geW91Cj4gPiA+IHJlbHkgb24gZml4ZWQgSElEcz8KPiA+ID4gCj4gPiAK
PiA+IEN1cnJlbnRseSwgaHdfdmVyIGlzIGNvbmZpZ3VyZWQgaW4gYm90aCBzb3VuZHdpcmUgYW5k
IEFGRSBBQ1BJIHRvCj4gPiBpZGVudGlmeQo+ID4gZGlmZmVyZW50IGNoaXBzLiBBZGRpdGlvbmFs
bHksIGRpZmZlcmVudCBtYWNoaW5lIGRyaXZlcnMgZXhpc3QgZm9yCj4gPiBkaWZmZXJlbnQgY2hp
cHMgaW4gdGhlIGV4aXN0aW5nIE1lZGlhVGVrIGRyaXZlci4gSG93ZXZlciwgdGhlIGRyaXZlcgo+
ID4gaW1wbGVtZW50YXRpb24gZm9yIGZvbGxvdy11cCBjaGlwcyBpcyBzdGlsbCB1bmRlciBkaXNj
dXNzaW9uLCBhbmQgdGhlCj4gPiBwbGFuCj4gPiBoYXMgbm90IGJlZW4gZmluYWxpemVkLgo+ID4g
Cj4gPiBIYXZlIHlvdSBvYnNlcnZlZCBhIHBvdGVudGlhbCBwcm9ibGVtIGluIHRoZSBjdXJyZW50
IGRlc2lnbj8KPiAKPiBObywgaWYgeW91IHVzZSBzb21lIHNvcnQgb2YgaGFyZHdhcmUgaWRlbnRp
ZmllciBpbiBhZGRpdGlvbiB0byB0aGUgSElEcwo+IHlvdSdyZSBnb29kLgo+IAo+ID4gRWFjaCBw
bGF5YmFjayBQREkgKFBESTItUERJNikgaGFzIGEgZGVtdXggdGhhdCBjYW4gY29ubmVjdCBpdCB0
byBhbnkgb2YKPiA+IERQMi1EUDYsIGFuZCBlYWNoIGNhcHR1cmUgUERJIChQREk3LVBESTE1KSBo
YXMgYSBtdXggdGhhdCBzZWxlY3RzIHdoaWNoCj4gPiBvZiBEUDctRFAxNSBmZWVkcyBpdC4gVGhl
ICJQREluIERlbXV4IFNlbGVjdCIgLyAiUERJbiBNdXggU2VsZWN0Igo+ID4gY29udHJvbAo+ID4g
Y2hvb3NlcyB0aGUgYWN0aXZlIERQLCBzbyBhIFBESSBpcyBjb25uZWN0ZWQgdG8gYXQgbW9zdCBv
bmUgRFAgYXQgYQo+ID4gdGltZS4KPiA+IAo+ID4gwqBQbGF5YmFjazoKPiA+IAo+ID4gwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgKy0gIkRQMiIgLT4gRFAyCj4gPiDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCArLSAiRFAzIiAtPiBEUDMKPiA+IMKgUERJMiAtPiBQREkyICstICJEUDQiIC0+
IERQNAo+ID4gwqDCoMKgwqDCoMKgwqAgRGVtdXggKy0gIkRQNSIgLT4gRFA1Cj4gPiDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCArLSAiRFA2IiAtPiBEUDYKPiA+IAo+ID4gwqAiUERJMiBEZW11
eCBTZWxlY3QiID0gTm9uZS9EUDIuLkRQNgo+ID4gCj4gPiDCoENhcHR1cmU6Cj4gPiAKPiA+IMKg
RFA3wqAgLSAiRFA3IsKgIC0rCj4gPiDCoERQOMKgIC0gIkRQOCLCoCAtKwo+ID4gwqAgLi4uwqDC
oMKgwqDCoMKgwqDCoMKgwqAgKy0+IFBESTcgTXV4IC0+IFBESTcKPiA+IMKgRFAxNSAtICJEUDE1
IiAtKwo+ID4gCj4gPiDCoCJQREk3IE11eCBTZWxlY3QiID0gTm9uZS9EUDcuLkRQMTUKPiA+IAo+
ID4gCj4gPiBBIFBESSBjYW4gY29ubmVjdCB0byBvbmx5IG9uZSBEUCwgYnV0IGl0IGNhbiBhY3R1
YWxseSBjb25uZWN0IHRvIGFueSBEUAo+ID4gKHRob3VnaCB0aGlzIGxpbWl0YXRpb24gbWF5IGJl
IHJlbW92ZWQgaW4gVjIsIHdoZXJlIHBsYXliYWNrIGNvdWxkIG9ubHkKPiA+IGNvbm5lY3QgdG8g
RFAyfkRQNiBhbmQgY2FwdHVyZSBjb3VsZCBvbmx5IGNvbm5lY3QgdG8gRFA3fkRQMTUpLgo+IAo+
IEFoIG9rLCBJIHRoaW5rIHdlIHdlcmUgdGFsa2luZyBwYXN0IGVhY2ggb3RoZXIuCj4gCj4gSW4g
dGhlIG9yaWdpbmFsIENhZGVuY2UgZGVzaWduLCB0aGUgUERJIGhhZCBzY2F0dGVyL2dhdGhlciBj
YXBhYmlsaXRpZXMsCj4gd2hlcmUgdGhlIGRhdGEgY291bGQgYmUgc2VuZCB0byBtdWx0aXBsZSBk
YXRhIHBvcnRzIG9yIHJlY2VpdmVkIGZyb20KPiBtdWx0aXBsZSBkYXRhIHBvcnRzLiBJbiB0aGlz
IGRlc2lnbiwgdGhlICdNdXgnIGlzIHJlYWxseSBvbmx5IGEgMToxCj4gcm91dGUgc2VsZWN0b3Iu
Cj4gCj4gV2UgaGFkIGEgc2ltaWxhciBmbGV4aWJpbGl0eSBpbiB0aGUgSW50ZWwgZGVzaWduLCBi
dXQgd2UgZW5kZWQtdXAKPiByb3V0aW5nIFBESW4gdG8gRFBuLiBUaGVyZSB3YXMgbm8gcG9pbnQg
aW4gbWFuYWdpbmcgYSBtb3JlIGZsZXhpYmxlCj4gcm91dGluZyBzaW5jZSB0aGUgU29DLXNpZGUg
ZGF0YSBwb3J0cyBjb3VsZCBiZSBwcm9ncmFtbWVkIGF0IHdpbGwKPiAoSHN0YXJ0LCBIc3RvcCwg
b2Zmc2V0LCBldGMpLgo+IAo+IFVubGVzcyB5b3UgaGF2ZSBhIHN0cm9uZyByZWFzb24gdG8ga2Vl
cCBhIGZsZXhpYmxlIERQSW4tRFBtIHJvdXRpbmcgSQo+IHdvdWxkIHN1Z2dlc3Rpbmcgc2ltcGxp
ZnlpbmcgaXQgdG8gMToxIC0gb3IgZml4ZWQgYXNzaWdubWVudHMgZm9yCj4gcGxheWJhY2sgYW5k
IGNhcHR1cmUgYXMgcmVxdWlyZWQuCj4gCj4gClllcywgd2UgbmVlZCB0aGUgcm91dGluZyBiZWNh
dXNlIG9mIGEgbGltaXRhdGlvbiBpbiB0aGUgSVAgaW50ZWdyYXRpb24uIEluCnRoZSBvcmlnaW5h
bCBDYWRlbmNlIGRlc2lnbiBhIFBESSBjYW4gY2FycnkgdXAgdG8gOCBjaGFubmVscywgYnV0IG9u
IE1UODkwMQplYWNoIFBESSBpcyBjb25uZWN0ZWQgdG8gb25seSBvbmUgcGFpciBvZiBJL08gcG9y
dHMgKEl4eHgvT3h4eCksIHNvIGl0CmNhcnJpZXMgb25seSAyIGNoYW5uZWxzLiBNdWx0aS1jaGFu
bmVsIHN0cmVhbXMgYXJlIHRoZXJlZm9yZSBidWlsdCBmcm9tCnNldmVyYWwgUERJcy4gT25lIERQ
IHRha2VzIGEgZGlmZmVyZW50IG51bWJlciBvZiBQRElzIGRlcGVuZGluZyBvbiB0aGUKY2hhbm5l
bCBjb3VudCBhbmQgdXNlIGNhc2UgKGZvciBleGFtcGxlLCAyIGNoYW5uZWxzIHVzZSBQREkyLCBh
bmQgOApjaGFubmVscyB1c2UgUERJMuKAk1BESTUgb24gdGhlIHNhbWUgRFApLCBzbyBhIGZpeGVk
IFBESS10by1EUCBhc3NpZ25tZW50CmRvZXNuJ3Qgd29yay4gVGhlIGRlbXV4L211eCBzZWxlY3Qg
bGV0cyB1cyBhdHRhY2ggdGhlIHJlcXVpcmVkIFBESXMgdG8gdGhlCkRQLgoK
