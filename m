Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979324;
	b=My76bKF5IeHahUEXT8NLomEuQtwxvjHc379jXr1pt1JgL8iO9zCfrND1O1hCZhXQ3yII
	 BMy3qEm+Sx/M0CJy6GmAeYZpGJ5miM5C2fYKqklEkmfxryGuZVqS0yCPjY4qDvWUjuV21
	 qktL5yvZEJn6wek3EbB40eIZuXZWC8kjCnQwPbSSyDLZSLCi8NjaKqrDB7D3Hzobf3bgL
	 NptWy48dYN7aOpb9wwAksXjb82DVj0mspu5Iakjw5nJkLppgi5bXfnGzhh+TpT8vFwHU8
	 g7/FhxG2p3rRvKPVrzK4AOFmXE29BM26LdsZFVIr0qJVBh+INLK71DmCJyVF6zDLOpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979324;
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
	bh=d/mTCxNIihcoA7gsfg7/f3p8eR+MfHOEieGPp7fhtbw=;
	b=dZoETwNTIM/EzbzVXXfoHrae1TW2Gu/6QMJTwY4ApgCFeWPcL3GrgcI3a98xtV2gQgdy
	 kB2kUShIPkSg+KfKhshgCOTdEfYjY2g7e/ReAfVxhJjZZOQ+s9mNJU0VlB+n+k9fa7vzy
	 AiKXXCPmki7CNBiO94lUSc6Bl/ANXb+fDLKUPV7DmUeXBjlVoPWT5GFVoIWm2b63Olyuw
	 1N8YyRNPaweDZ2wsqR7tL2/D6gfN2lyjR/XQMx7RLjdb29h4A0gInD6Hb9HsNQjGlUh0B
	 0cGO7sAUkJA3zX5Zpc7+/eIJkncAW0iO0aETH4Z1EZ1xY25rvvm09awPgwFuoS0XH3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FkizfZnv;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ie5jfTf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE55606A697;
	Fri, 11 Dec 2026 08:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE55606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FkizfZnv;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ie5jfTf+
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8owaL2810292;
	Fri, 11 Dec 2026 02:54:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=d/mTCxNIihcoA7gsfg7/f3p8eR+MfHOEieGPp7fht
	bw=; b=FkizfZnvxo8j2QIPTkDNttwIU3527rHQtMAenJ2aYS/FLJ1DBz2VkgDMY
	hr+q9k/a4T5pGa84IzzuALgbxkKKn3N9bW2NHs/GRVzqGryFcQ2c/haAy+vI3TdJ
	XnUbW2+dLqZmfTKAWKYKEDTWHlqpA2wm0Cq0o6No93ua5kep52aRih7E/HRG3F/9
	5t4ZomYIyLH+FpqlaBKk3UYbt4bUc19eBo1GD/HQ1IZPwz2AjRQ1bGTAfxWrv82W
	97/P98mzTRLVfDtBsUOy+xvzRBgO3JNqwv6aTTLweAFGgHUAdqyz8Aer6uL66Y4m
	9VUVvPJEWT71W6uZXh2trkISzrvCw==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010037.outbound.protection.outlook.com [40.93.198.37])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfy1dvrv2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 02:54:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W5k3p8up68jFtYTNgXpKSqNUCAUYWmfH+/ZbDnd+I20qPt708jJQ2NhrOq/ezoYjP92U//3W0TSHtvP48wNsGxKqzfqoKfKAwSyX6BCakiyT5s5wnkRaO53bjZcvezHdhxSU4xQ2vqSlEO3vHTK68oOuNSyJdDP8a7sVj438VRFdJWWawZKK8EhR4Kjxp36ITzitGzFxGxc9S44TTzneslACl8DB0X0hFirsaL3wYuCv6UEWyt/Yjx2mFDt7R0gpCtr0d76YSVQCkGDGzq7kmXvb1pGRJvysocqgcVCTdQcMSlvPUIQU5q9LneghHXJbbCilFqko22norFaf7PvQNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d/mTCxNIihcoA7gsfg7/f3p8eR+MfHOEieGPp7fhtbw=;
 b=eSmTrxI3ufJh5Yyp67Ono1POTs+r2X3YdTAPPKg6HEGdA+LXI6ZVfp0qMyRw6XrxJmF3cQAeRTupCEdq/Yb6fZBsxpxaX9ASW5pQD8tbVadItUUtpEINSbKyHxg3uvYKlPtRPH3OP9cdlsJOwWVoZiyHmSRdcF32QkJKcTfOX5tZjwA8FE2hsHVsBJ0pWIAkoQaPv4Yb+EkKLr0TolBeHHBhCSFKJG2COa9vET3tP7/h+X5AOJlBPjHHl0PZvZo4+1Bg3bOYpw103NQPMGLhDqYNJKPxC/AW8K5HiHQEccgJ5f5ZQb1PaSWEhQRI9Ho94PcFA90sMuad7bL+doFPHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d/mTCxNIihcoA7gsfg7/f3p8eR+MfHOEieGPp7fhtbw=;
 b=ie5jfTf+TW/xAA9Ey4HyhownPOFpSfMx8td9ZARus98ym9lQFwlvpwdfHfEgdWrp8jScc3xdmTR41wau7qlGJjGjmX25xp4vM14yOpib/MP/BfPqolkV0MFuvE2D6f02Y08Jamu22VGHjqbIHmRHtWDLnfP/f6Zb4rustPDbyGA=
