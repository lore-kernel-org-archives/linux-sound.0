Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393686;
	b=QyEM7p+sNRIHC+mJA3LvBviohyJEL6eP6vjEgCeEh2hEnuWOsnCE/iKenWsHD43AExQM
	 YIzvdpFqyEbWryfRvapsKKpwFqnF0ktTNjBJ+6E90xLVtRw1qPugU0SuLPbHz6TFn/r9P
	 0dRIifVZ63X6HxzWDpO86aSiwlEUVdYtkt+WC9vgUD/0emIaAXECxXLs4Y2dNQsv5qYGK
	 0Xo5WO9f16Zm7EB+/syNZ7hLVE7/VBTRjtwI+QKiGqovCbnJUyGfiTFyaGyflEbJI/t4I
	 +XDgotl6YVEg67ILUNtMNccxGeLZ++GLa8DJulpHhaK9Q27kEotT9MBARLbci/qa5bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g9JDC1tXaW5Hy1bYubNw5Etf/GzXwVf4lbh09RwByXI=;
	b=Lz0IJKNgNsjHX5AeUEt+eXtWMRY+Ia+C1mxO0BG5aoeOGo7xBh2IIlQ1PR+gkripNQSL
	 Yp7feXndPAbXQY6SCvSVuJyNOAydhdKXqt4x3Z/29RTv3yj8FAsPXrVkVcECbeYf3Z6MP
	 ce0r6nmNmj0OZucNkq+uqMwy08y1j0DI9WrdZU0jJjeWTBOnosaZ0docpjsdxAplUx6h6
	 JgM2foMz6kh4lipBWMSTqXR42Y8EX8Bl+VijLIk6GrnibqvN1I4vjLe0gDaLOuF1AdH5X
	 C7AiWh9ZIBdqHgJKVl+VMepKGOxE9zUwmdrARgpMKumxMBHoOWd8gp9hw/QN3WfALvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="U+UvLd/j";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MeHxzjYJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CA5606A31F;
	Wed, 16 Dec 2026 04:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U+UvLd/j;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MeHxzjYJ
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1awmf3007308;
	Tue, 15 Dec 2026 22:01:09 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=g9JDC1tXaW5Hy1bYubNw5Etf/GzXwVf4lbh09RwBy
	XI=; b=U+UvLd/j+4NN3HvV7NGMyeBn1rsjlkT2h9HqVotfzEQldN33HH4WClruP
	msHp7Z9DQqUVYL2SkX+Jwq3QSp6uqpcXxbPtgOsOb1LIuQmVTHHuViqyGsbzNtEq
	Z4Dllq8GGDY4gBgZMqPHYMCyW2ke0T1GzZkU3IoW0W0eJJAdsYy28NmO5/gyKsP8
	FXFEZoOZGbNqbEOLV/+tQ5ZeSJdMHozMla6JCiIH1PWKn/u7FDY9k/Mpq+vzl1y0
	g1SmR8FVs5eNuB99dOIhgfk3NqV2CxDYNf3GJG+oLxWUT6YlV46MLw4KKEoSKdLo
	d4sBpZECEC6kSJSsUbg6IOt4JsA4Q==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012063.outbound.protection.outlook.com [52.101.43.63])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgqurua6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 22:01:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9bMVBpmMJ10EIUcpzusO4jjtZqglKLU3SM8zTmM7t0I7UIpGRSCOXp8BKX9QiSHIMZGNFC83Hn+UHIE+WMgX/VaBeVtPsbQk+1NpKt8PN43ueLR1zTW4zkCY3NVvqThkBSviBDJeMfg6baIE38gFP61vbKK5Kk+TknKOgGGG2BhqlR6z52FVft94kLWgF3Z9Z5WADyps1M6AQoKtWxfTaLiqLxtporg/ayieCuK0lRrwElMuhoilfxC3Eq+iuBTb7T/AvsEIXsYHsYU19EqvzyvtgWS5OG5B+GsxgE9U+Hy2VIZ9ICQD7aHk52Tci+3uNKNIUpwsZ9WeRVEChP82w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g9JDC1tXaW5Hy1bYubNw5Etf/GzXwVf4lbh09RwByXI=;
 b=GvSbUNTA4W+Gd9lA6ENBF0C1sQD/6g/67R675pOjqvtID/r3+0AgNL8cgKpAKQ126JQGOZ8eG5PQCBnMaAo6obITr6BS2pjy/KHTZFIGtEHi5dG64VaFVlGcOWtuqtCq0trRuLcXbJR3w+6FELNtacsZLmezYLH6WfBz+c7AnEK2hNYhsAzfDzdgNI2qZrSYb/HlOWUSxY1Iac8XNy5M3sLV+Ji3iC3p4R6PHC5E7/pwvIbZz0MVM23ZlbtPhbpihjnpc0byg3rvbbAiIqbVETXOG823100oMyEgpsbU5jV93e+K55HjxwoXMC8IXRAGILmtqgv5uXhg30h/6HXZhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g9JDC1tXaW5Hy1bYubNw5Etf/GzXwVf4lbh09RwByXI=;
 b=MeHxzjYJz/PS/L5o4RLNw8FVvMYx3wkR4/ectLXm0jbhmDc0eleTJpQ1uTngq1107dOFqh0rvtpyKEjnr8vAVz4EBvVRn2WJxRfM0/wgmhBHLBx+OjwVkqsmDEnp186JQj1VLRHe2v2NOeENJBjnCzyq9UW/SYAko97jDjecxhQ=
