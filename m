Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339119;
	b=oBlGfda0YtG6HIGd/+aVBz1qCXKXyLTWbr35dMz2gBtTjf+ejv5CEQPJFXkTbVMTDo7D
	 95kyhv50ZuS01B0wDfaJlAPjhpqdiguFGoDSjXwSjrZyxb+ANu9Q80PWldusklDPtVa2o
	 lA93R6YBw6FnQrSnVg7I9Z2iaJDoKs1fYQCxpTPlEWLGIhvTF7x+RAV8aeEg7XDOeydvh
	 dzdbuB0b12UezksZdYNhKz6CWb2TTSPoiWtiy66/MfKrVyouz4U89PuNA9QLQ2IYybw9H
	 1t5jz6ypoT2cSWIxfN7DqYfiE+luEkNj9j3NkUbGs2AHkVLRtyGguj24V8BLyH0fNvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339119;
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
	bh=O+grAj5vtFY0GF807VnAqjkDyWU0AFndXa6GQRa2rUw=;
	b=fVwwOyoGCHyPaorr4O3DAUDgwXFfuDtISmQhSszLawPFGLYPifxjho+H6nNIVuVNqKEG
	 zzlWgw5v2ZPcSI5cNs/J31DZNEC6G5jiXEf17L1i8T72M3F/y6ose3qJz7M7LbIFJoOlp
	 zuWmggS3xO1xN2WXoOo6dEGnwBY/O/S6vC2PoOfcFg1vsVcwqjyJ9UuA0upaXBnJy41pO
	 GmeltxJXZwOqxTi/fhJZRG/sf3hYUTQze2EVqe+3KOX9uOYYWSsB28rWoxNNJdYnN2WIX
	 I3Tc/Vxyw3TebzDexP9nmEKOzl6Vttp3RwcDwFyXB14eAT6rhqewN0tTvff2oWjacGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jw4zZqXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D75606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jw4zZqXj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797339120; x=1828875120;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=O+grAj5vtFY0GF807VnAqjkDyWU0AFndXa6GQRa2rUw=;
  b=jw4zZqXjWouHWaFvNpoCdU+mebTQRhN2XhS2scFkYmKHIqfKvQSK7mzw
   i23ok622UgQlRLdPWtedQ92y/I51s4CFoyuJnXTpNKTHUnhgZaCTJd34v
   Kb64OksZ1tJlwgzNlfnBzE7F+wA0cqgNGG2bKblI//yz1k74Cb+bUktG3
   zOKHDjrX/VDTxdHx+y1N2XZ56WOU7WY8Iit3/xj2aVinNlbCK5+BSSGwp
   6WztE7+Ek6CXZs61Tws/TX/Sujccsrse+XJpasMTeg6dsG3ILHyHEOg8W
   XreYoqQZFiGLvI3wALMb/Ht139Wl8lp2qEBN4rDHx+UVvO00HPLUaXhoH
   Q==;
