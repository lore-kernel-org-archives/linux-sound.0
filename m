Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795950611;
	b=SA7Hkj0wPHDACjag3/1zqQE76bGp6Nuq+scwDWek3PiP2axRCnYq1GP9A1eI2vxq9FEZ
	 lXRI/uMrYaWGRSeN5wfT6fxEN68AYpCzm2VbUl0lius6RGiHZaGVHTfEFmGnQ1AkqL0mB
	 8J8Yy6AD9Et591blWrJnCyN1XDYmEn6oL1wiICREgWhZQHB2K9YeXLZ8zj5lPUzRWrpmw
	 iV3Vm/6dUJOe1xMMcvg61RdW5Xg29hQbR4QkaC7EWHYXbwRAk/Xe0MgLBMnj9Og0/PIp5
	 wfNdXF3VVgfNqAisDDrC6Y/6WqQ/APAbX52fVHIja+8AtoH+m8INSDINWw+z14GOiNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950611;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=foiUXse1M04KGopfe1okrPypgXa54iKDXHecFWmjEuI=;
	b=jKf8hXVO/oN9+iF0m+47dMr7vM3gWsacQBaNKj7ileFJHFlfzSmVwi8WNezPk6CRdyG9
	 +K+z9/mFWhoFLngfUQRKaJFe8+8VjBk5PwguOg86jaiKwRUNqFRDwX43y7ZT6HC29ADEB
	 +1irNMHqA60YbE+UA7auAJxTV9FQz0lKKbiSKApix+sj9A2tYwufkU6BvbQfgGFmhqoyL
	 OSsXGg7XWbjxiFrOIXSK6B/smNsK0bvgTLqSuz4D8XyIV2ABWHrQwaiuPK1SnMBh/IGHU
	 uFjt8J/G0gDQ8TzxBQynoLfy0NVluzpIiNtlPlbLxaZKdDVtT/YBOSQaZY5AuMD0rCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=outlook.de;
	spf=pass smtp.mailfrom=outlook.de;
	dkim=pass header.d=OUTLOOK.DE header.i=@OUTLOOK.DE header.a=rsa-sha256 header.s=selector1 header.b=pKac1Glt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.39
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011039.outbound.protection.outlook.com [52.103.32.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCF4606A325
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 11:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCF4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=outlook.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.DE header.i=@OUTLOOK.DE header.a=rsa-sha256 header.s=selector1 header.b=pKac1Glt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eONxEqqjpdvvJ2w+KbbZM0C7twGeKb/890PlJTrUb4OY+QA8s/3kYBRjCOSL/9YrFJyUVKnm/bWdRVt7xd3qLbJH0xhfawly3hw/rXVrIjoEUqKvXDU+sVMxuWWQY3PCZ3KyZ+xkFVOgctBaUlIWn/AcIdWSbWnUuXMQg1CiurMhedUrnNGsTsYnEHoM1M4qkkjdyASKOIHc/Fm/Di3CTPSqJPDvUr+rUn2LP3utOlR1glOhvo2uCG+An6VnsZngJG9SlZMaKGl8CIQB7KI6Z4JPYUCah8bXZIeCr+ZKkEgPdLdsvE1Wk0TbKS3EeoXxU4GqrmYnEiyZkak7WyqiRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=foiUXse1M04KGopfe1okrPypgXa54iKDXHecFWmjEuI=;
 b=rgBZ1tgiAYYdBQ+w6+nMAYyRxYtz8b/RAtuJhQQsyjSZ8D1GtXSHaLkiAbF9tgNJOloIR7X0XI9mT2Sd/93PIPZa5u/e/3tcaEEY0Z9JyfF9BJJI0688KtWmnyhSxnIKWdZmhmVtPrwGsbroz5AdTnOdJ23dhim8HF5xaDJ+j8tNxaqBzI4hC9VMgV8Jj4ko9msppTXgTGhtJ1el2DsySN9lTcBGXhb3mgeOaPin/yqznR7CChUDvxbwGQpCSuDid59Fz3+BfMhmInQmjNq0SGQKuNGX/6Mj59Xo2vxvWpEd4feYy9umPKBkOi3MmlwcbEHbGbV3P+nq3IoOiF99gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.DE;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=foiUXse1M04KGopfe1okrPypgXa54iKDXHecFWmjEuI=;
 b=pKac1Gltnoh3MngF/LqMQU6hZzSt9f0TdEGsMzPFWmFl4OFfsrNhY/JQ7Ps0KIe5lQr9dxG9+rzYfco8QI3D1qVLyTERxvowXwq9xmc0KfcPu4HKu46ThPLMjXnC4BPJfbN1jBgIIBsbKMoAY0SSjCFR/h3vftWhI3xnmNQQQPIqXdas+14UQdeN+coF+cbzdDYuXjyW1KnT6LUouz38WJ1u5gDWRabFV9ZgKDqEsTw5HldHXBgrvtp2vmV/KgaB4I5GuPIup6Kwp66aVaUehbFKVKar11vVZCHDpT8Rik9XAcLJ6EJw0Isi1y7hgPFUX+6sr833CeK7hI2E+i9vMw==
Received: from AM9PR01MB7284.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:2cd::9) by GVXPR01MB10896.eurprd01.prod.exchangelabs.com
 (2603:10a6:150:217::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 11:10:08 +0000
Received: from AM9PR01MB7284.eurprd01.prod.exchangelabs.com
 ([fe80::e6a8:d03:ddbd:2bd9]) by AM9PR01MB7284.eurprd01.prod.exchangelabs.com
 ([fe80::e6a8:d03:ddbd:2bd9%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 11:10:07 +0000
From: golne tree <lrepper@outlook.de>
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: ES8336 (Gemini Lake, SOF): internal analog mic records nothing by
 default, only works with Headset Mic Switch on and Differential Mux =
 lin2-rin2
Thread-Topic: ES8336 (Gemini Lake, SOF): internal analog mic records nothing
 by default, only works with Headset Mic Switch on and Differential Mux =
 lin2-rin2
Thread-Index: AQHdf/AsaEmQHI0J60aKpdzoG5sscw==
Date: Sun, 29 Nov 2026 11:10:07 +0000
Message-ID:
 <AM9PR01MB7284A2B5543358A86360FEE8D04F2@AM9PR01MB7284.eurprd01.prod.exchangelabs.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AM9PR01MB7284:EE_|GVXPR01MB10896:EE_
x-ms-office365-filtering-correlation-id: d8d6cd07-517a-4998-5811-08df4e0953e0
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|31061999003|25010399006|8062599012|37102599003|51005399006|45011099003|15080799012|15030799006|41001999006|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?iZEFyntfEBXzrGfuayJWibhN1XoS3yaT8+50gLWH7PXjSpazGgEt7Ur8bQ?=
 =?iso-8859-1?Q?QIoNchD/8dzEdPSCcFuWq7j5JBOsaQZjU9Wv0SUy3+O7R6Oz2AMxvi0+0W?=
 =?iso-8859-1?Q?7+sDpVd2TMkvMR6mKpWHqMCP1kFKx91Yq3x9WT0wcYcGO0F9VFFolwyj2i?=
 =?iso-8859-1?Q?w5rUApWA4OmvsG53lybmRP6japxqXDJrTnjt1x7pytEdzJyzYTAS7IdJNC?=
 =?iso-8859-1?Q?VDdnJcIZp3GAvfVmwKn/qpeXWWk1n4loXxRAz7CQ1o/PiODnmDe4A/4s+/?=
 =?iso-8859-1?Q?odfSKjReQvtEJ5nBBy5vnX4ppiy526riOynwyJ3VXsi0tRCdTrJ9fNtcPH?=
 =?iso-8859-1?Q?mDFShN5AHS/IAFr6jf8vyhVkUwhW3SOQINbyTIDtJK9GXcaw2SK3AVoPmI?=
 =?iso-8859-1?Q?27QKSqpjJ3DxtDxVll4/KM4YYfnz+Mgljdh7Kc0exl1b6kwRM3hzXtDHlJ?=
 =?iso-8859-1?Q?cByO4GaOpd5H5R6GLSaIumyUH66vwMrhEaK5T7Il9scFSFWgPlY0IHSSaq?=
 =?iso-8859-1?Q?/RT6xi7o14RGVqvtzfblPv+wbhxtl0B9BFdZTlj5v36CB9eRGZJvfc74hZ?=
 =?iso-8859-1?Q?7loAQ6Htho6oOrqa8gJolgORvjkEUGybkOMW7Jq3jBRcMSxGAUn87HEh1g?=
 =?iso-8859-1?Q?ZzAl9MCC0EhwpLZE18BTUR/MEV1Ac3aBKyYPmVqDVGbr0rO8aqnRmmwxrx?=
 =?iso-8859-1?Q?SDHPMqVS3+8RhGBDXQVe0bBFVfhVp/8hVDpGbDHGtwyd8uVqFRYxGg0c+l?=
 =?iso-8859-1?Q?RLvzbxOf41aH+uWaGEaOZ0fs0Fbk+9dd95jJqkONuBFtPifSE4YsEqnphH?=
 =?iso-8859-1?Q?cpBBew/eiWG8gd6QMcwS01lHLZqvcVdfDdUA1OlzXP4+Z7lz36d+srjxY7?=
 =?iso-8859-1?Q?C5A+z9YxADMlbcqpMxp8sO/XjtojyPvXS2gupCNKBfjZX6GEoMYbUQ3rVH?=
 =?iso-8859-1?Q?fJ8gHpCzyvfw7J+7mjYCVkAIGUmL9aO8ZYyJJFb+Il7ZZ9/8vv0ZE+KUlx?=
 =?iso-8859-1?Q?gOZNn+Kc2Uw5LdD+bKB7n/i6g9jXXf6bSSCni24PhF52uQbl2EW88RDPzW?=
 =?iso-8859-1?Q?xTQuycoW7jkCkFiImcvC7xY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?MmLboTgJlZZfN2YVRtP2CNObgtcOz1NMM5xh5vG17996bNNoxQUxVJ1rDJ?=
 =?iso-8859-1?Q?ND8uJEPeU5wsKdpw5lDKhCiNSJBPGY3XlTUdl0dcf5TnPPqGgb2drN4V30?=
 =?iso-8859-1?Q?C7hs6Xp85jgEEDnHEWLnrkHGkptifBCvcqJfrEaLVAPsOp5+Avh11HvsGv?=
 =?iso-8859-1?Q?gy2DwJT78KK7Ar39gUZkCcx8bwOcYg78FpZDsUYQB9xhGiDKeJK8h6CV7D?=
 =?iso-8859-1?Q?oSXf4VqCbliv7ypWCRSHW+3IFZh+cD5UA/b5nUE1WM3bimxz+xz8RUOgn6?=
 =?iso-8859-1?Q?TKJp5o8AQV5Zd+DiImKKT0Ml6rGVQ9YB+9dho5VFta3wJC7LVZKJSuxe9k?=
 =?iso-8859-1?Q?M6FRRXtF/M23R7PhNY+I1EazaCjvwvYpZRnvDNvp3O8DSLF2joQOxvgpn1?=
 =?iso-8859-1?Q?nDXDNt1Ihj6Gu6vAw3YL8E4FCKMCy5f2NStZiBzABrfI0XyHtNz4EErqZ5?=
 =?iso-8859-1?Q?TWSbqi6im8XwjGa+079XxYMRJYNiiOmyiP0kCJD6IH6ZXN93ABej1m8bK/?=
 =?iso-8859-1?Q?wa8ichlNY12YMLZfidCiE7BEv8SjdT/XmiET5dTORV4vHq/7NepYoXU3Q8?=
 =?iso-8859-1?Q?CiQRchHHCW2ENTvDaJhkLkKxof04AIMM/+7Agtf99E3ICzcAJKexP/XVrg?=
 =?iso-8859-1?Q?3P8SAQoWCPy/XgfaaCgxNkRbOEjtyaFIPr87nQrTAwq1vqJJc55OIJ1vbR?=
 =?iso-8859-1?Q?baGgTR226t5hYJctC6ZPMRQlXbVglqtySW4U6VPB2zQve1TxcKUSqTylIg?=
 =?iso-8859-1?Q?2evmAhk5+KPgpnqKLVMEXw21/da0xEpuGQqhVRg9LTFy3PPandkIgUTmwC?=
 =?iso-8859-1?Q?PvbSkcD+e1pG36QlE67Wg6Hg1R2LpxT+qyIUy+mPgN+VWYoZX671pI+C85?=
 =?iso-8859-1?Q?dEc7XrCCEAgd/1dnf8zf3Ml7pHDN0KVOg7xscfsG56o4tRt7lmhD3X8C05?=
 =?iso-8859-1?Q?KSaCE88EtciTtyBrXgoeWmkdsX0UdEpIX3ZQdRplYgJmVCMdp88o4QSPN+?=
 =?iso-8859-1?Q?ovmL2wUYoZKGUVPO2OFmbbGwslEQRsakJDQZtli4knButf3paEq80UvqFG?=
 =?iso-8859-1?Q?hFSmsYUS/oVJ5dGCqVUtRI/KnV543ALPYvwZ9tcbKEVnLdgBttDPwj5KIt?=
 =?iso-8859-1?Q?hg9sTSD6X6rpAzzZSfL5Zr3jdDIKEumOTyTD1IK+cm1+mv4/ryoANM6Wnk?=
 =?iso-8859-1?Q?APCyCz1fMaGgTnCA24EUPmJXhuCVm0zIv+T3CefwKPTM2jnW/0whLRob2c?=
 =?iso-8859-1?Q?gf5fgNc6Iyf/45LWGnMsAkm+KFnHaGcViPObi5uCQBpe88ykIriYMOlGdW?=
 =?iso-8859-1?Q?QJUtYSu3PXQIHwZwdnyxoKPeB94kkflKDdpV2RyOrylHfuCj5nJzBA1UBC?=
 =?iso-8859-1?Q?Q/LgMowkuYU3yFuMAMyKHQfYZpp0hh3AFRfx0inriAmGMsF6Eli8VfRvZ2?=
 =?iso-8859-1?Q?3ZmKjPVUIkE0n/hukZgX46azS7F20PH4q/rGeZZUHiQlKQLgml4fDFCnIT?=
 =?iso-8859-1?Q?g=3D?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-d13a4.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR01MB7284.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: d8d6cd07-517a-4998-5811-08df4e0953e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 11:10:07.8303
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR01MB10896

Hello,=0A=
=0A=
I have a budget OEM laptop (brand "Denver", model [exact model from the bot=
tom label]) where the internal microphone does not work on Linux, but works=
 on Windows. I would like to report what I found, in case this board can be=
 supported properly.=0A=
=0A=
System=0A=
Distribution: CachyOS, kernel 7.3.5-2-cachyos=0A=
Platform: Gemini Lake, SOF driver (sof-audio-pci-intel-apl), firmware intel=
/sof/sof-glk.ri, topology intel/sof-tplg/sof-glk-es8336-ssp2.tplg=0A=
Codec: ESS ES8336 (i2c-ESSX8336:00, es8316 driver), card name sof-essx8336=
=0A=
DMI: system-product-name and baseboard-product-name both report "Default st=
ring", so the board cannot be identified by DMI strings=0A=
=0A=
Relevant kernel log=0A=
sof-essx8336 sof-essx8336: quirk mask 0x2=0A=
sof-essx8336 sof-essx8336: quirk SSP2=0A=
sof-audio-pci-intel-apl 0000:00:0e.0: DMICs detected in NHLT tables: 0=0A=
es8316 i2c-ESSX8336:00: assuming static mclk=0A=
=0A=
Problem=0A=
With the stock alsa-ucm-conf profile for sof-essx8336, the internal microph=
one records only silence. The ALSA card exposes one capture device and the =
UCM "Mic" device is selected. The profile's verb sequence sets Headset Mic =
Switch to off, and the "Mic" device then sets Differential Mux to lin1-rin1=
 and Internal Mic Switch to on.=0A=
=0A=
What I observed when testing by hand=0A=
=0A=
With Headset Mic Switch off, no setting of Differential Mux gave a usable s=
ignal (peak level 0 to 3 %).=0A=
With Headset Mic Switch on, only Differential Mux =3D lin2-rin2 gave a clea=
r signal (peak about 15 % when speaking normally, my voice was clearly audi=
ble in a recording). lin1-rin1 gave about 4 %, and the two "with 20db Boost=
" settings gave 0 %.=0A=
Internal Mic Switch was on in all tests, and Digital Mic Mux stayed at "dmi=
c disable".=0A=
In the debugfs DAPM state the "Headset Mic" widget is routed to MIC2 of the=
 codec. So on this board the internal microphone appears to be wired to the=
 path the driver calls "Headset Mic", although I cannot be sure of the hard=
ware wiring.=0A=
Whenever the profile is (re)applied, for example after restarting WirePlumb=
er, the mixer is reset to lin1-rin1 and Headset Mic Switch off, and the mic=
rophone stops working again.=0A=
=0A=
Behaviour when plugging in a headset=0A=
When a headset is plugged in, the DAPM widget "Headset Mic" changes from On=
 to Off, even though the mixer control Headset Mic Switch stays on. The wid=
gets "Speaker" and "Speaker Power" turn Off and "Headphone" turns On, as ex=
pected.=0A=
Recording then goes through the headset's own microphone (a cheap headset),=
 which is much quieter.=0A=
After unplugging, Headset Mic Switch can be off again, and the internal mic=
rophone was quiet or silent until I restarted PipeWire/WirePlumber. I do no=
t know whether that last part is a kernel, UCM or userspace issue.=0A=
=0A=
What I do not know=0A=
Whether the problem belongs in the kernel machine driver (quirk or jack han=
dling), in the UCM profile, or both.=0A=
Whether this board is a known variant of an existing quirk. The quirk mask =
is 0x2 and there are no DMICs in the NHLT tables.=0A=
=0A=
I am happy to run any further tests or provide register dumps, alsa-info ou=
tput, or an ACPI table dump.=0A=
=0A=
Thank you for your time.=0A=
=0A=
Best regards,=0A=
Goldi Tree=
