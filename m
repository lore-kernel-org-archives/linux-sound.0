Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340229;
	b=BQcT9ciuJxo5WQABc65KGR63atLmyn8pFfwZ5JfFZRkOA5OuzvZCb1bDR7X7lAF2jPhY
	 tf61LjvJLkTkJr6EJL6cHer5MYHFJpPrUIjZVboel53MsiTkLMkbOdgTg+1Z5ehAvbwRE
	 wZOA3uxXx7Tbl9WFoEHfNEl19AAcJFZm0xeqv7Sd+t5Jdax6pdslIXE0s0tZhHMR8RtuR
	 Eo582x2s2nfW79msOmYYR3Np/aQEy9Ju1gwULBg+gND4frpfIoI6CRRu/hKFBWmeEJVw1
	 Y3yZwYFqiUnNjKUq9v4BhylyuyQEY7mgJDyGdIFLkrg56Ec34BAp/TitkfbAsavQYag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340229;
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
	bh=0OKP2i6XN+sMmWBqjWbHlISTLDI8QD1Vb3ISxCexzbQ=;
	b=D9fhBKv4ugCy53HQSfC80P579D/pCRatwntBQl7YoBf2R4ZknZDWrxLwAT/BP0zMRBRJ
	 0D/xeZF81xgOSt0ZFa2pBPovrljACjcOe85haonHLJQgIiHGBlFjJ6m6hE/67umxD7zMX
	 yD1T/bDe53FY/Z8Yp1iBhcJLN0yxLsEdAUNoZdFGMcpi9BcTIfuTb+SqcFZg2cxP6Vsti
	 6yUaSbahveAzVwDsFrP2/QI2izd2IeRKwPbm+pQDk3vdD5cqAE8ceq2o0Dhjg73IDdSyq
	 yJtlFLtuJ54SlG3EvB9B2oIjrMo+HSWVPdkU8Up71jqt5kKhnN1Eg29MSWea1NYTV7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AvrP5CM6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C7D606A321;
	Tue, 15 Dec 2026 13:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C7D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AvrP5CM6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797340229; x=1828876229;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0OKP2i6XN+sMmWBqjWbHlISTLDI8QD1Vb3ISxCexzbQ=;
  b=AvrP5CM6HJHMN/jc5YbDcK60fXgae9QP7W3W2p9GKgqRfT/fRrT/g9CQ
   cO7XKnA/ulo5KKs3zrbo/u2bcMohNw8gPjSh4ON0ZPag+KrZHIP4vdN+c
   2SyZt54hZ6YQYCjK1+FB9P9u3TE3GXcmg3B9rQ9jRcDxNMlJfTXY+3Owj
   RwsbWzW7jQYEK/E5hqB6CjGnMQAECtDY+qQAYF72gfIuwNH67Mo7wUNxo
   p3NfvhrtZZNTQocfd9ofTOiddipxVwWHnklwE61vXFKj8JRMc1s+7wKMx
   fbBMWKaJU9KInzFEsQiC3HhUNk46kpt1VlEZgPeQYJXk20kNjlOP0C3xD
   A==;
