Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920024;
	b=zoucdyoFNx5eBv4n4h3waNwjRlSlL8FXSU3CtdMmjcFY0LKDg72LPBcsVNjPqmwlMcNm
	 4YxNI7CqiZp+OiA7cxTfNNt4uBAg3ZAgys6Wd4s12W2ol615+fY47YPjq6tZrTRL2WVa1
	 pqF2Bg5Q0wJUzKI9B+eU7sYsI8QiTKfxuN7/Y0idQtiScepiYma63ppuVhH8r3dvgSrrl
	 io8Ixv4dfqY8qTpFBwKEnOHnwLLprzEbyIIH58Z7JaV376Llv9yBjm2BOGB2jOLTlaw+f
	 EgAvRgsiLaEvo/dEyLb6HjGqmimYG/ZL3scs7Vg0biFnoJ3id9tyqUzfn52Vbmk2ypw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920024;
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
	bh=8jEXwWAL5kSshNoKyF0bUU3s3kwkire/F99XkaV4MDI=;
	b=1vB5AhO0lBCK+VkApFlZ86rwsHHjyCqZR4JSKA6ETc6pyFF30vGtx+q4JKInLATLgAMx
	 Zy13Gx4Mm5obL1Fa7O4dNpXyOtOlEHhaMN4aKL6qXGFCn0EAegOJr6/8jizpBZZkAq5SI
	 +KVnnq6YfvWpYn+FLPfqyQhF9wJnT9evGXyH5Oy5lw06lVIBAWAq8k4ndSTu/b1qEbnHA
	 73soKob8y9EooySngrtwjFU4M290YD8cqWbIx+nsCL4JXAwL31FBfvZ1TKtbZ8ETlw5DR
	 PVwJenVYAA71oh4hal1m4T2xQTh1zi0j8TK9d5Rhxgs4XOmC+z2PLUVZOzRVQ6BmOlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qJEgxBpz;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=jcQo1T3N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A11E606A31A;
	Tue, 22 Dec 2026 06:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A11E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qJEgxBpz;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=jcQo1T3N
X-UUID: d44023dafdce11f1a7aecdb2598be72c-20261222
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=8jEXwWAL5kSshNoKyF0bUU3s3kwkire/F99XkaV4MDI=;
	b=qJEgxBpzOgLhDTdBXmjyHKx0o8f29k0qp231Xy2xC5YOJEa8kH97+IJ+LF2ZU3UG8nnwhocyTayrbuWSl0pSKrnMv8ppR1DCvmgd30exae4Tro4it9gVmBhguOM1eNhYltHepEBWkB/eoy+sQO7TrRsFltW7H0UhZHZR3NoYHes=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:17c07515-d774-4074-a947-cc85045a8a15,IP:0,U
	RL:0,TC:0,Content:6,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:6
