Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797822342;
	b=dSZdYId0R5EaobUYtG9yOqeSptvpwtJsVoqL/abFQEeVfEaC9ll72ZSuLhcZ9cqsl0vE
	 1XnAFOr25k+a22QCl3ej4mfP8qRop403VJaMtyujjfBpTbAqxuyEb2ggtP+W6FbgR1cSr
	 h0pYQX76R28UqrfrbEbRDD/Vd38/iCZFK7ISuSQgv8uYY08fPfUdCUlq/BUh5H3RVXvRL
	 M7unPFThhBs3iOGruOIyBtQXn/24lKxT2r/cfJA+y87FfZuwRiOtKUVezcWTUiU9/p2pL
	 e8I2uNL5VWESQH7xEIYFpOZS9LyXZoIry9HXIzbNYkZG5tdeXhKD1J758O6bie4m51g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=2T2rVFtNl69bQYFnpH1oG11oSKWsuJS1h7BTkEQUhSo=;
	b=VMc4zCX7f34tUrPLp7GLTppioL2QY3ncK/MZMKz5dy56ply56R5ObV+qv8kV+CRZHY3K
	 GbhMVh51zagTSXt0zhadYNR6wi59SiVyeP14/XR3C+fwaDQ7Lmy9FOmSVvpQkNQWbwjq2
	 6F241F73Hgat6/z+0nRd5hfUAPq4n5b0TokghH1ZoGuf90l/nHF7giK7lez8oCOYocWFB
	 lQgfg7mkUSQiJ7sqrztmWUnRO9COHO9q1McK1QFdiYp+rylSDR8coe9togJ4cikIFHjZN
	 vSh46PRLBs0Cw3l7wWPz2UduOIRTA0Rd9sUvn5UskUUnGCQlXO6JmZWV9IkzIagevbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYG4CShY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B282606A31A;
	Mon, 21 Dec 2026 03:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B282606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYG4CShY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822342; x=1829358342;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2T2rVFtNl69bQYFnpH1oG11oSKWsuJS1h7BTkEQUhSo=;
  b=IYG4CShYe8VkHj9cklQbuTIEggT2Sv7o30mNfzCIbHrQN7whzuz8ZYB/
   dipXgvBpQfIGGwXWsvUS/soXpxoqk1ANezc7Wyhh++H3lVhu6AeVHReo6
   owdRgkFAYcm/LiTH/GEvlq1d4kbFOFpy2uMZ6UWq1ziGENyDA53vPTHsK
   GZjRBcUQddz8vPXCfoOmokSRAevpGKFnFwwiAvuxVMzClYNC6y+OobrsY
   p7b+x0lpH3N3bMwnhwyzBGmsiRc+uGWLmnqVVxOFmfWOFkIGmslqgiRaI
   4uV0b+LZ64dbcrg9CdNJ4/Tysbk/7tUv64MPXfCkyCH9I3fq1pLFH/fBF
   A==;
