Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798680141;
	b=FTXWTUKaa1qRMLdriQV4txYbBPvuqCIFCo6YyCJuaJthI6Esi9nsy/Fm7r8ex4kAa7bb
	 EtmhoUCoy7RjDOtersdEv6rW/nfYdUpIOESetSxwzxiXFOLrPZy0i9ZiK7Yoq4U67tUUZ
	 L6hXhNm6YvaAKpDxtJjjcI4fOqNXmDP2nqR6HgptCnj9BT767zGE90dBKbu+V8ZA0ZUgH
	 okdMpBVgcMZYPgTw+faGDbZhh/ZB97DmPw/BUnKr4VOYZsBncuc6x4pGplx7T7wE3JHj2
	 xs31+YjkJOYFTw85G9YKzz+c4BF9TsoEQTb6+3SWheFYP332tqC5iJrFdEZkDIq/Ssg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680141;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=kSnZV6elAp9JoZoM7Q2JShOvn+3xyCy0Aa4XUlOTah8=;
	b=4zBxUP0763MZBm5cHXQiymp3Yiw3ofp4o2t7eXSzthXFgjkgFmbTmnRN67neJIk+WM7i
	 prO2qRPncRIOithlyf4sWOemrlUdoVDKGDeFt+96Y8vD3ZJuHWTQY9Zj83CxqqSzXIfdJ
	 LBQT7kNN9J99CK7A6hEupmWNe+Q3ybPlYmK5yFhGmUpcHrfxlwgDl773zKQOkOETNeJyC
	 3bkdZ3bA6acL5DywBvbKs//VR1abYct7Qo52dfHpr6vYKACVh7wN6sAVtjXz3zS+e/SFj
	 ZNBVYRMPANUouxVbuywLuH2XJ7LnwdoBGA4KyPw/WewRn1iTpwxfOKc3wWxMpheugKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nFi0zrwd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51B1606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 01:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nFi0zrwd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798680140; x=1830216140;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kSnZV6elAp9JoZoM7Q2JShOvn+3xyCy0Aa4XUlOTah8=;
  b=nFi0zrwdnq94Oy8LARo1liAHgR0nyoSnyjC2dTO9+6whsLJgV/RV1vDZ
   Vrf1Brdtff3aU1hYYWzwwrpRT/SuzZnhIcDzr7pQRQXC+aZ3ZAf3nkAQJ
   qKcP8jv6H3TvRbVDXy2646DMB3xnX+8L8Eez/Dw3XrFCVXPXaB7bB4ne0
   4CugaGQeQ44iIuekDc1aTieQRKEYXyIqIObbt63xAl43WcUgvmnJ5hfcm
   WxO08B5OyB8LAU1AoDaFXRa/ocQxqEfX1bvd5qzlfZGB1/wIurxYvqvAa
   hGe3UlWnNEY30RqgjO//ItllWqlfpH/ab6n74GpFncgkGpjNuTdiNdzR6
   A==;
X-CSE-ConnectionGUID: iaJVGYnYQwOW3fE126TCZQ==
X-CSE-MsgGUID: tC9OMKFRQPmxCZOJlzdCZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7567892"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7567892"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 17:22:19 -0800
X-CSE-ConnectionGUID: NEx/bqynQaWjQ08xP5A7YQ==
X-CSE-MsgGUID: aO8qS5UzTIqyh4mBVzOHPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22450357"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 17:22:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 17:22:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 17:22:18 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.66) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 17:22:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jtNWby9W3reppmHtRvSYgYhDmkV1CEzEnUCZY0PVxudE+ujd14b8cK4b0GEkCwdqi3SDSRjK6jgsnczjxgDyndZh6Gicj1lJ6Q9vTx+UvJYYz1QxR1h0hOCBazJo77j3soYZbu1u8SZ8Im4yVVDL3y4SpGJERw8l4pT+fjM8Eow28++rCXXd94MhsSLVvFu8i6i7ey3kWZdtxr2veMl2Cs+yDX3NyEXnYVIEHrIJbvskByz1npugRc50B63e6mXnAku2QLvhXTLOa57jZv/cw9GOb6/6MSg1iOmQCh0nXw4b9MV96g13U0LIuNUSbSYGAd9klDxtROuCbRqFe0AaAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kSnZV6elAp9JoZoM7Q2JShOvn+3xyCy0Aa4XUlOTah8=;
 b=qzuXGszwv2i+xtNTFXCpAdF5PLE9AkaUefIe6tSBtkR+GBI1cSuUDBFD8eR3Dt3tfwmR5lEBQVRMnsTSAqI7EcaM+3bmJYu8U4ryzhc01HgFLbDohNcZRP1P458hhCSqfNHTkG6r7ZIYC4bqZygUBimD6ZsWQDcdF3nzEAMm5tsv6GN1KZ+SW29BrybiCn0kLINpJqzCkF4fStZK69kOss16aYba71cnb8i1R8816p5W4+ECnMt18c7KTkNIzmVuxRX0pAnCaUHGOB9Jml23+Rke8YuTaDJyov3PzFofyKhKpJenASg7Vtyo/CLrmT2Cu6giJBd3gWpoth+4rK6eVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SA1PR11MB6917.namprd11.prod.outlook.com (2603:10b6:806:2bd::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 01:22:12 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%5]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 01:22:12 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: wu qianyou <qianywu@gmail.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>