Received: from CH0PR10MB4907.namprd10.prod.outlook.com (2603:10b6:610:db::8)
 by CH0PR10MB4843.namprd10.prod.outlook.com (2603:10b6:610:cb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 04:01:06 +0000
Received: from CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716]) by CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 04:01:05 +0000
From: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>
To: Mark Brown <broonie@kernel.org>,
        "ckeepax@opensource.cirrus.com"
	<ckeepax@opensource.cirrus.com>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
        "perex@perex.cz"
	<perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>,
        "cezary.rojewski@intel.com" <cezary.rojewski@intel.com>,
        "peter.ujfalusi@linux.intel.com" <peter.ujfalusi@linux.intel.com>,
        "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
        "kai.vehmanen@linux.intel.com" <kai.vehmanen@linux.intel.com>,
        "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
        "Xu,
 Baojun" <baojun.xu@ti.com>,
        "Ding, Shenghao" <shenghao-ding@ti.com>,
        "Kasargod, Sandeep" <sandeepk@ti.com>,
        "Hampiholi, Vallabha"
	<v-hampiholi@ti.com>
Subject: RE: [EXTERNAL] Re: [PATCH v1] ASoC: sdca: enforce platform_max in
 q78_write
Thread-Topic: [EXTERNAL] Re: [PATCH v1] ASoC: sdca: enforce platform_max in
 q78_write
Thread-Index: AQHdjHToZNkJ1zVDLUS7fYhF0cT+J7deGmuAgADvdBA=
Date: Wed, 16 Dec 2026 04:01:05 +0000
Message-ID:
 <CH0PR10MB4907D2AD7ADB2A4ACF8CB13B885E2@CH0PR10MB4907.namprd10.prod.outlook.com>
References: <20261215091530.4750-1-niranjan.hy@ti.com>
 <179734195105.5619.15851033316964238070.b4-review@b4>
