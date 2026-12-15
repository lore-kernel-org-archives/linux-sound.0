Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339135;
	b=a6AOv1KMbFWqOdphQ7Gu44D20IZJQ6aLIOwD+Vcc9Sr+sLS4bCIveB2HinBLlRROm/Z+
	 8nOKMH8vdSHl/Vkff+L7HpEkJx8k+Bdas17jeeNnV0qUE9McA7Pj3nOucDM4VXQC+wAvy
	 HfVHLa4jX03QCyQl74DaqKLrjPUT6ItLkP3YzrR34OYg3ztrT9atjMNDI0nfHi14Bn3pI
	 LPHgSlAMn+sLUm6vLS2IIVJdHVAJlo2hS8twGloXBHVvcqVXjP3LEpXgP8uU+omKwMK6c
	 3oYcd6mphTK8cdMlS1Z5SqeZSuW+3ifhUBKOtK1veyuwP9yiIwGllcQfXdgK+62WoMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339135;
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
	bh=q/LjXXCLBfP0YyuRkW+JFh/uuHGX/seIVsNboxFEuiA=;
	b=QIL7XIErthxIfTlbJPvFR94fMXS++bpxztyV6WJ/9Slqi0FPSDYlcyuiJZeKjq8H+f2y
	 B4N+0VgMi/9nG+6VvWMIef013//imYwuKH1A1owAKA9QTn0p7IOLrZQWpv8u9fO8D92f0
	 qXiKYoWoY1UZdD6o1nd6qTn2JwR/ZXb7gvXieQW2YvJjg9ROpTRZzsUPAC8VSzjpRW/LT
	 TxP27eskHSS0dyG1G4MRtOuI0hiv2VIVT+uKn24rSBqjpWVnGj5wedtUsoCbClUfq5nuW
	 eVY9Voi2EaIzkAkQ9D8zF/Nq3RzYxc4gIz9IdJanVhKDmgHunsBpfAgehL+qRW4/lgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mk1NTJPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5215B606A31D;
	Tue, 15 Dec 2026 12:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5215B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mk1NTJPE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797339135; x=1828875135;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=q/LjXXCLBfP0YyuRkW+JFh/uuHGX/seIVsNboxFEuiA=;
  b=mk1NTJPEjqju+qz3BSNSlYpoYYjrPoZxBHFKbW4yhNXseLTDs14lVE0G
   NksIUIGwCe1J4IUeOhO2KnfdSOtNuUcmFZW7K876rs7cPWo9Pt2naanU5
   JE3Qml4y90Xv7EFhpuPaSDZr/FrNeADkQqCP8s2yg7J7iREBsQG+zKv/B
   LG0m/w3UsrsD6KzQ80TfUdsdPwxy+vXcJBFldGdQoRj2w8WJX7HY0uYWo
   KJoNpkUBHKp5a89pzVUEKwtavWyGGpnTwwIedUhm7bO0cRXkVu0rrll8f
   gknONYfYbih0kOh+ArIdRPfduNt/sY+e9zPOVj8zV0GV2Xn+thficnLM/
   A==;
X-CSE-ConnectionGUID: UqkxAP/YTZefaTJqoAxZdg==
X-CSE-MsgGUID: sWmdZHqQTwqOcPHgMi4DWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6293344"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6293344"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:52:09 -0800
X-CSE-ConnectionGUID: SFFj8S/bRhC6+WXUjg1+2w==
X-CSE-MsgGUID: 8By3MjPFRHWsrDbqFeE1Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16921885"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:52:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:52:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 04:52:07 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:52:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqo2YYpm+1viBWjHw4GYvwi26mJLF11ff/+UQPQFkTrcWiIAF2d69DZM78x8OY4pA8+3pl8UnNXLh8cgnPOyXhpAJtZ/GgZCCAGgNiRwuQBp/9/sT5zsZeOT9ZAvpiAKZ22S7bgdpeB9mt2otPIqSrd7U6GtkCG2un5iLy+nL07LflsAt+GQl6u2oFASYzEp7fbBNsbiGaR8F2OE9KTyM5pwJwJvrAW2dlr24ik8v2UL4kTlOFxPS0s2QHJZtVGzYbYV5JWG/eutXdxMtkO9AWsExoHr+3WL0012jxV3Iayahx3qZm536z0wOP0DDWWgjaXkwiLOqQuUetQfUEdkfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q/LjXXCLBfP0YyuRkW+JFh/uuHGX/seIVsNboxFEuiA=;
 b=hJ8hqqDLGBSYzIJIu3qSJj4Z8UfxUhhP3kpkDXK8vLQUCNLbM7vhoAeVDfbg9qYb3+/tl2cAP0jVicp/UFqPTwrM7pK6FY5nPQSpmprwagP508Q2/9X1vom+Ut3c89aIyqWpBfwtKKQaTuEEuytU7mUfAI6G/KQfdFkzggw12oo5ttHfIKieVcMVWwXR4lIikFdMo9Yi7nQb1KjLKftIHrsqAn4ydD8y2KcJm4q8rFydX2OcaelTgeaWMs/MSVRRBUs+L+mH5sRh4aTKvGfXc/tabK/iY3hgF/WyHnV+1x3xMXT+QgOz9YeM/YPtjIwndv39jF20jKKLagaznB4PLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SJ5PPFD56E32CC2.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::859) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 15 Dec
 2026 12:52:03 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 12:52:03 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, "vkoul@kernel.org"
	<vkoul@kernel.org>
