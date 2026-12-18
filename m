Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565544;
	b=T7PbBZHIauDhXIbe72zExb3TVyoynV37MBBz/9qB/Kjc4YXRktu3nB3Iy/VsqDorBAh4
	 le98sGGVQBWutuG8oVZLXPtyexlD+za0F0LqMN6y0AtGT0M8D/HkGMbpW2D7f8XR6/8Se
	 H2oquLVhjMJvZSPGs0lCxvsyz4Ds83RsaE918hNpT0qK1mW6L8F72CwbI25onnaot3G0N
	 Y/Um5fIBiI7O77wKuUb25ynB68AXXCBfmPXQSbgDWO2CusjdvbrBKN2F9F2WQmVl4hkSK
	 TTwNxPDtBXQ7kPyZgHJLJMOhySM2cd2z/1UAHQvTjyxXhNPhwj/s+wAoddiQm4C7AEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565544;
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
	bh=kyDEuxHsNjOocNFOS/pmfbeb4xZLyTO7pcFqfkw19fc=;
	b=SO7K7uDMu3ZY2qG7vwF8Pgwj6eFXXdDEILkybteCwl4oqx6T61KjHMHm//3K0e7KjSEe
	 ta2uUexdgTve6MxjZb3jxJrcKJMaDgciozis4D/awqEn3ECHtQMEq60alGUfr8+qQ4WiH
	 V/WH6sPjM4kNmFFgHpG8cNnzi8E/RKcIGFTTviXMBKaSOdSKVQhqgZMxusPRLpbFlylg2
	 PXskoEdx0ycm3m3TwbQfK3a38fkxOSuT86LEKxRZfVTuWhDRLtYTBZCPXmfwdYp3ZfvjA
	 YLBNzkXttB/CFHEjaxmF5m0qEE0Pgx1BzbdXMGQKjfmbdQ9Y83zROf8jK1ICYjs7bvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=ICkYUHXG;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E17606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=ICkYUHXG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1797565542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=kyDEuxHsNjOocNFOS/pmfbeb4xZLyTO7pcFqfkw19fc=;
	b=ICkYUHXGcSCtUYVuZ7uYKJyYA635WqwJ8/jXcoeUe7ye0g/e2tayZUGKL7GpZVGxcs5Xui
	qmE4EI4X3Nn7xlGcuQouPcGTLTZMzSGcifrq77pY6NVNXZ5liLsmZcEUuzEv12jBQ1bsv4
	jnS7qP7R1XN0s9uIiyb3AjDBva+ABcgkL6jqh72BEwWI3m0YOKYd+Ot39kkYLZaJaBbJ2p
	nM5XKXjsHU8xXwhWSkJxa6OwL5g7/BjXR5JmUISi0Kujgf0r743CDnTC61iBMU9/hi5v5D
	VUfvw93mSHyqRki73gmu8watKCB1nMWdhnN6U92dVAsR1MnIFigpGXjrtBkF2g==
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010020.outbound.protection.outlook.com
 [40.93.198.20]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-639-2siRDcO1Mi-hE7OwuK9EXw-1; Fri, 18 Dec 2026 03:45:38 +0000
X-MC-Unique: 2siRDcO1Mi-hE7OwuK9EXw-1
X-Mimecast-MFC-AGG-ID: 2siRDcO1Mi-hE7OwuK9EXw_1797565534
Received: from SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:a03:56d::17)
 by PH7PR84MB3793.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:510:313::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 03:45:32 +0000
Received: from SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::e69a:a16f:67e:5b47]) by SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::e69a:a16f:67e:5b47%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:45:32 +0000
From: "Wan, Qin (Thin Client RnD)" <qin.wan@hp.com>
To: "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>
CC: "zhangheng@kylinos.cn" <zhangheng@kylinos.cn>, "damien.dagorn29@gmail.com"
	<damien.dagorn29@gmail.com>, "kailang@realtek.com" <kailang@realtek.com>,
	"dnaim@cachyos.org" <dnaim@cachyos.org>, "matej.sochan@gmail.com"
	<matej.sochan@gmail.com>, "mfthesun@vivaldi.net" <mfthesun@vivaldi.net>,
	"baojun.xu@ti.com" <baojun.xu@ti.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "Gagniuc, Alexandru"
	<alexandru.gagniuc@hp.com>
Subject: [PATCH 2/2] ALSA: hda/realtek: Sync inverted TAS2781 mute LED on
 resume
Thread-Topic: [PATCH 2/2] ALSA: hda/realtek: Sync inverted TAS2781 mute LED on
 resume