X-CID-META: VersionHash:d36851b,CLOUDID:5967b028-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|160|836|865|888|898,TC:-5,Co
	ntent:4|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil
	,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d44023dafdce11f1a7aecdb2598be72c-20261222
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 370232544; Tue, 22 Dec 2026 14:13:39 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 14:13:38 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 22 Dec 2026 14:13:38 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBKIP+Aoh3Ms7t7kifLNuZxwcW7c5nR5SW6sUXyDgYdxlQHCIQr2x42fuLia73tcRxN+3rwiTImId92fCqSSBmv0hYZ/n3X2iuVFeT7CjBsNZqnKFkrw6gCSh4mp+bYupWS46IWpkEgYuHZ7e/KNsKnGvkfu0z5LNw9EauBzIpAqsdAnnblqGAgoUTqmr2dzZSAwbpNGMRqnEES6SKOWhvcwc5jX3jCIMpgixAv5aTLLcr8Q+dW7XnKSe2JfwfKkMfoE1zxhfdBwe1M/Qpb5/rWeCY9/++laUV2LtLpUcnfons9fCFnOmD+LujbFsHFPNEWtza7kNJsQU446lamA+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8jEXwWAL5kSshNoKyF0bUU3s3kwkire/F99XkaV4MDI=;
 b=ahRyxmz1iH/t/3/k+Us6f0OXQ9cDyOExTglwgJU3uciVmuiBE0CiQ38jkb6xt3E7g9K4RWkwOlJSiWioyRPIAi/hxR6wN0uP3R4YxJv4kdBS0MZPapbr5iuWH0/gdHodUquAg6IVzsoVrYL3sMYOQtp2mgRD8mawZc2DapojufryJuUgVERcTsjBMqaty4hYX2IhVR7xKVssreFQGGUSzI2qAwpkZ3ldCET8EdOGEr+LgsYxyp7NnrQHypX9mlUeERwz9Rj308jS1qaN0/6sNDl0nRlH0xKHFcjEjSCP6npZtRYsnDPOpxZH48UOu5D7YE0Uo93saAMB+wzSprYyAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8jEXwWAL5kSshNoKyF0bUU3s3kwkire/F99XkaV4MDI=;
 b=jcQo1T3N1G/r733ScQwWUiNumIxASBzY0qk3ilLupsHJpfImfISXjVvRfhze1ADQH3Tb36iQeIZjAjANEHSbnnRWPdffTUtmFrPMDYH0O78mWJyade0HEJEnSw2Y7ag+a+p3jB87L3EXAl8dsFJ25Ufiq7akNJWRHgrQFb3BUjc=
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com (2603:1096:405:85::13)
 by TYZPR03MB6767.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:13:34 +0000
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062]) by TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:13:33 +0000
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
Subject: Re: [PATCH] ASoC: mediatek: mt8901: limit the front end formats to
 the back end codecs
Thread-Topic: [PATCH] ASoC: mediatek: mt8901: limit the front end formats to
 the back end codecs
