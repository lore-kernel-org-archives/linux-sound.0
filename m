Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476976;
	b=NNglG/MPMv2Y4Hz8lwEVmoVCcNxVxxKza7EH5f8kV80EpGWEv8MTrnFz6WKGlss2pafN
	 /8y/PFpbT1ILDu/EFJiuH0CxkEzLoMiQsfAPjXdgxj5d00HtZpfu/Jy7gpNz+/JJqUrhP
	 E13XXXOsbt3j0egV8c27h73/Pb8rx7PKmxiuH4j9eyH+/ijiQIxkBMaEct3zVcaptP7MJ
	 xsNjYxLMJTxh50JXs+Tj2yIgtDPxlTnqd273M46yNHwDsatzPGjvIWPoEbneiscw8fkWr
	 NK1QAsVF6ogb1N0h7zgR3mUwyfdqY25/1LcUD/NRcVY5smHStifjQc1oa7Q4fuP7ekw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476976;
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
	bh=kb/89FsUQe6b/bJ2h8Jn8skN1mRMFfW1/5VTU4iP6p0=;
	b=FIFwRkyv4upHu+UeN223OmNB61AJw7L3HrE+9qB/EljkBaxTK3vYu+LVNJetFXZ6GAa/
	 b2XD9ZxRbbVzZudfxDSA2eXR0XnCc4ZA7s9QAvxAkrQ8oTK0ImrmFMkb70ulpuIYjhOIN
	 rFlGjUUYMv5Y6phL2lJYkB8wKfZGNWEQRz0yjnWsQgjpABSdHFiRjnpUDe/rrcbAamy1E
	 kkUDwhB7IipqQq3tXZCUuG3CDGAl9SJ2YfLqCAs0yjYduWlG9z3tCFivxcwCof+VYRDNy
	 iynX86X9cYGkQ41Quzd+8S7kgDget+OE1fZ14WLOeM8gcX55otPfTjcRm9bhWojxhxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="n4/5lAwk";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=P2KuqNE5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70089606A31D;
	Thu, 17 Dec 2026 03:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70089606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=n4/5lAwk;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=P2KuqNE5
X-UUID: 45c26506f9c711f1a7aecdb2598be72c-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=kb/89FsUQe6b/bJ2h8Jn8skN1mRMFfW1/5VTU4iP6p0=;
	b=n4/5lAwkQGee5UhFa/linRHS5zTtHLvfnxYPBu5nYYkNKP1KaIy3AArglCJrOg0la8AOZbsnq+Q7pt3ob21ClDgzsNLcfQmbg4/5jcnH8jjgwbh51nHtzRG4JduWFRNe2VBXyI+Xix0Mbuz3whFiSN2je3kwBwtKT+e9YsK+3Rw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8e3f7329-de6a-401c-9b0b-b99199614c25,IP:0,U
	RL:0,TC:0,Content:6,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:6
