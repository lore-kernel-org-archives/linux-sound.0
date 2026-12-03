Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296792;
	b=lC20PeB5QP85sY6J+nu2EP/qE/WG25Rmqtty9ybsTASZbLpvrNfvUXAHvP0PIsn3rZPw
	 lcWvlMOigO4VQAv/adFQ6M+hmbKa4+tuXbCl6wCbV68x8kNaz5ZDRj8i9pK99M1SZT4a8
	 F5EsYzawSv9TmmGCbWVfAU9ab88i1+TW0hVTe3ItUXwYTvcSbIOYsBc2lYXiiYBvGoJCP
	 1qopkew7YZ5Ss8+KVPLkE3HPB628CJbFNbvNHKjMIKGKqISGW8TaHXO3JNR0AJlhdAwmr
	 jnQtVaRG2ExnqPKrq9u1z9+zE5ZbnrH0dVtKh38PNaM4M/OS5p3073p4nBVOm1vNnDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=JO1gj58SUCF+x5ol3sd4yka2eWW7PfTVBWvayWlSAV8=;
	b=mRewV9AmFgkSXE+ZwVpVlbTdNkcF8Ya13N6rbiTui/B9+JFvYCavY5rtDmy2XGWnHBxC
	 5WMi0UpvR2WNBQPivLlhcX4Cwg+rKqJhB3e27CMHjzshgxO+RULhn/ekEu3w7FRfWaedj
	 vZNbo/J+XVUMoH7+F0l9M29RcZmDtXe7okyBwb9sibLxMRdln8YfF18Gp83SHN83A2mYT
	 cDxIx0MyumY+S6r42gdiMjAzJzsMgw6woz+VGjY0808wYlVFzMrBFf1bn2c/m6CVlT9Yw
	 KNNRLH5Q12Idxa5gHPkzjm93BMMICAHcfxIzn+br8ewb9CrcQUAHWs7iVN8Aj8udXRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=PwNkHmZ1;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=vrHzppMu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48426606A330;
	Thu,  3 Dec 2026 11:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48426606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=PwNkHmZ1;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=vrHzppMu
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B34NXmP3958010;
	Thu, 3 Dec 2026 15:18:47 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=JO1gj58SUCF+x5ol3sd4yka2eWW7PfTVBWvayWlSAV8=; b=PwNkHmZ
	1AjEvQNnrQINYdIjc1lr7Rs7+yA3c88Mn8NCL8Zr2bFLNEsDkDVg+iL9Zz9lfNIw
	hkwAN7RvJTls4CGNEufQqrgQOdQevuIWgDrdzr9tf1hH4bE6ak4JZDaq/bPLTUcx
	p9Q6udAlizHHANtFysr3LiuaBTiw702xyNSmtyLessjU9P2l5/xLaogdvhLCS8ux
	9RMYi/RwQ3CiKtoJXCHKdEEi76QVQR+lNBL7LE3vB5eG7CD9qV/LPM+41cEPH2fv
	2Yu+UsNggnX5akcRMT+f3fVR7e7mrwm1r9u2C+Po5llJqlpj6wTd67TKO1d/+f+4
	aHTU2m7iWVsFG1Q==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020088.outbound.protection.outlook.com [52.101.159.88])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4ja83510ac-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:18:47 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kl3nTq6IX3FrFt/piiekAvgnpNW6HyiZCglU/azl++cT/Law7s5Yarsek3OmeXYXN2Yv8wjdwXhOpgwzNKkRC3eb/q7+7X2khf2kAdDwJjz1Dfun3blDjS3GDl6tcFPBkL51y4UphPOB2+GZe+0ueHPwfw9HYa5RCZ6M72WefiTY5V+Gd+Dua5ppRaRpzSErZsenoVf9s0jUFPj6vHOXCcRfjqRFVPQG0P3IekzXI7OgkFTPxEtl7YoQU/7h91sOG7fpNQL/iXBZbjDW6wnSe/Wm2Vsaot6eSYWi7WCvP6d7eTMNtPdw8qtAHyRp925pZcE+aom/NUhhLy1HA2Vhgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JO1gj58SUCF+x5ol3sd4yka2eWW7PfTVBWvayWlSAV8=;
 b=gYNbByjAUVa9EAMq1vQpvn/M4/VqvqxIyangHiOS5fbLIfEuzOdjOgFrZJw8BzKIbqs/Wr8SVvp2zAy4i27K0aZjPT0U34gCo8ukKbCNK1JCOKNvMr1jhthd2QStS1ym5jIcRS7n6ZCDw+nROZG9q4xhxOwGUnonRntdjczxM2tx892QZ7nmQbYapiKwrVFuPkDE0pIZ9b7EIAu7fMmWXxgz2OKt+N6xs8JWnZ5IpV5S1+3RuvWCsi491JNNSl4JLwnx8HOWR8mYPlhp8XiuTUemLwCnS0nGquKGMlR2jm+Qz9cJ8h6a7iaeXo9rI9UQGMnfmIIsfse47ZyFO8ecCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JO1gj58SUCF+x5ol3sd4yka2eWW7PfTVBWvayWlSAV8=;
 b=vrHzppMugQh13hIrZwhJ8vhufkfhRS+LE3QOk82NRaOBFN1+WPFfE2PIt3QqQszv9EkhJ7Tgd0weaBMAzR/NhQJPTureVh3YlPkh3yPA0DtAyTg2vL1LaM/be9+nZdBre4VWpR/Kh6hfq9E7xm3OafszOYhWu0QAHUck7xvzp34=
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM (2603:1086:300:55::12)
 by DX5P273MB2696.AREP273.PROD.OUTLOOK.COM (2603:1086:300:d2::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:18:43 +0000
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3]) by DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:18:43 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>,
        David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Zhang Yi
	<zhangyi@everest-semi.com>,
        Oder Chiou <oder_chiou@realtek.com>,
        ChiYuan
 Huang <cy_huang@richtek.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "patches@opensource.cirrus.com" <patches@opensource.cirrus.com>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>
