Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797441131;
	b=ge20xQseMLi5t3A1d2BJzHn20zwPOOcRl6Cjxpcdm2vRa425tvH6i92f/D/nfD9OfT6R
	 EGF4LQOHiz3AOvY3l/n9YAmmuzO22krkp5uXG/dpFzMQDADKISV6G3mSefA84lJ38mgTV
	 cufsJBEaE5q74QNJfsJKWhluIG08GROFt2qMabOmeHMdgHhKzUx3kr9tHQ9ESMLd6VSzv
	 yZ7wxZBVt51WoM1Jek2vy9ua+rxx1KY8WvK6e6dtpmgiJIYm9ZDHC0WMcBKG278f/uZKc
	 ZuD1X4SS18Q2Xp+2Exb1LF39VwCN3nJ7sSditWr/+sZ61VzRkQHMM++UMWcB7L8daMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441131;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9FCa7iGsXAo1iiG7rxsbrqjMjXYPWg7GqnGZfVmfbcc=;
	b=hau4qzurUa1xUbHPHXU1f9fXr84uk2qufM0E30p6j3TQwcOWjy/4Nin/pGt64LTMjaZO
	 3BR4lq8wDfiN5U9G9zmzWxfrdKaHrq3gLk8Sx/F9wkDX6jEeRpkXlNu3iB6e0KWJ+Pb+L
	 zF+Ng93ETA3GPP4Ulq2Q8GmIn5ExsPFhTCbDjRwhSIsgIKad8Ky8MiBhU8arhFFKNOdMR
	 ohJklUVcrNtypgDT09zcW5/9iNqC37nJhn/+jUwL1UNC6YWdoXl2QvguLCLS/QW+jgrxZ
	 c4ofRouaXsKIGa29p6sk5WXrmk+x46Y6BAdO30UJ1fColIegOH4bez1DQxBmy566SqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L7PcielB;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ql1VPGZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5043C606A321;
	Wed, 16 Dec 2026 17:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5043C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L7PcielB;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ql1VPGZg
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGGkAT84032294;
	Wed, 16 Dec 2026 11:11:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=9FCa7iGsXAo1iiG7rxsbrqjMjXYPWg7GqnGZfVmfb
	cc=; b=L7PcielByc46Y3TAAXG4BmZD4gQRVZP56IFztvuAYATUntb8cQ4RbbNbj
	P9twGj9KjprNbZjgsuAG+u0Mgqpmyj5Hqd/LXAkwML6Iulyo5ZaMiun5cyyyWU52
	WRvlD6QoM1+12aObumz5DTEK7P6c4oYnB+7bWGGAUuPWkHqtDDNTkAzZxcz1fUqh
	fH8cCarwVRxRytboYbeSnZx/U0aJSFrqyyeGVF3UgUS3XzoWHt7Xh9dp+BDuWuxO
	Mx1ubfa0DuwOl2Habr3c8cvestgYVrK8kvZBy+b6jUpFATQASft2BFOGgiBOyuBK
	VMPrWej2fdVtKts5aft3qrECZXaCQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010034.outbound.protection.outlook.com [52.101.56.34])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpjp6j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 11:11:46 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6KyVDBYsR5L/11+JrIiUOni4xW453SDeSjfclDxUTEHOGmZOrBLZ5xETIJQKAGsF4BTi6aApFJeo0Xz8Gsl90i4ha38plGNIzh+pAiOE6oWe7tpr399Sgdo1Ym6v1KTquW7iwyYwtSXatj7VBV7dr7oAs6SqIcjWRncmTwuIP4yC3zoBY/RB2grAbgOCbkcLQPggqrQeeGvdJQZ2sdV/NeqtGBCJ597pXYejRAgsDIjIfkgmgqHoc0S6btH5OwW7kcN7vga5lD7SjZ9Iwn/OYmo0I/6OrUfUz2v+aynCogrfY2if38D/6dcrD7MSBgJVYLfWUNMkJNMqbxR7OnC4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9FCa7iGsXAo1iiG7rxsbrqjMjXYPWg7GqnGZfVmfbcc=;
 b=df+KMC5ryKLfIdDDHCglhcdDkoYg9ULpon4PKk4vgYRavimrL2UNekHGuLwqiePPrT7Gin2OMgIc4R+QZoDyGRQgP24lRuZ7ryVexzP6MGgt3HtGQKL7Dzth+wrFr6mtd9RwHNBFaNik4C9NbR0V2OpZZ92eSe/bhMm4voISGRAs2A9Zk1I9qQpsOu7Sd4TR/JEfYX96dGs4J+AwJkURSciPQl4p4y7PpMLY3VbQxL7lPt3Wenyi9Jnto1c9RrytSfBTAzaVYVTyi46txtDLrjcrO+47Sua2gulE/BKjIsXp9mObRjz9nOOE8bDyOx/j2hPmC5WMnNV81acAojCWmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9FCa7iGsXAo1iiG7rxsbrqjMjXYPWg7GqnGZfVmfbcc=;
 b=ql1VPGZgX/XxRA8fsFpzNFV3SvmXcqvjnHk2TjHTMFWcUwlTqtR3upIk/31OfS6PCmFIKzyj7M++FzhfH0yV5LUYpWXW7tzgbAhFu4d8rB8LIB/puG1qoYdiPORIajQqJ5R9mhzaazROpMcoYDI8uwUR3tR/HNbiBSJd5JrI3KQ=
