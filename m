Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743015;
	b=aU4eUcUpMJjaloXUblED+aoM4hA4XeVxSnRkVO6NnnevxzyDIEP/SmhiREU2iL6mFNbs
	 PNoDWRYuoyZkfLCXP6xDIb9HwVKBy+d958p9JT7i5deAdTeESSFwWetoKxb+TJYg+ogZu
	 XxZJxp7fnxWama7fw0/pAG5sI9hgru9IZqsYNTBAnNs+mgy1G+SUxyQoeDWtY8C/RYz7d
	 wyw3I0chWO80q4ayNyZuiiX5pi2mfgmdVvvzyBtjKUjD2dCtBUMhJM+h+MDY2XxVyUjEU
	 FBjW74EV823w7hzglUU8g8biTeZEP2o05FGiVNOGetX/nVz6GrN73hR74R0osEsWy1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743015;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vu8IfjWXgW1Aa5plasB0dhaa0/LPmaM/VjdZWocia50=;
	b=zKQuS8eBEKEUZN6O+dwQSpoa/KrBiXt8tfr4FM+DRsUHkpW7lL559YpjJeEvR7vw6zk2
	 R4PmPpDLnjeB6dL3sdGiObs+4QRKCWzkEcif8BPUOUQ6u9XZ+ThK1Yf5wwJ3Ww9bfC3d5
	 BmR9B/cGvFXbocgIifiQgyHUVNAWsdFyJ2fHPxKkkb5AQGYCd3f5L1j2B/+tICvtMEG9x
	 NSpqjb7IZ7xi0JZQ4ivJ/26yX4yp32aCPrP9bXvqNnu5QoKJD1eGCJQXIGlhbHpNuuHNw
	 ZBEdZPdXtybTTRqH86zNXrmEB7iUEIigUw/u6nXbJVJGsXEyabd8H3eWAXURae4otkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Sn9u8F59;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FTPDRlAM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E668C606A31D;
	Tue,  8 Dec 2026 15:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E668C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Sn9u8F59;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FTPDRlAM
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8FGY4Q3479817;
	Tue, 8 Dec 2026 09:16:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=vu8IfjWXgW1Aa5plasB0dhaa0/LPmaM/VjdZWocia
	50=; b=Sn9u8F59/uu+QltjcH7Dl1vDF7sWsWkTjWly8b/zxFcp4l0JJMeY2iI2+
	pT6Xb/rupKCe4DF3ApxoTZB5lJPTS12JRl0R1OUMzBKvxF/UNtDQeAfV5/YjvkTZ
	K1KppkSX9H6E+4PetuzeTuOBIBoF3x3DYBQsdL70J6BsilahGh1tv6FfMVSIfQkD
	zsHIjBIMP0u22oa4ZKqSV45YBuHjJUQOkdo3rUeYGzFdp97WMdge15oujQnISfHY
	18kLcQqqv1RVMXyLlFcf9I+CJ3qxVcH/TzBVPjhhqWxXCB763Xp6f4KUEXGs56gF
	ghnWuXeMQHqyTloh6gA5qkBuwnYlw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011045.outbound.protection.outlook.com [40.93.194.45])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je6vnv1e3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:16:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HK7/9GJn2AzZEwSIBOr7yxslsdP29ZQeG8sp6fTAPw50sgDtoVfsXq/n6hXfyPukOV6HlldN7YVi2b8ozZVmiwTNC6LAXc00tie1tZGPXqdyXRxVBUg0qYruvOHBNmwqcfvkKcZKHRKvZwqdvXXcacRIJhJwsDiwr+cqpHg1Yc7frqZ5+2LNE052q1NxY4tVW/sSobVNZDs8oFfPIzKCFMW5KfRkk5cNDNSqc+TpMCdeRQ8MvUJKZFv7N4BGsoIg75XDuY+nFsS6fIXd7/WwtkHGakhsFUpueTrJF8u+nMM/FhhkBfYL1TzZ5hSXEeLlh9u5JJ8kSlIRZAbA38lPaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vu8IfjWXgW1Aa5plasB0dhaa0/LPmaM/VjdZWocia50=;
 b=b5k1MuwH+JTWJiCUnsuXQDEOSFLqUOnnpYY5d6eyooWxZefghnDeoSqosdmbsLTs5vpFvoYgm+DJ8iN4Cx3LGT/X/d2W11dkI+1umWE3AdQ8KztfLBWbTLKyw0kTuDmYNa7Qp7VN2Wdp4laJ8Ndy78ct/ZvrGaJnK2K0MuYSXbJm4JMR+940IF3aNAVyAkYPvMgnowiZ2sMkqQY90G8VBhbC/3ZJfbwo3LY2AgW1JZEBRB1tpyCGzPkCK2qIMpxvh38W6F1vXp/3UaQRUvoGzfekVrAOiKxVHDEZf/dTAV3JknaaZejNrEkjQxCEI8fjf5jA/iAXORFPv7V+SUNQ3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vu8IfjWXgW1Aa5plasB0dhaa0/LPmaM/VjdZWocia50=;
 b=FTPDRlAMZ2n07Xtp6Rg8wjynNG/N1xXZpCY3RncZwTyVnYyeE9SBmKA4fyFFFFdFEQkQN4UtKw8D39TIYWqf5o+gcOlH1o+DAc+JWMTKbXCJ6UU0E0WXJlx6tjejGxCluNF8p5OKi7QYO6Lk2I/IE4p7lBswnJkE05zvMILektE=
