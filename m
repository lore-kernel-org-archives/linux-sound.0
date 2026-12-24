Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082085;
	b=2UDGyESz5K7GI2ASs8f/fgwAzc0LGI/jl8c4jhHiJS7XYJkaY+nEqUFeBPPfBBxVc7Te
	 gQOlO7lSktCoGQI766S6h8pUnv8o71IaPrsQXMj+ag84l7LjyE3ApiTvZtm4O3Dz/Q9Te
	 W6a/BIwVp729qoPiy0ISpho/3NPYdqmM2y7ecaZKiSstSfZxsXZcPGfBKtP8JBTIVsW0o
	 RP7B0lL+Fqb4V3hnzoFxJrV9kZ43Lb53/4Mm4gcxWA4UvU4tqmPGH/ot3gE2iIzvajGtm
	 9yH+2SWmB4hjYLc51ETx/b3wWgkEIgeyU0txPHOBrV/vKaViAsnE3VIknf0JI1ZU8JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082085;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tkS+XYky/9AqieMGUEclKBpGGIvWt7tjgtrJJRauC1A=;
	b=5nm/n2rX1vSWpu0Nl24WAUkXohlNbyRUDsi+1hRgzh1qfAAn9pRMHmPc1RfeQ5P9Wu9a
	 ukexAGA9uucGHiC5AbcpdmzJ4TjZXKKJrM8Z0yo+V8B27O2ZPBiHAuTGLDvS70r/CONQe
	 ensT0MVS/lyGP+0cy53ivI5LIhhsb0QdmQkBZh2qdKOEsvGYYIolFLcM9MrhgWIj8ZXDD
	 yK3W8R/lAG1V/xZEFRwZmVWbfXP+J83fmea0S4e/k8FyQKhGwSTaSQLpVmcEIkpVTCwKc
	 dNaKXvH50v9ZynyZXh5/r8Ea55IsqkWazGlKDQe0Mt0Y6uGmD4wlk3Ej3jV5kSu2czw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I6ZVXRyo;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FL+K8spk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4471606A31A;
	Thu, 24 Dec 2026 03:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4471606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I6ZVXRyo;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FL+K8spk
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1a3xT3286054;
	Wed, 23 Dec 2026 21:14:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tkS+XYky/9AqieMGUEclKBpGGIvWt7tjgtrJJRauC
	1A=; b=I6ZVXRyo4+uws36VVZ4eh4yeMmnUb+SQBgAPZXyzCJRXx50HC/jHiBYzW
	UrGLS193/ObT30wu3x38teNensMBel3/n9h6ma9vxEpDABKmlWq/pse01uTF1l9r
	MeR35KHOa4Ckfs05r1EIZmzbtwFJ7+cFQI/1KSYytg/43PAQAeBEzbVkITERWOF3
	f4Vg7H4u7gqndo6u75XVW4YvLqqn2/3m+1Myh2PbmgJr+GkY4DNls4qseEtm/6oA
	HWgjgx7bOSVUMs0T1OAiE7gLthB/W8KAmW7IBpndQqxKs0I3slY2Ebxse9Vt+chB
	+s2P6RTRudX02tYf4TG1reBTV9osw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010046.outbound.protection.outlook.com [52.101.46.46])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jrjanjfg8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 21:14:15 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h9AK26bdCpJY0HSTVM9jXj08eva9N/REIKAImhaQ8ZD4k1LKID+mCEHiCtW012ZowYMsUS9C7E7/DlO9fNiv4ebtwqeVAYGnEvxJhiM76DB0Xj992BnYC1kocKCnnvljqcWKTYMRBwyBAJ4gJ2kLux2H3CftodXL9G2KSCPuzKQPatENuJd/j1uKxZtw4ODyUClogO2dBhX6qAgZ11KsOJSjQoP0+yzV0Max4WoVIeFvdS8/xHWWxnHvRLn+W9RP1v57gJRTeH6z6N9oUGmVolrWNW5Flo4A/fUb3XnMGS6ozkyaMB9tMXmpmOj3OcWObwxpseyP2qg6Nb1tSNj0ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tkS+XYky/9AqieMGUEclKBpGGIvWt7tjgtrJJRauC1A=;
 b=PBMRlmhgG9Uh9sumqEqsJL4I6N7c5+JNl2rdNZwcOHU1vxIv5blHTUSr2JDrL6qdTB73W2R9B0uaXsA1sWJBxcZh+Dxg/fqD4ceZYF0brdov79V+GiMwATCEiXhqDGAbzvHtwC1IdEBurnBVZL1BxOMyOZ74kK1UxMt2RuH5Pq/senEmH3r1c69RZuOPHggwNa0/D68BJkxaFAmQo7jNQkISwlaLuevydOO+bLxhX1Xv0rTYM9c9v0ADmZXK1LvOPBkWknmCk+n/kB84lXTYiFXjGKvpArGnJgXZ8UAawTC8elOR2UZnJie5dT6si/zNeoE2WYd3tjYNSKG+3NgZrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tkS+XYky/9AqieMGUEclKBpGGIvWt7tjgtrJJRauC1A=;
 b=FL+K8spkQbsaKwEO1gVebZcJ/L9yS2lHftpCK7hH9nVZGVBBc+d40pu+lTNQW1DnQs8nPeJQgwFtC2qXb7NMatr6k+zdQ4KlV63Hy0WfhNKn0QxQPQBhLCEAemUKKM7vw8ZkAaPUwGHLn5FgfBJiL5ZjbbA3hLj6rBDmByqrKqw=