CC: Vinod Koul <vkoul@kernel.org>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>
Subject: RE: [BUG] sof_sdw Xiaomi Book Pro 14 TM2424 speakers randomly silent
 - SoundWire link 3 rt721+rt1320 bus clash
Thread-Topic: [BUG] sof_sdw Xiaomi Book Pro 14 TM2424 speakers randomly silent
 - SoundWire link 3 rt721+rt1320 bus clash
Thread-Index: AQHdexUg4bhr1uivVkuKceg/f/B6rrc7XxyAgDqZmQCAAJs7IA==
Date: Thu, 31 Dec 2026 01:22:12 +0000
Message-ID: <SJ2PR11MB842438B241F9FFA7060504AFFF2FA@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <59a8eaf5-d406-4996-8834-e45a8c45516f@gmail.com>
 <a965bf35-5735-4ff4-90f5-9a85edf42a98@linux.dev>
 <CAFJmquBr_pwo2kvmrovjQHkAN2Tbf0GjiubFn_xVk_S5wq6FNQ@mail.gmail.com>
In-Reply-To: <CAFJmquBr_pwo2kvmrovjQHkAN2Tbf0GjiubFn_xVk_S5wq6FNQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SA1PR11MB6917:EE_
x-ms-office365-filtering-correlation-id: ce9ad08d-fb78-47cc-3cbd-08df66dc7f25
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|260925022911599003|38070700021|260925021311599003|260925021911599003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: nZN4DXGebK3Ae5LiAKVIk9+bJhUZlE08FR4iWLOkgtoB62N/qEw5PlGQs+Gb5laFkhH1cuIkEMPTUagZQtDK/WHOezdvVsH+nzXfS9lVrnX6XkkdWe+4KodRHG3QXpfWrg2qLeeQoEhP86XrYF15Yy11yH31DcG/MZmXJ56b8C+uteQbyoYkXqIQ7FshXnsC0KmIaluIObRu68nFFUSJEMQCRvp0oW/0bsEJQpcPFMLE0iOviBYGQvoZgCYhcekLvMnoaMiXnaKfit+W5q3q3ZA1t5LUKzapVgT9IlyOGR/v29tLAYiniYRN1Mcf5LkSKY3D7s9h25zXFrFbif0LHWxIZLhJefpULtUVm8B5I86Y/X1UW5oTJHPpfWhmM15jeE4zVYM5PEPpKCoxrSAKxVUa8BMTlE40ximej6FMfAfRamujLYIFZoYQh3KZif+bibS9jMAXeAw6gdCTssurJ7feXnrKQYOP5e0D25TfoL8ghm5Ai3f9Gdr3GhDtklvM/ewM5Hw1EWNyd2021ubFsWBkzj3UkVMA9bDLeGVqzTdyHxE6n1UEujztzvfOzTiN+EGkMFADJB4RZ1cKzH/iIFnAar6ZFs708yqPFXbFrKrSOlUsgXWvByWG7gax+JQiFBGXik/QuDIRHln3pHn1kP8mtrRFI0NUb6rjRs00QB918iWbhdHTN9IWGZkuw36c
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(260925022911599003)(38070700021)(260925021311599003)(260925021911599003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZGs1OW5NOUM4bnZqdEx6YVNsSjR2T1dTVlFJVWZSUHp2UnhrVS96Nk1SQXVs?=
 =?utf-8?B?akhtSm9RTmhzOXl6T2hjcnJvb2JsdTFDQlNTL0djWVBrQ3hmTzhRZjJEbmRM?=
 =?utf-8?B?dWNDSyt1RnFzVnBybFhMVzNLbVFvQTJnSGc4bGhtRmJheTlta1V5STR6MWt3?=
 =?utf-8?B?cVNwVkVUUE13SW1STmNDY2lQejUvbXNKbVlvdVRwNEJSSlZ5Zm5TNlhZbjhZ?=
 =?utf-8?B?M2F5MHBrRGlSRUc4dG9HTzlUNnpkdTZaZmVtRnVUeHlIRTNWNlFDRkhLMlFq?=
 =?utf-8?B?TDFzN284emp5RDFoNUJmMTN5UXh1QXRYN2crb1dRMWFhRjk1bEpXc2hXVWxp?=
 =?utf-8?B?UWI0Q3JhSm9oZWpWVG5PYXRuSkFhTXZ3T0I4Vm9hdko3VHFPdTR0MFdqL1do?=
 =?utf-8?B?b1dmeDdzbGIyTE1MNDFqUVdadG9lYVBLUHpadVFFajdEeXp5dnJKc2UwN0lX?=
 =?utf-8?B?cEVpbUFIbzdUVEgva0gydno1ZG5KUkhreWxONUowTUNrdnJtd3crQUtwRkZ3?=
 =?utf-8?B?d2RCSjZ6bEVWeXhScFdLdzlYVU5yNjMxSTlzaXFGSGM5MHhGL1NiRFZVT0pw?=
 =?utf-8?B?ang4QmQ3V1dvS3ZvajNHRFNDNFE1eUlyMUdHTVdaWUwrdUZCSkw1M2tNR3Zn?=
 =?utf-8?B?Y2wyMlNNRzlBU3NCcDJ1bXV4MHkyYnBMVWJRcm1NRGluVjRUTVNTR2ljbFNw?=
 =?utf-8?B?RjAveGpDNjRmS0t0bjJ1MU9sZzVyelpDdmdmYmFUd3g1V2pER3ZoZjJsZ0Ru?=
 =?utf-8?B?Ykt4ZkgrR3pUbXpFbUlsNjdKV1VndTBacFpmNklRT1RmVGNlQXpLYmNScE1q?=
 =?utf-8?B?MzBpcUlJcWR2Mk1NQ0lVWTNXWVR2QVdEOFpldGEwSUJ3NkUvdVpCOWhLdEtp?=
 =?utf-8?B?akFldTdjOWVpVVUxN3JvZXlwK3dQOGEwbTFNcHlHWXV3dkNxa0ZqdnlPQUMy?=
 =?utf-8?B?OWdramhCNVU3RVI1eFVhaC9lWE8vUTdISWxNK2lBTEI1amFrWWZlSVhCYSt4?=
 =?utf-8?B?bTA2K2xJYkZxd0gybjdkOHFoT3hMUjBEMTB1VnNDMzFXQ1VHWm1CQkhSdXkx?=
 =?utf-8?B?UDNNTDY4eUtteHk3dEhTQWFzaTBZK1VuNWFVQmFnTTNjWW9iUHNncDh0VDdE?=
 =?utf-8?B?blVPanBlMSthZ1pKMUIrZTdzQmw1eEhqMXp6WVlQQkJXSzI3WW1rSVpVT0Jm?=
 =?utf-8?B?TTk5bGpiNHRhY3llSFRjNHduNVhBb2diL3QvZDVSWlYrT1IxTnVGVStKMXMx?=
 =?utf-8?B?WW5XZWZXZUMreUo5enVtdFcvOExoeGZRaTJPYk4vTkVsdVJ1SDV2b204VE5q?=
 =?utf-8?B?SmxxekhKdGlhTmt2U0ZoWkRWczFOTTVzS0lyRmF6YnhGUS9wRStqSWJxMVdq?=
 =?utf-8?B?TGxpd0Yyc3ZQSkJXSUU4ZUJ4ekxObkl0YU5aYUgwKy9EN1NlNGIwMlJPb3Ba?=
 =?utf-8?B?T3N3M2U4RERzQUdzRmtaWTVxQk5hdXB0SWd5Y0NhU29aRVZVQlk1bE5hY2tx?=
 =?utf-8?B?ZHI2QXZ5NTJnMTBvT2VMSkJUUGZvS29JRjY4U3F4OGw0Rk1CZkZmRDJqUHNY?=
 =?utf-8?B?eUthTWVKVlN3UmMvaWFSRHp5MElNUmg3M1JMeG5GMnEvY3F6dzdaR0tmVFhF?=
 =?utf-8?B?L0hENTlnbzAwMVdlU0NoRmQwM0ZJMnJ1eE5JcmpVMUNhVGRuZXhqTW80QWZI?=
 =?utf-8?B?SDZUVDJsWjh3VDM2TkowcGxhYXdINGRpUjczVEgya1lpdW9yb3lNTk9HT2lC?=
 =?utf-8?B?Kzh3NmFkWkFvMitNdndramM5TlBMMVViTVlHVlBWcVRTQS8rU2tFY2VxSGEx?=
 =?utf-8?B?STdKTmNEcjNXOC93enRHSEVuWkJJUmtMZ05SL2pDN1FOR1pYUWd3eWUrVU1K?=
 =?utf-8?B?VDFMeDJmRHljWUlHSnViZTNMeURyVWdCTndVeWRLT29Zc0grZHhjbUZKVElY?=
 =?utf-8?B?Y1NtbllHcnNRZHpwRTlNdDYvVkMxZHJ0TjZyUkFyckxMRTRpQmlJNktoRzEx?=
 =?utf-8?B?N2hwU1YwVmI2YWhWd09BaitDUFNTSStQVWJwUDNYZUorS081WVlhTW9wWFd4?=
 =?utf-8?B?eHJBQ0E4QndnRnFucWRNTlUzak5tNkJZVlRWTjk1THVaSzZPSGRTOVBnTStU?=
 =?utf-8?B?Rms2ZDBUcEkyWGRyMXNRQ3FHK1VJL0hMbTRTUklXdGFEWXd5cDlrdVpvRkRF?=
 =?utf-8?B?T1pkZU95TWc5STd1Z1BJSVNXbXdsK3gyUzQxWmZWeXpNMHE3bFV1aWFid1Vn?=
 =?utf-8?B?dGdjb1o1MzJ3azNsTnErcEVxR1BjNm1qMUJGNGpudTU1dmcwWjlyaGxEalZU?=
 =?utf-8?Q?HF2cHAfvjYd+8Je8Ac?=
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
X-Exchange-RoutingPolicyChecked: i1dh2ZQyo2JY0GiPB7IgosY4OySQzENccRxVMolcfJaa+/p3OdXFUH2jkWHknYlern85gU74Lg9TYd92fbKUPvLHry/VvpfHB9qTzrsMm0ohATWIlYPOUFvGxtH2ShZK7KTkWUcZfEXfUTzTh6ctN1xRdRR+zR84aVa4hASD/ykNbEOrbynNeFjyAVka3/w1UeidhRCy0f3CqzYVuBMIKQDyACVZvUwWrxjZXQQDdCEkpRGdhk4I9Kf/BIV2oln7SaL4ks8pr/ljn0WZ6f5OttfOWTsX8gyecfwHrjnQuVxuuLbqA3x9X3QsQjlrDvkHpuO6wrEi2+y3g7Rz3OM8Jw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce9ad08d-fb78-47cc-3cbd-08df66dc7f25
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:22:12.1628
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Uf/VQQrUcqAMcbq9zEAxDzqr19UvH8app3PgNNNGR9IUtAe4LGRroQh+liphwu9OpDtu5RzsM4Ct6j4s/0zlCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6917
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogd3UgcWlhbnlvdSA8cWlh
bnl3dUBnbWFpbC5jb20+DQo+IFNlbnQ6IFRodXJzZGF5LCBEZWNlbWJlciAzMSwgMjAyNiAxMjow
NCBBTQ0KPiBUbzogQmFyZCBMaWFvIDx5dW5nLWNodWFuLmxpYW9AbGludXguaW50ZWwuY29tPjsg
UGllcnJlLUxvdWlzIEJvc3NhcnQgPHBpZXJyZS0NCj4gbG91aXMuYm9zc2FydEBsaW51eC5kZXY+
DQo+IENjOiBWaW5vZCBLb3VsIDx2a291bEBrZXJuZWwub3JnPjsgbGludXgtc291bmRAdmdlci5r
ZXJuZWwub3JnDQo+IFN1YmplY3Q6IFJlOiBbQlVHXSBzb2Zfc2R3IFhpYW9taSBCb29rIFBybyAx
NCBUTTI0MjQgc3BlYWtlcnMgcmFuZG9tbHkgc2lsZW50DQo+IC0gU291bmRXaXJlIGxpbmsgMyBy
dDcyMStydDEzMjAgYnVzIGNsYXNoDQo+IA0KPiBIaSBCYXJkLCBQaWVycmUtTG91aXMsIFZpbm9k
LCBhbmQgbGludXgtc291bmQsDQo+IA0KPiBGb2xsb3dpbmcgdXAgb24gdGhpcyB0aHJlYWQgYW5k
IHRoZXNvZnByb2plY3QvbGludXgjNjA1NSB3aXRoIG11bHRpLWRheQ0KPiB0ZXN0IHJlc3VsdHMg
Zm9yIEludGVsIFNvdW5kV2lyZSBQUiAjNjEwNCAoYWx3YXlzIHNldHRpbmcgQUNUTUNUTC5DTERF
DQo+IGFuZCBDTFNTIG9uIEFDRTMueCspIG9uIHRoZSBYaWFvbWkgQm9vayBQcm8gMTQgMjAyNiAo
RE1JIGJvYXJkIFRNMjQyNCwNCj4gUGFudGhlciBMYWtlLCBCSU9TIFhNQVBUNEIwUDBBMEEsIExp
bmsgMyA9IFJUNzIxLVNEQ0EgKyBSVDEzMjAtU0RDQSkuDQo+IA0KPiBTdW1tYXJ5DQo+IC0tLS0t
LS0NCj4gUFIgIzYxMDQgKEFDVE1DVEwgPSAweDkxN2QpIGVsaW1pbmF0ZXMgdGhlIEFDLW1vZGUg
YnVzIGNsYXNoZXMgd2Ugc2F3IG9uDQo+IHN0b2NrIExpbnV4ICgweDExN2QpLCBidXQgTGluayAz
IHN0aWxsIGhpdHMgZnJlcXVlbnQgY29udHJvbC9kYXRhIHdvcmQNCj4gYnVzIGNsYXNoZXMgYW5k
IHBhcml0eSBlcnJvcnMgb24gQmF0dGVyeSBkdXJpbmcgYWN0aXZlIHNwZWFrZXIgcGxheWJhY2su
DQo+IEJ5IGNvbnRyYXN0LCBrZWVwaW5nIERBQ1RRRSBjbGVhcmVkIChBQ1RNQ1RMID0gMHgxMTdj
LCBtYXRjaGluZyB0aGUNCj4gYXBwcm9hY2ggaW4gdGhlc29mcHJvamVjdC9saW51eCM2MDU2IGZv
ciBIUCBPbW5pQm9vayBVbHRyYSAxNCAvIDhFQjQpDQo+IHJhbiA1LjcgY29uc2VjdXRpdmUgZGF5
cyB3aXRoIHplcm8gY2xhc2hlcyBvciBwYXJpdHkgZXJyb3JzLg0KPiANCj4gRW52aXJvbm1lbnQN
Cj4gLS0tLS0tLS0tLS0NCj4gICBNYWNoaW5lICAgICAgICA6IFhJQU9NSSBYaWFvbWkgQm9vayBQ
cm8gMTQsIGJvYXJkIFRNMjQyNCAoVjE0RTEpDQo+ICAgU0tVIC8gQklPUyAgICAgOiBUTTI0MjQt
NzcwNzkgLyBYTUFQVDRCMFAwQTBBICgwNi8xNy8yMDI2KQ0KPiAgIENQVSAvIEF1ZGlvICAgIDog
SW50ZWwgQ29yZSBVbHRyYSBYNyAzNThIIChQVEwpLCBQQ0kgODA4NjplNDI4DQo+ICAgTGluayAz
IFNsYXZlcyAgOiBzZHc6MDozOjAyNWQ6MDcyMTowMSAoUlQ3MjEtU0RDQSwgU2xhdmUgNikNCj4g
ICAgICAgICAgICAgICAgICAgIHNkdzowOjM6MDI1ZDoxMzIwOjAxIChSVDEzMjAtU0RDQSwgU2xh
dmUgMSkNCj4gICBLZXJuZWwgICAgICAgICA6IDcuNC4wLTYtY2FjaHlvcyArIGV4YWN0IFBSICM2
MTA0IGFwcGxpZWQgdG8NCj4gICAgICAgICAgICAgICAgICAgIHNvdW5kd2lyZS1pbnRlbCBhbmQg
c25kLXNvZi1pbnRlbC1oZGEtZ2VuZXJpYw0KPiAgIEZpcm13YXJlIC8gVUNNIDogc29mLWZpcm13
YXJlIDIwMjYuMDkuMi0xIChBRFNQRlcgMi4xNS4wLjEpLA0KPiAgICAgICAgICAgICAgICAgICAg
YWxzYS11Y20tY29uZiAxLjIuMTYuMS0xDQo+ICAgVXNlcnNwYWNlICAgICAgOiBQaXBlV2lyZSAx
LjYuMTIsIFdpcmVQbHVtYmVyIDAuNS4yMQ0KPiANCj4gQ29tcGFyaXNvbiBvbiBUTTI0MjQgTGlu
ayAzDQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiBQcmUtaW5pdCBBQ1RNQ1RMIGlz
IDB4MDAzYS4gQklPUyBfRFNEIHByb2dyYW1zIHRoZSBleGFjdCBzYW1lIHRpbWluZw0KPiBmaWVs
ZHMgYXMgSFAgT21uaUJvb2sgVWx0cmEgMTQgKDhFQjQpIGluICM2MDU2LyM2MTA0Og0KPiAgIENM
RFM9MiwgQ0xTUz0xLCBET0FJUz0zLCBET0FJU0U9MSwgRE9EUz0wLCBET0RTRT0xLCBET0RTRTI9
MSwNCj4gICBET0FJU0UyPTAsIENMREU9MCAtPiBzdG9jayAweDExN2QuDQo+IA0KPiAxKSBTdG9j
ayBMaW51eCAoQUNUTUNUTCA9IDB4MTE3ZDogQ0xERT0wLCBEQUNUUUU9MSkNCj4gICAgV2luZG93
IDogRGVjIDI1IDEwOjI2IC0gRGVjIDI4IDE4OjE2ICh+My4zIGRheXMsIDcuNC4wLTMvNy40LjAt
NikNCj4gICAgUmVzdWx0IDogNDkga2VybmVsIGNsYXNoL3Bhcml0eSBsaW5lcyAoMzQgQUMsIDE1
IEJhdHRlcnkpLA0KPiAgICAgICAgICAgICAyMSB1c2Vyc3BhY2UgYnVzLXJlc2V0IHJlY292ZXJp
ZXMuDQo+IA0KPiAyKSBQUiAjNjEwNCAoQUNUTUNUTCA9IDB4OTE3ZDogQ0xERT0xLCBDTFNTPTEs
IERBQ1RRRT0xKQ0KPiAgICBXaW5kb3cgOiBEZWMgMjggMTg6MTcgLSBEZWMgMzAgMjM6NTUgKH41
My42IGhvdXJzLCA3LjQuMC02LA0KPiAgICAgICAgICAgICBzaW5nbGUgYm9vdCwgMTIgczJpZGxl
IGN5Y2xlcykNCj4gICAgVmVyaWZpZWQgbGl2ZTogaW50ZWwtcmVnaXN0ZXJzIHJlYWQgVlMgSU9D
VEwgPSAweDQsIEFDVE1DVEwgPSAweDkxN2QNCj4gICAgICAgICAgICAgYm90aCBhZnRlciBsb2Fk
aW5nIGFuZCBvbiBCYXR0ZXJ5IChBRFAxL29ubGluZT0wKSBhdA0KPiAgICAgICAgICAgICAyMDI2
LTEyLTMwIDIzOjUzOjIyIENTVCwgMTQgc2Vjb25kcyBiZWZvcmUgYSBjb250cm9sK2RhdGENCj4g
ICAgICAgICAgICAgd29yZCBidXMgY2xhc2ggYXQgMjM6NTM6MzYuDQo+ICAgIFJlc3VsdCA6DQo+
ICAgICAgLSBBQyAgICAgIDogMCBjbGFzaGVzDQo+ICAgICAgLSBCYXR0ZXJ5IDogNDEga2VybmVs
IGVycm9yIGxpbmVzIC8gMjAgYnVzLXJlc2V0IHJlY292ZXJpZXMgZHVyaW5nDQo+ICAgICAgICAg
ICAgICAgICAgYWN0aXZlIHNwZWFrZXIgcGxheWJhY2sgKHBjbTJwIFJVTk5JTkcpOg0KPiAgICAg
ICAgICAgICAgICAgICogMjh4IEJ1cyBjbGFzaCBmb3IgY29udHJvbCB3b3JkDQo+ICAgICAgICAg
ICAgICAgICAgKiAgOHggQnVzIGNsYXNoIGZvciBkYXRhIHdvcmQNCj4gICAgICAgICAgICAgICAg
ICAqICAyeCBzb3VuZHdpcmVfaW50ZWwubGluay4zOiBQYXJpdHkgZXJyb3INCj4gICAgICAgICAg
ICAgICAgICAqICAzeCBydDcyMS1zZGNhIHNkdzowOjM6MDI1ZDowNzIxOjAxOiBQYXJpdHkgZXJy
b3INCj4gICAgICAgICAgICAgICAgICAoRGVjIDI5IDIyOjQyLTIzOjQzOiAzNyBsaW5lczsgRGVj
IDMwIDIzOjUxLTIzOjU0OiA0KQ0KPiANCj4gMykgTG9jYWwgbm9fZGFjdHFlIERNSSBxdWlyayAo
QUNUTUNUTCA9IDB4MTE3YzogQ0xERT0wLCBEQUNUUUU9MCkNCj4gICAgV2luZG93IDogRGVjIDE5
IDE2OjUzIC0gRGVjIDI1IDEwOjI1ICg1LjcgY29uc2VjdXRpdmUgZGF5cywgNy4zLjktMSkNCj4g
ICAgUmVzdWx0IDogMCBjbGFzaGVzLCAwIHBhcml0eSBlcnJvcnMsIDAgcmVjb3ZlcmllcyBhY3Jv
c3MgQUMsIEJhdHRlcnksDQo+ICAgICAgICAgICAgIHJ1bnRpbWUgUE0sIHMyaWRsZSwgYW5kIHJl
Ym9vdHMuDQo+IA0KPiBBbmFseXNpcyAmIE5leHQgU3RlcHMNCj4gLS0tLS0tLS0tLS0tLS0tLS0t
LS0tDQo+IFRoaXMgYWxpZ25zIHdpdGggQmFyZCdzIGFuYWx5c2lzIG9uIFBSICM2MTA0IGZvciBI
UCA4RUI0OiBDTERFPTEgZml4ZXMNCj4gUlggY2xvY2stbG9vcGJhY2sgc2FtcGxpbmcgKGNsZWFy
aW5nIHRoZSBBQyBjbGFzaGVzIG9uIFRNMjQyNCksIHdoZXJlYXMNCj4gREFDVFFFPTEgY29udGlu
dWVzIHRvIGFwcGx5IHRoZSBCSU9TIFRYIGRhdGEtb3V0IHRpbWluZyBxdWFsaWZpZXJzDQo+IChE
T0FJUy9ET0RTKSB0aGF0IHJlbWFpbiB1bnN0YWJsZSBvbiBCYXR0ZXJ5IGZvciBUTTI0MjQgTGlu
ayAzLg0KPiANCj4gRnVsbCBsb2dzLCBsaXZlIGFjdGl2ZSAweDkxN2QgaW50ZWwvY2Rucy9zbGF2
ZSByZWdpc3RlciBkdW1wcywgYWxsIDIwDQo+IGNsYXNoIHNuYXBzaG90cywgYW5kIGEgcHJvcG9z
ZWQgRE1JIHF1aXJrIHBhdGNoIChtYXRjaGluZyAjNjA1NikgYXJlDQo+IGFyY2hpdmVkIGhlcmU6
DQo+ICAgR2lzdCAgIDoNCj4gaHR0cHM6Ly9naXN0LmdpdGh1Yi5jb20vcWlhbnlvdXd1L2I0ZDYx
ZTIzMmNlZjRkMzA4NDI3ZDg5OGJhZWQ4ZWM4DQo+ICAgSXNzdWUgIDogaHR0cHM6Ly9naXRodWIu
Y29tL3RoZXNvZnByb2plY3QvbGludXgvaXNzdWVzLzYwNTUjaXNzdWVjb21tZW50LQ0KPiA4MjI2
Njg5ODU2DQo+IA0KPiBXb3VsZCB5b3UgcHJlZmVyIGFkZGluZyBYSUFPTUkgLyBUTTI0MjQgKExp
bmsgMywgQklUKDMpKSBhbG9uZ3NpZGUgSFANCj4gOEVCNCBpbiBpbnRlbF9ub19kYWN0cWVfcXVp
cmtfdGFibGUgKHJlc3VsdGluZyBpbiBBQ1RNQ1RMID0gMHg5MTdjIG9uY2UNCj4gIzYxMDQgbGFu
ZHMpPyBJIGNhbiB0ZXN0IHRoZSBjb21iaW5lZCAweDkxN2MgKCM2MTA0ICsgbm9fZGFjdHFlKSBz
ZXR1cA0KPiBhY3Jvc3MgQUMvQmF0dGVyeS9zMmlkbGUgbmV4dCBhbmQgc2VuZCBhIGZvcm1hbCBw
YXRjaC4NCg0KWWVzLCBwbGVhc2UgdGVzdCAweDkxN2MgZmlyc3QuDQoNClRoZXNlIGFyZSB0d28g
c2VwYXJhdGUgaXNzdWVzOg0KDQotICM2MTA0IChDTERFPTEpIGZpeGVzIHRoZSBSWCBzaWRlLiBJ
dCBlbmFibGVzIHRoZSBjbG9jayBsb29wYmFjaw0KICBkZWxheSBzbyB0aGUgbWFuYWdlciBzYW1w
bGVzIHRoZSBpbmNvbWluZyBkYXRhIGNvcnJlY3RseS4gDQoNCi0gREFDVFFFIGlzIGFib3V0IHRo
ZSBUWCBzaWRlLiBXaXRoIERBQ1RRRT0xIHRoZSBCSU9TIGRhdGEtb3V0IHRpbWluZw0KICBxdWFs
aWZpZXJzIChET0FJUy9ET0RTKSBhcmUgYXBwbGllZCB0byB0aGUgZGF0YSBkcml2ZW4gYnkgdGhl
DQogIG1hbmFnZXIsIGFuZCB0aG9zZSBzZXR0aW5ncyBkb24ndCBzZWVtIHRvIGJlIHN0YWJsZSBv
biBUTTI0MjQgbGluayAzDQogIG9uIGJhdHRlcnkuIENsZWFyaW5nIERBQ1RRRSBhdm9pZHMgdGhh
dC4NCg0KSWYgMHg5MTdjIHJ1bnMgY2xlYW4gb24gQUMsIGJhdHRlcnksIHJ1bnRpbWUgUE0gYW5k
IHMyaWRsZSBmb3IgYSBmZXcNCmRheXMsIHBsZWFzZSBsZWF2ZSBhIGNvbW1lbnQgb24gdGhlc29m
cHJvamVjdC9saW51eCM2MDU2IHdpdGggdGhlDQpUTTI0MjQgRE1JIGluZm8gKGxpbmsgMykgYW5k
IHlvdXIgdGVzdCByZXN1bHRzLg0KDQo+IA0KPiBUaGFua3MsDQo+IFFpYW55b3UgV3UNCg0K