X-CID-META: VersionHash:d36851b,CLOUDID:e32b8aaa-3e76-4a95-ae47-0a65622b6ce0,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|136|160|836|865|888|898,TC:-
	5,Content:4|15|50|99,EDM:-3|-100,IP:nil,URL:99|80|1,File:130|132|133,RT:0,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 45c26506f9c711f1a7aecdb2598be72c-20261217
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1017733926; Thu, 17 Dec 2026 11:09:28 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 11:09:27 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 11:09:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gHyDvvKq3EeDEuBGivjeFaOVYfRziYHf8avGpkcvR3u5/nwOBvLD6ulx4DMGZ9bxlaNaBQpkwErmJwNMEeacmLUGKmQ88sw9IPG0sn8Bl0DEEA2vF1NaAhGjlTS6HrY/TCdp3R02MXoftbDQPHFQczMEN/wRZQ2gtM+4JxHMfrY4YNRBSbYy64rZvv1k0vuLUk2LzswkXDELPXAqHUHLU0aMNaNSqM+M/Zo4UsM6XiicqUvx56MCnuRRDgym3joEaU+kvcZVCZsUbMpTSJRAgJrC8Y4XlftA6ZrCntJXTWMuKvygjFsDmgrkWX/IW5fmKCJS2jIXx2wjV6D4Sj9clA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kb/89FsUQe6b/bJ2h8Jn8skN1mRMFfW1/5VTU4iP6p0=;
 b=YCfml5jovqEPyPqvOznNXEax5JLkpIMeJRkqdXV03sClURYyL4VeQ03SeVjIKb34p3OKU8vgkfTKfwIGkEHkh+pXob5RLILuoFbdyG4znFEjnKb/ywmkaRVJpVcn0PbKkyePMb9IY2izPlRzJbAFRXP6XA5R8FS4sa2wEopoP/XLsbwX+ilKKm/os966q4rGzpA916EJUifgXQA38aZAa5qtsmblamsxSmRFjRlGi6/23amGLX83/cKZ8WZzmLuhfHk5/1r1uhjqoSQVvFi/aKuy817gh8toeUzDwDFwzWa6QLtZixA+R4gGcw2hSKNaMFdnOQo0OhKie6F14Bewew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kb/89FsUQe6b/bJ2h8Jn8skN1mRMFfW1/5VTU4iP6p0=;
 b=P2KuqNE52LaEPFcD21D+k3x4kbXK7wyWlWsIFGXdvGhdZHdidwFFplM5TRNNm/jW7myKssxBdA/aEECFOmPsPSFbn0tJUCNNif/23Oij9JBunQ6UPLMT/llzwZyD1aSaQRcRGLNc33nD9V5f75z6bF0kNprGiM8pB+/oEh1SVns=
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com (2603:1096:405:85::13)
 by SEYPR03MB7533.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 03:09:23 +0000
