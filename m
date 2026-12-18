Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565533;
	b=Mf6DGAOriUz+Cq4fy8tw/jvc9+C003p03c23vpjB4zh1QnttnwWzPR9+oE2+niWZDh+P
	 WIHMJfklQr5xG7vczxWcPNaYbKCIrhXIqKW3gRbvZrJpMrE6uuu+5muOkmdyDB8hC28iI
	 9VwYJInM6LBCyZJuyxVSPkZzZnmjGfAw0epEmohNkpBjndSPmV6I0F2TqjZLxvzfmhAn7
	 XaLGD9xkorFIWXc+MfCmrtb6MepQuxQRoi8RYTJ3l291rLGQtuLt/c/xMnoCc2PaRC9On
	 DqOzUOwdVi29LGWhJ8HNDChTagn1CN+i1PZzqo/mEX/7FyEDusBbi2P0kAWc3QtH+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565533;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=YNOAqMtQ7S8WWEvRS1ZKF5cc5/qTIUVcrTd5FEesh68=;
	b=XCExcQS8B5QgMmEsjpzA1Ac1uEWFE/ctu+aImUkOS1sWqaPBAfJB3TgpyszuVC55Txew
	 t60KCPXGbn+8gALlmMqKBPTnBX/f6nFYhqIKh9oFw20p+HqRpHZyY7iA+w25g2QH7FSVa
	 c9jqQUGfpvgxFoMU4irAYBjWb5aUbYDef/kIIKDQS4vDlIHyxmJDiVZfvyisjY0WKwI3C
	 zsNv0Ubr4ejfE/c+V4FYg31cQ1Yq16BEyYLxjvQke+bcyxYW5HxYiB4uWldf10q0OhRDI
	 HA9aSNO9Ou9wOk2mEZX0jFcik1SCd4Q4PcLa+9oV0TgUicp5c8Dsn2u3PHVo8TqfiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=BUSLJ0TN;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECD1606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 03:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=BUSLJ0TN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1797565530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=YNOAqMtQ7S8WWEvRS1ZKF5cc5/qTIUVcrTd5FEesh68=;
	b=BUSLJ0TN9treDDASfVC0p/2/tYy7vS83sxSmPJ45pyEucbgIrr98MtrNkQInwxUshGw5j2
	3jY59/LN/VvIQQxCfi2Qw0fRnLoahh/nachbFAPIoh9HQGc1vZ2o6jVc86pCI5sXXuaBKT
	a3nOKOSIcNFvhbMFB3NgUGWUOQcOM2np99zAdqls1uMO6nN6yEBYdNx9tamQb3hEFd+LKr
	5MXdh2LTlsjN/B85+9TgVl1JACWV28SxPVeemMPxRW6JRJxUPS6UMPEHNIfOi0grX31UAm
	TWHoyh4oa0kGVAYfW6UOzXXXmCiClv55wOu7KoD5nIlSTerETml8c4aZYjXY3w==
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010039.outbound.protection.outlook.com
 [40.93.198.39]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-601-W9L9c-4TOu-sMteI62BGyA-2; Fri, 18 Dec 2026 03:45:27 +0000
X-MC-Unique: W9L9c-4TOu-sMteI62BGyA-2
X-Mimecast-MFC-AGG-ID: W9L9c-4TOu-sMteI62BGyA_1797565526
Received: from SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:a03:56d::17)
 by PH7PR84MB3793.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:313::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 03:45:24 +0000
Received: from SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::e69a:a16f:67e:5b47]) by SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::e69a:a16f:67e:5b47%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:45:22 +0000
From: "Wan, Qin (Thin Client RnD)" <qin.wan@hp.com>
To: "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>
CC: "zhangheng@kylinos.cn" <zhangheng@kylinos.cn>, "damien.dagorn29@gmail.com"
	<damien.dagorn29@gmail.com>, "kailang@realtek.com" <kailang@realtek.com>,
	"dnaim@cachyos.org" <dnaim@cachyos.org>, "matej.sochan@gmail.com"
	<matej.sochan@gmail.com>, "mfthesun@vivaldi.net" <mfthesun@vivaldi.net>,
	"baojun.xu@ti.com" <baojun.xu@ti.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "Gagniuc, Alexandru"
	<alexandru.gagniuc@hp.com>
Subject: [PATCH 1/2] ALSA: hda/realtek: Fix mute LED polarity on HP NexusX
Thread-Topic: [PATCH 1/2] ALSA: hda/realtek: Fix mute LED polarity on HP
 NexusX