X-CSE-ConnectionGUID: dL5KmoU9S5OqguG/wdzCVA==
X-CSE-MsgGUID: xda8eU/jTqm9kOskfZJChQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6416512"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6416512"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:10:28 -0800
X-CSE-ConnectionGUID: GUZ1Wxn6TMWHilxtGQbG1w==
X-CSE-MsgGUID: Ob0e7DVbThqdp7tSsnyWPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16951914"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:10:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:10:27 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 05:10:27 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.16)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:10:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OCccCDPoomNnQ48OIwtKKGTMX8KznSOw1Jtfp7ZcpH4iXeKNssGFGj4jRf94vafHebjg1Gd3HRKORdK1zNoMeOlwwu9WfXbWJUwEi/Ir/XzO2BUIFM/OPe7qU85b2PZH9w5Vn++6QPaVpr94MQuSNlPpYbKxJQGVpqykmkGPNW1HAqNTFtq1r62iDwaIDmg8Uv04kRey3+82PGcfS+pwAVJ03lg4FedieyOZ31iKeBPh8sZYew6Pq+G2AhpQ/Srn5qELcU2ZSMFHTIYpkNW1aMbBB6WyuJDr8R20t8/uePf2yQl2CnBeSyXRVUXGijeGBbzaMJIMLdqJWZgK66DiAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0OKP2i6XN+sMmWBqjWbHlISTLDI8QD1Vb3ISxCexzbQ=;
 b=O1kjfOGmLxXwSHGoxn2EgDslxr3VE+3O62ItyOH90/IXfu8ukngbwwqcInodbHJJW4xVuXNGawfIL8Sjfo4sMI3a4cjD0uLBoqXymjiuklGAyPxp2RZhbylnW/Ru5rD4dE8ETr5hYEqgkqxBaXmHpidWaamD1XHdkyq2+2DwcA6fyvXu8O55Y1ns4CLoQXHsQnJzn2ICrTp5cNuTE+A2Rk8vDQVWGPD0Z0hOpbHuXvgnP+0jJmiJ11FS8A1NIBTAc5c+Zjp18mh/HCuwWVztRZv3bL4xzQxV4jjyAwOfvmc5w9l+F5MHb0JD4RPFX592O84hVmvp0NgTsqbEtiNdXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by DS0PR11MB6470.namprd11.prod.outlook.com (2603:10b6:8:c2::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.17; Tue, 15 Dec 2026 13:10:19 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 13:10:19 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, "vkoul@kernel.org"
	<vkoul@kernel.org>
CC: "broonie@kernel.org" <broonie@kernel.org>,
	"yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
	"pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
	"Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
	"Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
	"venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
	"Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
	"Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>, "Poojitha.N@amd.com"
	<Poojitha.N@amd.com>, "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
Thread-Topic: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
 sdw_handle_slave_alerts()
Thread-Index: AQHdiH3NcIORtbPCr0S0VIt90E9RzbdeGTdA
Date: Tue, 15 Dec 2026 13:10:19 +0000
Message-ID: <SJ2PR11MB842433AAEF2A083301E73735FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
In-Reply-To: <20261210080704.631533-1-Vijendar.Mukunda@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|DS0PR11MB6470:EE_
x-ms-office365-filtering-correlation-id: d6b31634-9071-4052-60cf-08df5aacc4ad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|261022113327099003|261021123027099003|261026135527099003|261021121427099003|261022075727099003|261022105027099003|261021130227099003|261026130827099003|261021135927099003|261026140227099003|261021133027099003|261026121527099003|261022115727099003|261009223027099003|56012099006|261028144727099003|261102123227099003|38070700021|11063799006|5023799004|10067099003|22082099003|18002099003;
x-microsoft-antispam-message-info: xzqrjTrSzdRnbNLBejzafJ87Y9Mk7VwyU5A3xFbC/zeL0Rzs6TezpcNHNvwHLKzpLWGg1JFDVBmybMqV9h3Pp+QxqtO2B8MbUNdZRRH+4Hbt2PARzAWNccdCh8y1nfumyXmWf2sUkhdyCFcK1NI9Bblx1WTcxeUXq7JWx2ebz0tXVpOpY04HaDDuu3HPTKk9EnLCrDjfXrykIQmBRqOyDMmufDlCV5MpetjRUvRRtYueDReeCXtmlQ/FBvrmzTu+rk9XNeoPrKOPcyg2egNOYaVDkrSQTDrBiskmXC6jIOcwquMnY/BdOFqD5waWvSTah1GQif7IFZ3AOJkCTQ1nojjkiCg+WodMwbg+obN1mkUuv6JYvvulV1IwcMGLHhRymGrVT7OY3YNuoQP+Q82feL4jHr9/7dmywAa+WKZtX/My/453oUQUqjqWItl6FIeOgS0P4mDY1zQKnRdrjzCAJiR+aHy4jpeDfVKHquDDN3dcT/m7a9RvDJXiHqwraumikGEz5z38E1kJnCpN4IJ+99QY5iB3cBu2GkAMk0lSrozqtXlAf0YgP5WxGHVcyG0+V4OqDEnIDyH30UZD4N2t0TRZbW2EVewHUyYdn0IXzH+n6kAnzrU5v3QNydu30qBJB+aj4gQFlSq5GMMrwMUk8bBpRzwf7jinUEZMEgTYKOOjiNjm4qrhWXDIenLr7a2tU0yCZ3g3PGm52ktBosHpZJoP1PLmOBI1neVmgIrx6hU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(261022113327099003)(261021123027099003)(261026135527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021130227099003)(261026130827099003)(261021135927099003)(261026140227099003)(261021133027099003)(261026121527099003)(261022115727099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(38070700021)(11063799006)(5023799004)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?iXtc0AadnArScGGD6ya8nvFiAzIJd72nHjMxgg9oVct0oj7CabbRzwwgzP5i?=
 =?us-ascii?Q?do6yzI4dNyUkez/EA1+Gx89C+uv/Aq4MsPVi5QZfE3CnaTWBUmT8BotnCFrg?=
 =?us-ascii?Q?QBqlqbIADbvO8IMdOtnfnaaKHQ2ArsX53EdwkUlW20CPn5qMvz3LiSMVggao?=
 =?us-ascii?Q?ALEZg8FxyeUsPwDmvHLniKIBiG46xvaNvE/kBGW5UUKHn6DZRhYi1945sbZq?=
 =?us-ascii?Q?9/KHOC7+yTHmwn0QcTZ1ynQIJ9fKDspIfZaC5VUMIf2ms0Yxw0QF/5tb5asB?=
 =?us-ascii?Q?rHdB3npnrzjPmvqFrjHNQ5fHlz7afhrzQYWod8GadvNIE909+Ybd4WxU7NFW?=
 =?us-ascii?Q?gKO2vpzzSnwtWkTMfj65xweCMlNwpHPCj+b2NoXxua/knKyMX7dIY15qZcwj?=
 =?us-ascii?Q?YjX1Br3migNSsyZiMsQBbQ+hauWlUdCTuQUwe2IZ8D2skxHxaJ5AmmJreUAA?=
 =?us-ascii?Q?l4fX6dXdTE5FL7RopvaB9AXg8rBMY98LdD+U18uQ6qyCQmzYwtuVrusCuwIH?=
 =?us-ascii?Q?IjB4kDnjH8IQYIyPAhNZL3aV18lFJIguIb5X47z79ZVrLAxgu/XoQfL/ANS/?=
 =?us-ascii?Q?r9N4kJNvRwASts57eGjKR/baWxhF6VImUQ44l6YkiULt54Z602AJHYUnujIs?=
 =?us-ascii?Q?oDu4rTbQMAAAKQDx63pAOr24l8AnvcEzIXGyPHhmiClf8Hl1MHEdOYR8MXvt?=
 =?us-ascii?Q?/nVCDOs+zDDabv9qeeqRiI2037kjADn6GhMLZUQ0Hwop7Ydmcd4aCw/VpTnI?=
 =?us-ascii?Q?WBdjRx5ZoAJ13iUUfLv6nlNY9ZA4keBAlJcCKCNL9kgAEmd2QLyD8vPXrf2D?=
 =?us-ascii?Q?2s/qXABnlj1bVrytYWb45EaegXQgJmXBWyfr23vzXN8zmEWWAJUlf/vWEcFN?=
 =?us-ascii?Q?Db1DO7/tL7yQMmyW9/FEAlyy0MPGsmebvcWvWYMxGwY22DEK1l/RmCPqjzrP?=
 =?us-ascii?Q?UHBLMFIXRVFDt7ZNX1wJsmEQJ3z8QZf4O1SlMUKnYjlUedMST0Xj0/9jw1fl?=
 =?us-ascii?Q?5GWYtngmh0dxozyr0CTm4x3bLI39LD5Zp25kBwi/drC0++Ja/FuCOGFJlh06?=
 =?us-ascii?Q?Llv0xLT33s4WbEy8GnZoULmZ8pycPvBJlV8blseZQmGwJ/O4mu4seCZ4EMk0?=
 =?us-ascii?Q?sPPN+9DkQhr1iuDP2FNd7ckmOxOSIpzQoPUfv9WE8Q/eqxATKgv/Ey2K6ATn?=
 =?us-ascii?Q?n5nIasU3sa2PmX0YC0d3qd+jO9KMdCT5hEfeGlNxO3C3WnOs+Bg3LO60k/Cx?=
 =?us-ascii?Q?5Qpw2YG56cP2ilbzfD1E1gCKq2OWdAgmNS84LnZgt8EpCWE0hw4NQNZ18Okx?=
 =?us-ascii?Q?+0sZzDoHl7HFbPS2iM5KgLle1E6hTMf5ltAik3arzx31Rfz1fBJpjHNdhwXj?=
 =?us-ascii?Q?NCOCETPp+j4Fp80c1aIpNvaKMF5f1JjVyGwYY+8edW98P/vF4UmUwkG9U11I?=
 =?us-ascii?Q?IWdn21zj6H42MIX5tk5R0r5rWDjj8tQ9PZ8BNnZ6SSTCgXDD3vrprjDgDovg?=
 =?us-ascii?Q?n7Vnha1767+brhuP+o+3OrZCNfGzJTIHKifxVWStv3wmkqeJ0h6IKcDXutqx?=
 =?us-ascii?Q?7DWMjFlmA+9d/efrq2PNYRm8RN7e/MpjAw9ptzZESnwH1Q/cByoB2kuE6GaV?=
 =?us-ascii?Q?r3AIxyW0U2lVGJYOoQB/UQ34+H8DA4gocDhUSr+b48yR8JBWom3pJywMdyh6?=
 =?us-ascii?Q?uRFcQSWW2kffu7Rgc5xJOSJ/zZQ55E2Q3hk/hlTO3OPqjstZ?=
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
X-Exchange-RoutingPolicyChecked: BsxBH+XUqd9910bMCCLuGrN2KqJCKwTy2gMp8GJEmZJKJXYyaPd4Ed3zf5k+QYHzuCjg6IgnhX7ueUf7s3Rdagh1DrT2RoC2fT1hoAp5KO0XeciqVF6DFfLmUZSvwUdNjudTs1Aftq1izak3ISI1cAo4Gu/Xj9HEHKLUQSRSWGqFP5kQUcHrAOK04apKXNNDd/vNa8wwxtuTxvzs3UufOwEBwnK9YF3oANjtqP1bou+5QnDV+ys4KQ4iWTdcATK3tOYOvtdYEsQa4P0KHSraVWSM++siUF2jwAOAW0RVebZYqCdMVc7EYh5VFrXQgcm++E5eZrXLw5Was2Q/PnSpqw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6b31634-9071-4052-60cf-08df5aacc4ad
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 13:10:19.0424
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sxUtFJE6CMvfhSHsQ5UuEEvmdjKrQJ3Acm/ou/lBLP8PtaDkH0MpViOZc1tsxGxdOsfBYUrdw47mBgl4kZcyXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6470
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Sent: Thursday, December 10, 2026 4:02 PM
> To: vkoul@kernel.org
> Cc: broonie@kernel.org; yung-chuan.liao@linux.intel.com; pierre-
> louis.bossart@linux.dev; Basavaraj.Hiregoudar@amd.com; Sunil-
> kumar.Dommati@amd.com; venkataprasad.potturu@amd.com;
> Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com;
> Poojitha.N@amd.com; Richard.Gong@amd.com; linux-sound@vger.kernel.org;
> linux-kernel@vger.kernel.org; Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Subject: [PATCH v3] soundwire: bus: use pm_runtime_get_if_active() in
> sdw_handle_slave_alerts()
>=20
> This is a paranoia check based on code analysis. The issue has not been
> observed in practice on any platform.

Thanks for working on this. I went through the change from the Intel
side and the code looks good to me. The circular dependency can happen
on Intel as well, since sdw_cdns_clock_stop() calls
cancel_work_sync(&cdns->work) before stopping the clock, and this patch
fixes it. Only one sentence in the commit message needs clarification.

>=20
> sdw_handle_slave_alerts() calls pm_runtime_get_sync(&slave->dev) which,
> when slave->dev is not in RPM_ACTIVE, calls rpm_resume() on the slave.
> rpm_resume() propagates synchronously up the parent chain: slave->dev ->
> bus->dev -> manager->dev. If manager->dev is in RPM_SUSPENDING at that
> point, rpm_resume() blocks on dev->power.wait_queue waiting for the
> suspend to complete.
>=20
> This creates a circular dependency: the manager's runtime_suspend callbac=
k
> is blocked in cancel_work_sync() waiting for the alert work to finish,
> while the alert work is blocked in pm_runtime_get_sync() waiting for the
> manager's runtime_suspend to complete.
>=20
> Fix this by first checking the manager device state using
> pm_runtime_get_if_active() on slave->bus->dev->parent (the physical
> manager device). This is an atomic check: if it returns 1 the usage
> counter is incremented in the same operation and the manager cannot
> transition to RPM_SUSPENDING while the reference is held.
>=20
> - If the manager reference cannot be taken (ret =3D=3D 0, manager is not
>   RPM_ACTIVE): request an async resume via pm_request_resume(mgr_dev)
>   and return -EAGAIN without doing any I/O. slave->status is left
>   unchanged and sdw_handle_slave_status() skips the update_status()
>   notification for that Slave, since no alert was processed. -EAGAIN
>   is consumed in sdw_handle_slave_status() and not propagated to its
>   callers. This covers RPM_SUSPENDING (the primary deadlock case) and
>   also RPM_RESUMING and RPM_SUSPENDED. Even if the manager is in
>   RPM_RESUMING or RPM_SUSPENDED at the point of the check, there is no
>   atomic guarantee it stays there: it can transition to RPM_SUSPENDING
>   before pm_runtime_resume_and_get() is called, reintroducing the same
>   circular dependency through a narrow race. Deferring for all ret =3D=3D=
 0
>   cases closes this window. A peripheral keeps its alert status pending
>   until the interrupt registers are read and cleared, so it is reported
>   again by the first PING once the manager is active.

The last sentence is not accurate for Cadence-based managers. The Cadence
IP only raises the peripheral interrupt on a status transition, so a
peripheral that stays in ALERT is not reported again by the hardware.

On Intel platforms the deferred alert is still recovered, but by the
driver rather than by the hardware:

- RPM_RESUMING: intel_start_bus(), intel_start_bus_after_reset() and
  intel_start_bus_after_clock_stop() all schedule attach_dwork at the
  end of the resume callback. It re-reads CDNS_MCP_SLAVE_STAT 100ms
  later, when the link is RPM_ACTIVE, and calls
  sdw_handle_slave_status() with the current status, so the ALERT is
  handled at that point.

- RPM_SUSPENDING: pm_request_resume() makes the link resume right after
  the suspend completes, which also covers Peripherals that are not
  wake capable.

Could you reword that sentence to say that the deferred alert has to
be picked up again by the manager driver (e.g. attach_dwork on Intel),
rather than relying on the Peripheral to report it again?

>=20
> - If the manager reference is taken (ret > 0, manager is RPM_ACTIVE):
>   proceed with pm_runtime_resume_and_get(&slave->dev) to resume the
>   slave. Holding the manager reference prevents the manager from
>   entering RPM_SUSPENDING while the slave resumes, closing the deadlock
>   window for all slave PM states.
>=20
> - If ret < 0 (-EINVAL, PM disabled on manager): fall through without a
>   manager reference. PM being disabled means no suspend/resume callbacks
>   run, so no deadlock risk. This is consistent with the original -EACCES
>   exemption for the slave.
>=20
> pm_runtime_resume_and_get() is used for the slave (instead of
> pm_runtime_get_sync()) because it does not increment the usage counter
> on error, simplifying the error-path accounting. Introduce have_pm_ref
> and have_mgr_ref booleans to guard the pm_runtime_put calls at io_err:
> so they are only reached when a reference was actually taken. The
> manager reference is released at the new mgr_put: label after io_err:.
>=20
> The Slave status is set to SDW_SLAVE_ALERT only after the Slave has been
> resumed, so a failed resume leaves slave->status unchanged.
>=20
> Fixes: aa79293517b3 ("soundwire: bus: fix io error when processing alert =
event")
> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

With the commit message updated:

Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>

>=20