Received: from CH0PR10MB4907.namprd10.prod.outlook.com (2603:10b6:610:db::8)
 by DS0PR10MB7509.namprd10.prod.outlook.com (2603:10b6:8:162::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 08:54:54 +0000
Received: from CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716]) by CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 08:54:53 +0000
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
Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
Thread-Topic: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
Thread-Index: AQHdiU1J7bWEFdTqS0+oRg52ipE4ZA==
Date: Fri, 11 Dec 2026 08:54:53 +0000
Message-ID:
 <CH0PR10MB49079A3FE18C86049B9682B888532@CH0PR10MB4907.namprd10.prod.outlook.com>
References: <20261210073311.3628-1-niranjan.hy@ti.com>
 <179692943508.176092.3930249947870449306.b4-review@b4>
In-Reply-To: <179692943508.176092.3930249947870449306.b4-review@b4>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4907:EE_|DS0PR10MB7509:EE_
x-ms-office365-filtering-correlation-id: fb950514-b4b6-4203-86e6-08df57646c5f
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261102123227099003|6133799003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 Gda28YUkQgsteFPB9Ugkv+7y01K74iMsh+YoQYkx+QT4ixJHnR4wRUwhcAmCTgSKCgPscVtnNRd7uzEEsrGK9O/vNyGGtFOtd5MJQBOIrZZR0C2yjrFG6AbcVB1/bh7Aqvgigm2lwuFVwSCyBnxXHiTrCY4Q06U4ROSbBmgRoRMKXwoewjWQSBEsnD+A58gCnUdUZMmKP1fOwAk5xWgGFcyCWFsGChiaxCt4C879Cf/n9FhUj1urDuoNseZ1FSzXvaQrELR/eCV+K25bgJsJvyPyxeaRnVmo/e0YylmJDRSjKmHUl07dWOsNAydcg4gUwUGK885H6JaKSF0nj0CY9k4UvQFtTvWm7a6e6PiaIF7uvvaVZN9gG0/uN7L28lC6Io7lCiLdFInxS6sIGJ2HvUvIeImyHS28RRkKpqzAIqPgNSR8JZZS52DG1Ei5uX0vq5ubdNlhjijvfWV5W1fa/5V3fn4K1O+md1NMEceGS+T9PiNOB7Z0S3DoZOsQbow7F7M7CteaGvqfh3JOHRJ6Ra3E+28iGZOYcG5CPGj62esvQP5UBoMc7SZh01GKxl/GGVzdHOZBeXk3SAuOY4DXZAnH+cHuVIVLreNN/6GSIkqZwPI40SwCO0X7SzRgdpbA0NctvgmqirP+Jd2vbFVlNjPJXUOQxtdwzNN9vg52U9lnZvYOWc9N0Tu3HIdAtOlRCdv/mfIQePgQo6ms1rRWCOvCgigVOAnR/R9X0GJIBWg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4907.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MHV5VEFKRFdQaEQ1ZEwwM1ZsUXBQY0J1cjFKbUZaTnlyZDhJR2NGaXpzVTRZ?=
 =?utf-8?B?Y09nMlY2N3NjMXlPU2JpT3NNTUdyU1Q5a05UODk4enFoMVE4Z2ZMUmk2SHZU?=
 =?utf-8?B?bVVOMTlVdUdPWW9HWlNTZEhFWGc2UStCbzNQWGdxUE0wOU8zZWRnQnY3RlVD?=
 =?utf-8?B?UG1xenJ0SC92Q0o5YnhJWW9tQVVmTlord3JNbHpQdXRvMnUrODBvNkZsQmdi?=
 =?utf-8?B?TGFRWEU2eEp2WXVVYjZSQ29lbVhTZmU4YTFGbmdWaHhGV1FzL3piNGRxZFVm?=
 =?utf-8?B?ZDlyTndCLzNORTB4Zk45d0RlMlJicUxIQ25ya3U1Y0ZOQWtDZENJQTg2cWpY?=
 =?utf-8?B?SW05ajF3VXVLRE5iTkhwdWV0SXAwYzJTT2NMVjhDeUN1WjE4andJc29sQTZm?=
 =?utf-8?B?YU80S2IzTFZKaGcwU2E1c002WGRkQk5JcGJXWHRJQWNqR3gvMHlaKy9ZWHFY?=
 =?utf-8?B?emo5eE0zNHVWNVlsQUtRYzF6ZTNFNndxcnQ3YUJqQUtoUFdCTW5PL2xMYmc1?=
 =?utf-8?B?UjcvcTJBZWZvNmFKN1JTdmp3U0RnSUNTOXdrNGFPaHY1MzJ4bnAwNmJ5L3hE?=
 =?utf-8?B?K2VtdVppVE5haUU0NGpHL2d3dkgzTWtnS1dJTVhMWklZQjduaUZ5VnNQa0R6?=
 =?utf-8?B?NVBCNk5WWWtOMWR4QytveEtXZm13emlvcjJrNmZYS2FZQWNSRzhQMXRSVmcx?=
 =?utf-8?B?cGdHNEU1WDVtU1NzVlU4bmhsdWhHNU5xdDhHN2M0QmtIcU9lYlhjYzJmS3V6?=
 =?utf-8?B?UGxaQzBRRmtBL29NR2M1emRTK09kRHR0N3lkZUcrV0JQZlNlaHRSbG00UU15?=
 =?utf-8?B?S1hqaTBxT3JHTE9HM0FpV3VQbjJqOHMzMkJoRG5MbVRzbmJ2QXpIcXE1MXl5?=
 =?utf-8?B?cWtEQXVmZHE0VktZeGVrVjdyajhsTkQ4Nm1RM1ZtRnU1TUQ3ay85RVBSUE8r?=
 =?utf-8?B?bWRWRzg3dGlqbEJiVkQxNDRrb0MzenNNaDFpb0ZxVnJTMzBJbWtFQjRoc1V5?=
 =?utf-8?B?eitZZXNHTUZmWEZHSkpOVmY4NFBkSGZPL012eFIxVU9IR21CRVBwSkxSTlBQ?=
 =?utf-8?B?a2xXVEwrQ29yQlMzZ0RBS010a3d4ejYvTGptQlZLTWREb2hjVlEzdlR6ZWNS?=
 =?utf-8?B?Ym1CNktmdDhnVzJhWnZLTk9jbDlRVWdWTXZnK0FmZnhaKzNDTk56SGVHeUN3?=
 =?utf-8?B?d3lsMm10aStLNVUxWVZOb29GTnZxRVJ1dlRicU9NWStsTWpTQjMvWDY5cVBI?=
 =?utf-8?B?RG82V2lmRmkxNmpDL0s4aENjeTdESXlMaGFXN1M4TmVmQ1JocUViNHMrVkdZ?=
 =?utf-8?B?NkpmUko1TkRLbEdHcnJib1U3T3BhelFJWnd2dCtMYmNZbUx3WmJrZFBMRkJO?=
 =?utf-8?B?d1JhbWdaMVZwbWhJN3hQemMvR3ZBRjFwTHlPRmZiUnVKRGdUSjhaL29STEZu?=
 =?utf-8?B?WkdTU2plUWY5SUE4TEhTM2FmUDYyQW1pR1FCY0lIMnRIbFNWVGd4clRvdjFw?=
 =?utf-8?B?TEdEL0U0ZlBEY1poS0JGZ3hpci9XSmlUVnllWGhVMHFmTnBVS1d1Nk5sVDY5?=
 =?utf-8?B?QUh4Y0l1QTlUelpLdVU4MmIrVVlOV09KcVB2Y3d2QjVVRDV3T3YwUDA1blVo?=
 =?utf-8?B?WUtRRU9ZTHkxU0taNTdmQWtGdm1zNkRYM01nWkFlZXZEOXBYQmFwVUc4OXov?=
 =?utf-8?B?ZmFBQzdZTVo2Uy9PZUNJbEFscTArOFpRK1h0T1k2STZuZ0pzN3JqRmpncXNz?=
 =?utf-8?B?VCs0MzEzRVVBaWl2bWZZS2hUdXkxRmlwM1ZGbmdHajR4WTlrajlPcE5VNmdG?=
 =?utf-8?B?ZmlJVVJGS2xnMXZuc2lrcUdPRHYvQ3lrWFlwUVFoZFc1dEZEckdHSHhLOHln?=
 =?utf-8?B?NitRdmVhUGRZYVVuc3VMTGxkdWQ5bnNmUS9EeVNrOGFxWHRjYy9DVmZFMjYr?=
 =?utf-8?B?V1dSUkFuSzJCVEVGV1cvZUtENmZmNG9pcWFEak5EUk1XMUhlcHdFbjNqaWwr?=
 =?utf-8?B?clQ1RzdnVEhTMFRuVnR6NEo1UldkRVNxVlhJWGxhWUpCLzh6YlF1UEx1a05U?=
 =?utf-8?B?WmlZUjl2TWE4a2NxS3FUNDJGS1diWHorNjJ0N2tMeTRod2xJOUY5dnZ1V0Ex?=
 =?utf-8?B?bFc4RjZpVDU1eE5GeW5zb2YwaHRUSlc0bzYrcC80a0tTLzZ6ZzAzc0lySGpw?=
 =?utf-8?B?NkZhRzM1eHZDNXlQMXMyR0tnUWptTm4ySFllY1RFajhEQ3dlb21hMTFoNXpt?=
 =?utf-8?B?a3ZNeVJDSW1jVXhJb1loY1VHY3ljcGpmVUVJY0h1NS9EaUpCV2J6am5mbzFN?=
 =?utf-8?Q?/iyRXqEsjBgcSagJ4j?=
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
	oL9wNmD2vcT0w9z6JlCq94crKcugbnKU8NLme4XJRl/fCC3PRLR+9sF76eb2wyLMSjEThFpYR5hd5TuYLu6mTX8DLuHtYPjCwzq+cimVw3hpXLYMqTVALvugZbLQkXG6W13qKfEiXbB8Dvi65YTa4ibEMXIes9X0fuPkhM16vvpjNVtlsX++FlPTLv3TXBQ1dTUJ0wbPKQWqEsKMfZMNLfTq+Tq6Yr20gNWggfGxDKyVWixbkYwP5jOkYuILmPGhv3hcGNvyWPpA5C9phNksuyExQncHE+a0MygbMLomJzGTKpSUGVztau19CYYkkbe2FIUPYgJhMhD2owPdMTL5RA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4907.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb950514-b4b6-4203-86e6-08df57646c5f
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 08:54:53.6140
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mjHsvO7gv9byVA4jFlBEZnQZr9kWXe1roRUQKIZqdpOdbOJYeXD0FW9lsOLN/YZOoJ8+tbYOS7lXkfNyhccErA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7509
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfXxMkQTcJPz1Xd
 YykAnmOMDUqVacGS80kdIV4CIP1g719jfkoK2pYMj+UASzo71vTI1Ji/EUQaMaPOAWJ1GyAfglm
 vz0hbE5NOHUXkcyzJS+Yk9lPg0TrbAStq2G60fqowype0mpjp9BRPyO2OZ+QdQyB7+XuPdTrjfR
 S2oEfpp062McU8M0m6kgwLSfzjlQfAuSJEoE1i+WtXJDdgHgfEQRlH55IHK+3g01Wmc6jTtbqVa
 sgFXNdLYeBbLPvdrWFUE+ZFd2kTAdHU+l/9B377O9y3zIy48AzznPm/a7NaXI3aE73OlNlriA2+
 fwZPMatXRg1lnZffJq5eABqypM2cd1Ell5e2EXpq+HrBl7YKCHyGZMzAbdXcLZ/5OSk8PRiaSal
 Tzxgxd5qybg014FCFGu+SMt5dbigQ1pTz+4zD5MEsyWIQ7+rRqdonsh5PnkgrcqbrAcTDt2U80W
 bydW3K37+YAyd6KhvrQ==