Thread-Index: AQHdjffiiiMkR5Xe5EW/G44m8rystA==
Date: Fri, 18 Dec 2026 03:45:22 +0000
Message-ID: <CH3PR84MB3569F8B0701A1CD91FCE25258D5D2@CH3PR84MB3569.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: zh-CN, en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR84MB3561:EE_|PH7PR84MB3793:EE_
x-ms-office365-filtering-correlation-id: 8644e843-8034-4ac7-83cc-08df5cb95840
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|56012099006|38070700021|18002099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|10067099003
x-microsoft-antispam-message-info: 1Mlx+m0fHt6orLYldsBUz71LBRjX9lPed3ktRFvCuNz5EuEaBvSiH5fYl72Z0wgHZ3ILUXbD67lkyEf/jXeHYwN6vQLrURsjW4B3orsOaNeBLlaBWuO/QGVKkH22gs6wA3ETkuV3mbG5ePmtcOEmoTHvmSAnCTIAEG2CsW8mbdKpa+UAtZ6tV6oyhrY/J8yahYt5GVj/sX2+xh+MNJQSawLMc9Y08osHyzb9I40abr6EVvZFuii4S2EDlKjMHmRPWOZfKiwDYiOs8nFkPXf1Ho6R9I3ho90nYsav5Ds5dqM0NvZpfTmEiQfOTA6DB+N6aTCMKLXQYUTnqlPW5LI4j4aObn8PaLVWU3YT9OB+SgRdd9u/u3MeyESv2PyabQ2zKPre17XFWvRFvApMeMdMSwXrJHsgvrsJ4qg6yqGBpDwlDV2zuBYzm2rHx0USU2ny2jZaDtJVbaNx+GXCzytjvS4McUTG6BBdE128rJRj4A1LxgM2MwKB2KyNz9i1Rcnzd3Wh9FHddFLdTCrnyRg+jyr3Sq+eV+aX9QGbvyouiHSKgmIYg0C2OA8lAa/SJm7jEAZ3G9TsMq0kbMsfydIM8A7R8nEt+m5Sy55QNxfri08y9aHjSte/u0ycrjAU8GGd5OlrP8Eyj/5PN+4Mh5eza7X0k57Ga2at7GcIpdp9UltvcnxsYeIwi6rnNMjKefGwMjjFntshRp5JaNMdavHVyIjc2e7Lx6jId4g+1taJS5Y=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(38070700021)(18002099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?bksvUG11czhuTU9GbnpsZGIwRWVBZFdvTWRxZzhRWGdzQlV4YVp2VWtQS2tH?=
 =?gb2312?B?UEg3N0tkdTYrY0xqMGtxOFNvVm9vV1p3WVlucHZNQU5UNXErUGExR1JiRjdw?=
 =?gb2312?B?NVI4U1JvZlpKQjNWK09SNVppVUM4M28xK3JtVURQMDNWak9PRWYyOEtibHkz?=
 =?gb2312?B?ZXNPb3cwVHBpZFNXemR6QXg3MmNRK2FQUzQyendUN2Erby8rUGRYbHN5QWx4?=
 =?gb2312?B?ZXRUM1ozV3AwdzlrUXplVmR4YXZQalZJUGdmYnlnekFRQmRJeWEwTzFiY2Rp?=
 =?gb2312?B?c05ua2hRdzloSlhzNmlHQVNGSTBTRzVaR0E4eHdmNXdWL1gyQnZFbzBMdWVz?=
 =?gb2312?B?SG9NSlJsbzRRSVYrM0F5cGI4cFJpNGtxcXVMb1NlZXIrQllLV3A0NFZ6eWdy?=
 =?gb2312?B?bm5iY0MxYWw5Q2dsRE80RjhZcE9TWkZhWmg5Nk9vMGRxR3JiTGhpWDRWSG12?=
 =?gb2312?B?d3BMVUsrNit3T1ZRQzZEK0xoTkFINlV3Mk96aFBWTXhQY2ZsRjFZSHB0UVM2?=
 =?gb2312?B?MlhTN2IzODRPWVl6aEVrNXVlZzA3emd1YzB4dVl4d3g5eTRKVkJXMHFrdHNa?=
 =?gb2312?B?NnREZmhEZ1Yya3hPWVdJUnNxQmRCL296NDVDYjFqRy9hb3I1eGVYTWpzV0Y0?=
 =?gb2312?B?UlpIS1NkYi9DWXBTb0N2Um1lazcvUWlYNVhnNDFkM1pUR3FOYmlEWURnbWJT?=
 =?gb2312?B?dThxK21UcDNaa0xpTFdxWWdBaDA1bmc4NXkwWVU4NDZPYXAwNE41N003S21k?=
 =?gb2312?B?bzlzQzdzUDdWNWhIdHVmTUNrT2VwVUY4U09kUUowWWt1aTFkZ1B2RzJ1ZTZZ?=
 =?gb2312?B?WEJDdHJoekp5QjM4Vnd4cTNQNTNIaFhTQWhIdUFsd1UzSnZidHR1V3VsU1dD?=
 =?gb2312?B?UnMwNUdrRlpRbkpTVGo3c2RSRmlyZ011eldvOG5wb21oVjBRK1dQZTA4U1hj?=
 =?gb2312?B?UFl1UTJiZXo3MjBKdDFzRUJRQUFJV3RRRUFWOVk0R01DeXRycG1GS0tPdGNK?=
 =?gb2312?B?YVdzMitrMGpmY0lNWjV4TXFZblFXZkJaS002dytsMm55OGtnMlFyWm44Y2NC?=
 =?gb2312?B?OTVNYWtjREFJbkhjdHlwUUhYaE84dnA1WmlpVktUd0xzNGhyYnVBa1JNeUI3?=
 =?gb2312?B?VWVLcjVKdTR1TmFyTUhXSDhQKzdkTFp5MFlQL1htMEZZUHBrbSt3c3k0dm93?=
 =?gb2312?B?dlk2aGg0d0xpazlUMSsyWHlWMFQ0b1lZb0g0S1lML3pTUFBuQ3FOWUVlbjdl?=
 =?gb2312?B?ZldKeXJZMldVMnlERDZZQkZrUC9BSGJCTHE0Wkl1a0VRa3RJZURhWGdkT2tO?=
 =?gb2312?B?bDhPUm84eFVYWXVVeXk0RGdYaENDTzNOUXV0NUsrSUtkeDFZcG1FT3JuSDZx?=
 =?gb2312?B?MlNDdko0VDQ5R2RqZDVXRE9TR0R3TTJQNE9CTk56VDdid3BvV056Tk05eFY3?=
 =?gb2312?B?NkNkQVlnSWx4c0cxVUdoZHFjVXQzWlFqZGwza2RGYXhjVlZBcWVOVWNlTW9u?=
 =?gb2312?B?UXFUbmkybEZHUldkV1prOUNsbG0zZExCbjh1ZEtHcUpLK0pSSVVjZWkzcnhI?=
 =?gb2312?B?NERZcGV5eWR3TXRmNHJscEExMEVPRm5CQTczY1d1K2l1eFVjSTg1dG5NOFJn?=
 =?gb2312?B?Wmc5dUZzeUxkRWtKZFQrU0E5V0dYUEpyTkRyOE1LQmdneXlIU3h5QlFTeUNU?=
 =?gb2312?B?MHd3Vm9mdC96NThGSDZoeXdEK1dWVWlYVTVjMXV1b2RjbXlneG1NL0dsRXlH?=
 =?gb2312?B?cHFGelZ4TnhuWm5zd1NmL00rcGJiaG5KZFZYT1ZTcEJaTEY1eStCNmV4S0wv?=
 =?gb2312?B?bmEvR010am85Z2dHNUZEdXFGNW4zenlQWDFmU3J2TmV4WTdFU0R2OUhuYVZF?=
 =?gb2312?B?SVdOL1AxNzNzNEF3MUJZeVM3ZFluRXpOWXFCQndqY0E2Ymo1eGtLYit1aWIr?=
 =?gb2312?B?ZEdkcjUwYmZrc3BQckpMbU83aGp0cm92Rm9NNm02RDZKOVpkY0NlV0tnVkJt?=
 =?gb2312?B?cXJGSWhUeWQzd1laVnNJclkxcWgrUC96MFFSWDVlM29FdXFHL1g3elRtV0JD?=
 =?gb2312?B?dDJ0ZisxSEYwbG1yekxpNjdXVHFuOGc5b0VQNHkrQTFLQk53NmI1OVFJdk1u?=
 =?gb2312?B?YTdFM1MzcWZWakJJUkIvMERZRkpFRGgwa1YwTjlxUE90YWt0Z3k5Mk5xZEhh?=
 =?gb2312?B?Y3NFNzZxZHBPVERMcXZLVGhTV1pyZ0lUV3RJL3pxTWRZWVV6OEh5cnhSL2dU?=
 =?gb2312?B?bEZMQWFXY3FRbUtwRlk1NEJiMGMvVHJ0c01XU1g5Zm1aS21ia0t5UjZPRlJ1?=
 =?gb2312?Q?BkPoJIX0ZUG1dqXWtk?=
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RfCwxNvsdH0BkRxrQqBr+dqhS5//ICxc3wiYG0J2mH2odn6F6r73VV1QT3Sa7q0HrYISjmiv20GzfNWY/Uze9YGoHl4MXH/b2xrcNptqwNRiJ+YpW8JPCbHKoW0Ae4/v0/sj56X9z24eKO+TzWYZ1/2J34dNUz/E2HXWoH+PBJAqglUY1IqRORapEzTNRIoUv6KI4BRLdM8vImMS3h2vNDLH7xg9tPuqfR+ppgTSEbO58UcBmqTpv+6BSqNuYTlq++RSAsb9cb6pxMaBbZLvbWD/wZWxHYDWdafNNBaU6ALGGfzjLHZRVYYDEHlmGFmCv6n1tlVvLBe281kminq33Q==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8644e843-8034-4ac7-83cc-08df5cb95840
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:45:22.9130
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xXWK2zAk335THKRQgW/Cr4A8s2rf/A53DnwQc7L4/py36DzeCGJRejxNyL/9H6FS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3793
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EYGp0Nz_EnLOTg7tps8YbQQWq7jEHZXxojkIXm5at44_1797565526
X-Mimecast-Originator: hp.com
Content-Language: zh-CN
Content-Type: text/plain; charset=GB18030
Content-Transfer-Encoding: base64

U3ViamVjdDogW1BBVENIIDEvMl0gQUxTQTogaGRhL3JlYWx0ZWs6IEZpeCBtdXRlIExFRCBwb2xh
cml0eSBvbiBIUCBOZXh1c1gKClVzZSB0aGUgaW52ZXJ0ZWQgVEFTMjc4MSBJMkMgbXV0ZSBMRUQg
Zml4dXAgZm9yIHRoZSBIUCBOZXh1c1ggKDEwM2M6OGU4YSkKc28gdGhlIExFRCBmb2xsb3dzIHRo
ZSBtdXRlIHN0YXRlIHdpdGggdGhlIGNvcnJlY3QgcG9sYXJpdHkuCgpGaXhlczogZmQzMjQ3Njhl
YjJjICgiQUxTQTogaGRhL3RhczI3ODE6IEFkZCBuZXcgcXVpcmsgZm9yIEhQIG5ldyBwcm9qZWN0
IikKClNpZ25lZC1vZmYtYnk6IFFpbiBXYW4gPHFpbi53YW5AaHAuY29tPgotLS0KIHNvdW5kL2hk
YS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2Vy
dGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3NvdW5kL2hkYS9jb2RlY3MvcmVh
bHRlay9hbGMyNjkuYyBiL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwppbmRleCA1
MjJlZmQ1OTk0YzMuLjM1ZjNmZTRiMmUzMiAxMDA2NDQKLS0tIGEvc291bmQvaGRhL2NvZGVjcy9y
ZWFsdGVrL2FsYzI2OS5jCisrKyBiL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwpA
QCAtODE0MCw3ICs4MTQwLDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBoZGFfcXVpcmsgYWxjMjY5
X2ZpeHVwX3RibFtdID0gewogCVNORF9QQ0lfUVVJUksoMHgxMDNjLCAweDhlNjEsICJIUCBUcmVr
a2VyICIsIEFMQzI4N19GSVhVUF9DUzM1TDQxX0kyQ18yKSwKIAlTTkRfUENJX1FVSVJLKDB4MTAz
YywgMHg4ZTYyLCAiSFAgVHJla2tlciAiLCBBTEMyODdfRklYVVBfQ1MzNUw0MV9JMkNfMiksCiAJ
U05EX1BDSV9RVUlSSygweDEwM2MsIDB4OGU3NSwgIkhQIFRyZWtrZXIgRzdKQyIsIEFMQzI4N19G
SVhVUF9DUzM1TDQxX0kyQ18yKSwKLQlTTkRfUENJX1FVSVJLKDB4MTAzYywgMHg4ZThhLCAiSFAg
TmV4dXNYIiwgQUxDMjQ1X0ZJWFVQX0hQX1RBUzI3ODFfSTJDX01VVEVfTEVEKSwKKwlTTkRfUENJ
X1FVSVJLKDB4MTAzYywgMHg4ZThhLCAiSFAgTmV4dXNYIiwgQUxDMjQ1X0ZJWFVQX0hQX1RBUzI3
ODFfSTJDX01VVEVfTEVEX0lOVkVSVEVEKSwKIAlTTkRfUENJX1FVSVJLKDB4MTAzYywgMHg4ZTlj
LCAiSFAgMTYgQ2xpcHBlciBPbW5pQm9vayBYIFgzNjAiLCBBTEMyODdfRklYVVBfQ1MzNUw0MV9J
MkNfMiksCiAJU05EX1BDSV9RVUlSSygweDEwM2MsIDB4OGU5ZCwgIkhQIDE3IFR1cmJpbmUgT21u
aUJvb2sgWCBVTUEiLCBBTEMyODdfRklYVVBfQ1MzNUw0MV9JMkNfMiksCiAJU05EX1BDSV9RVUlS
SygweDEwM2MsIDB4OGU5ZSwgIkhQIDE3IFR1cmJpbmUgT21uaUJvb2sgWCBVTUEiLCBBTEMyODdf
RklYVVBfQ1MzNUw0MV9JMkNfMiksCi0tIAoyLjQzLjAKDQo=