Received: from CH0PR10MB4907.namprd10.prod.outlook.com (2603:10b6:610:db::8)
 by PH7PR10MB6081.namprd10.prod.outlook.com (2603:10b6:510:1fb::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 24 Dec
 2026 03:14:13 +0000
Received: from CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716]) by CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 03:14:12 +0000
From: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>
To: Mark Brown <broonie@kernel.org>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "ckeepax@opensource.cirrus.com" <ckeepax@opensource.cirrus.com>,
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
Subject: Re: [PATCH v3] ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table
 writes
Thread-Topic: [PATCH v3] ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table
 writes
Thread-Index: AQHdk1TZaigC53Lli0yGsf6263R+4w==
Date: Thu, 24 Dec 2026 03:14:12 +0000
Message-ID:
 <CH0PR10MB4907A4DC3CB699655C5FF21C8826A@CH0PR10MB4907.namprd10.prod.outlook.com>
References: <20261209084753.2533-1-niranjan.hy@ti.com>
 <179805476602.962067.10606891622602902026.b4-review@b4>
In-Reply-To: <179805476602.962067.10606891622602902026.b4-review@b4>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4907:EE_|PH7PR10MB6081:EE_
x-ms-office365-filtering-correlation-id: 911d844f-485f-4b66-20f9-08df616bfc02
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|7416014|366016|38070700021|4143699003|56012099006|18002099003|22082099003|6133799003|10067099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003;
x-microsoft-antispam-message-info:
 rX1R2e64FuD1SxW7+JcWpsocCvsy3wPSua8xgSNWpJ7ucRHA7kqJU9m8BB3xAninStJmwTHZsrhpf1gFWW4KgSNovwZ/DB6Pj5M35MDL4O34Pcvc/a9zlmVi8MKb/wINLCa9Ztab1RvrfbRfFouWH6acY3nL2fKiITBT/k8e7b8q4/up+uujFBmkwdgeabhNGsbA/g5i7liNtbPhEM+7zCapfvTNWsIt3BdCthsiKsXWOErQWb06N4FR1Ms6xQ5yF6ke4usekoxQC2JeayAPJClhu2HEJUBfiTUEMp0UFclQEOjqr39sYE94TuaT32JaCspaCBl1D8aM4BhbcpNVo8cXgXeJMn7eEG8i5X0oHW07xEO1ovNHaSQiIY6/KyciFTWSwvnGt4rwySPylchMyDXeYhmTiXHrC4p0q/Z6CLUqf8BTuyu0YFvp2VLxk9wFFXcv08oCWdlvhXkAYo+Bp7XtYsZDAE2FFlaWCMf2geOABQ/o6cAdUqckLdF0nDBu7Ff6YQOnc39UBS8HEAt/ncT7DqNjwEtrrf/h9Z4GrxmyHkdhWSwJ+SvJJhIE8Lo30FfGGbrPsJN1tqZYmxqjQZ/SWq6eN4GZYSFNYWWVrrCU2PCCJYHaymgZnqbaxeR6dGLCI9l0fHB8uZ84YgXb2oDSjlHBUPCA8v2j+dMi6HfSGtldjMG/CBDc4kkXLeHfBMrdUepojgILliUxeyXsVQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4907.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(38070700021)(4143699003)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YUdUTFNvaG91TVYrayt1M2VtbWhRekhxU1JpWWdYeWkxRGR5OHhEdVoxb3Fl?=
 =?utf-8?B?bXNCNXhzNGVvODBTYnhGeGRrSTl1N0JNVDJiOWxXNXVmOEVBY01mN2NQV2Rq?=
 =?utf-8?B?MGE3Vy9taHVwR0E2UnF3dWlTUkdLcXJPVUgwbmpTdmU1TXRHUENTdTZPKzRE?=
 =?utf-8?B?WHc2QkM2cy94ZmZxSVllVkdmR21wS0dyYitEcEZBYWFocjQ1QkFwWTl4bDhK?=
 =?utf-8?B?cm5mUEc1NGdKUE42dWlUOTNvUWRDZllMdUxDQXBnNzVqVmZRVHpPTVJkUStm?=
 =?utf-8?B?SUlpdmJJZmRpd0xqbnU4YXl3ajZvdlNRRzBndnptcEhFdkUzUmtyYXFuQm5a?=
 =?utf-8?B?ZkJCVlJ6T29wOTdhdEthUU5NL1lPNkJFRFM2aVA2UlVIbDZGZ2YzTEhrYytB?=
 =?utf-8?B?ZWZ3RGJiMTV4akNWbjUrNWw5QkY5YnE5YkZ1OTc1b0RwNC9oNTdYSTFEdHhv?=
 =?utf-8?B?b2F4QVlxcEUvUEJPWEtZV1AvT2VLQzZsNnBVZW9OMFdkbTA1WFNPdUhrYlE3?=
 =?utf-8?B?dDRlVXRZSjdQSzYzUnArR3kvN2Z4OHVocEorNXBndTRITmd0YnFaajBNZ3JG?=
 =?utf-8?B?cEhSaVhIcXNFSGltaW5XTEFwRk83bklidEZRdEMyRkZGNXBUVlNNZTFVYVJH?=
 =?utf-8?B?eDBlSnpBZkt5L0ZRS3BUajNLaEF4UVZaTWFXUk9zTUI1Y1BRTnJlTllwQkNS?=
 =?utf-8?B?U3BWQ045Ny9mNW8zeTU4ZmVMUWIydFl6YWpza0R5MkxRTG4rSWtVQU9oRkls?=
 =?utf-8?B?cHBQOHUrRUF4OGpVTGlncVJXNnNMTjZ4blk1ZDlIVzE3aDZ6ZHRhdWI4MG9a?=
 =?utf-8?B?RXMva2ttYTd5UGt0VFVQclQvbENkdmpFdjBiMk5pTFlUeFI2akdKUGt5S2ZH?=
 =?utf-8?B?SVhUblRyZjVkaUdpTzBEc0pzUUxRazhvZzNLcC83ZHJZTGpYOWpPUk1OSnli?=
 =?utf-8?B?UE01aDVRWmtSR050dUVyUDBnQ0UwWjlDU1JiL0t4YmJkU1FDUGhINFoyUUVV?=
 =?utf-8?B?NHBHdDRWSTU2TnRGUnB1Y0JEaFdzVXUyYUhhUkZoVW41RXBzV2thYnBHRmRT?=
 =?utf-8?B?RmdQVUZpSHlEVnhsdlY0SGU3Q3RXWHdhSndsR01wNlV2RVVvMzhxNGV0MWky?=
 =?utf-8?B?Rk55NllOa2wraWVxTmRCUm9Ka1F4RVIwb3p0eDh3SHJlUXZjeDErZjhqZCta?=
 =?utf-8?B?QUs4U0s4TVVvR010L2JwbEhEKzdwcU13RjNJcGpqK2Exc0dIVkhoTm9Wdlly?=
 =?utf-8?B?MllwdUpHV2REVkc3TTJJeldDMWd5THFUWjdIYUZMclJWTU1JRCtKMG9LaHls?=
 =?utf-8?B?cUVwYkVUZ1BFb0FMdU05eFUwRE1UeU40Q0hxaGZHa2k3SE1DS0twTUJwcUZG?=
 =?utf-8?B?VWFBNFFGYUwzT2EyZktIdGpjeEs5cEVmNytIWjNBQWN6Tmk5bmJVZFF1STFK?=
 =?utf-8?B?SHJ5UFg4cktqVUxZTURBeXdJQU1xZTdVbm9HTnFjc0lPNWhZeW14SVROZnpt?=
 =?utf-8?B?TnoxdkJaZmJDVHVEY2QzZ2cxQ1V2OWd5WXNrOC9QV2FIZFVLYlVpdDlFMzhZ?=
 =?utf-8?B?VWhVcWF5WG9COWJSVno1V1VZWHBac3VlZWpOZEUvcW9TL0lFRGZkM1Q3R2dX?=
 =?utf-8?B?ZzFsWkNHdGlDV2pmQTUxSW11UG5sUFM2VzZrK2FEemNqeUszY1lmS0JQRVIx?=
 =?utf-8?B?OTJvUDd0YjY3KzUweGZuOE1tcGRYZjQydGFJalBJVHJZeGcvRSt5WCtFQTYr?=
 =?utf-8?B?cXVSQ3JrOU9ZTFhiYld2SjdGaFVFMjd0UjVDMEFsOFpSWWI5c2RFYk8waXE2?=
 =?utf-8?B?NHJ2QzUrM044OXRaQWlaNDd4TFpTYnBZU3NtVW9jdTEzRm1rRHdvVXB6ZlRr?=
 =?utf-8?B?YlArZmNUWkR4UEIrc1gyNnRxMDZwb1JVRy9WSzUxYUpUY3VCWS9MRnNUZHlX?=
 =?utf-8?B?a0ZockRXT05UL0pBc29FU0pnZi9FWkh5c21BTDd2YitUbzMyZTZMT2FMZjR5?=
 =?utf-8?B?Umw5dXBTTURlVU9RVHpvL3RxNzJIRllLdHdOd1N3RUVRTlIwcENkZWNVdmtE?=
 =?utf-8?B?MDBzQzRPNUQ2YmFrekJjVG12MU1sREtrbmplQTFUMjZQYmdhU1hTVUxVZDEr?=
 =?utf-8?B?MVF2RHB0ZG5FOEs4ZjRGcTBXNDZVWEJiV3VmQ216aW80VWc2YVVrSktXeHQx?=
 =?utf-8?B?UDg2c3lxRDFaYm0xcGJ4Y0l1NEZXQy9tUGxhUVhKalB6SW95RC93U2FmYUFP?=
 =?utf-8?B?MjN1SFhWUHQrby9KbUcxT1NXaDBFWkhVL1NLYVJuTFhxMFQrLzJ4TWM3Mkw3?=
 =?utf-8?Q?yTaXaLEHH6lqjymLm6?=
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
	BLeggD48fzZBHs9pej/l+qps7PL9o0wOmvUkS/Pd1EP0lRJBkV/eoeqeE9ZGMx0s+LNtNy8ofe426hfFJRQ6MR7NdbG7ZdEaZ2bUQ+uZYEoYWcepVisuhF4LFwsgZ7YpTGfOmR/M7/hRYwzR6Ac46bdCcSJ4eSdYQN5JzDtlcXyRI4ndFqW1Yd76aY1GAIotWfTgVRcFvDjzc3gep3IWn7FPPB1ND9HY4QWKbSdEYt8kpev1loob1baMwDsqLMhY01wbkbyv3SGO6b4Oey767vPTqTE7jXA3k60X4B+d7KOE7ssQwHtuyODWG2hZCB1/0/ogD1YbypNtxV3jYEHzuQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4907.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 911d844f-485f-4b66-20f9-08df616bfc02
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:14:12.6698
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cxMMOpA49ldP2vVs+8NBc72XhEN+MdLZ2zCqGKPaEHau4mpiM0jTE9ffw9WGgEGTpC1Wg+NMchNZnCKuxcJBlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6081
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfX8TSLcNMNFcZj
 7WeMgGYRd0TQGEO8oK9KDiULFvC4uoCH2FTTurMsX4lllqb3PajnNMIhjPHdHEI2pT87b5nJqg2
 wLbghUhBYtMzHADA2T5l7VRzOPNctmXOYc1rUNg+kicZ87d1po9G+HMYKrXeMzqCYcQxgxJZnlY
 tYs4130s56rKemyisZLYZODm8bzrCqvgvpiU8FnR9oG4Vadox7T/R5DF5nxW6jk6hpTMO9Ov/0Q
 2GCp4NIFNv0Zv32xZtUqHFmyoJu6AXwERveMTMKvDc6xJcXgLHuHOsytxLq89++/7MqlJ0S4Zd4
 oR85G6sPFkgM0f3k24ICV+qFXRojG3kaUYPWYUA6yr+Qww4v/EaoLm8nBQFqTAmee7+R1DYCvfI
 uc1wXtjmqOww3TUen/lO6JBQuzHEllHH0VYN79mX7stGV6+kSLVYI5zinDfHCpkbBodDRZPYUYT
 tGtZqPHSWaN4YVq1qAQ==