Thread-Index: AQHdb88/vm077zrvX0uIosn+sSr3ew==
Date: Fri, 18 Dec 2026 03:45:32 +0000
Message-ID: <CH3PR84MB3569C6807DEC7451693E0DE58D742@CH3PR84MB3569.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: zh-CN, en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR84MB3561:EE_|PH7PR84MB3793:EE_
x-ms-office365-filtering-correlation-id: 23851d05-0958-4cc9-e385-08df5cb95e04
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|56012099006|3023799007|38070700021|18002099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|10067099003
x-microsoft-antispam-message-info: SDPTOnCdKeLkm+BISPzA9u0Rs1dhx/jIMRZfZM39J2P11Sp+gyABHckY0tVhTdld4S/0PBif/b4eCNVFD4UL9GUhuIFwCDrXMsBhjOblVeXRJ2CYwEbgY819KHRI/BwREP+6yXPqr6U4DDjGsp/yJKQUuNotMUkhsxp3IoPJZLI+c6tWwHdR21kioyF78y67ziF87FMy4RznFMicFB+M3GVe/0mwiDSNBmYrz7JWAtf24sdMMx84KxoTqRxXNSboMVWVi4c6EHZFk5Zlyf2iFOkPEvYL2wN6+/HUJtHZwwTbAkEdk275qmCf/4r3q9Zx7WWwqzEd+BqKYVmO5p1WJ0qeKlNfV2qwzBUN0fFwkGKYnYsai44eLba+kMSUlJWrBWrzKOMBzImaiF2ZeXCotROy8ctS7o9Y+XVRSqXHklexYfm0uTTW6K7viezHeXr7S8J3nX/7MAfMoLxLN4wHMeW9NWH8A3WTePHMC+NDQh491qI7PmvBkjZgxhUdWhUXgDAqu4eixl0lyAMLPjJBfJY/0qVuUcNlOYkLjCK5fLfqxDz2eRt2HjBli18FANeTa4DZuIpWVoLDOACDFmU+JCk/XbTm4h1NkUo7BQ9+HJncrpOtuZv4PaBPSw5Sh7DC0iQdHww43KnpDYtw8Fv1yDeZs055BNudMr52fGsIHGPqcsjkycNtobYyyEEHhYOlXfXU0mm3DGTjC9AFLk9Py2LJSc/cs3accd99bJ4w3CM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(3023799007)(38070700021)(18002099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?eEYxcUVTemxVNExtTDZBUjhRNnB2eGQ1SnM0WkZHRE9yQTRDeTYyVGRqWFVI?=
 =?gb2312?B?RnhvVTlPSC9LOTd3d2VvajRhUXZFQWRHbWprbU5YTThVTkdYNWZJNy9BK1Qw?=
 =?gb2312?B?cm51Y0VHWkZQQW51djJQaUF2enVUTVV6Q1hTb0plRTlsZGRPNGN3OVM5OU9s?=
 =?gb2312?B?c051ZHNSTjRZN1dXVG9vYnJvMjBFQ2s3WVl2ZWcxbmhncjFESGlWQTlqZlpi?=
 =?gb2312?B?bHV6T1ZTdUo2QjBYRFBjVzFZb3p0VndnaXUxOGRTazAzSXgvUGN6K3JHVHhZ?=
 =?gb2312?B?WFlHRjdWRGE0ZWlBSjZWL3Bveng0T2dWTlAvMFh3UkliRmNJamx5VGpLTjdU?=
 =?gb2312?B?Q1M0dW5EaWtmTTRSLyszVTJHMzVZeGFKVzlnYWFVeWZLWTJrdmxEY0kzR2Vh?=
 =?gb2312?B?eVN0NWRiWFRSY2hBWFRldWNtVHFxSVEzd1poaDVVR1FPT1FtNHRDOWxScGtD?=
 =?gb2312?B?NXY4UExZUUkvL2NVTmUyeG1zcHFjblZZeHo1aFozSzloaEZxRU5VWkJCNXJN?=
 =?gb2312?B?VW4xL3VCQ1plVm9VdndVWDY1NlFBemN1STBTb2trWGdLNEtqaXFCOWJrR3lr?=
 =?gb2312?B?Tm94V1psWUtJdkUrR282Z1NFQXZ2azdYSnpqeGVwemJ0c1FrNVVncUFwQjNr?=
 =?gb2312?B?eG83YmFXQ1VxVmZobWdsSnpyb3dxRUs1Uy9jKytTaHA4U3c5MXVBUXluSjRZ?=
 =?gb2312?B?R2FUZGN2ZkdIU1Ava2Izc21DVS9Sd3FGZGtSdGlOWC9SclY1QmtaQ1RTQzJM?=
 =?gb2312?B?U2dTZ3U2dzlCMjIybFh5ZFFmbWhjUFJVWVVmQzhSRThySEhzU3lwN2VxeTNW?=
 =?gb2312?B?OXRHVWxHRGNrWWVyL2JwZW9nVVhkWVhpUnZhSm9YdVZPSURFT0RkZFovak5B?=
 =?gb2312?B?aXNQdE1WcXZWY09zN2Q0V1ptd1JJSnFvTU9UNktGemlKMXFBN2NZREozNFE0?=
 =?gb2312?B?Y1QxdWR5RDE2aXV2S1E4ZkE2REN1RlEwNXhkcVdJbC9DUzBucUEydDd3ci9G?=
 =?gb2312?B?Y3VHNDJwVGFNTFFtSmpkWk9nZ0VoMFZrUEczbHZhdWF1SiswR3BsV1d2QjZp?=
 =?gb2312?B?VkdmZ1NRNHMxWkNuZExBUkNJamlCNXdPT0NKR25GYzVFZXZaK0NxVEtGUVUy?=
 =?gb2312?B?UitYcDFkeUtTVXRxQkZKOW1uZXYzRnIxb2VtL1NCU0o5M1huUkdTaFh5MEhM?=
 =?gb2312?B?MWVrRkYrUU1iRm9KREFNVld4UTR6WjNDWmxLZUJYZmEza1prZ0hwZGNuME9h?=
 =?gb2312?B?WGRDcUhWQjhGU044SGJTc0xydHRWdWgvbjBtY05CSEI1cUl0MnhxTFpWUUs3?=
 =?gb2312?B?V3p1MEdoV2NhR05yNXY4REZhcEkxWHp2TmszL3hvdGcwaXBCait6TFRLaVJ6?=
 =?gb2312?B?MWhheHRKNm02VXhLKzkramkzd3pYa1hVd3d1WkxmR25wVzRraGh4S2RnR3JB?=
 =?gb2312?B?U2pYUi9SSzVDY1o3ODZLM1g1S2NZdWJwWHhxNkhhRmllY2JLSjEva2tqQkI4?=
 =?gb2312?B?aDNyTm10TDZSTmhsWWdpVGczTkFuZ0tHYXpGYW9oS0ZmdE1MelU3T2c4M3hy?=
 =?gb2312?B?M0VpV3VVVVNTS044Y3NXam9iM1A0aUZidkJRL1FXSEkySWZNS2VoaFJzYnoz?=
 =?gb2312?B?TDdnWnljYWEzejV0Ymd0WmhLMUI2eHFwMVBER1RBSVh6cUJYWmhhQ1RVOFlX?=
 =?gb2312?B?UkNIUGVwdS9pZHVUM1BLc0dOK0Q5ajlKendrT2xiclZZaCtLMHBQWE0yOC9D?=
 =?gb2312?B?RWszZUllNm4vSzFQRUErZlo1UWhkTjBUZFdSUEtZQm8zVjlwQk5PWmF1eVZF?=
 =?gb2312?B?SndLZ1V4bERkQWFYUjJJQ3hneThwR0NPSU5EeFZQeHhNVzNXZkJLcG56Ymw3?=
 =?gb2312?B?RnI1aG5NL2RHT0VRbXBCL3RiQjVkQzZWL0svbG5IejNlV1NqRFZZcDFJYVhQ?=
 =?gb2312?B?Z0RybGk1VnpIYktoTko4OGhYSEkzdThBN0VWS2Y3NElDcHdsUUpTelpnd1Nl?=
 =?gb2312?B?WEpteVpCYmdwSzRzTVV6S0JnTnA4QzZSakt2UjROcHF3NkljV2ExY3lKOVlk?=
 =?gb2312?B?TjY4TWR6bThDUjF0c1psVWJzbHhUQm1xZ0VpM2JrRTkzMGREWVU5RmtKdGRZ?=
 =?gb2312?B?cEhzcGRCZ0QyYkJadlVacERHakwwdTlHRXpHL082eHBDMSsva0doK3NoVk15?=
 =?gb2312?B?Y2VLWTUzQXdVVE1oRGxia3l5Zm9BYUJyYlFhKzdiUXdKY3gzRWJiZjFuN0FY?=
 =?gb2312?B?UXZGc2xPZzAwT1UxZ1BMTUZJbmtuSjRkdjdRUFE0RGFsakQ2KzNwdUFLQ01j?=
 =?gb2312?Q?swaEY0rHOw2YzQDU7J?=
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Bpc3zTU02NrOLOU42tKfricZixkqb/e0EYoVpMBf0ihi0uzN/fn7ppvRzIZnT8XrzCnHXpXsHllDJ2i3kpaCjxS8g1kyN+PbyP13k5pq8TsZ5whHCsaDZuthOzV6hcqwdJzDnHYzub3c3cjCRjz33HeHd96umdrgQ6YilsCEwzsg2fB+0Ye1TcAIjU45rPSm5JiFQCHPRQRRnmEpf6cvXOOolLZtA3wdBT75ydU9JSvBYz9GOzLgWWU1LdjpO7J2F9l1xw/oF6WX8RhoDr6j+qD/xZ4FdNtU94PX9wEcldteeIqHtaEP2UbQa2e2Kz5KdHCZ8ZTbflFghw/6nIW3tw==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR84MB3561.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 23851d05-0958-4cc9-e385-08df5cb95e04
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:45:32.5705
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: f/QIP4RwLC0QcgTBcYhqM6OI8D5oQ9S5Z6u2ZPKT7harSHqAjaTAmQXG4xyGT7Jv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR84MB3793
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: kquLEqLUc2pUZSRX3IfpM1K6qv-bd0wGaQNy588D7-k_1797565534
X-Mimecast-Originator: hp.com
Content-Language: zh-CN
Content-Type: text/plain; charset=GB18030
Content-Transfer-Encoding: base64

U3ViamVjdDogW1BBVENIIDIvMl0gQUxTQTogaGRhL3JlYWx0ZWs6IFN5bmMgaW52ZXJ0ZWQgVEFT
Mjc4MSBtdXRlIExFRCBvbgogcmVzdW1lCgpSZXN5bmMgdGhlIHZtYXN0ZXIgbXV0ZSBob29rIHdo
ZW4gdGhlIGNvZGVjIGluaXRpYWxpemVzIGFuZApyZWdpc3RlciB0aGUgc3BlYWtlciBtdXRlIExF
RCB3aXRoIHRoZSBMRUQgY2xhc3Mgc28gaXQKcGFydGljaXBhdGVzIGluIHN1c3BlbmQgYW5kIHJl
c3VtZS4KClNpZ25lZC1vZmYtYnk6IFFpbiBXYW4gPHFpbi53YW5AaHAuY29tPgotLS0KIHNvdW5k
L2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYyB8IDQgKysrLQogMSBmaWxlIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3NvdW5kL2hkYS9jb2Rl
Y3MvcmVhbHRlay9hbGMyNjkuYyBiL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwpp
bmRleCAzNWYzZmU0YjJlMzIuLmYyOWNjYjk1ZDM3OCAxMDA2NDQKLS0tIGEvc291bmQvaGRhL2Nv
ZGVjcy9yZWFsdGVrL2FsYzI2OS5jCisrKyBiL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMy
NjkuYwpAQCAtNDE0NiwxMSArNDE0NiwxMyBAQCBzdGF0aWMgdm9pZCBhbGMyNDVfdGFzMjc4MV9p
MmNfaHBfZml4dXBfbXV0ZWxlZF9pbnZlcnRlZChzdHJ1Y3QgaGRhX2NvZGVjICpjb2RlYwogCQlz
bmRfaGRhX292ZXJyaWRlX2Nvbm5fbGlzdChjb2RlYywgMHgxNywgQVJSQVlfU0laRShjb25uKSwg
Y29ubik7CiAJCWJyZWFrOwogCWNhc2UgSERBX0ZJWFVQX0FDVF9JTklUOgotCQlhbGMyNDVfaHBf
c3BrX211dGVfbGVkX3VwZGF0ZV9pbnZlcnRlZChjb2RlYywgIXNwZWMtPmdlbi5tYXN0ZXJfbXV0
ZSk7CisJCXNuZF9oZGFfc3luY192bWFzdGVyX2hvb2soJnNwZWMtPmdlbi52bWFzdGVyX211dGUp
OwogCQlicmVhazsKIAl9CiAKIAl0YXMyNzgxX2ZpeHVwX3R4bndfaTJjKGNvZGVjLCBmaXgsIGFj
dGlvbik7CisJLyogVXNlIHRoZSBMRUQgY2xhc3Mgc28gdGhlIHNwZWFrZXIgTEVEIGZvbGxvd3Mg
c3VzcGVuZCBhbmQgcmVzdW1lLiAqLworCWFsYzI0NV9maXh1cF9ocF9tdXRlX2xlZF9jb2VmYml0
KGNvZGVjLCBmaXgsIGFjdGlvbik7CiAJYWxjMjg1X2ZpeHVwX2hwX2NvZWZfbWljbXV0ZV9sZWQo
Y29kZWMsIGZpeCwgYWN0aW9uKTsKIH0KIC8qCi0tIAoyLjQzLjANCg==