In-Reply-To: <179734195105.5619.15851033316964238070.b4-review@b4>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4907:EE_|CH0PR10MB4843:EE_
x-ms-office365-filtering-correlation-id: 0f835bc7-bf5a-46f4-8b57-08df5b293524
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|4143699003|56012099006|38070700021|22082099003|18002099003|261026121527099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 xv1es+O7/fWhQ9tKwrP+b511kLrV55LwGM75QfjnAN4eC8rWTITSN3yp5pxMYNScAifJNXNtzyK2zb8amA/xLnX21BldPvdrPsrdUDLLsgvVCNduaIYjnsvsBJNGvBuvdTocfnW5kQ/2w3e4jAO1ICAvh4uGajSEwveooLfxnlqU3h/SQEgqNTwSgJxdVlyOGECX9zGNdycf/oERjUErz2DT3sUYLkE5SlaO4uiM0dHmZ7vPrs022tZZX7y9RoTWyIukTOHFh4r+z0Zs3IPJsgJx9pr/yupMSskgfRFR3TP9YZvfNpOPG5Ef7SZDHNWkO1zQDNY4M9UAb6M66GIbOrpCHGMconGcBJUuCR23IqHgxS6bSENty0qnelKTDhyx5vMXpcm8Vb9tDFgGa/aXweY9bXnAAfrvXdOEkK/QVYF6N5kPQjV3cmWErUOdSL4AB/vMMLZy+qbXwG/0SZVbALShJ+R4nmC7f0KTwqPS/Nya7oPnCZX3g05cPLXM+ax0PUGP9lPH3cvfi7LUnUbq7u0ur5m39Z1bPGyObQ14/GQF2WWPDpiAFNXqdCN+10DBXqiyPe4I713YwLBC/Hilkk1bvpb7HOTsPmK/l7M1EgsMKVx+lb1c/a1+c85IbS4nYHMC0EvCgosACPiN7i7leoDz6+hnTYgXxEZzVpA7TyPAVHiTEzcdRTO1MqwpMoJo
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4907.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cVFQV0lJb2RYMVl4MGxEQkRYdmRjUy9XVWVvcVptYXV3ajRITUxabnltNzVL?=
 =?utf-8?B?QThhcVVSV21RSHAvaDUyZThxNnZpQnFxU2xkN2dzNmhzVnFxZjhwRXp5T1Y3?=
 =?utf-8?B?dmxhY2tKdXlDbHBoWEFpRzNmV3lZcHFFMysyd0NqbWNCL2dybTBXSEszM0U0?=
 =?utf-8?B?OFdwa2ZlTVVxZG51dmNOWEdjVVJNb3NsRWVqVVVhL0NMSVg0Mnl5ODEyWXJG?=
 =?utf-8?B?c00yNVF2UXVkaWcvVXF4bG9MNEdsVkttYjNvNUtOai94MmRlMkpwWTE1S21D?=
 =?utf-8?B?d2RWcllacnU2TmFHdnpHOWs5dVJWcndVbGNxQmF4NiswV0tQRTB1bTFFNmZs?=
 =?utf-8?B?bDJpU3pIN2RDK0kzcU9MMUpxUWJiQ2Uyb1UrbG5oakdoM284cjI5K2NsNkFB?=
 =?utf-8?B?Z2lEZVVyM3QxdG5tOUhYeHJEWU1vRmdpYStsSFgyVWN0Y1BybWY1cmd6eG1r?=
 =?utf-8?B?aVRGcmt3WnhjMTRKVkZmT3JaVmUrMFpIa212TXdHWnhNMlk5WlRhMm1uZHQz?=
 =?utf-8?B?bmk0aEdUdGlyUlpWTFRDZUkzdmpWb1ArTFFhbVU3MjIrNFRmL2hjbXFEY0FI?=
 =?utf-8?B?T1B6YytqcXZ3L2l3UWpDcU1XcEUwempTbCtFLzBTOU84anFPWWpCZDdXMmQr?=
 =?utf-8?B?RkcwK0JJK05YZnh6aWpyTC9Ibmw4MHpndWt3KzR4KzZsRi9zbTBmeHlIUFJS?=
 =?utf-8?B?UllQcHZJSjZzREtDL0g2MEF4V3RETnhlK1pILzYxMmRlbk91QmNUcElPWFYr?=
 =?utf-8?B?MG40SkswTDRSQmRhK3pFQTFtVFhoZjZIR01BdGFSL2Z3VEs0TDE4clppcXl4?=
 =?utf-8?B?bzltak1rYmlpdXhrVC9FSXhuU1BvYU84NzNUSElicHhteGNpYlUxV0RGZGxn?=
 =?utf-8?B?WWZNTU9zM1NiTU0xRmhTclg1ZTY0MGxORStoVGtxWVkwNHBBTlJnOHQwWjZP?=
 =?utf-8?B?SzN5U3JUSlErWWRMc1RHUHZoQWVWTTVEMFZEL2gyR1hLTzlpMkkzeVNvZ2I0?=
 =?utf-8?B?aVh0ZHFUS1FQMzF6ekxEU2RvWlpkWG43aUdXd2c5aW5OdVFpeTNranVrbWVB?=
 =?utf-8?B?S1NTbk4vRjJmSGdkZG9wVTBmWFlxSjFEbGtEb2V0S1IvbmNXSzNxb2dycmJo?=
 =?utf-8?B?YWJRbExGVEljMXFycWhmTVl2T3BxYkxNZVB4czlNQzArb1JVdElDYUFmNUtX?=
 =?utf-8?B?cHFSR2VZVldRbkRUK21kVUdhNkR5dE9CSnYra2M4aXdmSllDc2ZOYU9KNmJJ?=
 =?utf-8?B?UXVRQVhqMGVROXZmSU01WXdjRHRhSFI2OGdNbFYrNnUvNlF2ZGVtZGFvZmRT?=
 =?utf-8?B?dGhlUmpJYWQwQWhKbWhISDVjRFFUSm5yYXBNaGp3dDhjT1NSMnh0U1hmaUFx?=
 =?utf-8?B?bitzUi9nd0wyUkt5dzdIck94NkxScFpSMytnays3dmI0cVdlVk1KcUF1YXdN?=
 =?utf-8?B?ZDVQNFhUM0hmY0pURE9oZ1ZZdnpjQ2lSTHY5Zzl4UmJqVlI3NUc2NGxqVDNJ?=
 =?utf-8?B?Y3ppT0NlWUNyVnMzejIxdVZ0L3F6dVFKdjNncEpaSjd0eVU0STJ5Qkh6R1Jv?=
 =?utf-8?B?UTV4SlRBazh6Z2RlbldmQ2ZGRXp5N2M5c0pWK2QrTWQ1UkJTZ2tjMmM4THVj?=
 =?utf-8?B?R2pjWnpBYi9vYVhPVmRQNXc3cDc2cTk2TkwzcENYTTVEVURSeGdVSDRqYUVO?=
 =?utf-8?B?NXdvN3gwVzlZanV3NXN5LzN0Y1ROWTNvTlc1REhCbzZSRkNVWGlERUxVdEhO?=
 =?utf-8?B?NGxCRllMcWN6S0F4K2R2UHFqSXhCN3NqRWFVL1NLNTRUTUZMMFhFMktSMTA5?=
 =?utf-8?B?d2ZKNDk5UmdZUzlmdElldExYckVpQ2ZRU29Lcjd3Y2FoZEw5V0oybXhKQ3NF?=
 =?utf-8?B?YmVhRmdNYkEycjgxR3JCUW0wVkRMdlh5MUgxanhVTHJZQjNreURxY2tHWXJV?=
 =?utf-8?B?NGFIWUlaN01NaGExRzQxVkxLdmVORyt5LzcwSGhDZWRheWZJYkMzYnUrZ2xJ?=
 =?utf-8?B?bURyd0VncUVueVFuZUJycHJreGpJQjVzcWJSNnBuSE1EbG9SR0t1SWJraW1V?=
 =?utf-8?B?V2N5TzFZVU5pdXpqMFBsY0JGemJQUWlJamZHVGpXeHZ6N1Nsalh2OTRRUnpn?=
 =?utf-8?B?Ny8rNFp6MlNKcEp6T0k0YUdFSUdQUTlLSFhPSnJSckF3aU84WVVkZ0dvVCtW?=
 =?utf-8?B?QUp4QXNnajRnYjF6eGcyd0dlc1hvTHI5UEo1RVVad1BweThNK0hsd3dZV3Mv?=
 =?utf-8?B?MFpHVGhMRkw5ekR5V2doOEZYa1U5dEFuVWdveGdjbEFFNU9WUnZyQ1RncGJS?=
 =?utf-8?Q?klTEEBPZVexomQkONH?=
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
X-Exchange-RoutingPolicyChecked:
	HThbaVEYlIk6xhuRq4hgaFyHsMrMF0tm+lzwmyFByDvGS5g5O3sPYKVveDZ7XWo93dYeqME/gbyNIY1jV2hVBI0LZ82UFn1hITlsKlgZK2Kz7+Ik1/FhiOZzZSu8JC7T+2J/mPM0x8pGP/VmKJqshohkJe+w/88hmKJjCKt7+lQeEUxkUY8vcm0bzkeb4RngxUa4TnRLJj8dshlybN0BzrEBL7x7IkgIgHTdQpB3MFASD2szpzp+fqmNBaPrqW/OG7YM9LLKJ+l62IM30zcf3jGgBli6PKWGImG0xf5jx2XWIV3KSBq0m5lBsN9kZ1Ak4mkqaH8QtFjSwKVxkEfAyw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4907.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f835bc7-bf5a-46f4-8b57-08df5b293524
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 04:01:05.2721
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aXbG8hjzOw8zZgSBUu/Z1VaR5ZiNkvQh7Gck10mMkslwTkGeBoGlld62fCd5MUXYS8ZswMcpP00ApDtvsv77jQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4843
X-Proofpoint-GUID: B_ymuAJBwZR0Wvo9hUTjqaUGjpldscXK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxNSBTYWx0ZWRfX0Xc2If4OhAoQ
 jinDouwNyAWVZ3SfNwMTiABjOHa8hTKsYfbiof45n7CL7ccMZvlvNeQWVh69Q4OGyNpFPqW8fRu
 9gAiB2sL+jsdrwCmBnCL0FUwNvSFR0I=