Received: from CH0PR10MB4907.namprd10.prod.outlook.com (2603:10b6:610:db::8)
 by CH3PR10MB7187.namprd10.prod.outlook.com (2603:10b6:610:120::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 17:11:43 +0000
Received: from CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716]) by CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 17:11:43 +0000
From: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "broonie@kernel.org" <broonie@kernel.org>,
        "lgirdwood@gmail.com"
	<lgirdwood@gmail.com>,
        "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com"
	<tiwai@suse.com>,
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
Subject: Re: [PATCH v2] ASoC: sdca: enforce platform_max in
 sdca_asoc_q78_put_volsw
Thread-Topic: [PATCH v2] ASoC: sdca: enforce platform_max in
 sdca_asoc_q78_put_volsw
Thread-Index: AQHdjYCFFAQtfbbWWkyOZ4ek0C1H4g==
Date: Wed, 16 Dec 2026 17:11:43 +0000
Message-ID:
 <CH0PR10MB4907AC3168977BA54C83D341885E2@CH0PR10MB4907.namprd10.prod.outlook.com>
References: <20261216035451.5149-1-niranjan.hy@ti.com>
 <ayJiTjyIVNGeJMJG@opensource.cirrus.com>
In-Reply-To: <ayJiTjyIVNGeJMJG@opensource.cirrus.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4907:EE_|CH3PR10MB7187:EE_
x-ms-office365-filtering-correlation-id: 7fbc5890-d37c-4f5f-33aa-08df5b97a881
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|7416014|56012099006|4143699003|38070700021|18002099003|22082099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 pLphRsf73pNIecVDS7duUc6a1TXcTPP/4RTCK5EFMn4hXVAEwZDDwVSLqDAnBNFw4d4J5OKFxaqNUCnovjGCd08+avfxlTW1RYx974IzQSmeIw4FPxr2/JgUUZs4LzzsJe1NVUIHfsGA69x3rescamOv6iygbITFJDlb8+SK3sQbaxAKOIWIzu3e1O/COs1jyhRbMhaykZTCuPFyp/HO4DMNaHeMVF7z5AgjeKaFNz7jeOQl0KY8u8QS0wGDaDUn9Klu3S/ZYnsEjzc0R23G1xQqrz/6xh8l4B8IPplMgJumtnUngaonRCSiGUTdN8cs2d/kiTn58kI3DDA8N81asLiatoJ5m5w7vAkTjNJVtGAFUAVaGfbip5MUQBMePFBsGIQMDF/+HpQxDHPu2CR50+oA0TsAoj+W+MdFcJh90T74VUymTJQbdyBs4HhjES8QJM6trFu8DkSDrQKdHP0u/RpB/xdI//rb0btwJEFWHHWHO8OHakAfslbL8S69xMo/K4FqqXJSKKKPzMddQwwglyBRawphwfegt4+rRVYrDrg01RnVqWFytgjVn0XVXXJQ9dgwMiNa6g10dutPAgpN6+/MExu/9TmpD63aOCaiPKhIbdE0vUCmL0Es2ucyFg9FAt9TYydv3pp0VloCrwm04MMKkgoONZVmUla0/oVgwLHE8BzHjQYbxt471+lIXNyXjGYFg55JnyJIfj7vJFPKPhZLaYC1wWoUEO9IM0Bz/rw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4907.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UG9yTzM2SndvUnM4S0plbHk5Z282MkxrNWJWcnQrOVg5eWV0OXFIQmhzbmpZ?=
 =?utf-8?B?VTlFUVVzWHptUlc1OFRMM2RZWG5PYXhaL3lQVllJdmxQcVdIOVhXWk03UlJ3?=
 =?utf-8?B?RmM1ZDl0YlRrNlpkZXFia2UycUY5THVEZ2VPeVRhM0MwTHpoOE1JY3p5Tjdx?=
 =?utf-8?B?K3M1Zm4zbnAvUU02K2JCSUNNQTk0MlBIQ0ZPdCs3eWRDM1BnV1o5TzB3THlO?=
 =?utf-8?B?ZEI4YmlSeXJKeVRLV2RhQm1lT1N6b3dHakd6a3orWHEwbVJpVVpMbjJMTUVK?=
 =?utf-8?B?Vmx1T1c0c3MvVm5YQXFGbkFWclZHMkxsTkVjZU9iTHNJTG5lWk9PME10aGZL?=
 =?utf-8?B?RFZDN2Iva0FnVEJna1k0bTR2MFUydXlURC9VRlk3Mnc2WDFyemlrY2ptM2t2?=
 =?utf-8?B?dk9yNlUxZU5VT04zNmhOTWdEOFJSQTBmRDd0YWlDNTJ0TnZxK0cvc3BJVWJx?=
 =?utf-8?B?NFBpRkFsNXVNMXQ0V201WmtCdlVyME1BejFOM3F6ZVFHNklpK1NIbHBnM0Rr?=
 =?utf-8?B?SWVBTDdXbHBwWk9KVmtWZ0pWL0U2dmNnUDVDcGtCaUdZQU9QUllpcEMrSCtK?=
 =?utf-8?B?WHhKYXRoa1B1WHRuU1NSeEc4ZzBoTTlJZS9OYmhmVWpZK3Z5M3lCTm9UVHBM?=
 =?utf-8?B?UnJjRWV5Vi90THFSM1c0OUp6b0dUZjdIQW9XMXA5Q09BRnd2Q1VOSDYxWGNT?=
 =?utf-8?B?L0toSFJka2ZqTnRKY1VHN3B3dlNGMXpIUVVtY1RUdnZOdUZZTk1xb2ZxNkVM?=
 =?utf-8?B?cVZ0ejJSd0VES2ZFbXFwV2F2Y2REWTgzVFhUUnhEWHloVUkvOVdOZk1mbWxH?=
 =?utf-8?B?azRsVXEzcjBJZ3dTc1JBNzdyZDJHQWNhYTZ6QmFDNGk1VzREdEllakVtbmZs?=
 =?utf-8?B?bU5pZGcwT2pudTFlVHZiK1ZIRlFiQkptWXB2RGdFYkNSU2hlZnB6UisrQ3A1?=
 =?utf-8?B?ajYwclNpRmpXNk9YazZVN1hyanNWTis3eWxEdnBZZjdZbkEzOUhqNFlwamxv?=
 =?utf-8?B?UVp6MmtYbU85S0tWREtnSEEvbDlEMnhRYlNXVEV5eFFWRDZ3UEdCSjduUTYx?=
 =?utf-8?B?cTkrZXEwTDZFMGVab3MvVm9QeWV3bHZaRTJMNXl4c1hwdjEwZEtVMHBMN1dp?=
 =?utf-8?B?ZTYzV1JYeXp2d2lTSmlrVHRRZ01ZSmxWU29vR2V0UnhxdHhaOGtQcUVDSG51?=
 =?utf-8?B?Zm1CUnloR210N1dKSnNsQ2pQdG9QT2F6RUdRNHdKakhrVVRPdmFPV3JLd0RL?=
 =?utf-8?B?ay82ZG83N2hvQ1IvTHEvc2NrR0NZM2ZFbXlYUm43eGNUT0dBdDVVaHoxUVZ1?=
 =?utf-8?B?S1ZLYmFNSGJ3YkZpazh2OWRmZDhub1lLUm5PSWRZR0ZkTXhIa3NVK0o5MUpK?=
 =?utf-8?B?d256ME5nbWQzTjZySzZxTEZXRkd6TEM5SE1VaSt6WnBZN0FseGpZdjZxMjcw?=
 =?utf-8?B?MWdiQkZRRzBWNnhEZ1IxeW4zSWtGSzBZazRyU2dWRm9zZlF3RGo1L3h5VXZX?=
 =?utf-8?B?RWxSVk9wVFBzaEtQZXpNSUFoNUcwMDRoMzZ0V041RGRpaCtIUmdpNUd3NUUw?=
 =?utf-8?B?YWY2c3RHbmlFZCtwL2Zyd1ZYZGdkSlM5WDhlZThXNEFHMmF4Qllkc3ppdFNz?=
 =?utf-8?B?eWFUMGlvZ3F3MXdVRVR0em9yTHVWTUlpbUI2bDE4Wm9XTlAxNW9PNStEVVdt?=
 =?utf-8?B?VkxpbmViZ0Z1NVZrS3JFRGloSnpyVTJWVi9pR2JGRDFJandBbGN2OG9CWmNR?=
 =?utf-8?B?b2ExWGNOZVdQOVIwTXc1Qmt3eGgxRUVVTGdPUkRqeGtrSkZnMU5OOE1UdWhs?=
 =?utf-8?B?T2JWVTltby9ZNTc5RmVBQWJiUXA1TTkvY1k5aHMycUdiaGZ0WHByK1dYTnpt?=
 =?utf-8?B?V2ZRTkppbk9BQm03djhHTjQ3RGJjZndET2QyYnY2M2ZvY01VN2ZlTWdjaU1V?=
 =?utf-8?B?OFZyMDYya2pHV0xzMDhac3UwZlpmLzBEalppVlJlVlVMODhxUjJBNjdzOGpo?=
 =?utf-8?B?Um0yRFA2VE1UYVVLbE9uUytLMDdqNi82aTlpQ25DM3gxNWRqWGZlc01NMVN5?=
 =?utf-8?B?WGZrdnhTRWlSVGZydWwzY0ZTU0RsMHNDbmFHOHRCN2l0SlNkS212SDZ5V1hm?=
 =?utf-8?B?SVBUT25zeXd1Sk5peENIRHM4dXpTS251dmhHcG1zOUthbUxqYlM3ZVZOY2Z0?=
 =?utf-8?B?aGlYaGRTekZpRHVpV0JlMWNrNFFyOTh0SlA1b3Z1WWhJSWxoUXNKN21nUjNh?=
 =?utf-8?B?bjhhaUhZT1QzbVlDbXpaNEFZRXlJd1d1NUhJaTFtWUUvVllPelhkS3Z2OTkz?=
 =?utf-8?Q?gfwy4ZqK74EixN6bct?=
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
	DQWuFOyYWdZtwPpkcXRsEgwfMHJy+dpfjYWfxrae4XapD/Hv+4SVqSvuSo16KBr7Duv88qziB3Gzo078SgL1DW4meykpBFVn0D6PpSX8mAdrmGy0/Yjb3WV7EXrdJr9hSBE6eFglqL7bMH1WS3Yk6Ts6DA302xxC9mXKH64VoCZhm2Gx0D4SIrHdsQUznh1UeePRW4aHUAQhjPMVys9MvmjmUdH1SjCHMlMtOM34cDlBhWP0f3QxQU1+FF+YGVQa3fqBrgetUVSgaQJdpUEKwDgv98J5k96PmoIAbYv0rSzpt8i9p5r0dyqZVqthsfK6GXYtqar2pJm54G3Sq6bl2A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4907.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fbc5890-d37c-4f5f-33aa-08df5b97a881
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 17:11:43.4711
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Mu00JP8gM326JeXb70963TwaqbOs+BFqh/Zvv/GMv7F+GN/y+W5+PlTva7G5K6ijrnpxhAnAVkoy3mQ6MbiqyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7187
X-Proofpoint-GUID: zJ1_YLPGjmYU7NyKB361fdlWRrKwhxoy
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b22c652 cx=c_pps
 a=KX2Ufr5/9I0VBrHrQzOW6Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=w1d2syhTAAAA:8
 a=QIqWAvVwi9iOcFc0KMgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: zJ1_YLPGjmYU7NyKB361fdlWRrKwhxoy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX7JTX/swRqruC
 w5FeY3bqQBBJFYHSpnkUQibHgc85ib2y4yNhodICpUMie0iddNNHY3wCuratc3sLM8AYEbbziVF
 1h/GBZgmeJANw/FS5TGowEoj4sOnJsSQGqiqj4FwFmKB0z9MQLlJKBY1HirY1tHeo9NdwMeOg/r
 urWym7AzLXy3s31zngoqBsPGagxfbb6WpSVLMQFGPlKIy0idPc+tiZA4IQIabAj8e6/Ji+UMgBL
 JgOjdjQNXg3eDVTzmTb/EluaJ59IycxlvCsgy2YmFoOwoQ2qkoqpaxVCrLdCPTDYjvjmsOTDeAR
 WHBPfANn56iBgqnFC0c2EUq8VfIx6CK0wQf1SaAYne7UmIZdy7NjKiwrC9+N0c8Vq3/gewQu+JV
 C9U+hXsxpPprXVTIj/dAREROPO1Jgtq/7mEb9uv+rfd12iN9ioKYVm03TDxKG1GNwKvzzz2A6p+
 pHF3LGlMfRyBdb0xNYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX9onYjAMo2kB7
 ITYMiseuHg3dlUXeFqeE+ouCS+OhRTVwXHuaOZls4DPZ4Coft0BjHWjgcYhHCi2Oby9wpdTPuoo
 zFOStwKFEMt7OKaK4GigHVDvlhVd0Eg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160068