Received: from CH0PR10MB4907.namprd10.prod.outlook.com (2603:10b6:610:db::8)
 by DS0PR10MB997650.namprd10.prod.outlook.com (2603:10b6:8:313::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 15:16:32 +0000
Received: from CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716]) by CH0PR10MB4907.namprd10.prod.outlook.com
 ([fe80::465b:e3a3:e261:9716%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 15:16:32 +0000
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
Subject: RE: [EXTERNAL] Re: [PATCH v2 1/2] ASoC: tac5xx2-sdw: add missing
 2-byte registers to tac_sdca_mbq_size()
Thread-Topic: [EXTERNAL] Re: [PATCH v2 1/2] ASoC: tac5xx2-sdw: add missing
 2-byte registers to tac_sdca_mbq_size()
Thread-Index: AQHdhxMyUc6cZQXcgkuANNeGkG5XZbdTJngAgAAYJpA=
Date: Tue, 8 Dec 2026 15:16:31 +0000
Message-ID:
 <CH0PR10MB4907F39E0E7788BA6B13182888562@CH0PR10MB4907.namprd10.prod.outlook.com>
References: <20261208125316.1322-1-niranjan.hy@ti.com>
 <a146b663-a57d-49c2-9b55-baed69f3a925@sirena.org.uk>
In-Reply-To: <a146b663-a57d-49c2-9b55-baed69f3a925@sirena.org.uk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4907:EE_|DS0PR10MB997650:EE_
x-ms-office365-filtering-correlation-id: 911289cb-1e53-4354-a58c-08df553e3da3
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|4143699003|56012099006|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 IgHEIkY97ayzRpBJ/1P95tYZawsquCP0E9ibjc9+sOpTHkFMl9orI02vKZ9xAio6LC99H0E87rI1l4CAu4Z2qS+cuXNy9IpSjfLkH+UwqqcrDMm6ZHEb7wdT/QY5XeeOpBfiqcfTGz5xOSBjCbAHXkITsgbflazJ1t+8NdhCgiFESF0BIYUG5KaMhyNALrUFdH5TVixvAoR2mbbaTvjkSsEHwRfrgjKqAXkda8GET1h36d06TGdX+HpnvHbjr+QmZ4odrLp98+i24j3ioEqA8gZIP5CYQxOcUGLZP5589hepStJ9KDCEHKhX8H7lkT4gDKFUxlCmsln+lK1VexoEuTWntMs9ETsNaSlPm6fHEY9gRELpLWCtZMKs56zYp7TS9Gs2dQlWveTCuADc5eKNQH7uPbXDIL/UCs3zXZS9KSzUyjsMkgG4XCqaUyDXWOP7UVw7ma3CAmgEwK7FeL+3ic3BzLRlyThDMooXgAsOQw5C9HQtyqbKnJeSniaxVVk5FOiWzC0MQf8kCmiUgUFjXgrJeXXoB2YLjd8eJ1A4dqIDmkHMKLcNR/riJFU4ExJ3zv1fUOzwMgoMoR1kDN5zl9I5LEiFdIeO0/djYV1Tc1CxccUNLK4l5Y/Z+0/5nqWX+CoflmRyg0igww7RyLY4zWeupNSJj52SZrXbrT4b7czzwCr7pcD5oK65tTB8FK0WMLU8LHR7A1cXsNocN5fmgpzOFjoQSLcUzMgrzYs3DiU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4907.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?9JRU9jEM97KNLCgLsLWhRngTk1AIQdGaK2K6rSa2qSjB+cggjkUQAMoWz77c?=
 =?us-ascii?Q?ljLcz2V9Zx1/VGt6GCkPyT6tWC1xY1D3jGA8udSLyVs2zAoQxO0CQyBkQkNN?=
 =?us-ascii?Q?O3BJUVIMlBuF0P/8ulsEuJ3i2GCseX76qCEUUMtgaw4Xpz2Wu41juM6bhbXd?=
 =?us-ascii?Q?9lBGQvxDBsctXqsDZXvotP/J3V8hYESVcni1a5qrVPNxpC+9HXkzLBcERL3c?=
 =?us-ascii?Q?kozxJTDHEKpgPpvUAWOS7743RHgGW+G+3IvxcbCX07or0UKR2GhN79VPCAsP?=
 =?us-ascii?Q?Z6fYfybIoglo7EQKb5BRTp0OY8495HUXLyD1M5+K3yAoVVlXbvLE9DNl68pI?=
 =?us-ascii?Q?QG1pv4HpnV9gAIiIBy6CwFKlOxVbnmNVmzLC9+jw73ug2vzYCPhOc/RPU7bw?=
 =?us-ascii?Q?6yU1nNIhQbXK3brE9qj97+Kg1UzOUH4HJwGGHigRiDhAmaVCuprEDJ9q1o4w?=
 =?us-ascii?Q?85cEm/CDFcrkl2C0utqa/+wlpdGtsVqR0XALZeRNqZWoL4zyWU6sZaAUQfGV?=
 =?us-ascii?Q?es66A5a9gXs0nLUcuVqBeLIP8JLeoYK2d1C0ir4mw1yPbxIDjCWb4Z2NKePv?=
 =?us-ascii?Q?9Qvg49q/oqNjBYsK8XWYRyiEjTnEzqwgtAk/hBvqC9rk2hNf35H6KWvL1Ac7?=
 =?us-ascii?Q?EU8NPZNh8eHgQVPY8pUJ6gfLUvV9xoWmN8InI3/u52rZ8CE+gNJ+VEMxV54C?=
 =?us-ascii?Q?3FW+60YQWr10EE7udWh6ZYo5eNFbzcd5RUlWm/c/IzjQHUbBx3FZYJiQQNbY?=
 =?us-ascii?Q?n2+sksxPywJI0po6Y7Wfpyg36xwb47Lg6ocEaeBy7Ql4OfucdA2mM8NkgWv/?=
 =?us-ascii?Q?KY9XS2HLfLcFEhCuRGd8YcvYluIwUdkxGGxjqDHQUnRRG3TvDI9GSAf31ehA?=
 =?us-ascii?Q?sFdRx+sb+YF98kc9l4jjh06mLA5kYt17zuZSkcYVxbpdwdaecmEuBmBzsc1q?=
 =?us-ascii?Q?zvTXHsV6UHrj34zqveDHa+fHIDyDki817XeA9me1m03e098TwBDSH4D7F2gU?=
 =?us-ascii?Q?ZsTlFXKOmg8lhLId96piBDhoNN1TXBgnnjMvfO5TOAqY2OR4xVCwDrtSZhbH?=
 =?us-ascii?Q?wy/DjR8xHg1x6P7YipGnWXwdsak5gB0fFOpOc+zOlM19mtrAj1DP95tlrbNg?=
 =?us-ascii?Q?e26YDkCeDGw2Zi1qhfSaBLYjopdTAF9QCw3TApvYI75V3Bzv2Rtx+OazgJJG?=
 =?us-ascii?Q?KFywkIcYuKzHCbTG7E80jfRQF8YBKb/KkzSkTyiPNGfWN3j5RjjfXM1qm1XZ?=
 =?us-ascii?Q?713bEJIVzkCGLbmqLtbng0k6kWyXMFrj/SOt7f4KEaoMVZWzovquhOKfDNOK?=
 =?us-ascii?Q?Ex3XbmeKUdidMYOjbm4UArRr8vkEAnkH12hrwZGeZtj5LJoHL7ItgtwheWOi?=
 =?us-ascii?Q?TO63zFEa3HnzuBxAUndJwHusluieMx/gf1Q1ghK9NbSfkvZ8c0ncGTLsfOmq?=
 =?us-ascii?Q?GFd0KkTgusLQ/cFxNeZAqnfkUDMw9GYd++xLykXclk2e124187Pc1qm5Ql9+?=
 =?us-ascii?Q?Lh136b9o5HOPDYRSOphWvpwgHCkiUPOrO6DFC4snu22maBlylu6LnV8/oa6k?=
 =?us-ascii?Q?Vj3v1NVw+IlydRbV73UP+tY7IESugOeWAgXz3kyLN8D750Wl+JUAR2gFSht4?=
 =?us-ascii?Q?Qm3UE6K6lBzNA3V3LYxDkvWdd2njcU+vLodCneXQC/ow8Ckr6kVpfweapRK/?=
 =?us-ascii?Q?m41TY9hBg214PguJT09lReh97Rpq3FCd7NENZDspoegzgOs9?=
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
	iRDhr3dbKCeLxfJWTCMeZmXu1OgnEfQt7sScbI1DCEFCa6W7N0AF719a2QE+yN3h95wFeuQmw3v4uOW5gusFfCvvuO7Wl6PtuLkFcdAh/zRyJyV7I9wqz23VcKbafG1pLqhidztjw4/89qYNkQMypIJQr3QIhM3onSY2I0FL8pv6uaMaqiFJvbzTlrRUIniZPanfi1X5uBa71qjsb4zIMc9qixdfksr+8PvTh12tyyZT4kVry3xooR2jFnKHLef2dD/0FuWZS2lKaz8f8kn/K3SahUxohYTnSRdoqKyNF9jPNk+50ZBpzz3OJw9B7GTPNYBLBCOX3YMG792/FcPK7g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4907.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 911289cb-1e53-4354-a58c-08df553e3da3
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:16:31.9931
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yLRGdrOx1U05UIyaA1IajrbyIcUyw0sg1aMDBnXln5jeFLKKmr8VwI0XYxR48FrKBBqAnF/bhmMKIOUAPcsq9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997650
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MyBTYWx0ZWRfXxximhxoER2TM
 MWj2abuVnkRv2ZWyLfdmL0mgxwtYWl3V1ocWrqvKN5iSyf5C5266eIaheyEe5hFvPFIfag6I05o
 4edw2k1IvxRVyMcjp/irGkwAkoU84HA=
X-Proofpoint-ORIG-GUID: uiLRcVnHXiBJ-E--QUrPOCim2v8kWj-Q
X-Authority-Analysis: v=2.4 cv=a4ClZkSF c=1 sm=1 tr=0 ts=6b181f52 cx=c_pps
 a=z/rjtr9/JqYX5j7IdmSYkQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=RU6oHL2hPjG9sEymtmgA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MyBTYWx0ZWRfX9nUl1xi/ygoN
 6xueO88uXzz26Qg1oPzQ3I0DNt2xd875pBTEOPcyijwJ3p5rUCxB1GL3vHONV6rkNIugw3fFyre
 CqqW53TQgc4QON9JzZaKAZv1NKwptbh2x/l+ovbTyh1z/dxCClfFOf7PqrBqNepGj4DsY7BRQ0k
 aMoC8FYcbm4XHgYVotfMV4e5VPAfcW7LVq2sm5JbesOKOja/Eav34ymHKnNo16VBLSlcFJ7KHxn
 p9lt5Ey3TtMYdMFv6oUtIX+ArRdlYSZvW3Skz1twjY4Hb/VoTilJfBAus3McFK5i2YCBsGfdV/z
 Twa9uLkb5166DXLv1790vleGVR7TZJ7jssjzn2U/iGP19CNDLnAFB/F7JGBbQ+58X+flqyqPny7
 b43aHhl8KyTVOp+22b1JE7klcCr39Pm2ZhahXcmmYvYaSfwKIkLynDCfbpGxYOxP/9B9mlZ0xWT
 2njDx3RL6v/7vbtP6sA==
X-Proofpoint-GUID: uiLRcVnHXiBJ-E--QUrPOCim2v8kWj-Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 impostorscore=0 clxscore=1011 priorityscore=1501
 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080053

> On Tue, Dec 08, 2026 at 07:15PM, Mark Brown wrote:
> Subject: Re: [PATCH v2 1/2] ASoC: tac5xx2-sdw: add missing 2- byte regist=
ers to tac_sdca_mbq_size()
>>On Tue, Dec 08, 2026 at 06:23:15PM +0530, Niranjan H Y wrote:
>> SDCA Volume (sel=3D0x02), Gain (sel=3D0x0B), HorizontalBalance (sel=3D0x=
12),
>> and VerticalBalance (sel=3D0x13) registers are 2-byte Q7.8 format.
>> tac_sdca_mbq_size() was missing entries for several FU and PPU blocks,
>> causing regmap to treat them as 1-byte.
>
> v1 is already in CI and/or pushed.

Ack. I will drop this in next spin.=20

Regards
Niranjan=20
