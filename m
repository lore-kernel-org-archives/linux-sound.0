Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734410;
	b=v1cz3SvlEI7rFpURdaSbOVFPoHBE+TjTFIJ26XltwjLgDK++F8oTU7xCLr+1nD7Lx7TU
	 IK/a8FeovvyfJTzgPJ3u1EheOfW02ETMU4Omy7qx55b7l0QKGp3cjmSL6saE0QVNQ6eQz
	 /bIRj44OVqgj9eRzukCYNHBeVJpIkWN0Ky2HN8ib4IAkDVOi9XE04YELyoid51bYXvErE
	 N6B14kD9x4f8eKiCR319FS2CK4h7mYZZe7Hg+N/c/nUpgSQGD/MDjMNxqYPGYAy6IkpwC
	 wSb0RoZ4+IcVZLBR+ZtPThDq8Vva/cWEGiM6kGXsZGvjFQwVn8qJUc6I2nUr3AGFhPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734410;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6fbkKW/e2IFUYPkSE6YTMh8tvHeJd7llqr57xTxfX10=;
	b=IjjSXCKdd4I2xEKbuQELaZZIaiCMNutUElkkmN2Roi+5U07T3vt5QKXg126Q1sq0CQA4
	 yEhOYzNJkegN+HeV/lVD3goLSVCQvtSoJeUwXlwN1uaBQAJo14dZFqeUmuvFw72FHZ8Jb
	 dC/R5QAn/Y6FIUjXAOEvSIFzPkA4T+RpRUJkH61D+fyVWauvx+Yyrh8ETJIVXD6g28wMB
	 eIMo9YgEavn2GqByTmILwRKJqQi9MQv559gSdJjOsQrKYTsTcdJeUWfbMy7V1tNxYMsbP
	 JLWTMRKff6B7lYgbHcwDqG0Aw6zfX9FsT/PFhfpYTor5mdugStAWsU1OAXfoKxM4YUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NacJ6fLm;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="r5/Mgu7I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D8E606A336;
	Tue,  8 Dec 2026 12:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NacJ6fLm;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=r5/Mgu7I
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQjQP2809993;
	Tue, 8 Dec 2026 06:52:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=6fbkKW/e2IFUYPkSE6YTMh8tvHeJd7llqr57xTxfX
	10=; b=NacJ6fLmlztpOEdw55/0V3GonQN2Dubbk/CUz/U/9dwSEuLycFXu0tn1+
	Kf1yqR2YVOsVgSEOUuCgCJs6JLJ7lGh0db2D7cNgBkjUq+i6OIrTtvPhzqh//Kml
	IlaiRlZl0ah9G/TAVJr60eo5cZDrnbVCD9S59lPrQsYhtQeb5AjpszHB+2Ox+NLE
	FKyl4Nma3xUBi+14tvznVuhM2k4pym9J45l5mBQGfa4cDO/HU7PyRK00wH5bQkxo
	Urk8uTd9tOAAFNHh6/0AkIfGpghgnOlvuTTvc20XN4y99ZYgzUXJyED2xCR6j0u6
	U3p5O6SUf5nAGmy5jigYOMIMhsoFw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013051.outbound.protection.outlook.com [40.93.201.51])
	by m0380145.ppops.net (PPS) with ESMTPS id 4je8awaqk8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:52:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=apGYBYC93/4JDB9et9TDTLgYV8xJvHBJV3jpTRE8Kxmu5dEYoeKBLjr1Hg6JnripduLTpt6NZn1UTKMBVvUOTlScyN5FUmk+u03JVkrPFVuxuzmGRVjTrR9u+FkhxCYvKMJKIeldgh65RPnEoD9YXN9dqtjmQzGAtm6LrnGylSq5bhL1HdvLgIEKz0oa1ZMQ+z0SJBHfvt3AQkKPRXNZRMzuDmcPuqmvka7haxQz6pT6kNrocnjT2BjKUp9En/H33DAO5V7FqnpaKqq21YNs3Patd4kr5IrNqUkjALdUuPaQ3mUMKYSgOaU8ykLq2fyO2TwX491oX58MBDOtWs/Duw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6fbkKW/e2IFUYPkSE6YTMh8tvHeJd7llqr57xTxfX10=;
 b=ZkyWIUb7NuQi1AkG15BKdRSMT/uEBks506MdnMNd8acT2AHpwmedEPP8RHj4vpa/ONJk5AMq4hNhmGojCluiee3Aw/za7zMe7FIPEUXVczAx25KiPZtn5lmlT77I/F3GzE6hIV7x0GDDO056VrO7WVc0yZmJ79pLOM36W1lVtoyOU0jypQUfc50gdRyRjF5crDlIMQqLltHwI0o1CC93vmXupMisfDFXaJy/cTtVP/mHADvzLOaO5hi4FY8nUcNQ18MfpDXZJ4Z34J/X3VVBuEMSXCntAb05NYIL71IXAaGsi6jsA/HVRADtmleIrBCkpl5dzTCsYoG/cWtS/FekXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6fbkKW/e2IFUYPkSE6YTMh8tvHeJd7llqr57xTxfX10=;
 b=r5/Mgu7I9I4uy+v4LYDCGBY7UgIxdlG+hrmfTgIhienhN0mNOFscxQdby9BETbY68n3nwO3UFuyiQ1zDaieqqZ5uWbL0LQ7vJU/yIHQ9mwaE1XfBeRm8ZirafCwUYPektwsqdCFCvygC2watHX/4zDgoJ2SlX3tp47oYCprbZSc=