CC: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
	"pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
	"Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
	"Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
	"venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
	"Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
	"Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
	"Richard.Gong@amd.com" <Richard.Gong@amd.com>, "Poojitha.N@amd.com"
	<Poojitha.N@amd.com>, "lee@kernel.org" <lee@kernel.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 20/24] soundwire: amd: fix interrupt gate and work
 drain ordering in PM ops
Thread-Topic: [PATCH v9 20/24] soundwire: amd: fix interrupt gate and work
 drain ordering in PM ops
Thread-Index: AQHde/FBNl+JlML4CEe/ERo24+LIM7deKGYw
Date: Tue, 15 Dec 2026 12:52:03 +0000
Message-ID: <SJ2PR11MB842479076E8A0800902D3494FF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-21-Vijendar.Mukunda@amd.com>
In-Reply-To: <20261124085033.682755-21-Vijendar.Mukunda@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SJ5PPFD56E32CC2:EE_
x-ms-office365-filtering-correlation-id: 9273c9d1-4c2d-43d5-7e07-08df5aaa37dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|6133799003|261009223027099003|261021121427099003|4143699003|11063799006;
x-microsoft-antispam-message-info: VIdNcpr7I80zkzRugNQ1Um3l0Cjh8m8/AFk/dzNKaJ6jx3cXvANd3zLmUqid+GQIJB4p3II11wOa4NVbLNHovC0Aj7/XHWnGTONLmTT/IPRJ2Wk3qQ0/PhOjWkOQmFgmSI4HEpM9kOGHhA/sbjzec1IU+zAewtk9Mql2Qpe1KWp8JqW8ArImcIqKT8+JHCcurPWRAzr82XN4pzPSzkPhsbsC3iabL8ldmBZcKy58eHosD8REZx0LSffEJbb4A2i7BAeil7Mv7Q28uwz20hyY0A2qVXVC8h0wWGRait058Q58V3L8hsv8x6FrluG/wLhDKlynKu5rXctnkUaKKWWHY1ZCXhi+loroqfJY5TtWsgj5xrK5k6XMLTNd5A9uaOV2VKcq+4nY2RmYdY0xJw6PvzwhYXbJZqOmvHeuqKeav16sopGG3toD9Glyp7EhFmB9wLeXfHzUnv3EfqUln0th4l5hqQi+t1NbNvnbuYdxKE5xmRbYFsy95J8UEGbMv3CX2jXaNL1c8k635Mep/kuzWuKV/4tUP9fdRdOUgzIvADatorfaWdGUJHb0e+9yBJ+bYPHhGUw/fFbvl80WwqdF/r6OJ0maUgPqXDBX2hcIDC//K/9g2tEyh9h7LmX65XotfP+BrZoCOYDHII0XhpgLo3OCvGr1paM8SPzssbSAzMI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(6133799003)(261009223027099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Zk5g3btOPGrMHPyWQW2Sw1qKKUUMFxFVBNhfqnapCNcMMbhFZYvf0eTiCfrS?=
 =?us-ascii?Q?48RpT36e95aHft397fE2i3nbZXpLVZfLBATmBCyNkhsjoxQ+lgiPZgthlk9E?=
 =?us-ascii?Q?XdYTcYWiUynHmONQtczj4F7ZV9Mg+IJR41K8SjHtzxWR5Oab3q9ZT5q13OKx?=
 =?us-ascii?Q?C+NP0183/I4ocLXs44ORxGDV0jLxUkokhDa9YJVIC9QOq3errAeWmxDkU1oG?=
 =?us-ascii?Q?2dzlwwOT6tYRARF73NGd+T34jtDCC86It/53YL1xbCjqQfz5d8cSAm9iiVG3?=
 =?us-ascii?Q?KIVtYwoe74jx/TTC8C+p8WF9zEVpY3fvioPldZL988EfVjOVxgJl5DbNoe28?=
 =?us-ascii?Q?nGUGosPjpPatwRTKSCo+Q8DClnVG0+6GbeA7Qxb6uJre506LuK2G5YzSkHgf?=
 =?us-ascii?Q?tuHNogT+2KJz517a5iH6/AkBG6EgVxXYRo07rgULuKKY0UUQis6Qy4dLWaZs?=
 =?us-ascii?Q?F80RLeTdJEyVEs9fsgcw0gv48rMwDd/2P6f0gF8l7/R0Ehykj9wAs7QqRYHY?=
 =?us-ascii?Q?UD+wn0jsB0BL+ffvVgMRhRY3oRuNafOofAkUgVEPDoash87y1C1jSFhn6hH5?=
 =?us-ascii?Q?iJJfb6y2C3NDEH9oRYlGI4DVfav+lRluKJNPP+2oJ+1zoJQJUW0CwV4p6Uc9?=
 =?us-ascii?Q?1RoacHg5Biyf1UCs7gqVZoupb3J6/lVtlrE2fnzJ8yKmvKythM4vM7aoAlzH?=
 =?us-ascii?Q?b97XTnd8SO3B05g4nJKSRhtMQdlb44RKSERLkc9Hm4N+K3iDu3RD1wNk1pa9?=
 =?us-ascii?Q?B2wl+9q47G1ac/SFad62aFfeIQ99W5oZ4ePOO0/VzhJ8vBnrDp0znD9fWdio?=
 =?us-ascii?Q?NlVoqhHNLcIioHCJAHuNqSGB+6Ti6RwiirF6oEnh4/dXyximC+zsvAp0fHQJ?=
 =?us-ascii?Q?TwEXgjuI2ZTkhTI/N50XyinV0RdPsSIIfcHUR+0V5pIkDH11zNuo2YX8Jbek?=
 =?us-ascii?Q?cTWzVDlptViYakFug55DcfX6eKpw+hMGEPb3IjMj3fP+CdVBFdzfJKz1s8zi?=
 =?us-ascii?Q?KTPQsTXo37dTLI746kUi0ze5ULRAHuJA6EmmVC50igKZPOuUgUje5V765PHn?=
 =?us-ascii?Q?SAYvFwUUTsGNd9IjMjgbzihJqSRKG7B9vF+GzUy2w6jJnOA4dl0JpFB+BWr8?=
 =?us-ascii?Q?T55p4QnYfhKjImp2fyYv0yfK7UUNYugkxV3Ly3OkZ4ALvxAGzGSYGIE18mWc?=
 =?us-ascii?Q?p9gfZupHgmxDoRmFy3HW04s4wz/HcGHXPjWERyIxAxJ72TxjyJdsv1A1WETF?=
 =?us-ascii?Q?zehTzakx3O58CAi3xhB3JeJ/SbrM2vxX6H5SBgYUxA+ILI5iACGTugDZ3Hko?=
 =?us-ascii?Q?f4CJQ7ak1vhXXuSmCwHWH5dQf6HuVFcqYizmP7Uhj/6r6L/wxMempV5tlqQl?=
 =?us-ascii?Q?kEDBo7CNVZGitLcUZpWFb/1bh18UjJRP0g8c2PDX8B5nVOKtoqCOdEZPh1/e?=
 =?us-ascii?Q?RI1+Z5ne8SDvF+iwAkorQkvIii63dgMDzVOuNYHC/hmxZJk9GBdTT4mHj/dV?=
 =?us-ascii?Q?LjIt3uf8GggOrm1RhctTW4+KJzJi04f3/vh/GzW72TCmJf80YIx1/WFmnw3b?=
 =?us-ascii?Q?6/OBQ4F7vM1FXB3hxttg77rhm0efhg9YO2vtFwC4H8hxR5dABkCXU56QtBgO?=
 =?us-ascii?Q?Wu1EW0kLD7sqOxt32d+UFPjgbNxltLBRSYM7jxTnRe8YLHd6mKl2I0VHWbRC?=
 =?us-ascii?Q?TXtGnJVOaSAyXaYB3FNVz+pEVxwoFJ3SzhRKoTZgsHENh89+?=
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
X-Exchange-RoutingPolicyChecked: jOtwrH8p7Vsej6Hi2BFAnUEIerHTQj9/VwaqWVK4J4zaFGtr8DyoNTprphn8W/M/5gzvEHethCaHBcjjFvY8PVcIis/w3xvLHCnOw8OTNLDGKx6dFCEkAYqWP64OBYmo9soyZeirf+vywge89oiY9e0MeiPgvOekf20aSk3bXxbxcWunAcxJe1O/FEdUnPeS3mhCNCUutKapAQsnMdMvR1OqSElYykoODMiWwsEgAxN6prQTHufjsLcKYinGIhgBnBn+r4WJV5c7R41CyEd+Tc+pVcXc4aGtMD69SNzt5cYhNrPRCbLNCjN4hXdrOQE8mmWO/wnvRnVVhFybCTVq4w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9273c9d1-4c2d-43d5-7e07-08df5aaa37dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 12:52:03.7481
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dxOZRJvliEjFaoxm93OVb7zUmYNS/jVgJoUbD4TouHMy0J7z+GlMA+z/zXMnzWnOODTbSilbZ7qozXIW4KcqBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFD56E32CC2
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Sent: Tuesday, November 24, 2026 4:48 PM
> To: vkoul@kernel.org
> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev;
> Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com;
> venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com;
> Mario.Limonciello@amd.com; Richard.Gong@amd.com; Poojitha.N@amd.com;
> lee@kernel.org; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org=
;
> Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Subject: [PATCH v9 20/24] soundwire: amd: fix interrupt gate and work dra=
in
> ordering in PM ops
>=20
> Fix ordering and sequencing bugs across the CLK_STOP_MODE and
> POWER_OFF_MODE suspend paths:
>=20
> amd_suspend():
> - CLK_STOP_MODE: cancel_work_sync(&amd_sdw_work) ran without first
>   closing the ACP_EXTERNAL_INTR_CNTL delivery gate or draining
>   amd_sdw_irq_thread. An ISR already in flight when the drain
>   completed could re-queue work after cancel_work_sync() returned,
>   racing amd_sdw_clock_stop(). amd_sdw_wake_enable(false) preceding
>   the work drain was also redundant: amd_disable_sdw_interrupts()
>   already masks all SDW interrupt delivery including wake. The
>   amd_enable_sdw_interrupts() call after clock stop restores all
>   state-change, error, and delivery masks; in CLK_STOP_MODE only the
>   SDW clock is gated so no state-change interrupt can be asserted after
>   clock stop. The wake bit is not part of the restored masks; wake
>   interrupts are only asserted when the system transitions to D3.
>   If amd_sdw_host_wake_enable_by_rev() returns -EINVAL the operation
>   aborts; this indicates an unrecognized acp_rev, which is an
>   unsupported configuration on this driver.
> - POWER_OFF_MODE: same missing gate closure and irq_thread drain
>   before the work drain; a redundant amd_disable_sdw_interrupts()
>   call was placed after clock stop instead of before the drains;
>   amd_sdw_wake_enable(false) at the top of this branch was
>   redundant because amd_disable_sdw_interrupts() (now moved first)
>   already zeroes ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, which
>   covers the wake bit.
>=20
> amd_suspend_runtime():
> - CLK_STOP_MODE: neither amd_sdw_irq_thread nor amd_sdw_work was
>   drained at all before amd_sdw_clock_stop(); the interrupt delivery
>   gate was not closed before the drains and not reopened after clock
>   stop; amd_sdw_wake_enable(true) was placed before the drains
>   instead of after clock stop. If amd_sdw_host_wake_enable_by_rev()
>   returns -EINVAL the operation aborts; this indicates an unrecognized
>   acp_rev, which is an unsupported configuration on this driver.
> - POWER_OFF_MODE: missing gate closure, irq_thread drain, and work
>   drain before clock stop; amd_disable_sdw_interrupts() was placed
>   after clock stop instead of before.
>=20
> Fixes: 86a4371b7697 ("soundwire: amd: fix for handling slave alerts after=
 link is
> down")
> Reported-by: Lee Jones <lee@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3b774ace-00cf-41e6-82eb-
> 85cd43f5e1d6
> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> ---
>  drivers/soundwire/amd_manager.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/soundwire/amd_manager.c
> b/drivers/soundwire/amd_manager.c
> index f9e99c682839..9f717a9033e4 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c


[...]

> @@ -1511,18 +1513,24 @@ static int __maybe_unused
> amd_suspend_runtime(struct device *dev)
>  		return 0;
>  	}
>  	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE)
> {
> -		amd_sdw_wake_enable(amd_manager, true);
> +		amd_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);