X-CSE-ConnectionGUID: OXk8BnE3R7uX1eaqA1DAIw==
X-CSE-MsgGUID: ywVi92yjSYurQiSJG1iS4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6341902"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6341902"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:51:59 -0800
X-CSE-ConnectionGUID: kBB/vPC9TfKUngr5euO6sg==
X-CSE-MsgGUID: TNvvYkFvQcm6Pb24/wXofw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16938400"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:51:58 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:51:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 04:51:57 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:51:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MpBCXvRO9Kn4+6AS/YzPKzWfUfyRD840nkpPgwIuJ2MiDnBcC9jl35Lmef8oikulfD6/jkBbqZ8WNC30nK7vfWcZ2o/V4Oy1Zqxdr0HnnnTHQAyZO9BTSrLY77zPLkUWF+DfTjvfjDtOAyVyva+5NUMTmzv84rlW4ov0G+Di6bOcrMnUSY56TyYOVFX6T8r+TcOOfqJgUCBrdux/WY80cIdqKq2YhVtEtCQ59S3MU6f6HNC59CIqgBjWSsyJf0yuYtklI84oi5zvX1btG3I4vwl8ceMIAkW8DRo8AuINCmJEIKrsmQ+Mv6qToKQwOCyuivyln4PIVWLljkydDld2tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O+grAj5vtFY0GF807VnAqjkDyWU0AFndXa6GQRa2rUw=;
 b=qSxGVAVrH6LMMKmZCFyLbbrB1HeTvtHrYPyTWdO1o2JD0M+5aGV1/QrLnocIpdhHRvZwWJnZYyIkBuvDHQZfu+AHtHrj7aa/h8oHY+V029W+C+0eMRae3CClWeCZ+qFUIfI+qUIg63MKSYIhTck7Pc+ymE4PCxgjCScQOQjLOlZFsoJOhqU2806Y76iZ5uxKRM8CpHjo8tUIPXcX1f2agSrReNkbmfYzoES5lM9zc0d/T36QA0eUdxINwfbuxnn573O9c+qdBNM1fhHgHlkiAESyr6ocmET/vTEOeOK68enJSZLh+6LBjN/6PBU2INdDDooyPtlUcpIdQfL5+S5QDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SJ5PPFD56E32CC2.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::859) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 15 Dec
 2026 12:51:55 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 12:51:54 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"vkoul@kernel.org" <vkoul@kernel.org>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Mario Limonciello
	<mario.limonciello@amd.com>, "Dommati, Sunil-kumar"
	<Sunil-kumar.Dommati@amd.com>, Venkata prasad Potturu
	<venkataprasad.potturu@amd.com>, Syed Saba Kareem <Syed.SabaKareem@amd.com>,
	"Poojitha.N@amd.com" <Poojitha.N@amd.com>, Bard Liao
	<yung-chuan.liao@linux.intel.com>
Subject: RE: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
Thread-Topic: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
 interrupt_enabled and clear STATUS
Thread-Index: AQHde/E/KvjxTuoLl0Cdmb4GUHOCQ7c88ceAgAAkHICAIRWDcA==
Date: Tue, 15 Dec 2026 12:51:54 +0000
Message-ID: <SJ2PR11MB8424CB448DA14B8864EA4275FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-16-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-230818@kernel.org>
 <76a41227-d450-49a0-919f-156da89c43d1@amd.com>