Received: from CH0PR10MB4907.namprd10.prod.outlook.com (2603:10b6:610:db::8)
 by MN2PR10MB4317.namprd10.prod.outlook.com (2603:10b6:208:199::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:52:53 +0000
Received: from CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716]) by CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 12:52:53 +0000
From: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "broonie@kernel.org" <broonie@kernel.org>,
        "ckeepax@opensource.cirrus.com"
	<ckeepax@opensource.cirrus.com>,
        "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
        "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>,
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
Subject: RE: [PATCH v1] ASoC: tac5xx2-sdw: add missing 2-byte registers to
 tac_sdca_mbq_size()
Thread-Topic: [PATCH v1] ASoC: tac5xx2-sdw: add missing 2-byte registers to
 tac_sdca_mbq_size()
Thread-Index: AQHdhf/Qu/USeEp44E+ESpFe74YcILdTGUzQ
Date: Tue, 8 Dec 2026 12:52:53 +0000
Message-ID:
 <CH0PR10MB49077E11E7D1160D737D58DD88562@CH0PR10MB4907.namprd10.prod.outlook.com>
References: <20261207040158.1514-1-niranjan.hy@ti.com>
In-Reply-To: <20261207040158.1514-1-niranjan.hy@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4907:EE_|MN2PR10MB4317:EE_
x-ms-office365-filtering-correlation-id: e9af9ab9-df6d-47bc-51ad-08df552a2c67
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003;
x-microsoft-antispam-message-info:
 4/E93aqd9RGGUAXcb0HuDe+AdtejJIH+p3NNKaJRcE/ZVXfzvbWCVebuMZMJjkWy3EWKd6S7roCw2rimVPrYaaFGo3fPh4v+Qq+hgu82BaY3EG+YgMW66THHP2xFn39dbR+/Cku4XYbz3uzPyDZCDHdOFwyPfraoU4LrRVqNb1J3R2/ZdOClnPZmhuxbn66wn8YcH9dZU+dqE9eiUBiK+IpPatNn7ZIwI2I7KawRQoFTxg11Qs8ywdnq9qqpRGjPh188hrLLsiv4lkuJWTZA1vsgUBsaWHwsCKdRuQzaHcO2jc0i44RLMKcR2qG9Z2TWWFGlhWtGsgF+ZZ/ynqH5/Fu5Sh8tu7J1k7uCU+KLtel06Nt/WrVMroL39NJKssQqbWlhFxzpqo6esv8bYQV8SB+I9JkHDE/Otrp+VCBhRzp4ueg23cw+amcXRP+7DoqL2lWoDPXIBGr1NQJ9Hbt7uQVW31Lc6u7gMMXhnIYF0qo/6n7fwgSMPHRqkoZ63L1cs0/X4Wu1AZbfuD8JlcS2SdJlS1GgOjgMp31ABcfdzmLv8ru6TIEOTB3fSrl2492OnzOk/lMZ9e+OTEg6ruqDK06hn+FGAE6IMjuscYRdGJe7fZZRDkFokUYB0WyUzG1vNJLxRIHIeaH5I/RsJVk1NSyFBlvZBjVs358QUr0717Qk2PohYebp+wMMzLV814ix6gLjoHYlcxMQhQty/YSiINX0lneDtm3GN+J/BDpGCnQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4907.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?lP1vBnM9pdPFxuogdlG4nC17Fs3M4SWP4gKm6ZmFNLYfSs0vTPnn1c4NXOk4?=
 =?us-ascii?Q?HJ5Q1Cv3nsx71dhJcm69laqIfPaQi+HZrTrEt8iQd1XoZEl5hqRLMgmnEhnX?=
 =?us-ascii?Q?pxQHjy17P9+a7X2JAZwCvnUxukXcxGWgkM6nHJHKUIT+1VQ5Vcs5xqgh+Yl2?=
 =?us-ascii?Q?ceS+zne86hEXsQuDkAVjmRhlzWKHqIPGjIfA8B7it6kaR7bENBnNRlO4Wz6+?=
 =?us-ascii?Q?9Qth0TxTv0eDvhYFb27dD/It1waXP+Ruj8zh/1ah9SzTD8LpHDFVuyFdV3O/?=
 =?us-ascii?Q?DrBpg5fhWQvqj+1aoNUUOA1CYSfhv3i7/UAzEMi2NyImQYGkKyVNIjkKz5H9?=
 =?us-ascii?Q?7faVGgR32LoI68fyF8cm2qvSkk2xev5W05LhoHue1DMiSRCfrbQlcKPbs6nm?=
 =?us-ascii?Q?E8yj4TZALPue5GDumz7Dm+cWNxuCN3AF31revwi2RzZN1VnyRFLSIBWmPsRD?=
 =?us-ascii?Q?LQKtiZyRAiNc0B3/2uHum/i05+mtyHn1LmyI9V3FoRQzm5GnWTOSADCXvb1d?=
 =?us-ascii?Q?Qx3QYEHeQ/qkRPiNl8UF6l/hL7Nh5Gxa2LK858ekIm0XFn9/io55rPNryfyC?=
 =?us-ascii?Q?OEUQ3e1AjNJUYis4os0XAIL6f/VhAuTYmjgZU5k03jdK29AOQuKn++jJ5/2x?=
 =?us-ascii?Q?0tevqwVQ3vvDNSWZHffGb5bKkPosYUXHI4RhOaN1CqXgP3J2wA11J2zIZHDF?=
 =?us-ascii?Q?GHvd7HTXbtnzl9ZLKke8y7VGKrcFsMqS7xfPshZ45HU2Lm0/63xQjrd8scJG?=
 =?us-ascii?Q?vj0FlZ9z7PlgFs71Csn2l11c8OuJoK7KcB6XXNyg3v81b1Uzhw1zsNc73+wv?=
 =?us-ascii?Q?5f7BBzRioc7Argi9M6KRxttbqN1VRRTA9VGhBEGtg5djoYpMGq42Xeh5t4ca?=
 =?us-ascii?Q?dVPYpT1hQScj/dxQSM9+2MCjku97QjsPZN3jc+aGwOZnuTpZ1Wb4YYqSLz/f?=
 =?us-ascii?Q?gUxBrWPqNU9g9CwXap4sKQyPWEn1XOotJHEaYObBncJm1EJH/FP2iyv0wE/l?=
 =?us-ascii?Q?9zt6nK9WvIza9lTyXlyqRynp+02tx4JAiJC3OtOX1cygUrBGEOwphbD3xQ8E?=
 =?us-ascii?Q?b6qaeFSApAuUvqKAQLj36P4hLIHzqjLUb2KKoyx0/Fz+qqStSbXLtKa9qDx1?=
 =?us-ascii?Q?oaofOpuWXXBsNpXtops/ejOtX3ZZIjsLS1BHQKvWrwz5DiGAQi44BgMKrVEw?=
 =?us-ascii?Q?NZ2G8RbKEBVyLYxN8vZ4h4dGRqf7dSi6iyGSCIm0ZYwJNIgC7T9BB6fWnhCu?=
 =?us-ascii?Q?aetcUIswwIzU8pDlYPdVWmBB75s8Ry1ClcellhAdbo6pSag/p6f+CW2PqpZ9?=
 =?us-ascii?Q?b6pFQroklNWxfhwEbm8MlYqWWUztfxKIRIGjVMb4/I9i2A+bVmGgVruoRRRu?=
 =?us-ascii?Q?Vhs31jksRcYSK2FYOEA7R0v7Bc0ToVIanWejNLusLomEs0DUP3oAVEUc9Spe?=
 =?us-ascii?Q?XgJfo5ibfjXNG0yK5tN8UvijDNBNmWIh4DBF//oMxvUs4g+Ujxf7Bae7U3db?=
 =?us-ascii?Q?+EDHQp4LUp49VhxHDWA9BHwG4zBSmvLULMgad+Awm2hv+B83QSHhGjTitZ/F?=
 =?us-ascii?Q?yiqgKYCo+WLu/Tm5V9gPKE0gGz9kv4+x4TqOH0FtN2Dc8eaay+GCvZWvJSJ9?=
 =?us-ascii?Q?6gi8GeMw9rzKN71GEPJxlml+GKOftTbIRYrcuHbBE5N4Fu5KRvXXIT4RFIiF?=
 =?us-ascii?Q?jZBMGJ9pw+h56xLPxRUWYOJDu6jzoq8zcT/u1ewxc+IGYwqW?=