Before this patch, the runtime suspend path did not wait for
amd_sdw_work at all. This applies to the POWER_OFF_MODE branch below
as well.

amd_sdw_work calls sdw_handle_slave_status(), which can end up in
sdw_handle_slave_alerts() and pm_runtime_get_sync(&slave->dev). If the
Peripheral is runtime suspended, that resume propagates to the manager
device, which is RPM_SUSPENDING at this point. The work then waits for
the manager suspend to complete, while amd_suspend_runtime() waits here
for the work to complete.

This is the circular dependency that patch 24 tries to address in
bus.c. Patch 24 has now been split out and is still under discussion
(v3), so if patches 1-23 are applied on their own, this patch
introduces that dependency in the AMD driver without the bus.c side.

To be fair, the Intel driver has a similar pattern in
sdw_cdns_clock_stop(), so I am not saying the drain itself is wrong.
But I think the dependency should be stated explicitly in the commit
message and the cover letter, and the series should not be merged
before the bus.c side is settled. Alternatively, could the runtime
suspend path avoid waiting for amd_sdw_work while it may need to
resume the manager?

>  		ret =3D amd_sdw_host_wake_enable_by_rev(amd_manager,
> true);
>  		if (ret)
>  			return ret;
>  		ret =3D amd_sdw_clock_stop(amd_manager);
>  		if (ret)
>  			return ret;
> +		amd_enable_sdw_interrupts(amd_manager);
> +		amd_sdw_wake_enable(amd_manager, true);

