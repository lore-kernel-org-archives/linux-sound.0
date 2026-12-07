Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664593;
	b=zL3nTb+1nGnSxtUfD+V8mm8oNAvK9xeIz/SfZ11wSuyYwEZAgrwFU79TPqiPc0KzXqpe
	 rnZOqGjrIzVa16LdRw9NDqhl0wyfQBSoN/5VV1K4LFwu1jY+lafkrmMhU6f8ncmnQvQOx
	 YG6/KWYjo6Qw8fEGkH8dV84KgBcCjG+mNfQVRjEHHYpO8Zu9Zw2uyumnarES3JLDMHnBp
	 R6g4fV0A7Eftjv1GlJ0Z4bhzkMDGHQ7dwpr+fI+agTP61IQgQq2L9kGR9MBsV5b0IQCgF
	 XnMJD+sjMS7srXnIh2RHnfhLhZvf8iKbHrPoH3Vuyfavk2/XU62w4f9iAuKMVhWnkaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zoClXztBTXmB9AMnkPnlNEC4VLjmbVQYQYh3+/4CpkQ=;
	b=iQZlhZaA59ACatc63vdURdZIi08kje03y+ARuSXQMV7Jmc5TNVEnpSFSch5tpbAm10d8
	 HLHjMmn8RhdbIDJIlhCaZkVIbJ7R0IskM/HkPmLlYyjSqPD43EgPVHoqHVHXIM/sX1wAc
	 +0UpibHetaoupQqYPWG/UwTTWK5qKMxDmoFEoXbK4I/m1XypzbSrNQ0U4P6STeGM8ismx
	 80s5gwdyjur9cijOrqzwlt58qU3zqvxxLWurEObxu22k8ZYS8dfGQNYSbxnmxEO+grOWD
	 +vMUqMtWcgzo4TrpxQfMktvZZyi4V930UtlDr+dG5hZS80v3W/ipIuMk2t/4LjV11yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Z2FNs1cl;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="YZ6/2c1x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C2A606A31D;
	Mon,  7 Dec 2026 17:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Z2FNs1cl;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YZ6/2c1x
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUVKG449506;
	Mon, 7 Dec 2026 11:29:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zoClXztBTXmB9AMnkPnlNEC4VLjmbVQYQYh3+/4Cp
	kQ=; b=Z2FNs1clVY9c5CYQgqCahHC4ycoXE+EGSsvRgJAz3XFYQ21laiLTxnnUe
	zkTt1Diwr1GBugGNgj1EMMSOGxb//PwfGnAZfz4Oeg5PNoIrBZMTRajxIvTftJ2e
	pcycpxlz8ahESWLht+N4AVWTtlO/9H/Mr4fqw5AXkzhZ0yw22dJvwgoPY2Rfy8bZ
	b23mtnQ1uCZNtshd0hVT8ruq80EcqoIoKqxJguatZmL1AACF/2DJCV/PBYHR2nfl
	ZuJ0h99I1Fvx0ACdzHbjZidTLvCT5ET+C6AOiDPQR9saE7p4IEKS0jo0W6qaKrWb
	e3wHbvAI+feNXVmL0YH8VlUW/1gyA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012021.outbound.protection.outlook.com [40.107.209.21])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jdqcbkdrs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:29:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rClPtDVNLg5Ug1mDM7rIInOQXTxWpp7dUZGl9L7lqYzRzhuhi0BHRzXz5nobYVB3Smm2yqH8KKxMaYch+UJx6NQFLMsUUfefp9nB0JAL5S7hOwnxV/2LAGFPyUveykGTgu55l5ZFhU7T8eU/PQZ6M/eazU+0bNDneC2f8zER7JFQ61gCd90srVXAtBA0aGKJArxj/unagerfN7Hewmq1BgLrVsaF36Vq55v9TQevEewR4IqQCVddhUn3HKM3ZNsYwcp+WbsB2jei8yzR25tpzeoGGZ1DV1RMUdV0Mxnzj3ymN6imSqjlFuTazslvhK8tDjVUg1yhBWbqydmKagutqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zoClXztBTXmB9AMnkPnlNEC4VLjmbVQYQYh3+/4CpkQ=;
 b=buBdzlgWe/oaeZsFtKcsGbyB2q3Amf/pvHJT2pb62Lu2V21wv9xLj1pG568pYtPHTEs8LANBuSFuvpdrD1vou0TgWNxmgPe6XCDchR5bTE9iYWskG8w5bYaK+NbZs9dm+wvKwwkJXYv/Dmf2RmOJ6gU1E4y6LuwtPNGPVhjtgWnI2n3trWT1lpQ4nXAu2sZ5y/aoB0dxjNFDm8iIWQF1CltiVQ6hB+Pmno4/K5bx+IpRmb8jLLPvDPepGfFD+IHf41RQFbvqIH8y/ptT+HS2DvK6VzPys0RUniLv1gcxV8C8sprs6PdY48CwWQPcBofVoY10qJh69Oe1v+yr8AL53w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zoClXztBTXmB9AMnkPnlNEC4VLjmbVQYQYh3+/4CpkQ=;
 b=YZ6/2c1xoUCkXW4VkAiO7Ew2kabF2/FHMbRpna8H3DwN2afeamLGSl47pcliYJBQ9jBQN8C327oelZpOU+WxAFsgKqbuq0BybZdxtE7IDqrnnYcog5TOJHwokArdr3eRxoFM7NiTXXN67hIj8y3OnHpa/XsVOfnBzLLRcp9kbYg=