X-Proofpoint-ORIG-GUID: B_ymuAJBwZR0Wvo9hUTjqaUGjpldscXK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxNSBTYWx0ZWRfXyscS4QKGEw3w
 qf6GoeTJqA+0cZtueU/i3Yck48sNq+t7effqTOAW1nYQHj3FDROk69KYvwgjGAeLQDMCxgrpo9X
 zVcBwZkuvAXVCA9VI725KrEBpi//LKqP/h0/kX2AIKtQHbKWmxnvn5/HC/m/XRgEPSaB7c5FFBw
 1LVqDvL/VNHcYm7LBP9skxc2bikbhw2PUVt73k2vUJKrDKlV7HF086PKhgTaR906PiBA0m38q4g
 L0sQECVW4nC6iwNyXI8zlD6SugsB8rnXAFH9oGaDd7DhM3RJ1PEyaYaKmg7TJ/Q2GYDtMM3zq6Z
 R2vixhKK6dEE/peChmiFCXaryZXPPcu2BIBwYcHz+Bhe5PZX1+CRTy24uKsM5iNwvg37rDAsJKL
 qhfkEEVImTfYBle0t2+2RiGWP58lQ60PzZ7ZTiQDhHNxX8r06tmv+iGSQo9Vm6Y5twv7DeDO0aX
 tlEq25XwBLMO1aMEw+Q==