Received: from TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062]) by TYSPR03MB8591.apcprd03.prod.outlook.com
 ([fe80::5922:8252:9e2e:3062%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 03:09:23 +0000
From: =?utf-8?B?VHJldm9yIFd1ICjlkLPmlofoia8p?= <Trevor.Wu@mediatek.com>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
CC: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "Matthias
 Brugger" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>,
	=?utf-8?B?V2VpeWkgSHNpZWggKOisnee2reavhSk=?= <Weiyi.Hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Thread-Topic: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Thread-Index: AQHdjdQEweTM0ss/FkSse2fotDFE+Q==
Date: Thu, 17 Dec 2026 03:09:23 +0000
Message-ID: 4d3118591a27558612775dcdfd64686ca56a9149.camel@mediatek.com
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB8591:EE_|SEYPR03MB7533:EE_
x-ms-publictraffictype: Email
client-request-id: c19724df-1d66-453a-b4f7-0435e2c4a43e
request-id: 858dca1f-68d8-44c9-40fa-08df5beb26b2
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261026121527099003|261026130827099003|261022105027099003|261026140227099003|261028144727099003|261026135527099003|261022115727099003|261022075727099003|261021135927099003|261021121427099003|261021133027099003|261021123027099003|261009223027099003|261021130227099003|11063799006|4133799003;
x-microsoft-antispam-message-info: vrfN+KlKQgbHI/dHxk3lOXahxseDl41qoNn4gEw1MjDhJ9E7qz5kVKa3jbSBP2TVZVxz8ovISTA9vSbk5NfU+lAOwJGWFl2qxtSfrLcNNP+elzWvNUvLg3E0wXfXcWY2lihU++j7O+bzilfevVHp30xoyH8A/rIT8mu/r3pN/tUAxpPgGI3HbOrD2d0BTlziuxNnMJbNmF2K+8TU/aX7juGQAYtHn4JP0BrDxhCQ66VqP1h3eUZOMc5jp9lHgfIiXFdLiU2GBTyaO3e7q517jl4wC2+W7isyo1rW0JsF8mY1/IV679KUCRwhbIlHJUU9D+0RdXHRb/KJ1jmy9dmDwlXUz8Kam4zbLegORVy8wzx6mooexgLDjnX3sEwcbC8oio/hDZCm6ht27G8tf3NphbzdJ6GxSrRLT3aTncx7oLfWw8ss0nQ6/5DUH5RC4BhgA28ajoc9yCseBFv4ArAvL5JO/G0bI/6P+GbXxd1UdJzNgoMKuzU97MgCmrVvUWKyZTLstEFzYbUjwhCRI/GSsyYiFyZBLlHLEQnnVMFz+64reED7OLCUilYb6iwjQebMmVgdMCnv4uo5GDj58zq02+/srGXjFdZVeQ6FKlEFEGmSLlvPhoyrb0ExvVOXRuub
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026121527099003)(261026130827099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026135527099003)(261022115727099003)(261022075727099003)(261021135927099003)(261021121427099003)(261021133027099003)(261021123027099003)(261009223027099003)(261021130227099003)(11063799006)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UG9kRTVYWTNBQXdRaFNQem9oeFBrZkZLQkN3R1R6TXptb0tadUVpTUZpa2dH?=
 =?utf-8?B?UTRzNDQ3UUh5QUxPcjRUMGovYUwwV254dkdrT3MvYVM2WmFENzkvZW02WHRz?=
 =?utf-8?B?ZkVSeUZxV3pVdGJucWxTc2krZitKdTR1RFd1OHFlcVN0ZzZnV2ZYbzltYnpI?=
 =?utf-8?B?QTRTb04wMzY5NjJON0VSVVp0T28yVEdPeVVUZkZMWGZWQ0ZGLzVyT1MwaW9I?=
 =?utf-8?B?R1dHWHdoU0xZeXpWK0wwM1lndkUrY25tWVhZdUVqZ05ZOHdYUjk0VTl0VmpW?=
 =?utf-8?B?c28wTnk1VXBVMFIrbjVPVXA4RHhxL2xVU3lvZXU0V2dvMS9lQ2IySU4rcDNT?=
 =?utf-8?B?OG5INitaVlFzQjJRSnFUd25QTldiYUJsd2dZYkV4MUNya1AxKzM0VlBNTWp4?=
 =?utf-8?B?NHczemRxWU9ZN1lMd0R3UndrM1d5MUJSUzU2WjR1Slk5a2NNZUZzb0xCWm1P?=
 =?utf-8?B?a1R6cUx2WDBhdTU0N3F1WmlJTFloSDBTdC9MWlBvRjBDZDlMTTQvNGQ3Z2xl?=
 =?utf-8?B?OFFlSURJWTFDTmpmYjhNbWtpdUxWR3ZJR0ErTXRHQVFhNmFqUDhLa2crYmI1?=
 =?utf-8?B?eTZqYzd6emRvUThUaytwTVRZRjlNcFVKRXFFelNJbUMxVnBFbEVYeXVzMTJj?=
 =?utf-8?B?WjdGZXRWQm5MV25pU1ZqOGdyWmVSVVZMbm9TdFU0Q2Uyb0FBL1dhT3ljWFZY?=
 =?utf-8?B?aVg1UEN5YU1BWGJMS2sxMWhyRVFkY3VZTjNxZWhjWlVUKzlVczdPVW04Szlp?=
 =?utf-8?B?R01XTFhJQlZQc0twVWZxRElSZjZLallvcHlJempXQ1NzbHNWejRoaEtOTGV5?=
 =?utf-8?B?RVhaaGdQbkliaU5YVmVPM0tJVm1mRmxVQnE0MkNBbGRoVkdScWZhc0xGMU5v?=
 =?utf-8?B?ZXg5bkNPK3kzeXZrdUp0Q1JJQS9QTFJadzFIdGJ3dXl1TXpzTk9ZeU05d0Fz?=
 =?utf-8?B?WGFSSmlDRXloREJiMmprV25vLzFaYkFiSzZLZGxqQVhlZFprQW1BbEZTa2N6?=
 =?utf-8?B?ZFIxQ3FLNHM2bDlMZ3BsampOUWFadndhdVJLY1hZdUxDYm5mbzFTanRYa214?=
 =?utf-8?B?RzFxbklHTHU2U3k3bTkrNHZYR0VxaGZtRUgzL2NTUkRrdXBmb2diRys0NWtF?=
 =?utf-8?B?bmpKRGEwbXJvL2o5YUllMXErMEVyYkFQZzlHVVJwOXgxUnNlV3Z5NWFyYUZ5?=
 =?utf-8?B?c2JmRjlyejN4QTdMYmxBbzJXK2hCSUs4d2xhRkJMTTRmdkhnUFRIYTFUYzRn?=
 =?utf-8?B?L1J1WVdSbUM3NVB6M3VrNVNQa1B4QUpVT0hQdGJTazVWb3dvQkozMzRnYzh4?=
 =?utf-8?B?cXJBS1RnR3EvMzhlUml5VVJhUnZZaHUvNEdMRWlndHFGTTB6TklDSHFRcEJ0?=
 =?utf-8?B?L1dNMjBRZmwvV1FOa1N5TmwxaFRjQTN4L05oVHlWalcxOVB1WTd5blpVYVhO?=
 =?utf-8?B?RkxiRUExb3RQY2FYamJzcUsyclRCdlpqMktYYkJjMm5HMXZJNmRsTDM1RExP?=
 =?utf-8?B?aFJXL3RiQ21yQTczMm1sUkZUZDMrcE9jb2duYWJUTW9VZXVkaVBtdys5aVI1?=
 =?utf-8?B?UzhQR0dtR1c2Y3NlNVFqb2R4UHYrS0VPUlJjdnBjbHpRMVJ0SnRMOFByU05w?=
 =?utf-8?B?TmdqRzhmOXMwRjRYaXNacUhHWDJueTZLbjdiVGhLcnpPQ0NPTi9CN0RvL3hW?=
 =?utf-8?B?bUNLY04zSGtVcFpXdkJ6M2ZoUFo1dStnNzhKVzZsZWFxLzduMVV5cWNSUCtN?=
 =?utf-8?B?K3hkMi9kQStkYUpIL3RtWWFnbE0rOFBvSWp6QTl0cDAvK2hqVFhsQjJQMk82?=
 =?utf-8?B?TUZVYVR3Zno4aDRVWWUxL0VBRERVY1ViWEFSNXBZeHRxNEVzVzN6cTFHdHdj?=
 =?utf-8?B?Tit1eXhxRkQ1TUZCTmNwYmZla1lBbFdVOHpWSjJVL0cyb3EyU212UVlNVjEy?=
 =?utf-8?B?S3pDT251cUhtWnVJaFZaeTgvZWRZc0s2eWpEL2VrM212enFybGJCbzdzTmRt?=
 =?utf-8?B?aXNCTDh2WGtJNHlKZGN4cWRKU2VCTlRuQ1gwSjBLRkFwRVNmVVJpVGh5QUI3?=
 =?utf-8?B?akE4RnExcjZaeVdTbzBVQ0I5VUVaUHZFdEl4U0xMQWNXTCtzbmp0c1I5d0N4?=
 =?utf-8?B?clNXcjdoQ2RoRFRqYTA1N1FFSjNlZVk1Ykpra3VZUUd0d1FHdHhBc0dhQUg4?=
 =?utf-8?B?Y3c0ZXlZWHg1WnEvOTlQUm8zb3BFUjhOcTQxL2NWQWdTdy91MHMwa0NNOXFG?=
 =?utf-8?B?TTF3MEJyWEdidGtSb0lURzh2VkwvbElONTF5Yk5oendNaTVlWmJ5Q0duMVI2?=
 =?utf-8?B?WDJoem40OUhic3BPU05DNitTU0VwT1F1eHl5TFBsQTJJL3VSQWZaUT09?=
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
X-Exchange-RoutingPolicyChecked: JQRdSKCBi7JFjENtsZPogazEX12o8YDNAA6mEiKi8jU0NaZUTprinIyvd9SQoNXl+hkHszSM6LZhu+n2IL5Z4R2X5tDe+O/7vH0+WMkii/A0cRcfGdyH9sJSZaTbnvNzJreG8m4y59ESdjKQo6Kapn8yfit48PIhanroXTn8KUQ276Rn5L+7ELY7n9ZJGfeU1ckM4JYLu9FagDUQF5KQZ6smiD6shU+LQN2gfakMauvk2vdCcBUHGsnpzqGJuTQNcBW4vTBWf4aaipaAd7pi7EmBo5yRA6eSJVDFRYazeOYmY9yyhHxLsBGvE6AgqThCdBo6BlVQqPbcN5S0OxHK/Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB8591.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 858dca1f-68d8-44c9-40fa-08df5beb26b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 03:09:23.4090
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iKXq+kBlZ7GHrNjzv13x9MvAZWS7jLrAOOI1EeoI2BfBMQ1AGI16qBCgwvYZ9KXPVG0J2fNeT0YFDRSH+oMhRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7533
X-MTK: N

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDAwOjM5ICswOTAwLCBBa2FyaSBUc3V5dWt1c2Egd3JvdGU6
Cj4gSGkgVHJldm9yLAo+IAo+IE9uIEZyaSwgRGVjIDExLCAyMDI2IGF0IDc6MDPigK9QTSBUcmV2
b3IgV3UgPHRyZXZvci53dUBtZWRpYXRlay5jb20+Cj4gd3JvdGU6Cj4gPiAKPiA+IFRoaXMgc2Vy
aWVzIGFkZHMgYXVkaW8gc3VwcG9ydCBmb3IgdGhlIE1lZGlhVGVrIE1UODkwMSBTb0MuIFRoZQo+
ID4gYXVkaW8KPiA+IGZyb250IGVuZCAoQUZFKSBpcyBkZXNjcmliZWQgYnkgQUNQSSBhbmQgaXRz
IG1lbW9yeSBpbnRlcmZhY2VzIGFyZQo+ID4gY29ubmVjdGVkIHRvIFNvdW5kV2lyZSBsaW5rcywg
c28gdGhlIHNlcmllcyBhZGRzIHRoZSBBRkUgcGxhdGZvcm0KPiA+IGRyaXZlciwgYSBTb3VuZFdp
cmUgREFJLCBhbmQgYSBtYWNoaW5lIGRyaXZlciBmb3IgYm9hcmRzIHdob3NlCj4gPiBjb2RlY3MK
PiA+IGFyZSBhdHRhY2hlZCB0aHJvdWdoIFNvdW5kV2lyZSB3aXRob3V0IGEgRFNQLgo+IAo+IFRo
aXMgcGF0Y2ggaGFzIGJlZW4gYXBwbGllZCBieSBNYXJrIEJyb3duIFsxXSwKPiBidXQgSSBoYXZl
IHNvbWUgcXVlc3Rpb25zIGZvciB5b3UuCj4gCkhpIEFrYXJpLAoKVGhhbmsgeW91IGZvciB5b3Vy
IGF0dGVudGlvbiB0byB0aGlzIHBhdGNoIHNlcmllcy4KCj4gMS4gV2h5IHdlcmUgU2FzaGlrbydz
IGNvbW1lbnRzIG5vdCBhZGRyZXNzZWQ/Cj4gCj4gU2FzaGlrbydzIGNvbW1lbnRzIHdlcmUgdXNl
ZnVsLiBTb21lIG9mIHRoZW0gcG9pbnQgb3V0IHBvdGVudGlhbAo+IGJ1Z3MsCj4gd2hpbGUgb3Ro
ZXJzIHN1Z2dlc3RlZCBjb2RlIHF1YWxpdHkgaW1wcm92ZW1lbnRzLgo+IEhhdmUgeW91IHJldmll
d2VkIHRoZW0/CgpJIHNhdyB0aG9zZSBjb21tZW50cyBhZnRlciB0aGUgd2Vla2VuZCwgYnV0IEkg
c3RpbGwgZG8gbm90IGhhdmUgdGhlCmJhbmR3aWR0aCB0byByZXZpZXcgZXZlcnkgY29tbWVudC4g
SSB3aWxsIHJldmlldyB0aGVtIHdoZW4gSSBhbQphdmFpbGFibGUgYW5kIHNlbmQgdGhlIGZvbGxv
dy11cCBwYXRjaGVzIGZvciB0aGUgbmVjZXNzYXJ5IGZpeGVzLgoKPiAKPiAyLiBXaGF0IGFib3V0
IFMzMl9MRT8KPiAKPiBOVklESUEgcmVwb3J0cyB0aGF0IFMzMl9MRSBjYXVzZXMgc2V2ZXJlIGRp
c3RvcnRpb24gWzJdLgo+IEhhdmUgeW91IHRlc3RlZCBpdCBvbiB5b3VyIGhhcmR3YXJlPwo+IApJ
IGFtIGF3YXJlIG9mIHRoaXMgaXNzdWU7IGhvd2V2ZXIsIEkgYW0gdW5hYmxlIHRvIHJlcHJvZHVj
ZSB0aGUKcHJvYmxlbS4gSSBoYXZlIGFsc28gcmVxdWVzdGVkIE5WSURJQSB0byBjb25maXJtIGl0
IG9uY2UgYWdhaW4uIFRoZQpub2lzZSBtYXkgYmUgY2F1c2VkIGJ5IGFuIHVuZXhwZWN0ZWQgdGVz
dCBmbG93IG9yIHBhdHRlcm4uCgo+IDMuIFdoYXQgYWJvdXQgamFjayBwbGF5YmFjayByb3V0aW5n
Pwo+IAo+IE5WSURJQSByZXBvcnRzIHRoYXQgdGhlIGN1cnJlbnQgRFAgYWxsb2NhdGlvbiBicmVh
a3MgamFjayBwbGF5YmFjayBvbgo+IHNpbmdsZS1saW5rIHN5c3RlbXMgWzNdLgo+IApJIGhhdmUg
YWxzbyBkaXNjdXNzZWQgdGhlIGNvbW1pdCB3aXRoIE5WSURJQSwgYW5kIEkgYmVsaWV2ZSBpdCBj
YW4gYmUKcmVzb2x2ZWQgdGhyb3VnaCBvdGhlciBtZWFucy4gQXMgYSByZXN1bHQsIGl0IGlzIG5v
dCBpbmNsdWRlZCBpbiBteQpwYXRjaCBzZXJpZXMuCgo+IERvIHlvdSBwbGFuIHRvIHNlbmQgZm9s
bG93LXVwIHBhdGNoZXMgZm9yIHRoZXNlIGlzc3Vlcz8KSWYgdGhvc2UgaXNzdWVzIHRydWx5IHJl
cXVpcmUgYSBmaXgsIGVpdGhlciBJIG9yIE5WSURJQSB3aWxsIGJlCnJlc3BvbnNpYmxlIGZvciBz
ZW5kaW5nIHRoZSBmb2xsb3ctdXAgc2VyaWVzLgoKPiAKPiBbMV0KPiBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9hbGwvMTc5NzM1NjcxOTAyLjU2MTkuMTcxMzYwMzQyMTc3MDgyOTc4NDIuYjQtdHlA
YjQvCj4gWzJdCj4gaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vZ2l0aHViLmNv
bS9OVklESUEvTlYtS2VybmVscy9wdWxsLzU2Ny9jaGFuZ2VzL2Q2YzQ2ZTlhOTM0ZWEyMzU2ODBk
YWZhMTNhYzBmMTMyYWZlNjBhZTBfXzshIUNUUk5LQTl3TWcwQVJidyFncGd2dThIRVVHMy0yNm1u
WGF4U29sWkRSRnRaY3lDaDBOaTZBNjFUd0FBUVFsRGdTZXVCaHROVDRFREpmTWNOMkpscU1QT0lt
RjFEUXctc1pZbjVFLVV5JAo+IFszXQo+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRw
czovL2dpdGh1Yi5jb20vTlZJRElBL05WLUtlcm5lbHMvcHVsbC81NjcvY2hhbmdlcy85NGU2Yzc2
NzZmNDFjNmU3NjAyNWI5ZTBmYjM0NWJhODA3ZmI2ODUzX187ISFDVFJOS0E5d01nMEFSYnchZ3Bn
dnU4SEVVRzMtMjZtblhheFNvbFpEUkZ0WmN5Q2gwTmk2QTYxVHdBQVFRbERnU2V1Qmh0TlQ0RURK
Zk1jTjJKbHFNUE9JbUYxRFF3LXNaYlFoRnZiWSQKPiAKPiBCZXN0IHJlZ2FyZHMsCj4gQWthcmkK
Cg==
