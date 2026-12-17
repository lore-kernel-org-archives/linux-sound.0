Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513774;
	b=cnBVs7U/VQRvEQJ0u8dw73K0ugiCgnaKBbUVtPVZYA9JNw2W6UVtfjf1dq2eoL2b1Uux
	 W01GP0U4lvvJlzMbsnDBLOTWKfR5MLehWzJm/W6jvnuADBA9CIuOfKh1WwyEgN/heQTlH
	 0IKUEfnI/tj1xWT57a5e15pI7elaQXCwS+LLNgMS5gtxjQvenMATgPBKE+3KTTXQVFuVJ
	 QZ/P5r8BVLywwHGwMp7Sna4k1XSE6nmu3Btty0iiaWltZaN2mWv7+Tm4+2WJij48Iw83u
	 XLmN6WdjwkpP9zuHZFiGvpyvpjYWKhEEMOLp8xoNGgUd4rIdIF0kPjG5YPwr+zdUhSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513774;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=TDeEc8Y0+3YW8Yu/5rFg25YDrb3zeCMTxncFRS3ZmoU=;
	b=g9YHwzhUmRUv/BGxgZ5hKffX+nwVXK271/Bvf3cZvX9i3QbDbqe2yKXbVLU6BXjjfb2V
	 YW+NZeEyKvpffnll9/xjFOzzHbDsMPWqbUxGYuM90+Alm47zLmHFKuEEY1taie9qsXo5g
	 pDqOxjBEY52l7SLkSGRDQC8GbJ4VUUJc3zC+hVh6+PCg5VXZIpdMDI/VU4VgE30kvBXEe
	 fhr4Hag1VALiyVjzGjf01NDyc3ufz0iJoSY4Ia/9+uTLQg/Gio4zMQgRj5XmYkPn5B1ew
	 iOWQZ/8h+Z2qnCv2DdN5kHGzge4EGtBOLP3dpvfG5wGQMCZSMzN+bYOXuME6v80OiUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=outlook.de;
	spf=pass smtp.mailfrom=outlook.de;
	dkim=pass header.d=OUTLOOK.DE header.i=@OUTLOOK.DE header.a=rsa-sha256 header.s=selector1 header.b=maom4bxH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.24
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011024.outbound.protection.outlook.com [52.103.33.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85B5606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 13:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=outlook.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.DE header.i=@OUTLOOK.DE header.a=rsa-sha256 header.s=selector1 header.b=maom4bxH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ybgJSHxVNUBi//+Gom3dqZB6Iit4RBqQRXqDyJActmzqi/dcaHg9E0xJIeBSKjDs49NuwawRaIrOTMmN1mSVscW4GriL+7F/G9FQUT5KLL3y0wfdkF260fQAU4JohW0TMrx9hCfpnNSOVfMYRQ/P/nUJhSKqFSAIzSO720rgwtebo8n4bM6Rep05JIxBanaFbu2MsnyUOshk/iIldm2VHmuWwe7wFZtArzZH93703pRtrX+WNGLYlEWiSgLJLv/NshNOu29GRVG9+Wyq+/JAZBykbQfaWf5Nb9dAJCut4uwBbEVQd9t6chtkk4nMR3fhFpoD4dh9DB7vQvSAvUPWlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TDeEc8Y0+3YW8Yu/5rFg25YDrb3zeCMTxncFRS3ZmoU=;
 b=IFGGpYEn+fTHauFXDWdcOe+rGWUq9z8VbMLRqECB8iFQIybL25eQeeg/PPkT4XEHtLw9X10YAomzz6N+6Iaf+LoJIG2PreOy7DZOfmNEzjvJ5/ovM0Zm+GjZHSijT45Dk9chX+celX7F167EPpaMZ4m6Z9w5k+T/bA3KktB5mZNaMDnLt49f4LsI+ztj4N/eKHS2zzHh5IGVhIG7NCpjC2qbQ+EMLZ1aalUBShIEJb4Na250aHcD6XN/9haso7zLeWj/Xq93ZDWjryqyvCR8O8Y88+aHgpACO6Pg1Ohdc4tY+T4ZNMeJqMSoPybKdcE804pt3Pj9UgTSL14r/7+dhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.DE;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TDeEc8Y0+3YW8Yu/5rFg25YDrb3zeCMTxncFRS3ZmoU=;
 b=maom4bxHttF682cztkHcitgutuLAb+IkX3uQ9YrheQbrMJoHSCgKoClrHcoMhCr3ouI5gapmhmRmETDge7LrDYKQgsrWeVXtwjaX9ggtKT1mdStuvWFEs/1+wAMfO7xj37yZb29i1D+YVeYKWjgWnl7KG0p4Vs1JK+ylpF0EkO8u1TfwUhDjWviqRxBc/igV2rj6BaCFsEVa4lK73j96+XMEFwDq3q9QdyOxD6NwdjO2Qu4L7UKTp0WPnYfJOY/BKTtOMoxTaIG5WhQZoRvat4RqzIGFnOGBOZ/ES0HxVAIEqmBl5wJzXt4MzazNffUD91J6IAXwaMOz/tyF1Rkyvw==
Received: from AM9PR01MB7284.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:2cd::9) by VI0PR01MB11485.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Thu, 17 Dec 2026 13:22:50 +0000
Received: from AM9PR01MB7284.eurprd01.prod.exchangelabs.com
 ([fe80::e6a8:d03:ddbd:2bd9]) by AM9PR01MB7284.eurprd01.prod.exchangelabs.com
 ([fe80::e6a8:d03:ddbd:2bd9%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 13:22:50 +0000
From: golne tree <lrepper@outlook.de>
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"broonie@kernel.org" <broonie@kernel.org>, "tiwai@suse.de" <tiwai@suse.de>
Subject: Re: ES8336 (Gemini Lake, SOF): internal analog mic records nothing by
 default, only works with Headset Mic Switch on and Differential Mux =
 lin2-rin2
Thread-Topic: ES8336 (Gemini Lake, SOF): internal analog mic records nothing
 by default, only works with Headset Mic Switch on and Differential Mux =
 lin2-rin2
Thread-Index: AQHdjijluYguzBT0Y0SS/S5ySQngOA==
Date: Thu, 17 Dec 2026 13:22:50 +0000
Message-ID:
 <AM9PR01MB72849E3CFEB5B4350642507BD05D2@AM9PR01MB7284.eurprd01.prod.exchangelabs.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: AM9PR01MB7284:EE_|VI0PR01MB11485:EE_
x-ms-publictraffictype: Email
client-request-id: 68b7c661-a377-43de-8334-5f7fd52c669d
request-id: 9b75ce38-6a68-48c1-cd0d-08df5c40d96a
x-ms-office365-filtering-correlation-id: 9b75ce38-6a68-48c1-cd0d-08df5c40d96a
x-microsoft-antispam:
 BCL:0;ARA:14566002|5062599005|31061999003|15030799006|19110799012|25010399006|8060799015|37102599003|8062599012|51005399006|45011099003|15080799012|4295299021|3412199025|4302099013|440099028|102099032|1602099012|40105399003|10035399007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?0fHz5diSupt5NzyIaTsfIaWPPb0knturzRk/Qji8X2FonSk1EJv6buSuMA?=
 =?iso-8859-1?Q?yG+wf3IcQzUoZmMHDbGyUoxL5vRp/d6+VcdXapJiETsdGnD4xAuiT+ihW4?=
 =?iso-8859-1?Q?iovrgxil3JpUiIrVJnS1ICbZnO5LqVqeQ3d9w1vIrZParJDFO1iOPp+l6n?=
 =?iso-8859-1?Q?JrMAP7hA592i/SvUprpVctelJbakS9joTkeiV4u3PPiV37CYK1jQljf9z4?=
 =?iso-8859-1?Q?0mGIRg3ey2NCy5jLkeSUZ3PmZjpMF3nGX9mEK5SVZYGJLWotyrZV4WMxYL?=
 =?iso-8859-1?Q?h3V8OnlJM5lakFv5p0fngEXh7tM9etIRYlSo9Rpkcbi4KDJORI7iPSuqP2?=
 =?iso-8859-1?Q?DCbfmrP7KJSdQnNT1BvyMXran6BWXR9+x2rTYXpM+UDiCajiX9QAMmkBAk?=
 =?iso-8859-1?Q?bQhFC/CB1rYAQr4hjnfW+AKBP5YzGZpCR+XhmWq7AYz9IiBRX+Os54KH6R?=
 =?iso-8859-1?Q?hN0XqAzfx8zlsICxag+ZKa4QpIuEmM89S/lZ/5LuYWjAZ8YC0wJR1huUf+?=
 =?iso-8859-1?Q?bnt8jWi5TP2kldhnsWRuL0e5/4rz5UF177YzMQu+itXrUI6qTj6RNBMsE8?=
 =?iso-8859-1?Q?VwoM+YFdPFyWD9QQ4uSyhg4bXn5LltxjYl4ZA3hOm8l4SdnHQikvM560/Z?=
 =?iso-8859-1?Q?Ne1MpcCujyz4KboU3Ia/JjnayBCqpeezM6O8w6Rvv+poXJMBE5wksKaXOC?=
 =?iso-8859-1?Q?CkzDWIm1WdKXy3kaGsMEmMj8EUg6xah0cRRZLlQ9AapT15nFTjjVlK0iKv?=
 =?iso-8859-1?Q?4QXEhY1/FtW8Lw70TRXHU+vbjmP3dfHPZU9v6K2xmdrhnFFdIPe1L/Xzpb?=
 =?iso-8859-1?Q?zctOFx4x0SZQCZCmAWwSRAtBnzVlwJjCNBYoI1vC8zBgvUFtda38+iZ21R?=
 =?iso-8859-1?Q?mLnkVAnIXDefhy3A6wW9aTUc8DTpx1AUIh08ytPctgA9gVjI6w3cv1BhuI?=
 =?iso-8859-1?Q?vMlzdl8BlgLRCn+lBYrDtH9m2eeCudZxh9hrtsCY8J5LqUJy4a+wG1D/Xq?=
 =?iso-8859-1?Q?iULke0/SSiiMUS1cYK4MwowfBv7RP/4ddg9HnyUAvDIXAuaMShNsOwPqRi?=
 =?iso-8859-1?Q?6aZCtwcSJ2Sa7iozxwewpQ7TPH3HYLjwy+XfZyD6fypN?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ppSzKqBnMWTv2l7lspSfpCIE+jWmcsdWnpPdkk3XRrOl3sUp3AS3pxs3VB?=
 =?iso-8859-1?Q?8lXn9872jxSAMMrSW9PH0CfyZl9xXMi/5t7zQs9NUktdx25dcOuqfIDAB+?=
 =?iso-8859-1?Q?zmJ01BHpoan42vFH24D91dcgz79kKx+Mc/oWWHeJLq/W6Un6PhkLETlG0x?=
 =?iso-8859-1?Q?6QPuJgzYQX3VKwIORj2JgH+XwmA/bcUes0a5dwoUpzN6+EBhV3F/XRhwrd?=
 =?iso-8859-1?Q?zfZCT6KjBo6fZS5UTvilOD0Lh7GFoilGaF4isJUO9XxFW0aPRXz9i02zDC?=
 =?iso-8859-1?Q?dhsw0VJYSsutopr7E9K2/rn0wzDksiGO/frQOzhqU9gkiNWP+B6E76zIl8?=
 =?iso-8859-1?Q?0NKx/NZ1vmWnl041q3VvJGkHidltyK/zJ7/2oVq58s4kfng2m4ZyLt/4OZ?=
 =?iso-8859-1?Q?VjPz5sUr6BkClpVaJAK+KAPRASUJM+YSok2oMt6w103h+zJlkXyBrFTxCl?=
 =?iso-8859-1?Q?65bPJkRP9tzX1/9p7vGM7LoIR5NjOvs3Ly3f8s5CF2Q7lCLFhX3PmKAMzQ?=
 =?iso-8859-1?Q?zhkht3/WGlZozfVzZc6iavDdCVBTF5hFOLV1/sM2UVFWIES7xhtf6u/rX7?=
 =?iso-8859-1?Q?np5fnmfzejizX29wNkKNGjtHkgZdOLVS1kXeCrgAyPCq6Gwk9le4ac6ZLE?=
 =?iso-8859-1?Q?AawCSAUZHb2U2TqsYkwgYMnYGWbBuNyJwqEJoc881/v7fcSf1+Aw7BlY1k?=
 =?iso-8859-1?Q?hax9hwb4QPTUdJk0+EG9wNsYpvMVRJYW21ecgCrxOwL2Rytg6O9ZfpLxWj?=
 =?iso-8859-1?Q?ffriLS5fh/klCJzZWV01nAywrrlR13hmYfrybYmuDJtq6wVqeE6oCjiAlA?=
 =?iso-8859-1?Q?9MVheGvheXeU2E0bPkU66xmsj4yz37Xg2Mpc6MjZ+QOd4FbxTgUq3T3kQ9?=
 =?iso-8859-1?Q?e1vat/YzA1hWuxwJ9tEm00xUTV97DtA+1hvcwgkzCSt7GzlY+ZFhLZ8YV+?=
 =?iso-8859-1?Q?A+3FQk6FScXAYUltx3Ef1Yb7vAuAc23Ahs1tP9nNvLXfOMWmZmSGdl4kuz?=
 =?iso-8859-1?Q?7qA9A8JYgKe5QEbvzJxOwA3T4t4ciRoXy41ZJ68eUXGtQymMhLogbUAQUQ?=
 =?iso-8859-1?Q?jMPl3QOEUfez3w9bBINCdCGq0RaOvY5tLZ+BeS2ORYasV/xqoVQbaT1uFz?=
 =?iso-8859-1?Q?hWCAeZxFrszcq29WRUMHGyTd/BvxJX1bnkuifxzd4OaOJ8zDhzy04VhtvI?=
 =?iso-8859-1?Q?EVBe7iK+6Z+sn0nGAYRS/AZflzPXHmnxrom5Ijii8VKPQy8G5UlLVYqPzr?=
 =?iso-8859-1?Q?00zjsqbqIn4Ciqat3w/od1BcBAQoyVQuR51tDrBVA0PNu/miedKfdDHfdp?=
 =?iso-8859-1?Q?PbBiKWVy6dJUoOTYb6rki/ggiNgww+j4/B/4ocKEFNOG5PATRaDkGePYsL?=
 =?iso-8859-1?Q?sQV9nMVqbERjbzqJTdQvJFkhzXJKVWnpP2Scx6GzFS/SKaZa5NnE4=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b75ce38-6a68-48c1-cd0d-08df5c40d96a
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 13:22:50.5119
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR01MB11485

Follow-up to my report at https://lore.kernel.org/linux-sound/AM9PR01MB7284=
A2B5543358A86360FEE8D04F2@AM9PR01MB7284.eurprd01.prod.exchangelabs.com/=0A=
=0A=
Hi,=0A=
=0A=
I forgot to fill in the model name in my original report. The laptop=0A=
is a Denver NID-11125DE. It uses generic OEM firmware, so DMI only=0A=
shows "Default string" for system and board.=0A=
=0A=
Other identifiers that may help with matching a quirk:=0A=
- Audio controller: PCI 8086:3198, subsystem 02f3:f000=0A=
- BIOS: American Megatrends, release date 03/12/2021=0A=
=0A=
Diagnostic output (kernel log, mixer state in the stock configuration,=0A=
DMI/BIOS, UCM files): https://dpaste.org/JKBPb=0A=
It was taken on kernel 7.3.7 (the first report was on 7.3.5).=0A=
=0A=
Short version of the issue: with the stock UCM profile the internal=0A=
mic only works if "Headset Mic Switch" is on and "Differential Mux"=0A=
is set to lin2-rin2. The stock profile sets lin1-rin1 and switches=0A=
the headset mic off.=0A=
=0A=
I can run further tests or provide ACPI tables and register dumps=0A=
if that helps.=0A=
=0A=
Thanks,=0A=
Goldi Tree=