X-Authority-Analysis: v=2.4 cv=Y5ltIReN c=1 sm=1 tr=0 ts=6b220d05 cx=c_pps
 a=ZIPBhjw7PX4DPdPA1Kx5nA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=kNEo3Hv4sEmYyIOEteEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160015

PiBPbiBUdWUsIERlYyAxNSwgMjAyNiBhdCAwNzowOVBNLCBNYXJrIEJyb3duIHdyb3RlOg0KPiBT
dWJqZWN0OiBSZTogW1BBVENIIHYxXSBBU29DOiBzZGNhOiBlbmZvcmNlIHBsYXRmb3JtX21heCBp
biBxNzhfd3JpdGUNCj4gPiBAQCAtODY1LDYgKzg2NSw5IEBAIHN0YXRpYyBpbnQgcTc4X3dyaXRl
KHN0cnVjdCBzbmRfc29jX2NvbXBvbmVudA0KPiAqY29tcG9uZW50LA0KPiA+ICAJaWYgKHZhbCA8
IDAgfHwgdmFsID4gbWMtPm1heCAtIG1jLT5taW4pDQo+ID4gIAkJcmV0dXJuIC1FSU5WQUw7DQo+
ID4NCj4gPiArCWlmIChtYy0+cGxhdGZvcm1fbWF4ICYmIHZhbCA+IG1jLT5wbGF0Zm9ybV9tYXgp
DQo+ID4gKwkJcmV0dXJuIC1FSU5WQUw7DQo+IA0KPiBUaGlzIHNob3VsZCBpZGVhbGx5IGJlIGlu
IHRoZSBjYWxsZXIgc28gdGhlIGxpbWl0IGlzIGFwcGxpZWQgYmVmb3JlIHRoZQ0KPiB2YWx1ZSBn
ZXRzIG5hcnJvd2VkIHRvIGFuIGludCBmcm9tIGEgbG9uZywgdGhvdWdoIGl0J3MgcGVyZmVjdGx5
IHZhbGlkDQo+IEFCSSB3aXNlIHRvIGRvIHdoYXRldmVyIHNvIGxvbmcgYXMgd2UgZW5kIHVwIGlu
IHRoZSB2YWxpZCByYW5nZSBvciBlcnJvcg0KPiBvdXQgd2hpY2ggd2Ugd2lsbC4NCj4gDQo+IFdl
IHNob3VsZCBhbHNvIGJlIHZhbGlkYXRpbmcgYmVmb3JlIHdlIHdyaXRlIGVpdGhlciBzaWRlIG9m
IGEgc3RlcmVvDQo+IGNvbnRyb2wsIG90aGVyd2lzZSB3ZSBtaWdodCB3cml0ZSB0aGUgbGVmdCBj
aGFubmVsIHRoZW4gZmluZCB0aGUgdmFsdWUNCj4gaW4gdGhlIHJpZ2h0IGNoYW5uZWwgaXMgb3V0
IG9mIGJvdW5kcy4NCg0KSSBoYXZlIHNlbnQgdjIgZm9yIHRoaXMuIFNvcnJ5IHRoZSBzdWJqZWN0
IGdvdCBjaGFuZ2VkIGFzIEkgdXBkYXRlZCB0aGUgY29tbWl0IG1lc3NhZ2UNCmh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2xpbnV4LXNvdW5kLzIwMjYxMjE2MDM1NDUxLjUxNDktMS1uaXJhbmphbi5o
eUB0aS5jb20vVC8jdQ0KDQpSZWdhcmRzDQpOaXJhbmphbg0K