Thread-Index: AQHdkduSH2HB1Sq59U6SNZiY9tESJg==
Date: Tue, 22 Dec 2026 06:13:32 +0000
Message-ID: 75ed828e6ebf645f48d5ebe9fc85cab59b1432a7.camel@mediatek.com
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB8591:EE_|TYZPR03MB6767:EE_
x-ms-publictraffictype: Email
client-request-id: bdc03fe0-a185-4fab-89cf-d1c2da50418d
request-id: 4b63ed8f-acb1-4914-82df-08df5ff2b4cd
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|261021121427099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|5023799004|11063799006|56012099006|10067099003|18002099003|6133799003|3023799007;
x-microsoft-antispam-message-info: DCUXeUiUHFp1w9WCOs26lVfuZwwxpFXZYchCINAMNSV/6+1IX0X5qMaAc0uKEye+LUz7285IlSpmiBpzEqXTEbX0rI5cL40Cq0nATw3XXRZFBsxN+W3p2qB3P4W+hogCHx4r3M/gPsTGq6GTHEpmv9C9LHxh5uuzpQq7nckkNhkSamxj+KUTVsKyGH4Cs+kYuEwf/nOcHfDaMSgb93m2huOrzhXRUNhE73HFcL6fl9GC1K2u+vnQ9tQlxuW0Xe4aVGtjUgx4d7o5FD7Z38scN1VuS7dVNsgVpC/hKNh7aiq2Tx0I20EU9Lzm7ETYhl4OhEJXb/CnLyZbh9Fc67tF697tBfuJvNdSpMqkC/1RHmQGFVTgBPSaW61vWvMNNhMOamTv46Irw1wVZqxLzPYPq/mhOS6Fw9uUwAFXfvgyqx5NtF6RVMVFXf4HPycgK6QnH2MIUVygbwHG8kjhEBiixoBBx/vHuIHv4Jt/DILyuk7e6/LTLlpr5YPUUtFeJSRevk4ppHpLbVAYi/xDzbmpR1oE4QspKv0qukocQgTTZh8ZU5pSrhvsI3OSlxpTMsPsmi3KDKSxdEIrxIAcvMdzswLVmisBER5j5I2Bfhy4W2g2V1fpVtqtfGVTL1Xq26zdE8nm692bP2IN907j+YVrumx7+0UBjxllFPpM54oTZmM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(261021121427099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(10067099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cW5TK0dqTURaNEc1L1lvK3VxR0tzc3Vvd0dsVXV6elZKQ1grLzBnWjhQbXBM?=
 =?utf-8?B?dGNUT0laUHJ4UFg3aUFSaGwwZlFrNHRta1VKT1RvTUVocXlDZ29lMHI0emlS?=
 =?utf-8?B?VE5oMk91NHc0UnZ3NVJ3QkJBdWEyc0hTbHdzM0hNQW56SzQ4S0laWVdHaU8x?=
 =?utf-8?B?SVEyZ0cyVUlkbzNqby9zMC9wclNsNVV4T3Y3cUU1SHBFR1RhL2lyWStSaUho?=
 =?utf-8?B?aWxVTFJEbGVUSndVbVVzR0pnTlhiUDBCQ00wQjF6YkNXdG5veFJNTFNtZWw3?=
 =?utf-8?B?MmlxOXpDWDJxY29TUnJmdW94aEpqSWpoNjZZOFNzcThsbFl3THFWTDd0ZSsv?=
 =?utf-8?B?WjZOZU1KamRjMGQ0V1pJSzNRVUcvUGEwVExsYWdqRmUwSDJKdFVkb3lIQTkw?=
 =?utf-8?B?NElpc2U1Ri9KS0Vkb3FKNm1ROGlGc2U3ell4bnd1czZPTXJ1czU1eXZOc3M5?=
 =?utf-8?B?YnpDcTlsdzFMTExVSm5kR2lwa2FyS1VvUnQ1c2EwK1E5cm1GYnNpdmRTN3V1?=
 =?utf-8?B?Ymp6ejkxUU9QMXdTTlFoaEYrbk1yYm8yNSthZ0Q2dFVSS3o3WTJFMzFPL1Zj?=
 =?utf-8?B?S3htVFQ5NldFZUx3RGRseHphWEc0TTFMN282WDhkNVlCWUdaZHZaUzQxSmtC?=
 =?utf-8?B?ZkRvb2VuZzd3UEVNc2xCTlp0L09tY1ZzbmVMQjlrdm41WDBoTHp3UHVMUVRh?=
 =?utf-8?B?QnF1ZkhXVUhlRVVoVGN2NnJyZE9GMFk1TFBJcSt0dFpJWGpoUEFtSTQ5MEhB?=
 =?utf-8?B?MGhENDArRDlHc2REekdwd0VsVGFoWVhRSWZMemh2S0w4a1Z5VFhDdHlVditi?=
 =?utf-8?B?bC80bW10RFRpajBSS3Fab0pobkVXTnlabFR4aEpDZUloZWlrK3NVWEFhbSto?=
 =?utf-8?B?dDZSSzFBbmlsQzZNa2xUUVRyQTNpSlpxN1l0dEFLVHJiSUJNRmJNV1JDbjNC?=
 =?utf-8?B?UmNnQkpBSnF0SUw2OU91bWR2MC9Nd0RUZzc1Z2RCaTRISTdWRC9vRzkreEZK?=
 =?utf-8?B?bEY3d2pyRkdURnRFdFd3dHNDejZJNE9pMkhGeklhMmJxUGJraGV3N3FNRzly?=
 =?utf-8?B?b0pIazdCYVpOTk5ZWUJGb2IwQnU1T1ZJY3RIKzZHQTZGSmNobTFUNkFxM0tZ?=
 =?utf-8?B?L2tlTEtMQVQxRllrdlk5WEltTXJ6Q1IzOU1ocFJ0dVdBQkhWaEpVVHBtMG5r?=
 =?utf-8?B?QlNmdTNleGJOM2VxVEhBbldkdFkyamI5UDVCZGRWZGw0RHZNWVlXU3labTJT?=
 =?utf-8?B?RDZyQVh4VFkvcUwzczR0YkE3aTBDbzJWWnJ6UWR0cEpjR2kvN1RoZjI3S255?=
 =?utf-8?B?OS9mTmFUWjRUalhTUS9wQ2J4WlFod01tRzVraEdtYU5ubjRmeVdIaTh6YnBS?=
 =?utf-8?B?Vnh4c056VXdyWXpDYy9WLys3SjhZdExMYS80NmNvbE9Rc0F3ZXF0V2VxdjhP?=
 =?utf-8?B?bE9VQ3hQbDFabTJhWk9wNjZCckJFT204eEVPallMYjV1eGs1RUU1alVYQ1ox?=
 =?utf-8?B?SEVtVzVhM01hVWtaOTJjMkswampCZ0l6NlEycjR4YkRaQklMQ3dzQndMUDNy?=
 =?utf-8?B?aG9LN2p2WG1PQXNkKzVqVS9ES3U0d3NOTkxrd0hKRnd0bFQ0aDBBdTRabGhT?=
 =?utf-8?B?UENiRjljRUs2WnppallnLytrSTA0RXQ4Z1Rhci9xck9iWVFJMktieE16WUxo?=
 =?utf-8?B?QUkwQkZoLzErTEJ0N21kRUFpNGR0UCtrZjdMMU5GR2dEalpnVDZhbDhVZlN3?=
 =?utf-8?B?RXQ1QU53WnRiWWwzZSswemhWWFZiYVIraXAwSlpxTTZjUUFDU1owZUUzZEo5?=
 =?utf-8?B?SE9sMVB3RHRCK1ZCL0VKZktiQWVKSDVYeWQ1dzBJSEFkVms3YTdOY08zckVU?=
 =?utf-8?B?NnBTaVc2anNGb1dxa3krOGU5MnByVVVhL1RUbE10eUJZYXE0SFVTTkR4ME5W?=
 =?utf-8?B?KzVVRFBhc2NBU1V1SFhRaTErZHlNWi9TZFFjOFIxRmswVmE4YmhmRGhmYlVm?=
 =?utf-8?B?eStuclV0bnhGOUVxMkJPZ3A2TzJ5U0JaSC9EV3VyVnNGSFJPNWtUT2c1NG55?=
 =?utf-8?B?U3ovWWdRbmE3RGI3U1BydVBEMzFYVFhmU3gyVzduRnlKcm91TUFwK2JjYk4y?=
 =?utf-8?B?bWlxWnd6SW5QUExDMytpbmphOWI0RVZuaEdKRE45bURJcGhNQmtBdDNJSzZS?=
 =?utf-8?B?NXFTNFdsRzJlaFA4cURXKzFVaGo4T200aTVGcTJJVXRWbkdVaDhFTUU2ZC94?=
 =?utf-8?B?S1VzTHZvaFF4WGlCVHVvbmJpbHZ1aXhQOUN5WFA5RktzMmJpZEp2WUd5Tmcw?=
 =?utf-8?B?ckRsMWNDOU9CN2QxRmxXeUxPaXlSejMvOUFWT1VrL0oweG9OZUtEQT09?=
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
X-Exchange-RoutingPolicyChecked: Jp1K628e9XzasTZkFDYKo5Tfb+Sn5ooXQsUXGTw6/qqisTtH08IwL+kxzeI/wKLevB0JNC4J2wAKdJyTKHpmRO5mgsITnwKuTjTK2rJYZTe4vEqwZn42MXKtC9taT3grkUEBbKlBKknQCbIyyuLvDpknQhIl0qAFnXafyEF5s9RrbeYdHN9GOjDsO3YNzz4hfWjBOkEB2gupXPD2T5SpAsSSsHNv7XQ0xjJEr48JCovbRS89k1Z2wulFh1hbOFIuX712wWptLwksSw4eBzT4PQOWl/LZ0ETFFp6FfH14RCi+qfcTI5io2EnNDjJdouJOaVjAcQjNF3z5DdXnOc2xRw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB8591.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b63ed8f-acb1-4914-82df-08df5ff2b4cd
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:13:32.9568
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6c+PIZci/Qil7kWtfWTDB4tujL2b11U3seu+aSmOZcLRCeovkS9WlfF32DYi+zZlHEUmL6ouA7EnBmZ7+ZjSXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB6767
X-MTK: N

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDE1OjQ1IC0wODAwLCBEYXZpZCBDZW1pbiB3cm90ZToKPiAK
PiBFeHRlcm5hbCBlbWFpbCA6IFBsZWFzZSBkbyBub3QgY2xpY2sgbGlua3Mgb3Igb3BlbiBhdHRh
Y2htZW50cyB1bnRpbCB5b3UKPiBoYXZlIHZlcmlmaWVkIHRoZSBzZW5kZXIgb3IgdGhlIGNvbnRl
bnQuCj4gCj4gCj4gVGhlIEFGRSBmcm9udCBlbmRzIG9mZmVyIFMxNl9MRSwgUzI0X0xFIGFuZCBT
MzJfTEUuIFRoZSBjb2RlYyBvbiB0aGUKPiBTb3VuZFdpcmUgYmFjayBlbmQgbWF5IGFjY2VwdCBs
ZXNzOiB0aGUgU291bmRXaXJlIERBSXMgb2YgdGhlIENTNDJMNDMKPiBhbmQgdGhlIHBsYXliYWNr
IERBSSBvZiB0aGUgQ1MzNUw1NiBvbmx5IGRlY2xhcmUgUzE2X0xFIGFuZCBTMjRfTEUuCj4gTm90
aGluZyBsaW1pdHMgdGhlIGZyb250IGVuZCB0byB0aGF0LCBzbyB1c2VyIHNwYWNlIGNhbiBvcGVu
IFMzMl9MRSBvbgo+IHN1Y2ggYSBib2FyZCwgYW5kIFBpcGVXaXJlIHBpY2tzIGl0IGJ5IGRlZmF1
bHQuIFRoZSBzdHJlYW0gdGhlbiBzdGFydHMKPiB3aXRob3V0IGFuIGVycm9yLCBidXQgdGhlIGxl
ZnQgY2hhbm5lbCBpcyBkaXN0b3J0ZWQgYW5kIHRoZSByaWdodAo+IGNoYW5uZWwgaXMgdmVyeSBx
dWlldCwgb24gdGhlIHNwZWFrZXJzIGFuZCBvbiB0aGUgamFjay4KPiAKPiBTZXQgZHBjbV9tZXJn
ZWRfZm9ybWF0IG9uIHRoZSBmcm9udCBlbmQgbGlua3MsIHNvIHRoYXQgdGhlIFBDTSBvbmx5Cj4g
b2ZmZXJzIHRoZSBmb3JtYXRzIG9mIHRoZSBjb2RlY3Mgb24gdGhlIGNvbm5lY3RlZCBiYWNrIGVu
ZC4gUzMyX0xFIGlzCj4gdGhlbiByZWZ1c2VkIG9uIHRob3NlIGJvYXJkcy4gSXQgc2hvdWxkIHN0
YXkgYXZhaWxhYmxlIHdoZXJlIHRoZSBjb2RlY3MKPiBkZWNsYXJlIGl0LCBmb3IgZXhhbXBsZSB3
aXRoIHRoZSBSVDEzMjAgYW1wbGlmaWVycywgYnV0IHRoYXQKPiBjb21iaW5hdGlvbiB3YXMgbm90
IHRlc3RlZC4KPiAKPiBUZXN0ZWQgb24gYSBib2FyZCB3aXRoIG9uZSBDUzQyTDQzIGFuZCBmb3Vy
IENTMzVMNTYsIG9uIGEgZG93bnN0cmVhbQo+IGtlcm5lbCB3aXRoIHRoZSBzYW1lIGZyb250IGVu
ZCBmb3JtYXRzIGFuZCB0aGUgc2FtZSBtYWNoaW5lIGRyaXZlcgo+IGxvZ2ljOiBiZWZvcmUgdGhl
IGNoYW5nZSBTMzJfTEUgaXMgb2ZmZXJlZCBhbmQgcGxheXMgYXMgZGVzY3JpYmVkCj4gYWJvdmUs
IGFmdGVyIGl0IHRoZSBQQ01zIG9mZmVyIFMxNl9MRSBhbmQgUzI0X0xFIG9ubHkgYW5kIFMzMl9M
RSBpcwo+IHJlZnVzZWQsIG9uIGJvdGggdGhlIHNwZWFrZXIgYW5kIHRoZSBqYWNrIFBDTS4KPiAK
PiBGaXhlczogMTExM2I0NGQ0NTJmICgiQVNvQzogbWVkaWF0ZWs6IG10ODkwMTogYWRkIFNvdW5k
V2lyZSBsZWdhY3kKPiBtYWNoaW5lIGRyaXZlciIpCj4gU2lnbmVkLW9mZi1ieTogRGF2aWQgQ2Vt
aW4gPGRjZW1pbkBudmlkaWEuY29tPgo+IC0tLQo+IMKgc291bmQvc29jL21lZGlhdGVrL210ODkw
MS9tdDg5MDEtc2R3LWxlZ2FjeS1tYWNoLmMgfCAyICsrCj4gwqAxIGZpbGUgY2hhbmdlZCwgMiBp
bnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL3NvdW5kL3NvYy9tZWRpYXRlay9tdDg5MDEv
bXQ4OTAxLXNkdy1sZWdhY3ktbWFjaC5jCj4gYi9zb3VuZC9zb2MvbWVkaWF0ZWsvbXQ4OTAxL210
ODkwMS1zZHctbGVnYWN5LW1hY2guYwo+IGluZGV4IDViNTdjNmJhZTg3OC4uN2RhNDg4YzU5NGU3
IDEwMDY0NAo+IC0tLSBhL3NvdW5kL3NvYy9tZWRpYXRlay9tdDg5MDEvbXQ4OTAxLXNkdy1sZWdh
Y3ktbWFjaC5jCj4gKysrIGIvc291bmQvc29jL21lZGlhdGVrL210ODkwMS9tdDg5MDEtc2R3LWxl
Z2FjeS1tYWNoLmMKPiBAQCAtMTk3LDYgKzE5Nyw4IEBAIHN0YXRpYyBpbnQgY3JlYXRlX0ZFX2Rh
aWxpbmtzKHN0cnVjdCBzbmRfc29jX2NhcmQKPiAqY2FyZCwKPiDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgbGluay0+bnVtX3BsYXRmb3JtcyA9IDE7Cj4gCj4gwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIGxpbmstPmR5bmFtaWPCoMKgID0gMTsgLyogRFBDTSBmcm9udCBlbmQg
Ki8KPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAvKiBvbmx5IG9mZmVyIHRoZSBmb3Jt
YXRzIHRoYXQgdGhlIGNvZGVjcyBvbiB0aGUgYmFjayBlbmQKPiBhY2NlcHQgKi8KPiArwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBsaW5rLT5kcGNtX21lcmdlZF9mb3JtYXQgPSAxOwoKSGkg
RGF2aWQsCgpUaGFuayB5b3UgZm9yIHRoZSBwYXRjaC4KSWYgdGhlIGNvZGVjIGRyaXZlciBtaWdo
dCBub3QgaGFuZGxlIHRoZSBwYXJhbWV0ZXJzIGluIGh3X3BhcmFtcywgaGF2ZSB5b3UKY29uc2lk
ZXJlZCBhZGRpbmcgZHBjbV9tZXJnZWRfcmF0ZSBhcyB3ZWxsLCBnaXZlbiB0aGF0IHRoZSBBRkUg
c3VwcG9ydHMKbW9zdCByYXRlcywgd2hlcmVhcyB0aGUgY29kZWMgdHlwaWNhbGx5IHN1cHBvcnRz
IG9ubHkgYSBsaW1pdGVkIHNldD8KCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGxp
bmstPm5vbmF0b21pYyA9IDE7IC8qIHNhbWUgYXMgQkUgKi8KPiDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgbGluay0+dHJpZ2dlclswXSA9IFNORF9TT0NfRFBDTV9UUklHR0VSX1BPU1Q7
Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGxpbmstPnRyaWdnZXJbMV0gPSBTTkRf
U09DX0RQQ01fVFJJR0dFUl9QT1NUOwo+IAo+IGJhc2UtY29tbWl0OiA0ZDAzNWM4YmMxZjg5MzU4
OWE4MDFhMjA2YzM4MjFiMzg5M2U3MGY5Cj4gLS0KPiAyLjU2LjEKPiAKCg==