X-Proofpoint-GUID: DEVtiRjqejJ9dSttAnecJe6iYjSCrP9B
X-Proofpoint-ORIG-GUID: DEVtiRjqejJ9dSttAnecJe6iYjSCrP9B
X-Authority-Analysis: v=2.4 cv=OeoNnRTY c=1 sm=1 tr=0 ts=6b2c8e08 cx=c_pps
 a=BcPl/o76WFXIZ3b3OvynCQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=3pRnW8JCbKzbO2-aL2EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfX1jEj75aRxOaT
 TaBwhvpr8MWnZFHAThLjLc/OvwKtHowFf/Jff0XDxhJZEbAx/uM2rMdKUq9IuSEuNgHWzzaVzO/
 n6kSZ8HFUrjZwMgt7gUAs2r+CqMpsH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0 impostorscore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240011

PiBGcm9tOiBNYXJrIEJyb3duIDxicm9vbmllQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFRodXJzZGF5
LCBEZWNlbWJlciAyNCwgMjAyNiAxOjA5IEFNDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjNdIEFT
b0M6IHRhYzV4eDItc2R3OiB1c2UgcmF3IHJlZ21hcCBmb3IgQUNQSSBpbml0LXRhYmxlIHdyaXRl
cw0KPiANCj4gPiBAQCAtMTgyNCw3ICsxNjI4LDcgQEAgc3RhdGljIGludCB0YWNfaW9faW5pdChz
dHJ1Y3QgZGV2aWNlICpkZXYsIHN0cnVjdA0KPiBzZHdfc2xhdmUgKnNsYXZlLCBib29sIGZpcnN0
KQ0KPiA+ICAJfQ0KPiA+DQo+ID4gIAlpZiAodGFjX2Rldi0+c21fZnVuY19kYXRhKSB7DQo+ID4g
LQkJcmV0ID0gc2RjYV9yZWdtYXBfd3JpdGVfaW5pdChkZXYsIHRhY19kZXYtPnJlZ21hcCwNCj4g
PiArCQlyZXQgPSBzZGNhX3JlZ21hcF93cml0ZV9pbml0KGRldiwgdGFjX2Rldi0+cmF3X3JlZ21h
cCwNCj4gPiAgCQkJCQkgICAgIHRhY19kZXYtPnNtX2Z1bmNfZGF0YSk7DQo+IA0KPiBOb3cgd2Un
cmUgZG9pbmcgdGhlIHJhd19yZWdtYXAgaW5pdCB3ZSdyZSBub3QgZ3VhcmFudGVlZCB0byBoYXZl
IEZVMTEzDQo+IGNhY2hlZCwgdGhpcyBtZWFucyB0aGF0IGlmIHdlIHJ1bnRpbWUgc3VzcGVuZCBi
ZWZvcmUgc29tZXRoaW5nIHdyaXRlcyB0bw0KPiB0aGUgcmVnaXN0ZXIgdGhlIGNvbnRyb2wgd3Jp
dGUgd2lsbCB0cnkgdG8gcmVnbWFwX3VwZGF0ZV9iaXRzKCkgYW5kIGdldA0KPiBhbiBlcnJvciBv
biB0aGUgcmVhZC4NCg0KRm9yIGJ1bmNoIG9mICJwbGF0Zm9ybSIgdm9sdW1lcyBpdCBpcyBhIHBy
b2JsZW0uIEJ1dCB3ZSBuZXZlciBhY2Nlc3MgdGhlICJwbGF0Zm9ybSIgdm9sdW1lDQphZ2FpbiBh
ZnRlciB0aGUgaW5pdGlhbGl6YXRpb24gaXMgZG9uZS4gU28gdGhleSBhcmUgb2theS4NCiJBbXAg
Vm9sdW1lIiBpcyBwbGF0Zm9ybS92b2x0YWdlIGRlcGVuZGVudCBhbmQgaGFzIG1peGVyIGNvbnRy
b2wgZXhwb3NlZCBzbyB3ZSBzaG91bGQgbWFrZSBhIGNvcHkuDQpXZSBkb24ndCB3YW50IHRvIGtl
ZXAgInVzZXIiIHZvbHVtZXMgLSBGVTExMywgRlUyMSwgRlU0MSBhbmQgRlUzNiAtIGluIHRoZSBp
bml0aWFsaXphdGlvbiB0YWJsZS4gDQpTbyB0aGV5IGFyZSB0YWtlbiBjYXJlIGluIHRoZSBpbml0
IHRhYmxlLg0KTmV2ZXJ0aGVsZXNzLCBiZXR0ZXIgdG8gbWFrZSBhIGNvcHkgaW4gY2FzZSBpZiB0
aGV5IHdlcmUgdXBkYXRlZCB0byByZWZsZWN0IHRoZSBhY3R1YWwgSFcgc3RhdHVzLg0KDQo+IA0K
PiBUaGVyZSB3ZXJlIGFsc28gYSBidW5jaCBvZiBzYXNoaWtvIHRoaW5ncyB0aGF0IGxvb2tlZCB3
b3J0aCBjaGVja2luZw0KPiBvdXQ6DQpJIHdpbGwgc2VuZCBuZXcgc2VyaWVzIHdpdGggaXNzdWVz
IGFkZHJlc3NlZC4gVGhhbmtzDQoNClJlZ2FyZHMNCk5pcmFuamFuDQo=