Content-Type: text/plain; charset="us-ascii"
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
	YA2uRoCuUmrh4A9Lru8H8opfJYoDcb6StfKT0kts8P6uIYbUaZmVYXGOCiw0GIqvm4t1OBv+Xz4KRT5FL5Z6wPKtaEv6gNSuOvxxDHV1p3/Rm84luctuWhBQZ2fkJlU+jiq7oLeI029ncN7BhhGuyDqfqGabNwujTzqyFmMxfDo0kRofQJXXeCrB7AuqzMZjDPnW/Zo7r9VYyYv518kjPb5yaNojRAeduRNz8hdmE7KEiEIHJyRMl89xb04PlUsOUZwtS+L3k41smPsrKJSs1fqG49l35c+JgoimwwysALIy3xqeGDV20xWFhYMTNn82GbGQ0RazE2jHLCYGjmZYUA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4907.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9af9ab9-df6d-47bc-51ad-08df552a2c67
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 12:52:53.1718
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4jlYgsavcRMHa4e/wbcrBLOqiToIYCYJipcS3Ond1x0S6uiexmVcA7paWIjjag7B5ITXb1UdzZirXeFtoOepLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4317
X-Proofpoint-GUID: RSuShdYY_EmKeo4EeTJZxnVhQPdvkwV2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXy4MU3OAYGlnt
 Lw841xTuQ2zggxZw9FPJI6inLPn7fCajYCKKCQF7QN4WLUNVOYCAI37JqAy/OiuLglY2fLRChwj
 MS8i/33tSw25GTzGeBsP8bR6vwLIKv4NkWduiUQXaKnfx/N40KWbVhY6wfmGtTjaPTmrvFbyXyO
 mCyhDJuMcA2SEW8pJTBQUU1DkMu2L/2QIXyVeGhB/2GN3JUtE25DtlgXACluQNJLs8OMIHt2k6c
 PKCEAjW5yfh9JUMcXmj5fso+bGaASm0QWNcEcXp4ekYCyE7+G246EEteuixUEvtCOeztKs4rJhx
 CxUiLBKvrR48u1zQRqR0+qcRuSdfg8OwVqIkQXsq53XsCjOHrGogvNDUdV4q1juyWMGXyYX55Y1
 EasuWJV9T1CRY5zRDRCog7CkY6mysw5h0RLF8p6HN/dCYgv3zOUD+dhPNxaayVHLfE8AAIcnCfX
 43BG+iHaDrs9x+x5sKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX8B7SFMTCbfO7
 OM//9hEr6pd0O0VFc/3kQEh1IRNhPCti319mB8AGQ2iufpCS//gKM3Rqr0uF452zd4tXvCkjc8i
 Z2zcs0bdayy/GnfV/4gBCWfUlvU+QVM=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b17fda6 cx=c_pps
 a=xsj2MuQvL1s4LVRwU0hgyg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=UCa_nRFNPn3oQ1_IuCAA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: RSuShdYY_EmKeo4EeTJZxnVhQPdvkwV2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

> On Mon, Dec 07, 2026 at 09:32AM, Niranjan H Y wrote:
> Subject: [PATCH v1] ASoC: tac5xx2-sdw: add missing 2-byte registers to ta=
c_sdca_mbq_size()
> SDCA Volume (sel=3D0x02) and Gain (sel=3D0x0B) registers are 2-byte
> Q7.8 format. tac_sdca_mbq_size() was missing entries for several
> FU and PPU blocks, causing regmap to treat them as 1-byte.

 I will send v2 addressing the AI review comments.

Regards
Niranjan