X-CSE-ConnectionGUID: xIdwQgWpQWGFqj3MOJ5VKg==
X-CSE-MsgGUID: em2eEtZWRWSAUBxcereGuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6782250"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6782250"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:05:41 -0800
X-CSE-ConnectionGUID: VYxUdBQJSYS7zXn5cIeUrA==
X-CSE-MsgGUID: TypXvXFpRhC8DVerUY0jbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18728112"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:05:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:05:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 19:05:40 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:05:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kRaC97aGUocfkKQox01g2/m6xUL6F8zU4Z6MuUs/bCyMbomjGOG3Rq4HVixphFSWqyNjiv0fU3mSLXtc3bvNGk2WU8ejEODtArLY9g0H0xZVPCxZ/rJ0mQ2KkE/R0nJ/2LgN4ClkPh/LOOdoljgsqdpx+sEgemJ6gmBuIBy9fPsrtJSYyj/Wq+iFNzVJzR8IMrS8ApTzombNirUKjkY59V23xVorKPDK9ylXGO8ae5L8kBSIb1c6CaJQYR6HnFyv6c+Gu5vsS4wjvNqzWFJADGBVItYD8MaWP5xvtwaV15xqxvD6t+loJBcdTLjeplaw6FsKVFThJwdOBBBEjEeAlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2T2rVFtNl69bQYFnpH1oG11oSKWsuJS1h7BTkEQUhSo=;
 b=g8uFSbjr0uVAxPOE3oQVCN+cpK1NQTxPlSXOIuzjpo93PRj0gy/OnRm5vn1p16Zc8Kx9MYOVl3vsNsi7/LlmO0Fy7xEGjCTJ8V4i0brBB1kEvcYpja737fK+ed9HJitUsI0lOV6hfTPQxo8D0lMWWAyjipOb+wAR2dCS/TxazohjdItk865pat8tfE9R5Ct1kFTRBfMqp9B4V4qxgnFLhDkSACrl296eWP3USC3R50J3U1fLbpM1L8dJrWTfXobEaPRgdaB5DrKrvdwM3d0l3FS/qeJ6Vqquj7gR8mAULe6KoH10EzHY9KrIF+NUqyHQsVsN+FwJpNp6j/huObtxIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by IA1PR11MB6076.namprd11.prod.outlook.com (2603:10b6:208:3d4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:05:34 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:05:34 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, "Mukunda,Vijendar"
	<vijendar.mukunda@amd.com>, "vkoul@kernel.org" <vkoul@kernel.org>,
	"yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>
CC: "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
	"venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
	"Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
	"Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>, "Poojitha.N@amd.com"
	<Poojitha.N@amd.com>, "Harsora, Deep" <deep.harsora@dell.com>,
	"Richard.Gong@amd.com" <Richard.Gong@amd.com>, "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
Thread-Topic: [PATCH v3 08/11] soundwire: generic_bandwidth_allocation: fix
 hwidth for skipped block offset
Thread-Index: AQHdjhhhVfKprIA93U6q1VEQLTLF8bdhSnwAgAAdKwCAAG70gIAASmbwgABhMYCAAATqgIAAGa4wgAAUIQCABB6psA==
Date: Mon, 21 Dec 2026 03:05:34 +0000
Message-ID: <SJ2PR11MB8424B458972DA1AE5CCCF770FF592@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-9-Vijendar.Mukunda@amd.com>
 <92ca95cb-443b-474d-8e33-af6304edb092@linux.dev>
 <c3af39ca-3f35-41da-a5fd-953ca0900f6a@amd.com>
 <4d735202-e3a2-4363-a354-2bf756bf3f77@linux.dev>
 <SJ2PR11MB8424BF1EB20D51DA9AD64EFAFF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <466c3d87-e049-4696-ad5a-acb5b42e782b@amd.com>
 <ff3ebf80-0e58-4aba-96d2-c8fbd3705808@linux.dev>
 <SJ2PR11MB842455D98D50E59DC7693E64FF5C2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <5cdc08aa-fd1f-428a-b0b9-161209969c7f@linux.dev>
In-Reply-To: <5cdc08aa-fd1f-428a-b0b9-161209969c7f@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|IA1PR11MB6076:EE_
x-ms-office365-filtering-correlation-id: 5c4cbaa3-d7f3-4552-a54b-08df5f0f47e6
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|10067099003|6133799003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|56012099006|38070700021|11063799006|4143699003|22082099003|18002099003;
x-microsoft-antispam-message-info: E3r3QVAakjGuPCaxtwY4TIpLTyRKsOOvD1KImda6pruFK70MljPaLmvitCDdStlSks3JpBVXPNfb4+wcaMYUKA7KkzLTyFlKOhzJdhE//10s3KeY+9Xa8Rc5LMVm8LQGUBFKSCRN+U4XpQT1tf8wtENmTiycsqmAj6sHbTXIRXJJTfPjHQTSKo1HEkfw1IsdznE7dP4Lla8IpdQ8tmnTkVxfhQ/4Sih4gjb330KWpYcAP85p9DKko7wU+q9GP4w3rcG04Oz8Dp77McsPkimqMS4fIVhGjyXLV4jz4j0T7YTOROZuOJCl8J+cbRWfNHhKB22YG0JQHvodiMhbdu9pJclomFM4j9G8w5o5ChT6Uqv7F1YRlg+1pIQKW+xbF5/M+aSjgEJAEdLIQ7rZo3NDnRl7fUeIMylKTBQhI1OBCZvR7x8sn9i6muFHZ2S/AtvnlVuiCnGwAxcsCFAcAMq0ASEuENR9RcA+ID/1twsFYepckE5wuLrX/kzjcOQICYdGGyntNf5Vs4Fk9RwTWjoHTG5ZVqoUgrB+jUFRFvGRPTop993CSZ5xn79P3V8EJTnn/zj2wAjIpFpFPdaJcZzOkXw0/KM2C7fdgKiQ0CNBExjnEeUzltRgkwLzWawwdtERrgRW8yH/f1NE1/hdw8CuIel2mXucho/OiAxToILYeEvsLIRUzXfswfo7dmEbHXupOK8E6r6W+d0zXG7d8YqclUJMLeJRjd/3ZbMeSL3giLw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(10067099003)(6133799003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(38070700021)(11063799006)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXV5eE9oMjhCcllOTXUrL1dQZ00vRWtZaHpBUWtYbGhaclZKR21JbEF0OURt?=
 =?utf-8?B?aVoxWjQrRk55dWpWMnAzWko0aDhFREo4NmZST294aGVXRllGaGtiemhWbFZT?=
 =?utf-8?B?RUxMSHQ3S09XTVY2eWdtOThIZERYeEFUZnNnYXJ0bFM5SlBJcnBqT1hMNzBC?=
 =?utf-8?B?WDJtQU1jem9kNGorM1JNNlRQUTVzWTdFOUVhVWRNOHBpZDNOdzhJQ29xd0VV?=
 =?utf-8?B?RVJwMmxwMnQ3cGZVRy9GM1J0VWlmbUJxNkJPMWtmRjVjR1NRcWQ4WE5OS25O?=
 =?utf-8?B?ZFFHWEtqcHhpVTdiRFpaNXkzTXdpQUFkZjYzQkVndW9BR0lWc3VLdHBMVDNV?=
 =?utf-8?B?VW5HSXVVRjNrOHpsMldLeUhrNE5pLy9zYmREZWo0N1lCakpQZm9XM25UU3Ru?=
 =?utf-8?B?U04zNlY5bGFQOTIzbWwzcVZsMHZHRTJQZk5QUEp4M2JqY2xndUg1K1psWHBk?=
 =?utf-8?B?eVl3M3VtZHUwV0ZRRjJDUjhjdkE1am1rU1BQSStPTENSUW9qT0dRQzNpYnk1?=
 =?utf-8?B?OTczQ01XNVZSUFdMR2pxRDVKSVJwakNFMjBmb3ZoZXJ4NjJnRWMxWUwyM0ZL?=
 =?utf-8?B?Z2l4OEN4Z1gxbU4xZHBIbkkrSFhva3VndzAveFhCcjU5TTduNTdzSEZhUXJI?=
 =?utf-8?B?K2F6SlFXNEdyemNWcWpLYjg5UDNiVFp3dXcrQitVUldOQ1FDQVVIdUp1SGxV?=
 =?utf-8?B?cGswSWcwQTNmVmFTamNONVlUeW82YkJ5UStDdWdxdjdjWjhjMEZqbmhsdXl1?=
 =?utf-8?B?dkg0Z1F0MjFiZUU3bjdwR2E4Z1YvUUtFb2RmZU9Cd3g2SzVyM2hRbm8yVXc1?=
 =?utf-8?B?MDFDZk5VcXRabmZiZndYOTNCNUNXajhjMlJuTHh0UUNuZGwwRlNOQVRyeHhx?=
 =?utf-8?B?L0tNVWVTQUdqck9lVlZKT2pLWG5WQy9aQnJ4ZXZ5cWJNZThZTVV1SHYzcDl2?=
 =?utf-8?B?emk3dW85V0FlNG5xMGs1bWw0REY2VkNvZWxtTHIrc3FKY1JxT3d4TEt0NFd4?=
 =?utf-8?B?NnUyRUIxUjNVaWhZbkx5cVhRYmtoTzJCUlF1bms3Z2tuNks0OEhOY1F6dUF5?=
 =?utf-8?B?T1hsTGZYcmZLTVhtcWlsNEVoU3EvVFluV2F1ZVhTMXNWbE1tbm5pVXJ6akZD?=
 =?utf-8?B?bTlkVHZrVTlDWmxWa3hCSVVDSzlKRGJMK25EYWgxd0t3dWx6emE1UXg1dVUr?=
 =?utf-8?B?ODFQdHdsTTNOL0swVnZxVFRTbEtWSmMzU0huZTljYzRabys3YjY4a05GcFlD?=
 =?utf-8?B?L2pZNGtoN2Y1T0RFY25mbmhTajI4Wkg1emZoN21peXhMeEFhVU9ZMU9WMTNo?=
 =?utf-8?B?YU8rdXEyY2pUOUg0L1ZNTHhtaDR0VU9XcDVNZWoxRGphcHdxSjJ5cGphdTB3?=
 =?utf-8?B?U2w0MWNLTGt5bm1nYmJSWC9YdUhoNnRjQmtkZDllOGUza2ozL0JpRHNZR3Az?=
 =?utf-8?B?dWNNSVV5SGpVQy82YUtHLzA0c2VuRTIrMVFXMnJRWm9ZbXMxajJmTVVlVEdB?=
 =?utf-8?B?eVRqdEtUcXh0VG12empmalU0RDRSRjB3YzJBTytScXBRS2VBSEpmWG1HdFZL?=
 =?utf-8?B?M1NjVytQNkNzRmg0VURheVpUaHVyV0ZQa1lKS2FKWnBiRjh4VE9hR1Vmdzc5?=
 =?utf-8?B?WkxGdUxpYzJTa21mQy9jTjF6WFpWZlBpRmgwNi9XOEZmSGJGYVVGWGhOK01Y?=
 =?utf-8?B?R2Y5b1k3SmZPVWdyMXFyRytFeXlFUjBsRHU2eE5kdGNKNEhDWGMzZkMrYlhy?=
 =?utf-8?B?MnYvZStpTXVXQ2JuZmljS2tGQWMwNTB3RUZxV25ZK3E2Y0ZUMkxzYzRIVkNX?=
 =?utf-8?B?WXJMZXBtUlRlSTJOMUFTUWhMWGI4aWJrNUMrQWxoaFM5MVY3bW5xbDkyTnJt?=
 =?utf-8?B?L0o2dGZ6blIwZFpkalJDTW96OElvcWpMOXdpVHgxUm5aYnhNNVM5bTdLRWtp?=
 =?utf-8?B?TGcrenVhelVDTnVQV2oyaTIzMUViNmNhcHJuYzNTSjZVU2ZaZTB0T1lmWlpD?=
 =?utf-8?B?NGlQcDdwR1gwYy82OVJJa0hUYWRIN285T2Y0WFBtdXkzbCtjTlFkVjJsRjNQ?=
 =?utf-8?B?Y3hhbXhDNWliZDR4dzhiUmdtRlJpbkRPemhDL3ZtU2t6enlzZFQxb0VrbXRY?=
 =?utf-8?B?emxjMmkraTVJWkFvTmVkZ1dvbkE1WGFmNzBOa1ZaN1hINXI1bG84YWZnNXZC?=
 =?utf-8?B?TmpPVHcvejBUVmlxYjdlL3lhZDhtVnV1RWxVdFR4VVJrbXhaVEpseHBEcW56?=
 =?utf-8?B?VnMxdlBjdDY4YlBhRUo2V0tyZWx2VFd6bmpxVndnVEswVzJCRzhOdVdobEx6?=
 =?utf-8?B?TVA5Z2lNNnZGNDg5OFhEVE1OTzk1dmJhV044ZlZ3NTIrOEIxSVlVQT09?=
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
X-Exchange-RoutingPolicyChecked: Ay6RMWHrDCizNDQn+mpHrRHTEALphsDYKkUwiRPZEsG+ndRsv+6RGfJTzW/4+plZCVQlJSJwZ8YSe+Tq/OrK6ZWleMi7PVPsH+WqyrKt6ZAJwtNbd2yCRu9O7heCPRME6dDHtuclylCqIjMuMbt58bi3rsV6RsORVGZtLp+yf8tU+d5150WJnX0LqXqxA/a2JK0MQw90rDu3jUD8fN8icH7ViebmOThrB/s4RkNAk3Ah6++DsUlyCTUvAx/oIVFOK3Ddt9Lr+C6XQ1De4W1d+1tEXShi6jJfFF20jZd4aGwYHR6s7PvUIPeiG9C1ZMzvbRYfAprQziWPhGWshDiv9A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c4cbaa3-d7f3-4552-a54b-08df5f0f47e6
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 03:05:34.4282
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SskSitzIOjjnFcWmbI/brYgN1RumXL4pk/FYBdsJHl/kTMylr+gJjuJjyuQTkLIJGCDrEoSoVetds4AmpfXEsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6076
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogUGllcnJlLUxvdWlzIEJv
c3NhcnQgPHBpZXJyZS1sb3Vpcy5ib3NzYXJ0QGxpbnV4LmRldj4NCj4gU2VudDogRnJpZGF5LCBE
ZWNlbWJlciAxOCwgMjAyNiA4OjA5IFBNDQo+IFRvOiBMaWFvLCBCYXJkIDxiYXJkLmxpYW9AaW50
ZWwuY29tPjsgTXVrdW5kYSxWaWplbmRhcg0KPiA8dmlqZW5kYXIubXVrdW5kYUBhbWQuY29tPjsg
dmtvdWxAa2VybmVsLm9yZzsgeXVuZy0NCj4gY2h1YW4ubGlhb0BsaW51eC5pbnRlbC5jb20NCj4g
Q2M6IFN1bmlsLWt1bWFyLkRvbW1hdGlAYW1kLmNvbTsgdmVua2F0YXByYXNhZC5wb3R0dXJ1QGFt
ZC5jb207DQo+IFN5ZWQuU2FiYUthcmVlbUBhbWQuY29tOyBNYXJpby5MaW1vbmNpZWxsb0BhbWQu
Y29tOw0KPiBQb29qaXRoYS5OQGFtZC5jb207IEhhcnNvcmEsIERlZXAgPGRlZXAuaGFyc29yYUBk
ZWxsLmNvbT47DQo+IFJpY2hhcmQuR29uZ0BhbWQuY29tOyBsaW51eC1zb3VuZEB2Z2VyLmtlcm5l
bC5vcmc7IGxpbnV4LQ0KPiBrZXJuZWxAdmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFJlOiBb
UEFUQ0ggdjMgMDgvMTFdIHNvdW5kd2lyZTogZ2VuZXJpY19iYW5kd2lkdGhfYWxsb2NhdGlvbjog
Zml4DQo+IGh3aWR0aCBmb3Igc2tpcHBlZCBibG9jayBvZmZzZXQNCj4gDQo+IE9uIDEyLzE4LzI2
IDEyOjAwLCBMaWFvLCBCYXJkIHdyb3RlOg0KPiA+DQo+ID4NCj4gPj4gLS0tLS1PcmlnaW5hbCBN
ZXNzYWdlLS0tLS0NCj4gPj4gRnJvbTogUGllcnJlLUxvdWlzIEJvc3NhcnQgPHBpZXJyZS1sb3Vp
cy5ib3NzYXJ0QGxpbnV4LmRldj4NCj4gPj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciAxOCwgMjAy
NiA1OjI1IFBNDQo+ID4+IFRvOiBNdWt1bmRhLFZpamVuZGFyIDx2aWplbmRhci5tdWt1bmRhQGFt
ZC5jb20+OyBMaWFvLCBCYXJkDQo+ID4+IDxiYXJkLmxpYW9AaW50ZWwuY29tPjsgdmtvdWxAa2Vy
bmVsLm9yZzsgeXVuZy1jaHVhbi5saWFvQGxpbnV4LmludGVsLmNvbQ0KPiA+PiBDYzogU3VuaWwt
a3VtYXIuRG9tbWF0aUBhbWQuY29tOyB2ZW5rYXRhcHJhc2FkLnBvdHR1cnVAYW1kLmNvbTsNCj4g
Pj4gU3llZC5TYWJhS2FyZWVtQGFtZC5jb207IE1hcmlvLkxpbW9uY2llbGxvQGFtZC5jb207DQo+
ID4+IFBvb2ppdGhhLk5AYW1kLmNvbTsgSGFyc29yYSwgRGVlcCA8ZGVlcC5oYXJzb3JhQGRlbGwu
Y29tPjsNCj4gPj4gUmljaGFyZC5Hb25nQGFtZC5jb207IGxpbnV4LXNvdW5kQHZnZXIua2VybmVs
Lm9yZzsgbGludXgtDQo+ID4+IGtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gPj4gU3ViamVjdDog
UmU6IFtQQVRDSCB2MyAwOC8xMV0gc291bmR3aXJlOiBnZW5lcmljX2JhbmR3aWR0aF9hbGxvY2F0
aW9uOg0KPiBmaXgNCj4gPj4gaHdpZHRoIGZvciBza2lwcGVkIGJsb2NrIG9mZnNldA0KPiA+Pg0K
PiA+Pj4gRXhhY3RseS4gVGhlIGZhaWx1cmUgaXMgb2JzZXJ2ZWQgb24gQU1EIEFDUDdCLzdFLzdG
IHdpdGggZml4ZWQNCj4gPj4+IDY0LXJvdyBmcmFtZSBzaGFwZXMgYWNyb3NzIHRoZSA0OS4xNTIg
TUh6IGNsb2NrIGZhbWlseS4gRm9yIGVhY2gNCj4gPj4+IHN1cHBvcnRlZCBidXMgY2xvY2sgZnJl
cXVlbmN5IHRoZSBkcl9mcmVxIGFuZCBmcmFtZSBzaGFwZSBhcmU6DQo+ID4+Pg0KPiA+Pj4gwqAg
MTIuMjg4IE1IeiBidXMgLT4gZHJfZnJlcSAyNC41NzYgTUh6LCBmcmFtZSA2NHg4DQo+ID4+PiDC
oCDCoDYuMTQ0IE1IeiBidXMgLT4gZHJfZnJlcSAxMi4yODggTUh6LCBmcmFtZSA2NHg0DQo+ID4+
PiDCoCDCoDMuMDcyIE1IeiBidXMgLT4gZHJfZnJlccKgIDYuMTQ0IE1IeiwgZnJhbWUgNjR4Mg0K
PiA+Pj4NCj4gPj4+IEZvciBhIDJjaCAxNi1iaXQgc3RyZWFtIGF0IDk2IGtIeiAocGF5bG9hZF9i
dyA9IDMyIGJpdHMvc2FtcGxlKSwNCj4gPj4+IGFsbCB0aHJlZSBjb25maWd1cmF0aW9ucyBoaXQg
dGhlIHNhbWUgYm91bmRhcnk6DQo+ID4+Pg0KPiA+Pj4gwqAgMTIuMjg4IE1IeiBidXMgKGRyPTI0
LjU3NiBNSHopLCA2NHg4Og0KPiA+Pj4gwqAgwqAgZnVsbF9idyA9IDI0LDU3NiwwMDAgLyA5Niww
MDAgPSAyNTY7IGJpdHMvY29sID0gMjU2LzggPSAzMg0KPiA+Pj4gwqAgwqAgb2xkOiBod2lkdGgg
PSBjZWlsKDh4MzIvMjU2KSA9IGNlaWwoMS4wKSA9IDENCj4gPj4+IMKgIMKgIMKgIMKgIMKgMSBj
b2wgc3BhbnMgc2xvdHMgMC4uMzE7IHBheWxvYWQgYXQgQk89MS4uMzIgb3ZlcnNob290cw0KPiA+
Pj4gwqAgwqAgwqAgwqAgwqBieSBvbmUgc2xvdCAtPiBhdWRpbyBjb3JydXB0aW9uDQo+ID4+PiDC
oCDCoCBmaXg6IGh3aWR0aCA9IGNlaWwoOHgzMy8yNTYpID0gY2VpbCgxLjAzKSA9IDLCoCBPSw0K
PiA+Pj4NCj4gPj4+IMKgIDYuMTQ0IE1IeiBidXMgKGRyPTEyLjI4OCBNSHopLCA2NHg0Og0KPiA+
Pj4gwqAgwqAgZnVsbF9idyA9IDEyLDI4OCwwMDAgLyA5NiwwMDAgPSAxMjg7IGJpdHMvY29sID0g
MTI4LzQgPSAzMg0KPiA+Pj4gwqAgwqAgb2xkOiBod2lkdGggPSBjZWlsKDR4MzIvMTI4KSA9IGNl
aWwoMS4wKSA9IDHCoCAtPiBzYW1lIGZhaWx1cmUNCj4gPj4+IMKgIMKgIGZpeDogaHdpZHRoID0g
Y2VpbCg0eDMzLzEyOCkgPSBjZWlsKDEuMDMpID0gMsKgIE9LDQo+ID4+Pg0KPiA+Pj4gwqAgMy4w
NzIgTUh6IGJ1cyAoZHI9Ni4xNDQgTUh6KSwgNjR4MjoNCj4gPj4+IMKgIMKgIGZ1bGxfYncgPSA2
LDE0NCwwMDAgLyA5NiwwMDAgPSA2NDsgYml0cy9jb2wgPSA2NC8yID0gMzINCj4gPj4+IMKgIMKg
IG9sZDogaHdpZHRoID0gY2VpbCgyeDMyLzY0KSA9IGNlaWwoMS4wKSA9IDHCoCAtPiBzYW1lIGZh
aWx1cmUNCj4gPj4+IMKgIMKgIGZpeDogaHdpZHRoID0gY2VpbCgyeDMzLzY0KSA9IGNlaWwoMS4w
MykgPSAywqAgT0sNCj4gPj4+DQo+ID4+PiBJbiBhbGwgdGhyZWUgY2FzZXMgYml0c19wZXJfY29s
ID0gcGF5bG9hZF9idyA9IDMyIGV4YWN0bHksIHNvIHRoZQ0KPiA+Pj4gb2xkIGZvcm11bGEgbGFu
ZHMgb24gYW4gZXhhY3QgaW50ZWdlciBib3VuZGFyeTogMSBjb2x1bW4gcHJvdmlkZXMNCj4gPj4+
IHNsb3RzIDAuLjMxLCBidXQgdGhlIHBheWxvYWQgYXQgQk89MS4uMzIgcmVxdWlyZXMgc2xvdCAz
Miwgd2hpY2gNCj4gPj4+IGZhbGxzIG91dHNpZGUgdGhlIHdpbmRvdy4NCj4gPj4gSHVtbSwgSSBk
b24ndCBxdWl0ZSBnZXQgd2h5IHRoZSBvZmZzZXQgd291bGQgYmUgc2V0IHRvIDEgYnkgZGVmYXVs
dC4gSW4NCj4gPj4gYWxsIG15IHNpbXVsYXRpb25zIEkgb25seSB1c2VkIGEgbm9uLXplcm8gb2Zm
c2V0IHRvIGRlYWwgd2l0aCBzcGVjaWZpYw0KPiA+PiBjaGFubmVsIG1hcHBpbmdzIG9yIGNvcm5l
ciBjYXNlcyB3aXRoIHN0cmVhbXMgaGF2aW5nIGRpZmZlcmVudA0KPiA+PiBiYW5kd2lkdGhzLiBB
biBvZmZzZXQgb2Ygb25lIHdhcyBvbmx5IHVzZWQgZm9yIFBETSwgbmV2ZXIgZm9yIFBDTS4NCj4g
Pj4NCj4gPj4gRm9yIDUwIHJvd3MgMjQgYml0IGRhdGEgdGhlIGFzc3VtcHRpb24gd2FzIHRoYXQg
d2UnZCB1c2Ugb25lIGNvbHVtbiBhbmQNCj4gPj4gaGF2ZSB0d28gdW51c2VkIHJvdzQ4IGFuZCBy
b3c0OS4gSWYgd2UgdXNlIGFuIG9mZnNldCBvZiAxLCB0aGVuIHdlJ2QNCj4gPj4gaGF2ZSBhbiBl
bXB0eSByb3cwIGFuZCBhbiBlbXB0eSByb3c0OSwgdGhhdCBkb2Vzbid0IHNvdW5kIHJpZ2h0LiBC
YXJkLA0KPiA+PiBjYW4geW91IGNoZWNrIHdoYXQgdGhlIGhzdGFydC9oc3RvcC9vZmZzZXQgYXJl
IGZvciB0eXBpY2FsIHVzZXM/DQo+ID4NCj4gPiBJIGNoZWNrZWQgaXQgb24gYW4gSW50ZWwgZGV2
aWNlIHdpdGggc2luZ2xlIHN0cmVhbSBhbmQgIGdvdCBiZWxvdyBkYXRhLg0KPiA+IDQuOCBNSHos
IDUweDQgZnJhbWU6DQo+ID4gICBwYXlsb2FkX2J3IDQ4LCBod2lkdGggMSwgaHN0YXJ0IDMsIGhz
dG9wIDMsIG9mZnNldDEgMSwgb2Zmc2V0MiAwDQo+ID4NCj4gPiA5LjYgTUh6LCA1MHg4IGZyYW1l
Og0KPiA+ICAgcGF5bG9hZF9idyA0OCwgaHdpZHRoIDEsIGhzdGFydCA3LCBoc3RvcCA3LCBvZmZz
ZXQxIDEsIG9mZnNldDIgMA0KPiA+DQo+ID4gU28geWVzLCB0aGUgZ2VuZXJpYyBhbGxvY2F0aW9u
IHN0YXJ0cyBhdCBibG9jayBvZmZzZXQgMSBhbHNvIGZvciBQQ00sDQo+ID4gYW5kIHdpdGggMjQt
Yml0IDJjaCB3ZSBoYXZlIGFuIGVtcHR5IHJvdyAwIGFuZCBhbiBlbXB0eSByb3cgNDkgYXMgeW91
DQo+ID4gZGVzY3JpYmVkLg0KPiANCj4gV2VsbCBJIGRvbid0IHNlZSBhbnkgcmVhc29uIHdoeSB0
aGlzIG9mZnNldCB3YXMgc2VsZWN0ZWQuIGl0ICd3b3JrcycgZm9yDQo+IDUwIHJvd3MgYnV0IG5v
dCBhcyBwbGFubmVkLiBEJ29oLg0KPiANCj4gSSB2YWd1ZWx5IHJlbWVtYmVyIHRoZSBzZWxlY3Rp
b24gb2YgdGhlIGxhc3QgYXZhaWxhYmxlIGNvbHVtbiBpcw0KPiBpbnRlbnRpb25hbCwgYnV0IHRo
ZSBvZmZzZXQgdmFsdWUgbWFrZXMgemVybyBzZW5zZS4NCj4gDQo+IENhbiB5b3UgdHJ5IGNoYW5n
aW5nIHRoZSBpbml0aWFsaXphdGlvbiBwb3J0X2JvID0gMTsgdG8gcG9ydF9ibyA9IDA7IGluDQo+
IF9zZHdfY29tcHV0ZV9wb3J0X3BhcmFtcz8NCg0KSSB0cmllZCBwb3J0X2JvID0gMCBvbiBhIFBU
TCBSVlAgd2l0aCBydDcxMiBvbiBsaW5rIDMgYW5kIHJ0MTMyMCBvbg0KbGluayAyLCA0OCBrSHos
IDJjaCAyNC1iaXQgb24gdGhlIGJ1cy4NCg0KU2luZ2xlIHN0cmVhbSwgcG9ydF9ibyA9IDA6DQog
IDQuOCBNSHosIDUweDQ6IGh3aWR0aCAxLCBoc3RhcnQgMywgaHN0b3AgMywgb2Zmc2V0MSAwDQog
IDkuNiBNSHosIDUweDg6IGh3aWR0aCAxLCBoc3RhcnQgNywgaHN0b3AgNywgb2Zmc2V0MSAwDQoN
CkphY2sgT3V0ICsgSmFjayBJbiArIERNSUMgb24gbGluayAzLCBwb3J0X2JvID0gMDoNCiAgNC44
IE1IeiwgNTB4NDogaHdpZHRoIDMsIGhzdGFydCAxLCBoc3RvcCAzLCBvZmZzZXQxIDAsIDQ4IGFu
ZCA5Ng0KICA5LjYgTUh6LCA1MHg4OiBod2lkdGggMywgaHN0YXJ0IDUsIGhzdG9wIDcsIG9mZnNl
dDEgMCwgNDggYW5kIDk2DQoNCkFsbCBzdHJlYW1zIHN0YXJ0IGFuZCBzdG9wIHdpdGhvdXQgZXJy
b3JzLiBJIGFsc28gdXNlZCB0aGUgQ2FkZW5jZSBQREkNCmxvb3BiYWNrIChwbGF5YmFjayBQREkg
MiBsb29wZWQgYmFjayB0byBjYXB0dXJlIFBESSAzKSB0bw0KY2hlY2sgdGhlIGRhdGEuIFRoZSBj
YXB0dXJlZCBzaWduYWwgbWF0Y2hlcyB0aGUgcGxheWVkIGZpbGUgd2l0aA0KcG9ydF9ibyA9IDAs
IHRoZSBzYW1lIGFzIHdpdGggcG9ydF9ibyA9IDEsIGF0IGJvdGggNC44IGFuZCA5LjYgTUh6LA0K
d2l0aCBubyBiaXQgc2hpZnQgYW5kIG5vIGNoYW5uZWwgc3dhcC4NCg0KPiANCj4gSUlSQyB0aGVy
ZSB3YXMgYSBweXRob24gc2NyaXB0IHRoaXMgaW1wbGVtZW50YXRpb24gd2FzIGRlcml2ZWQgZnJv
bSwgSSdtDQo+IG5vdCBzdXJlIGlmIHRoZSBwcm9ibGVtIHdhcyBpbiB0aGUgaW5pdGlhbCBzY3Jp
cHQgb3IgYSBweXRob24tdG8tQyBwb3J0DQo+IHByb2JsZW0uDQoNCg==