In-Reply-To: <76a41227-d450-49a0-919f-156da89c43d1@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SJ5PPFD56E32CC2:EE_
x-ms-office365-filtering-correlation-id: 26f0f245-c1d8-4b1e-3d36-08df5aaa327f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261021121427099003|5023799004|4143699003|11063799006;
x-microsoft-antispam-message-info: odgE06OUBhfRmCphT2WP8mxK4a9b2/ZER3ZVtQ8+wAyKlqvDbrtejbuCsFh5OZJg83Sye9aDJqPe4NcM79JLuBQboe3wShJahUCQqCD0SehoQJbwwRxwFjvxbpI8sS4PqHDY5eKMMfObZnWzfVr3PCMcLfBkaFqt+ln4IN+N692SXLDK4WWpxjMo5+BLZjh7rIRL6QPA81SxU/lW54eDzMGI2MZktXBI+pahaFSPJQMYTQlWzqHivBvxJvg+hni2oMCJPtJFw+BYY4ryNroHIpnhxXtn2uVLWI7atucb2dxsglYHpNgsBUXz6tRfG1GKzSqV40u7rTGzKHqsUhR/pIkWZ/wMg1F/u58gag3R5qCz+i3WBi8FnkNlgnXZSfGGBbf2bfxtbwnAU44kv/dS7Ohg9AV4A8PesHKza7/XFrLPjTfqX5tBghxG+K4LOmIvuacemqWN0jgKS1pNh58Aas7bYWtizsKlXjpVvW0eRejVr6Wd4uXg+o+lINBVF2/HnPMGJ4YEOFhjlZk2CmslIWB1d6uBkgg6KtEroelyd9EQJdikR9d92r4rneEjZf0deXNqbAorPfEUbiQ+VL6ulffxz9bZcHpRj1HD9Cd3F+l7P2TmCYwA/prkuvHH+Tf+WOU0dvVWxIA8P1hpq81j6SlWnYrjVOYSu66bru7kKMQCkRIVpJEBE76WNmwxZo/SKfBKOETHnMJNqHJbvm6k1m5HD6OiHYZV3MeDYrY29H4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021121427099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?qs9NtwlgI3vaV3/WehoUk9gCymTv4eGjIMvwRoWUHS6zq4ymVEMsSVFpz9?=
 =?iso-8859-1?Q?00Dj+DrT+YnbX0AXeat0QQrPVcoj2UlsXYnUT8zPCTPJm5bkDibcavtFfl?=
 =?iso-8859-1?Q?ME+r/+KQkbIb0PKgd2vZLfX2FJ+FuA86N71H7GW1fMZc0JHweU4AXS6wj3?=
 =?iso-8859-1?Q?2o8xNfUB89W+hRLAm3G9eF6QBuTbZkRdlNjB+TBXALEeATlMQs+r0ohO2U?=
 =?iso-8859-1?Q?cl7phl3SsC/EP7xn8VhFiw60KGbvt41T15hVNeInlOFNWPw69DgjQQybrc?=
 =?iso-8859-1?Q?l3LoEbN9YTmyHbkVZxOyhrxTtOqdurQcL16qT9yTx9P9tYvPHUi/kUfsyX?=
 =?iso-8859-1?Q?AQ/cuyFlD8cO/fVZ4O8rpAZsaJGIgil8eqYmFwlCysf50bA5xYxUStkfkr?=
 =?iso-8859-1?Q?04+liZfsA+azwyB6VPmKW35NsulNj9SuJgkMtrQLGR7gG9hAXosCMiQwJl?=
 =?iso-8859-1?Q?piq4knayiFAqN7DbESVHP9ZSov3+8K41gq9sn19NuIh2433oFLLbspQw+V?=
 =?iso-8859-1?Q?Io/VbDAlEF268VsldFRWt3m/+YdL4R0Be3P5Km+whv6xSqaaEQ4zzoZeNp?=
 =?iso-8859-1?Q?Eb0yvba5JQRAGLyVq4IxCGpEmTrURwtjYe35+GrznvHdJ7493zIBqP/yXj?=
 =?iso-8859-1?Q?KqDdPnUJx88JSZI7FjNPuEqWVWqLTnBHGtjCEZbRjXueX801L7AGoGPA+F?=
 =?iso-8859-1?Q?JjrGbuiSfzzV5DIQcXDPe1vTO278LMKUORNj89+Xyz2VhLHBEo+XfS37X0?=
 =?iso-8859-1?Q?KqXODkWnQdhbhkX7sK0UGh9gZb9L3OkSa/jeUXDsDpHGTa5y8fIbXiV/eY?=
 =?iso-8859-1?Q?fxhHnxIWGqFs9ZA1L7POSKqs9ElCmknwjUTlOghOGC5GTCnDjLPGTmOWbt?=
 =?iso-8859-1?Q?+qYF/kHFfA3FHObFw1+cK2VUEgC1v0vl+i6e4jWwi3Wx0r6aBTMsAfo4GK?=
 =?iso-8859-1?Q?38vh6G92KhYOGnafAtt0X7WVVjzPnKRp/gyhIGEAMEOJD7IWmdmw8NurTY?=
 =?iso-8859-1?Q?tZDqjXx8FVoqMW9uYvskOncvGH0CNqCowMD6p7bizp1ZXnJ8xvK6t59DaA?=
 =?iso-8859-1?Q?EfZxNgWGCCgbJIk1+VZ4NHcoW2hMdUt/qjMK9vwAJXU7AJiv9eQao43eNV?=
 =?iso-8859-1?Q?K2VFxs9y4eLJkmTaOYi2pnf+bX8/pRmjSHWu2bFL5kM3/3q9KVCC5YOyrd?=
 =?iso-8859-1?Q?8YlRG+dHf0fecdYT5HuSZ/aJcOqXDqXuegWofFSeqdbEUEN85xi4cR5gsr?=
 =?iso-8859-1?Q?cRpqwWK1hW2kPwvDoJyCIeXmWErnv6muAyf38UbXTdVv/CSkIxS7HAjZhB?=
 =?iso-8859-1?Q?G3iCIpsOxHCvF/ErWlTOyWxOgfO60ecfhw8mwlX1fMfLV/m0Zf2Bv2yR0w?=
 =?iso-8859-1?Q?quvCt1ubhkFMVmqU056+TiRShYKUYktbP28RlI+aFjdXuU+3jfaoGxspqW?=
 =?iso-8859-1?Q?50U6rhlVf1Mh6M1KxH0/JnjzYNMagfLVzZdn+womT11SjIJQdDIt1BppDC?=
 =?iso-8859-1?Q?0hlGRSz2Of0kUlWGDBW2lVRhf49qfSf1UL89swJHxPlHw3CayPksEmHpLa?=
 =?iso-8859-1?Q?TFDcArDL+f9x1Je6/vE9fnsfiCFkxp8nZq8/3CCXhN+hwPrTcCuX3PA8e6?=
 =?iso-8859-1?Q?TWSFlqo5JzS2sgxsLS583UUieMfi94oV9xsPXb2Sm6HMnJOQ2vwIThuuB4?=
 =?iso-8859-1?Q?TX1hX1zj95pQuUfhe/8Un0gU4fBwovtfKKJZMwGes1ZutXZ7X1Ni0uBSH2?=
 =?iso-8859-1?Q?PfEJhndT4ssfMP5oBluj8jwE2k5YQOJu0eM0n8wIKANahI?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked: ABBpeFG2oAu/c6wv3qWVh/tPzq9T/N3pnTzTzHTgV/LUBERFzfdzXZMzNfVOvUuDKGhAaOgw1fH8ifok6lZ37mu+HowkTZKEhVXsZ27FM2uYDPiNADHdVV11ElEST5NQb3MKYHr5B3R+lb9abLtzdB5PbLEJOwUymYXz722j7QNUAPXz96x3Nov7m2+nG/I593aunPblgP57T9/t9u50JitfwnjJhB28E5V/Zy5RumPczUz2cwl3jw3lBEcZ33IQ6rR8zgUuMlFzM/hQ33OwqA9GF57ZGUsIlzfJUPHF+vuRFkrdRaotO0/8BkXawlFPQec3k7e2Ot6HiIx9vJau+w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26f0f245-c1d8-4b1e-3d36-08df5aaa327f
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 12:51:54.7054
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +DPyCwkQqX7zlCPH9mRfpugdhv8qHjlTChqqigzSzybZcYpXZ/sy3SoLSG7ke38+zZ/VH/P0PyNTP8sJPEMLQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFD56E32CC2
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Mukunda,Vijendar <vijendar.mukunda@amd.com>
> Sent: Tuesday, November 24, 2026 7:28 PM
> To: sashiko-reviews@lists.linux.dev
> Cc: linux-sound@vger.kernel.org; vkoul@kernel.org; Pierre-Louis Bossart <=
pierre-
> louis.bossart@linux.dev>; Mario Limonciello <mario.limonciello@amd.com>;
> Dommati, Sunil-kumar <Sunil-kumar.Dommati@amd.com>; Venkata prasad
> Potturu <venkataprasad.potturu@amd.com>; Syed Saba Kareem
> <Syed.SabaKareem@amd.com>; Poojitha.N@amd.com; Bard Liao <yung-
> chuan.liao@linux.intel.com>
> Subject: Re: [PATCH v9 15/24] soundwire: amd: guard IRQ work with
> interrupt_enabled and clear STATUS
>=20
> On 24/11/26 14:48, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] soundwire: amd: race re-enabling IRQ masks in
> >   amd_disable_sdw_interrupts()
> > --
> >
> > commit 4a620e80f932c593cc068162973ef08fa381e1c4
> > Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> >
> > soundwire: amd: guard IRQ work with interrupt_enabled and clear STATUS
> >
> > This commit adds an interrupt_enabled flag to struct amd_sdw_manager to
> > prevent queued IRQ work from executing while interrupts are being disab=
led,
> > and clears stale status registers before enabling interrupts or re-armi=
ng
> > ACP6.3 wake delivery.
> >
> >> diff --git a/drivers/soundwire/amd_manager.c
> b/drivers/soundwire/amd_manager.c
> >> index f3e9614b9ac82..9f6b3366abbed 100644
> >> --- a/drivers/soundwire/amd_manager.c
> >> +++ b/drivers/soundwire/amd_manager.c
> > [ ... ]
> >> @@ -135,6 +138,26 @@ static void amd_disable_sdw_interrupts(struct
> amd_sdw_manager *amd_manager)
> >>  {
> >>  	u32 irq_mask;
> >>
> >> +	/*
> >> +	 * Clear the flag before updating hardware masks. Work items already
> >> +	 * queued but not yet started will see the flag false at entry and
> >> +	 * return early; work items already running will complete their curr=
ent
> >> +	 * invocation. Callers that need to ensure no instance of
> >> +	 * amd_sdw_irq_thread() is executing on return must follow this call
> >> +	 * with cancel_work_sync(&amd_manager->amd_sdw_irq_thread).
> Once the
> >> +	 * mask registers are written, the ACP hardware will not assert any =
new
> >> +	 * SDW interrupt.
> >> +	 *
> >> +	 * ACP_EXTERNAL_INTR_CNTL is the top-level gate: clearing it here
> >> +	 * stops interrupt delivery to the CPU. An in-flight
> >> +	 * amd_sdw_update_slave_status_work() on the SDW_SLAVE_ATTACHED
> path
> >> +	 * may re-write ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and
> _MASK_8TO11
> >> +	 * after this function returns, but that work never touches
> >> +	 * ACP_EXTERNAL_INTR_CNTL, so the gate remains closed and no
> interrupt
> >> +	 * can reach the CPU.
> >> +	 */
> >> +	WRITE_ONCE(amd_manager->interrupt_enabled, false);
> >> +
> >>  	mutex_lock(amd_manager->acp_sdw_lock);
> >>  	irq_mask =3D sdw_manager_reg_mask_array[amd_manager->instance];
> >>  	amd_updatel(amd_manager->acp_mmio,
> ACP_EXTERNAL_INTR_CNTL(amd_manager->instance),
> > [ ... ]
> >> @@ -1481,6 +1516,9 @@ static int __maybe_unused
> amd_suspend_runtime(struct device *dev)
> >>  				return ret;
> >>  		} else if ((amd_manager->acp_rev =3D=3D ACP63_PCI_REV_ID) &&
> >>  			   amd_manager->wake_en_mask) {
> >> +			writel(0x00, amd_manager->mmio +
> ACP_SW_STATE_CHANGE_STATUS_8TO11);
> >> +			writel(0x00, amd_manager->mmio +
> ACP_SW_STATE_CHANGE_STATUS_0TO7);
> >> +			WRITE_ONCE(amd_manager->interrupt_enabled, true);
> >>  			mutex_lock(amd_manager->acp_sdw_lock);
> >>  			val =3D sdw_manager_reg_mask_array[amd_manager-
> >instance];
> >>  			amd_updatel(amd_manager->acp_mmio,
> > [Severity: Medium]
> > Can an in-flight amd_sdw_update_slave_status_work() re-enable
> > ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and _MASK_8TO11 right before
> > amd_suspend_runtime() re-opens ACP_EXTERNAL_INTR_CNTL for ACP6.3
> wake?
>=20
> No code change required; marking as false positive.
>=20
> The amd_deinit_sdw_manager() call shown in the reviewer's trace is
> removed by patch 18 of this series ("soundwire: amd: drop
> amd_deinit_sdw_manager() in POWER_OFF suspend"). With the full series
> applied, the AMD_SDW_POWER_OFF_MODE path in
> amd_acp63_sdw_suspend_runtime() is:
>=20
> acp_disable_sdw_interrupts(amd_manager);=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0 // close gate, MASK =3D 0
> cancel_work_sync(&amd_manager->amd_sdw_irq_thread);=A0=A0 // drain irq_th=
read
> cancel_work_sync(&amd_manager->amd_sdw_work);=A0=A0=A0=A0=A0=A0=A0=A0=A0 =
// drain sdw_work
> amd_sdw_clock_stop(amd_manager);=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0 // stop clock
> acp_disable_sdw_manager(amd_manager);
> acp_sdw_wake_enable(amd_manager, true);=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0 // set wake bit only
> =A0...

Do you mean amd_disable_sdw_interrupts() / amd_disable_sdw_manager() /
amd_sdw_wake_enable()?

> =A0/* ACP6.3 wake reopen: */
> =A0writel(0x00, STATUS_8TO11);
> =A0writel(0x00, STATUS_0TO7);
> =A0WRITE_ONCE(interrupt_enabled, true);
> =A0ACP_EXTERNAL_INTR_CNTL |=3D mask;
>=20
> cancel_work_sync(&amd_sdw_work) at line 1466 waits for any running
> amd_sdw_update_slave_status_work() to complete and cancels any pending
> instance. After it returns, no kworker can overwrite the MASK registers.

That is true, but the problem is what the work does *before*
cancel_work_sync() returns. If amd_sdw_update_slave_status_work() is
already running on the status[0] =3D=3D SDW_SLAVE_ATTACHED path when
amd_disable_sdw_interrupts() writes 0 to the MASK registers, it can
still write AMD_SDW_IRQ_MASK_0TO7/_8TO11 back afterwards (in the retry
loop at the end of the work), and cancel_work_sync() only waits for
that to finish. The comment this patch adds to
amd_disable_sdw_interrupts() describes exactly this case.

After that, nothing in the POWER_OFF_MODE path rewrites the MASK
registers. amd_sdw_wake_enable(true) is a read-modify-write that only
sets BIT(16), so the state-change masks written by the work are kept.
On ACP6.3 with wake_en_mask set, the gate in ACP_EXTERNAL_INTR_CNTL is
then reopened and interrupt_enabled is set back to true, so non-wake
state-change and PREQ interrupts are unmasked while the manager is
disabled.

So it doesn't look like a false positive. Either checking
interrupt_enabled in amd_sdw_update_slave_status_work() before
unmasking, or explicitly writing MASK_0TO7 =3D 0 and MASK_8TO11 =3D
AMD_SDW_WAKE_INTR_MASK before reopening the gate in the ACP6.3 block,
would close it.

> The two-step drain (irq_thread first, then sdw_work) also covers the
> chain case where a running irq_thread schedules amd_sdw_work just before
> completing.
>=20
> When the gate reopens, MASK_0TO7 =3D 0 and MASK_8TO11 =3D
> AMD_SDW_WAKE_INTR_MASK
> only (set by acp_sdw_wake_enable()). The clock is stopped before gate-ope=
n
> so no STATUS bits can be set by hardware, and STATUS registers are
> explicitly cleared to zero immediately before gate-open.
>=20
> As additional defenses: the SoundWire clock is stopped before the
> gate reopens, so no PING frames are sent and STATUS bits cannot be
> set by hardware after gate-open; and STATUS_0TO7 and STATUS_8TO11
> are explicitly cleared to zero immediately before the gate reopens,
> removing any stale bits from before the suspend.
>=20
> >
> > The comment in amd_disable_sdw_interrupts() notes that an in-flight
> > amd_sdw_update_slave_status_work() on the SDW_SLAVE_ATTACHED path
> may
> > overwrite ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7 and _MASK_8TO11
> after
> > amd_disable_sdw_interrupts() clears them, and relies on
> > ACP_EXTERNAL_INTR_CNTL staying closed.  However, in
> AMD_SDW_POWER_OFF_MODE
> > on ACP6.3 with wake_en_mask set, amd_suspend_runtime() then preserves
> > those mask bits and re-opens the top-level gate:
> >
> > CPU0                                  kworker
> > amd_suspend_runtime()
> >   ...
> >   amd_deinit_sdw_manager()
> >     amd_disable_sdw_interrupts()
> >       interrupt_enabled =3D false
> >       ACP_EXTERNAL_INTR_CNTL &=3D ~mask
> >       MASK_0TO7 =3D 0
> >       MASK_8TO11 =3D 0
> >                                       amd_sdw_update_slave_status_work(=
)
> >                                         MASK_0TO7 =3D AMD_SDW_IRQ_MASK_=
0TO7
> >                                         MASK_8TO11 =3D AMD_SDW_IRQ_MASK=
_8TO11
> >   amd_sdw_wake_enable(..., true)
> >     MASK_8TO11 |=3D AMD_SDW_WAKE_INTR_MASK
> >   interrupt_enabled =3D true
> >   ACP_EXTERNAL_INTR_CNTL |=3D mask  <-- non-wake IRQs unmasked while
> suspended
> >
> > Because amd_sdw_wake_enable() performs a read-modify-write on
> > ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, the non-wake state-change
> and PREQ
> > interrupt masks written by the worker remain enabled once
> > amd_suspend_runtime() sets interrupt_enabled back to true and re-enable=
s
> > ACP_EXTERNAL_INTR_CNTL, allowing amd_sdw_irq_thread() to process non-
> wake
> > interrupts while the manager is disabled and clock-stopped.
> >
> > Checking READ_ONCE(amd_manager->interrupt_enabled) in
> > amd_sdw_update_slave_status_work() before unmasking, or draining
> > amd_sdw_work before clearing the mask registers in
> > amd_disable_sdw_interrupts(), would avoid this race.
> >
>=20