X-Proofpoint-GUID: huJ7FEN0RpkYmfVLp9LfQhqdBlxKlD2J
X-Proofpoint-ORIG-GUID: huJ7FEN0RpkYmfVLp9LfQhqdBlxKlD2J
X-Authority-Analysis: v=2.4 cv=fICsTpae c=1 sm=1 tr=0 ts=6b1bba62 cx=c_pps
 a=HozCXiP24e1PxqS5ATOdRg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=jEmzjFUfarBiPqK6zogA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfXw3EqhFY39yMJ
 G4tuFl+Ig0dkSoEsAl+00iRrXbAth/LYpV3zg5Y2CwWLL0P5S50pJ6kqZN0Ihkey13lHqEhVz4p
 rYgJNXJ5yJTW4lZlhqXqO77a1rtwQgg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 spamscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110035

PiBGcm9tOiBNYXJrIEJyb3duIDxicm9vbmllQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IEZyaWRheSwg
RGVjZW1iZXIgMTEsIDIwMjYgMTI6MzQgQU0NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MV0gQVNv
Qzogc2R3X3V0aWxzOiBsaW1pdCB0YWM1eHgyIHNwZWFrZXIgdm9sdW1lIHRvIDAgZEJGUw0KPiAN
Cj4gPiAgIHRhYzV4eDIgZHJpdmVyIGV4cG9zZXMgdGhlIG1heCBzcGVha2VyIHZvbHVtZSB0byA2
ZEJGUw0KPiA+IHZpYSBtaXhlciBjb250cm9sICJ0YWM8cGFydGlkPiBTcGVha2VyIFZvbHVtZSIu
DQo+ID4gQ2FwIHRoZSBtYXggdm9sdW1lIHRvIDBkQiB0byBhdm9pZCBjbGlwcGluZyBpc3N1ZXMu
DQo+IA0KPiBTYXNoaWtvIHN1Z2dlc3RzIHlvdSBuZWVkIGEgY2hhbmdlIGluIHE3OF93cml0ZSgp
IHRvIGFjdHVhbGx5IGVuZm9yY2UNCj4gdGhpcywgdGhhdCBsb29rcyB2YWxpZCB0byBtZS4NCg0K
QmFzZWQgb24gbXkgdGVzdGluZyB3aXRoIGFtaXhlciBhbmQgdWNtMiBvbiBVYnVudHUgaXQgZGlk
IG5vdCANCnNlZW0gdG8gaGl0IHRoaXMgY29ybmVyIGNhc2UuIFRoaXMgaXMgZ29vZCBlbm91Z2gg
Zm9yIG1lIGF0IHRoaXMgDQptb21lbnQgd2l0aCBhIGZyZXNoIHN5c3RlbS4gSSBjYW4gY2hlY2sg
aXQgaW4gbXkgZnJlZSB0aW1lIGFuZA0Kc2VuZCBhIGZvbGxvdy11cCBwYXRjaC4gVGhhbmtzDQoN
ClJlZ2FyZHMNCk5pcmFuamFuDQoNCg0KDQo=