Received: from PH0PR10MB6960.namprd10.prod.outlook.com (2603:10b6:510:26e::8)
 by DM4PR10MB6887.namprd10.prod.outlook.com (2603:10b6:8:101::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:29:30 +0000
Received: from PH0PR10MB6960.namprd10.prod.outlook.com
 ([fe80::d43c:7c7f:7608:6268]) by PH0PR10MB6960.namprd10.prod.outlook.com
 ([fe80::d43c:7c7f:7608:6268%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:29:30 +0000
From: "Wang, Sen" <sen@ti.com>
To: Haowen Tu <tuhaowen@uniontech.com>,
        "broonie@kernel.org"
	<broonie@kernel.org>
CC: "Ding, Shenghao" <shenghao-ding@ti.com>, "Lu, Kevin" <kevin-lu@ti.com>,
        "Xu, Baojun" <baojun.xu@ti.com>,
        "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
        "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>,
        "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] ASoC: pcm3168a: Require an exact SCKI ratio in provider
 mode
Thread-Topic: [PATCH] ASoC: pcm3168a: Require an exact SCKI ratio in provider
 mode
Thread-Index: AQHdggeTvICEGGBqv0ynFJGXsagr7rdR3PeA
Date: Mon, 7 Dec 2026 17:29:30 +0000
Message-ID: <1b46d928-2856-4c4b-b3bd-34839619a150@ti.com>
References: <487FD383F47F371D+20261202024631.2659493-1-tuhaowen@uniontech.com>
In-Reply-To:
 <487FD383F47F371D+20261202024631.2659493-1-tuhaowen@uniontech.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR10MB6960:EE_|DM4PR10MB6887:EE_
x-ms-office365-filtering-correlation-id: 5a655802-1b5b-4047-de91-08df5487a691
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|56012099006|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|10067099003|261102123227099003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 IXSxqYtUHz1AniZMtAhkjnCR1CvIPsJNaXO6TdNQGSpc8qzphfDRtXdw4uvYAECtR4VSyN7sqtCN6lHTWeUYUj0uJv9ZusBZDiseD1JLGNOb+dEEh38QYiiKxtekRBPJNakG3G5TGJKVSkgImA7MDAz20rTBLOzT3Ka34uUBJTAHIt2LAsSqRZVllf51viAtlb/wH7HgZknwTfuCQl2HZ88MGCoWYqJF/ldCGqmoGFCHUL542s9rjDJT2/5agDGAO7+UfJi2/0ffaITqZB/TjCu8YjAyNzYGdsJPFQOl/8xuV0aGD/x+n+j908uiC2DSVshD5tBTwKYiTOMlDHnfehTPJzBeDyskn3CDRTGv466EPKUKUbo66FMSeQ8VxTVSofkgZo5UoSKVSHByRv2qotNpjE9oHFHIZU01raCPU/Zpr9KnNNazGspOwnQRmJHSYpYeUMgljmEuWx6jDX0rCSvLelJQ26EssJGKv+wXgAebZUNUaFhp8+XBJjr/lHaWM71x4pVfjAFCDJFy2tnuCgqDSqvpupvSs4ITgli+TqbQdmmGrWOKtUGUJTqwsuraJLWPvNwUlvu27SBvutifsAudJ8IWEQDMM5Zy1hrO+OsAQd1s6+sve8TVRw11V1I4ypIuAdmn35MbdbZv3sPY3IeDYB0ie+A+igDWe8kjvLVeeLIc0wsFGqM3oW2N9pA+C1+Iz3R3gXZQWb9raBnMb7o+Qot1FGgd5PET90I+aYg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR10MB6960.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cWJWUm9nSkFyUEpHUlRlVUdncjg3T0RWSmxKaWJPQlQ0VHR4eHBhcnUvempU?=
 =?utf-8?B?STEwN3VjSXVJUnVZMVlEZmZZNktqL1VIOGlWRjFlZ0JzVmZBVDZ5MVBaa2FH?=
 =?utf-8?B?RStBbFBwSDh4NmU3Q3piWHJYOG9yR2Z6MkN1WVMwMm83ekgyMTRlN0VmNjJY?=
 =?utf-8?B?azdGbG5zY2ZMY3lSV2Q4K1hLVHhxcjhGWVpZc3VHUDlaQkxtSXV5YUFRZ0JH?=
 =?utf-8?B?Q2IzK2NwMWNqQ01GTEJKVTFta2ltRHV0bkJEM1E2UFU3ZTkrV2EyZ3dsZ3F0?=
 =?utf-8?B?MXRyMk1EOTRZYXFkMzFnSlpGSHpURW1EeU4xaFdQQ2hRNFgvam1JMURVbXEv?=
 =?utf-8?B?Z2pZYXU5ZGRidWhCZTdvK2MzODlISk1kQnl0NG9BcWtWQURLZGNZOTIxWm0y?=
 =?utf-8?B?ak9DUkZjZ1JlSzhHM2lpdnpPaGh4SnFUTmROVk50WC92OXQyZDJWRU8wTGIv?=
 =?utf-8?B?TytGb2lhcGRNVEJnSlVJaEVsVWRmR0VvNmhXc0hzb1BUdTZTYjZ5VmRqTnZT?=
 =?utf-8?B?aXl4WVVVVm8zWHk3SWpKOWRHWHh4dVZtWkdCQ2tYMHBvS3RUam4waDdyZTNP?=
 =?utf-8?B?VVV6OFYzSWNkbDJPMCtZVFpvM2dzYWFZQXEyUlgzaDhaeDltOXBWSXpaM1Zq?=
 =?utf-8?B?UVhnbnBHYXJpUFBKM0dmOVVUZWdZTmtaWE8zV0duWDRJQ0R5OThvNlhSbjR0?=
 =?utf-8?B?SkhLV3hRZmViUnFsZnh4WFVTSytKd1dCUTBtVmpVOTFjQUt2d2tMT0l2aWxy?=
 =?utf-8?B?QmlOT2I0NmI2TjEyUkh0NnNlK2Zhbks4TS8vUytNM2dwd2xWS2lxSnhOOG1B?=
 =?utf-8?B?bGg0TllGSkZXOHZ4NU4vVVJ6LzM2TjFkOTNpejEwZ2ZnTWlzNUNGdzg1OXVT?=
 =?utf-8?B?VUZnWDJDNUxRSGlRUmVRc1JBZWtMSnlVODVyNGxUb3lySllXalo4NnRjNkxL?=
 =?utf-8?B?T3M0bThvcnZ2UURtOEVnbVl6bGlzZFRsV1c0SzBpWFhyVkhrVm0yYlpWVWxq?=
 =?utf-8?B?Uko2ZkJJUW1OUk0relJzLy9tQjJSbURYVkt0bzdFNGpmU0VEWFEvV1RlMTJ5?=
 =?utf-8?B?VkI3NnY4cmNibjM5UVY1TVN3K0hwZmUrY0VjTW5NcXNRbGxCdWJMM3lMTStR?=
 =?utf-8?B?RHF4SHNSQkxJdnh0cSs0OXFPU0VHcDIrdzlQc2NCTWhmSi9SZ2NhTm5hOHpM?=
 =?utf-8?B?ZDdydnVhUlVkL3ZqVEFhcmFJcWZ2UlFUVWNaUEFWVmV0V2Q0cmFhbmtmb3FQ?=
 =?utf-8?B?Uk1mcE55eWlLZWNNM1JpSGV1ZG9USFA3WW02bllXd1V2QWF1bWlNOG41b1Nu?=
 =?utf-8?B?dGhTSU9Nay9kdXNRaHNIVWU3OFNERUpUWDJuTk9xNG5UQUk0cThlZEs1QmR0?=
 =?utf-8?B?c3NvVXUxMzM5TG9ucTZvN1N4QjhGbGEwSzBPQWVxYTBCQ1pKazkyNFZrdk9Y?=
 =?utf-8?B?bTY4YXFSUXpJNm9kUkRnekRReHo1cTF1U1JFWU40bDdMWGRRVnh2bTNJS3Zi?=
 =?utf-8?B?SzdVaHFPcWdtMklxSG1nVUxrV1BPQU5hM0ZwakZhSDJvcDE1NDFaYkplRWUy?=
 =?utf-8?B?azlJUWE3K1NyVnJSNmZ2ZERSenQ1TVF5c0grbWdsd0RZZEJWWWE5Skg3bFlq?=
 =?utf-8?B?NHI2MEw3alhMWGZqMGVKbU9hWGtyQXUvNE41RjR4TVJ5aVNvNTg1WTZKZzNI?=
 =?utf-8?B?bDRnSlRQT3lmbFVORGVsUnFSVjNkZU1FUTJRdTFVMFY3OXFiS3ErSjVNZTRa?=
 =?utf-8?B?SUI4QnNnOGpjOG9RM3E2Uk5pTTlHa0tERlFJc3Z2NUZ3MkNqeGU5aXdTM09h?=
 =?utf-8?B?bDFjbEs5L1ArN3VNS0NJekhQNWJxOWQyTmpNTXRYcGJRMVRvR2RJWVhmRDFn?=
 =?utf-8?B?aDdPUVFoUkdCZS9sNVZ4YWw4RFlTOHlCaGptN2xQRHJLdnhOc0hrWnhqR01t?=
 =?utf-8?B?SGFGZlExbWZhZWVXeFBwYk1zeDI0YTAyRjdZMENWZndzRkwvTm9IVGlERTIv?=
 =?utf-8?B?bjJjc0w2TkpDNVQ3NHg3Q2dCQ1ozQ214UWVrcXR2blBrYlVEWU1NLzJjekxS?=
 =?utf-8?B?NTkrSTdqNEVOc0tPWGhuUGhTTjg0dFY0bUtyb0VpOExZcjNnVExPemYxSGJQ?=
 =?utf-8?B?SER6ampEM0xUMUgyL2hsdEZwWjRxY0NkV1U2ZWNrYVRXVWtVRi8xWWlyQlov?=
 =?utf-8?B?ZDNYODNWRVVaQkpVaGhYYklIVUdTZ21VTFc2SUw0MXlEdkFOWFlJRlZTeURl?=
 =?utf-8?Q?D6dX8RhBPuO2TKCHcUFQzNNebfppoeI+0GQeuKVpcQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <49AB280C53965B4E855965FEA3C2EDC9@namprd10.prod.outlook.com>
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
	QZ8rKY/o8f2Qst6/SssoPwnyp/tl2tB7BJJJmkbcwhyyqj82TBvt5AER9AcdnC1eQsXXltqyaV00T6aKSruhNJecu+IdZSjMw/OqcmOdhpbIokl6bX1wQ41afMSgPkvB0dwPvQiXjNuazY6kRidCW6sNHqxdB73g8Oq+Xvr7tRe6QVSHxaoDOGoiRFD4MWKI70XCapRSe8sLcWpOSauVhaSyClgTfY5xApe72n419Vb4dvmtkHQ4XU58QtoY8C4CzXyNBK807R4gCDbnSwdk+C6c/M719ZTXHH9/27v597rd+RGsIGNKEKprLm+HG53mEbGZlulo/8aZn8jQbb6JhQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR10MB6960.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a655802-1b5b-4047-de91-08df5487a691
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 17:29:30.1384
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eQPqAt26lPFYtjywfp6oJerT7+X/PnTEfSbi6Gb2B7ehWnYFgAQw8bncYpSyQNJR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6887
X-Authority-Analysis: v=2.4 cv=bbL+w+PB c=1 sm=1 tr=0 ts=6b16ecfc cx=c_pps
 a=oJa8ZcSO0M6ZbQlUw3N+2w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=iHwBjlyiAAAA:8
 a=sozttTNsAAAA:8 a=n-h2UAvqRuNrpiRMdAwA:9 a=QEXdDO2ut3YA:10
 a=uNSKXYNwxGiU6LD0JREI:22
X-Proofpoint-ORIG-GUID: QoZ-jpEkGUKygYGhOE_ognxJirs3Ts_X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX+ju/1fY07Xge
 /GKZkLw5HvwCnTyU5/J6Ji2qfRb0YdTV6/lZaJAqLA1DfcjYc3JPvjTPeH35NQnPn+8U8BJDi+N
 HZrLPbZmA+kjiR5JlghcGCCmWKX5580=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX5pnzzoFqYSBb
 HljlWtf64hR9zYVMPVtObB2gEvUdIftYO2PSkehMMTeica59vhLmQmwoHHsNA5nCpROCHMF6GJa
 Gmj98R9WERJa/UntSsp8AUDA/UN8WVfffa03yd7miSo4Z9rG8akK6nzNt74ttypdeY3Al2T2Gr/
 Xd0wayUZosIQNyz5PLXwlVURj5UpVTHNR+ZFUg3kjHtO8WGyU0IE6Yz1hX2r3fFYalXEyUK4BV9
 qzgtWlWih0wYt35o3FDnfdFHa6eLIYHin+3BppFGrcGcl9y+p/6MRtQuIeBr0iNsaLxlLg0izrL
 3l96yjeYWGg4vAchXnMsGdXb3EvLioqwoGJmtPriz9sVclo7tB45RL+hO/pncu2omPJ5pTQnsVT
 lpEOCun52AKRRmVQ76esx8BECbqXKBClrRE/HgooKntyLXmv854rsgVhA/LpLIEZjrbuneEDa/t
 qf+j9g5+YOA2wLcgFhg==
X-Proofpoint-GUID: QoZ-jpEkGUKygYGhOE_ognxJirs3Ts_X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070059

SGkgSGFvd2VuLA0KDQpPbiAxMi8xLzIwMjYgODo0NiBQTSwgSGFvd2VuIFR1IHdyb3RlOg0KPiBw
Y20zMTY4YV9od19wYXJhbXMoKSBkaXZpZGVzIHRoZSBjb25maWd1cmVkIHN5c3RlbSBjbG9jayBi
eSB0aGUgc2FtcGxlDQo+IHJhdGUgYW5kIHVzZXMgdGhlIHRydW5jYXRlZCBxdW90aWVudCB0byBz
ZWxlY3QgdGhlIGhhcmR3YXJlIGRpdmlkZXIuDQo+IEZvciBleGFtcGxlLCAxMi4zIE1IeiBhbmQg
NDgga0h6IGdpdmUgYSBxdW90aWVudCBvZiAyNTYsIHNvIHRoZSBkcml2ZXINCj4gYWNjZXB0cyB0
aGUgcGFyYW1ldGVycyBhbmQgc2VsZWN0cyBhIGRpdmlkZXIgdGhhdCBwcm9kdWNlcyA0ODA0Ni44
NzUgSHouDQo+DQo+IE1hdGNoIHRoZSBzeXN0ZW0gY2xvY2sgYWdhaW5zdCB0aGUgc2FtcGxlIHJh
dGUgbXVsdGlwbGllZCBieSBlYWNoDQo+IHN1cHBvcnRlZCBkaXZpZGVyIHNvIHRoYXQgZnJhY3Rp
b25hbCByYXRpb3MgYXJlIHJlamVjdGVkIGJlZm9yZSB0aGUNCj4gaW50ZXJmYWNlIHJlZ2lzdGVy
IGlzIHByb2dyYW1tZWQuDQo+DQo+IEZpeGVzOiBhOWIxN2E2MzhhZjUgKCJBU29DOiBwY20zMTY4
YTogQWRkIGRyaXZlciBmb3IgcGNtMzE2OGEgY29kZWMiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBIYW93
ZW4gVHUgPHR1aGFvd2VuQHVuaW9udGVjaC5jb20+DQo+IC0tLQ0KPiAgIHNvdW5kL3NvYy9jb2Rl
Y3MvcGNtMzE2OGEuYyB8IDYgKysrLS0tDQo+ICAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9u
cygrKSwgMyBkZWxldGlvbnMoLSkNCkFja2VkLWJ5OiBTZW4gV2FuZyA8c2VuQHRpLmNvbT4NCg==