Subject: Re: [PATCH 1/6] ASoC: cs35l33: Disable runtime PM on component
 registration failure
Thread-Topic: [PATCH 1/6] ASoC: cs35l33: Disable runtime PM on component
 registration failure
Thread-Index: AQHdgcec09hgESedKUq+lDTj5+slArdJdFeAgACNQYCAASrnAA==
Date: Thu, 3 Dec 2026 11:18:43 +0000
Message-ID: <41AC6850-27D0-4346-A10B-CB083C8E8645@mbzuai.ac.ae>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-1-477189293ad4@mbzuai.ac.ae>
 <018844e2-adbc-4222-af55-e4e956818016@oss.qualcomm.com>
 <axBVSyG8Dp0xFnO9@opensource.cirrus.com>
In-Reply-To: <axBVSyG8Dp0xFnO9@opensource.cirrus.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX1P273MB1081:EE_|DX5P273MB2696:EE_
x-ms-office365-filtering-correlation-id: f1fd09e4-f815-4ef2-755c-08df512f30a2
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|7416014|376014|786006|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|261021121427099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 yCL8xrL4a3BlYsnwpPeJ1Sgo24s+OrJkh0ghJMdYxqWNLm75u9AMJcLu4cFQCvmqY3VlXIqEuV1JuLQz4lDqWxU3gqxd4MFpmUb14zp0eJKAdEkrLq0aVDkMCWw/lg3gIWf8jEO0J6UBGXJmpwSmDP0oGy/M6fMXrlVMby9MAtvVC/PZ6CiJEM2GNy6B1udHyo8R+bCH8438GvLTh3hbqWRDqiJf2db6zh2s8ytJpSJHLTQW4VESqKEFlT3yTPS2E1U9LwPyE8m8Pd25/KTK7+R3GQixpAOVHeG6IhtriYbWzd1fLXzac543PxLb9KIBUxPVXJF91Vg+ZZ84K6wqvZRDgs11QdaYHUsaj3861Xq5z17geCfA9tW0NM/AzA/YyoiIfCDzNTFddZp1iHGDBR8YeDPvmpkTFDbn1N8XRrAXT1vQTJPELdGkXMkF8vPVlVKrE89FcB6/pkGIeEy/Wz5dMMBxQFHevDoOBMDBaEfqEE43/YEQTyXMNuah5Z81QVywO4wUBft8sTanZBTjGsBiFm9/cTQSIXaJKsxN1pbHRqBut2+hRb8eh7osGqQl6MqtNbWZ9n0BgLuTEcHiobsPpdpjyDgPJPuqadDRq3G1hv5Um30U89tHru0MuIEroJeyfSdP0KwJ9/4u/GyvNBGAEBDSSybdbNJdib2GR5ddGBA+m4BE8KpwADkifk/SfOimCiTExKel+aGOGtDwl6ufHOX+I0q8xUPKEG3o2js=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX1P273MB1081.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(786006)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(261021121427099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6Q3ruQDP/c3C5RCShgv8h13uH4/Jjs56d2+/c0I/GHnzcJRBWmhmqYqV++zd?=
 =?us-ascii?Q?N7zu6+6HNufEhU29CY6M6HnNshNifx1FSucUwM5X4oUjXRTidu+pFxl827S5?=
 =?us-ascii?Q?nv6Rdad0sZ4YckRaJPFslEjwugf06RBp5YQRlWt0US06nbVGzzUFI7Y2y6Wg?=
 =?us-ascii?Q?MNY0fxrG/3Fn6kk5m87Cr8W5ZZgCI9fzZTtNWZimIbY5dhPZrA75Ifg417Ve?=
 =?us-ascii?Q?4ikxnuxXEJ4RHDFguXVp6N9jz69kRWAf3V+NFuuKHmyHyGo4Fj5igcVRdxLL?=
 =?us-ascii?Q?1Wg8GGtdlejSNdL42CjfsyFU0mj0GTZNgj2I0wNu2NI+HXaIE590qQMakZgi?=
 =?us-ascii?Q?73d7AETVmFwhAhDyUDAR9jHMq0KlOy8kl6EW2bDZejktnzoxjY9m8n4BFXA9?=
 =?us-ascii?Q?LbX875/E5xIhWWZ1a+T46tuZpqBSmLUgf87RyG8AzUyC28Ebtf1GF511nMMa?=
 =?us-ascii?Q?8jyccz0N1C22eR4DeX1/Z5uh2oyfTljdOrrGx/ySWC7xufj7DeeJUh1NhWyF?=
 =?us-ascii?Q?HtJOiFU6OvazhnAOpCvhgQ3S/GCncUlHpLoSDU9ib+VGpK7KCtMHB97twGps?=
 =?us-ascii?Q?r4vn/7hcDBqDWdpd0yOCD5hIv4uZUvSi17oXRB9cRZrFsMviEJNeXOXSKIGk?=
 =?us-ascii?Q?wypZNvoHzO3S3aGD256rfP8yKDI4XSrQY13DP5aR7/VkjDTNO/vThmrG0Xuu?=
 =?us-ascii?Q?5fp1CHHR4w5eBRVKk/CypWg1QA2Ix3yIFOZdpA8twazv9AQ21VWvY48HguAb?=
 =?us-ascii?Q?DSp7y9e1e9kHgObGpx0ZDpxfzbsB1H3w5vW9N5hP0Sp28J4xjIeD3aDo2TyA?=
 =?us-ascii?Q?B/1YuVeLt5s/RxcA1LuwMVMS/0eVzR3IILytyAekIqjrmYwG+Cv3MOEvipoY?=
 =?us-ascii?Q?TRQ6j9EwuIjY/pPECIENl+yVF3ABBSQbMrpRKopS+UbKqFHhDqCVcWYtn2bw?=
 =?us-ascii?Q?ddh8gcugB4CluXNruXSsovDjCY38TDdK5Mst3IzGE+2NaHh75+9JPrp5xuD8?=
 =?us-ascii?Q?ihWbapA+HsBALRWqWs+TlXozWlKQi+b7ao/8goX6MuqXhWwOdHmocoY406TC?=
 =?us-ascii?Q?hCLR8zd/1pMiC7rJr0LZ28nofrZiajtroXLDirMsEvDtsRs22SaHvKkjYhtL?=
 =?us-ascii?Q?zEBgH6GP+dGT6Rg5TCu45PY7tJ0lAGG0FnTSsmjS882k0I+himR4WQve0qR4?=
 =?us-ascii?Q?YbXcQCV2ggCuXnfCiPqUXAbC1LSHNMGvDRybuaLXjDkJllwfWM4/8W8ZCZPU?=
 =?us-ascii?Q?Dk3z52q3EhBfvnjJm2xK6YjzcDBgJmewFVBs1bEIixbCokg7B1soureXL3kc?=
 =?us-ascii?Q?7XCCGLL7Oau02RtFhGtGmbFJyYT8SzqGX1m/Fvea70KFvkNkDTiGgHC6Wu+h?=
 =?us-ascii?Q?TntGSFXhprmnTBcRtGplOMxCfQBViORbWCYf8Rxmsi1lj/Pq0inuJY9dC4Qj?=
 =?us-ascii?Q?jWqkTH+UEnfpM5Kk1Mttfy7h9ik4JyXZw/11eWrZ614nwnhUDHHMV6Bf535N?=
 =?us-ascii?Q?o8N66sNZbH9oUEVdgLJ+RiMBMSxAZQJFKIzkL5AFiknZ47IvLhQxOTns9VYL?=
 =?us-ascii?Q?0fCJt5dQt3KsVEIADgok2KrapfINZyRxOjYaYenEclqp3PRqoTgJpTv1TzUg?=
 =?us-ascii?Q?oRKOmUQs+5RWV4T2XotupTL/+ar2qx+nUmdIeKg4zT8JAEGTBOQUl6dryITT?=
 =?us-ascii?Q?MyVdiWiwtTXfWMlV65Y6muT8y/1yuB3QSBR2HkDxKXoz8C+8S3S6UqRHocCz?=
 =?us-ascii?Q?7uJa5zxZ1kJqO2Uut97FFo0Y/waLLmfOGt/4JTdMwDLeoZ+lxXvmC9iInEmu?=
x-ms-exchange-antispam-messagedata-1: j6dzBbFxjcD/PgBdDkGEgSni0UGudaHqr54=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <2CCD7E4166063544B1A38EB2FA926DC1@AREP273.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked:
	dpphs9XxodeA8ruv0wP5qIvTobnOlQ+PcBqO6EcKkZpIwt90+o5fJjA+yaGCPeTrv+1XZbxgCE2pSYUfwybkyy1K5ktpjjW+faOSfaPpthdo8x7L3ufOMyb36aCUHnyzjItjGEGgLApTqSRFuAw1xi2vJ1TJ8vJgqP2Q3b6kloYHTOORu3ms9tfQpbKp+Rge6l7LgrJ24DWTS460v52hjN0sl+ARbB96UfMwSJFuBzqTGLjKzt85QmdlxMjK/Bn2WuQeAQZ0HlPsK4OTEDzNARfsmxAILqiZUkH+8C2/dI3dIU9iyjUCV2a2McBYu0nwiU0EtyeFqTBd5IrrR2XJtA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Q4SBbfVYfdufvTsddFN5Wiuo7MXDSO5NEgCQYYND+o8fMIzm2OJQPnsftXJbKd//6HwjH/3L/1722cEadD0mVBYwdGgs8S4Eh8RdpZjxHKhOWNIXurg7uMy8XrCyNWim8QBhGhpbjUm2InYhT3m8ZnFZNRJC/JoqjD2htqnH1H2ABXoE/LZ0RuYRSCLyW4ztlNJlDjHrv17EkmoLRvMZ+N7jxrImIcWtG/Z4inuj3MANoIUQQ9GUW1nxAGOV9LiXhcFMENJvhKT9eVW5S7QODZrp4ouugVqQrYpYbDUkuJNmliPcNLocXPYWWZiD0ZGnwPUW4pvAu8jElwvLeyju93L1YJy21q95p9LvUhNoy8rridDDuUId+WwXN87i1IxHyzHfQyg4MSnl907zyLpQSRstEob0TsArMdI6sMsxzgmY3o92jOR2wwqs30qJtZMNeeyWq73VYNIrb8/t8wOL46ZK0hHMNm6hVWL17Y5XdFn+NwnJvcaJ00O3pId4NFpcN/egRxqFh3xz2sCS10Pw01DQAvM/0Bc2hpiBj2ZTIzBq8lmbvlys4mSoore5pl8A0mdRFGtHaEk0mbuFlWHrNSmy3vcKxF18nzFUdsVOzFnfYgLDEnilIiWwCsVqsE7H
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f1fd09e4-f815-4ef2-755c-08df512f30a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:18:43.1091
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8r1TpUODnxCHsDtgfEuHrXFLtLxvqN3ZtcKaLzrVWXhzwcm/+ZdwEiFepfHlMlfahc1JtTJJEEEL+YToY8j9UJrEkg0fs1oEv+CY+wfe9a0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX5P273MB2696
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX5qsULQsUku21
 /rBGiuNBG7FhNPTiDWNGyH3CJzDB1Np2XcC2HFTuCEguavsa5ayJQxEIqkvM1eoatX6MTYzijBz
 0zqIJiDz3EaXyKt44h5hR6TWJ90qFk+A4av+aD3jBa15MixNIKPqdDqnQ30KCcp6bskxZXMHd7n
 R2pjYnZjPYrS3Ff8HZ3w57u+YtcEazdV2s3WcdtbF0ig9chXAfPmq0GTvyUNILoBzo2+JzGcCci
 E/tR/U9VhE2Gx4Bx1XLng61OM0nvBOuKR3dTlthIFYDbnWHjOAMkp1jt6g7jFTM5wihXLr+p9WN
 zamwE5AeIoqXKLt9XEfUBIKAlNOQTjaCaPpbum2a/8fiyA9XLBH/OPWHlCl2ixoX+s3pyWN0bZQ
 QCTl4pnzregVXXIQyrJv5UZuxSt1G4vMbJu0oKtrZuA50nzA3NxzH17f+tkmgVde2S0XiypqpKl
 MCqxqVKQswfK77LWkuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX25fN9HlUwNmE
 QZCCrF9rHGpBUmIq8SuudssEiKLb/lblPJmfUDgqU7fnoGsxyNIjaLhuIjjICseX4WWSbD1gPlF
 oDwWJ/Eb+ERFHlWKMiThMgswfaEHq3M=
X-Proofpoint-ORIG-GUID: F13FgZpr_H12d05cAGZ8WX-1ZjDA0TZN
X-Authority-Analysis: v=2.4 cv=S79MU4sP c=1 sm=1 tr=0 ts=6b115017 cx=c_pps
 a=5P1zn8T9e1kuVLjcWM9KKw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=w1d2syhTAAAA:8 a=GQ-60LGe2OdFB2Vdu0kA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: F13FgZpr_H12d05cAGZ8WX-1ZjDA0TZN
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

> This might lead to unbalanced disables for the regulators. A
> naive implementation would the pm_runtime_disable() to after the
> regulator_bulk_disable() on the error path. So converting it over
> to devm_ might require a few extra changes. Happy to go with either
> approach personally, but less simple than it looks to use devm.

Thanks, that matches what I saw: with devm_pm_runtime_enable() the
disable runs only after the regulators are already off on the error
path. I would keep this patch as the minimal fix and do the devm
conversion (and the PM_RUNTIME_ACQUIRE_IF_ENABLED() change Konrad
suggested for rtq9128) as follow-up cleanups, if that is fine with
Konrad and Mark.

Thanks,
Arina


> On 2 Dec 2026, at 21:28, Charles Keepax <ckeepax@opensource.cirrus.com> w=
rote:
>=20
> This Message Is From an Untrusted Sender
> You have not previously corresponded with this sender.
> On Wed, Dec 02, 2026 at 10:03:09AM +0100, Konrad Dybcio wrote:
> > On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> > > From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > >=20
> > > cs35l33_i2c_probe() enables runtime PM before it registers the
> > > component, but the error path of the registration does not disable it
> > > again. remove() is not called after a failed probe, so the next probe
> > > warns about an unbalanced pm_runtime_enable().
> > >=20
> > > Disable runtime PM on that error path.
> > >=20
> > > Fixes: 3333cb7187b9 ("ASoC: cs35l33: Initial commit of the cs35l33 CO=
DEC driver.")
> > > Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> > > ---
> > > sound/soc/codecs/cs35l33.c | 1 +
> > > 1 file changed, 1 insertion(+)
> > >=20
> > > diff --git a/sound/soc/codecs/cs35l33.c b/sound/soc/codecs/cs35l33.c
> > > index 40a3a7449a66..f3d0843fb5fd 100644
> > > --- a/sound/soc/codecs/cs35l33.c
> > > +++ b/sound/soc/codecs/cs35l33.c
> > > @@ -1245,6 +1245,7 @@ static int cs35l33_i2c_probe(struct i2c_client =
*i2c_client)
> > > if (ret < 0) {
> > > dev_err(&i2c_client->dev, "%s: Register component failed\n",
> > > __func__);
> > > + pm_runtime_disable(&i2c_client->dev);
> >=20
> > Let's instead switch to the devres flavor - devm_pm_runtime_enable()
>=20
> This might lead to unbalanced disables for the regulators. A
> naive implementation would the pm_runtime_disable() to after the
> regulator_bulk_disable() on the error path. So converting it over
> to devm_ might require a few extra changes. Happy to go with either
> approach personally, but less simple than it looks to use devm.
>=20
> Thanks,
> Charles
>=20