Before this patch, the wake mask (BIT(16) of
ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11) was armed before the clock stop.
Now it is armed only after amd_enable_sdw_interrupts(), and with patch
15, amd_enable_sdw_interrupts() starts by writing 0 to
ACP_SW_STATE_CHANGE_STATUS_8TO11 and _0TO7.

amd_sdw_clock_stop() sets ACP_SW_WAKE_EN at the end, so a peripheral
can signal a wake from that point. Until amd_sdw_wake_enable() runs,
BIT(16) is masked (amd_disable_sdw_interrupts() cleared it, and
amd_enable_sdw_interrupts() restores AMD_SDW_IRQ_MASK_8TO11, which
doesn't include it), and the wake status in STATUS_8TO11 is cleared in
the middle of that window.

Patch 15 justifies the clear with "After amd_sdw_clock_stop()
completes, hardware cannot assert new STATUS bits, so the clear loses
no real events", but BIT(16) of STATUS_8TO11 is the wake status
(AMD_SDW_WAKE_STAT_MASK), and that is exactly the bit expected to be
set after the clock is stopped.

If a peripheral signals a wake in that window, is the event preserved?
In particular on ACP6.3, where there is no D3 transition and the wake
is only reported through STATUS_8TO11. Would it be safer to arm the
wake mask before the clock stop as before, and only clear the STATUS
registers when the manager is (re-)initialized?

>  	} else if (amd_manager->power_mode_mask &
> AMD_SDW_POWER_OFF_MODE) {
> +		amd_disable_sdw_interrupts(amd_manager);
> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
> +		cancel_work_sync(&amd_manager->amd_sdw_work);
>  		ret =3D amd_sdw_clock_stop(amd_manager);
>  		if (ret)
>  			return ret;
> -		amd_disable_sdw_interrupts(amd_manager);
>  		ret =3D amd_disable_sdw_manager(amd_manager);
>  		if (ret)
>  			return ret;
> --
> 2.53.0
>=20