PiBGcm9tOiBDaGFybGVzIEtlZXBheCA8Y2tlZXBheEBvcGVuc291cmNlLmNpcnJ1cy5jb20+DQo+
IFNlbnQ6IFdlZG5lc2RheSwgRGVjZW1iZXIgMTYsIDIwMjYgMzozNSBQTQ0KPiBTdWJqZWN0OiBS
ZTogW1BBVENIIHYyXSBBU29DOiBzZGNhOiBlbmZvcmNlIHBsYXRmb3JtX21heCBpbiBzZGNhX2Fz
b2NfcTc4X3B1dF92b2xzdw0KPiANCg0KPiBJZiB3ZSBhcmUgcHVsbGluZyB0aGUgdmVyaWZpY2F0
aW9uIHRvIGJlZm9yZSB0aGUgd3JpdGVzIEkgdGhpbmsNCj4gaXQgbWFrZXMgc2Vuc2UgdG8gcHVs
bCB0aGUgZXhpc3RpbmcgdmVyaWZpY2F0aW9uIG91dCBhcyB3ZWxsLg0KPiBQcm9iYWJseSBhZGQg
YSBoZWxwZXIgc29tZXRoaW5nIGxpa2U6DQo+IA0KPiBib29sIHE3OF92YWxpZGF0ZShzdHJ1Y3Qg
c29jX21peGVyX2NvbnRyb2wgKm1jLCBjb25zdCBsb25nIHZhbCkNCj4gDQpXaWxsIGRvIG9uZSBt
b3JlIHNwaW4gdG9tb3Jyb3cuIA0KDQpSZWdhcmRzDQpOaXJhbmphbg0K
